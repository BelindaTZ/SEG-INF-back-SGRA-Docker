#requires -Version 7.2
[CmdletBinding()]
param([Parameter(Mandatory)][string]$EvidencePath)

$ErrorActionPreference = 'Stop'
$siem = Split-Path $PSScriptRoot
$stack = Join-Path $siem '.wazuh/corrida'
$env:SGRA_SIEM_DIR = $siem
$envFile = Join-Path $stack '.env.corrida'
$settings = Get-Content -LiteralPath $envFile -Raw | ConvertFrom-StringData
$compose = @('compose', '-p', 'sgra-siem-corrida', '--env-file', $envFile, '-f', (Join-Path $stack 'docker-compose.yml'),
    '-f', (Join-Path $siem 'wazuh.compose.yml'), '-f', (Join-Path $PSScriptRoot 'corrida.compose.yml'),
    '-f', (Join-Path $PSScriptRoot 'recuperacion.compose.yml'))

function Docker {
    & docker.exe @args
    if ($LASTEXITCODE -ne 0) { throw "Docker terminó con código $LASTEXITCODE." }
}

$evidence = Get-Content -LiteralPath $EvidencePath -Raw
$requests = [regex]::Matches($evidence, '(?m)^\|\s+\d{4}-[^|]+\|\s+(?<case>[^|]+?)\s+\|[^|]+\|\s+\d{3}\s+\|\s+(?<id>[a-f0-9]{32})\s+\|\r?$') |
    ForEach-Object { [pscustomobject]@{ Case = $_.Groups['case'].Value; Id = $_.Groups['id'].Value } }
if (@($requests).Count -ne 21) { throw 'El informe no contiene las 21 solicitudes originales esperadas.' }

$original = Docker @compose exec -T backend cat /var/lib/sgra/siem/events.jsonl
$originalHash = (Docker @compose exec -T backend sha256sum /var/lib/sgra/siem/events.jsonl).Split(' ')[0]
$byTrace = @{}
foreach ($line in $original) {
    if ($line -match '"request_id":"([a-f0-9]{32})"' -and $Matches[1] -in $requests.Id) {
        $byTrace[$Matches[1]] = $line.Replace('"timestamp":', '"event_time_utc":')
    }
}
if ($byTrace.Count -ne 17) { throw 'No se recuperaron los 17 eventos originales.' }

$managerConfig = Get-Content -LiteralPath (Join-Path $siem '.wazuh/manager.conf') -Raw
$closing = $managerConfig.IndexOf('</ossec_config>', [StringComparison]::Ordinal)
$replayCollector = '<localfile><location>/var/lib/sgra/siem/corrida-replay.jsonl</location><log_format>json</log_format></localfile>'
Set-Content -LiteralPath (Join-Path $stack 'manager-replay.conf') -Value ($managerConfig.Insert($closing, "$replayCollector`n")) -Encoding utf8NoBOM
Docker @compose exec -T backend sh -ec 'p=/var/lib/sgra/siem/corrida-replay.jsonl; test ! -s "$p"; touch "$p"'
Docker @compose up -d --no-deps wazuh.manager
$deadline = [DateTimeOffset]::UtcNow.AddMinutes(3)
do {
    & docker.exe @compose exec -T wazuh.manager grep -q 'Analyzing file:.*corrida-replay.jsonl' /var/ossec/logs/ossec.log 2>$null
    if ($LASTEXITCODE -eq 0) { break }
    Start-Sleep -Seconds 3
} while ([DateTimeOffset]::UtcNow -lt $deadline)
if ($LASTEXITCODE -ne 0) { throw 'Wazuh no abrió el archivo de recuperación.' }

function Replay([string[]]$TraceId) {
    $TraceId | ForEach-Object { $byTrace[$_] } | & docker.exe @compose exec -T backend sh -ec "tr -d '\015' >> /var/lib/sgra/siem/corrida-replay.jsonl"
    if ($LASTEXITCODE -ne 0) { throw 'Falló la importación de un registro.' }
}

$window = @($requests | Where-Object Case -eq 'Fuera de ventana' | ForEach-Object Id)
Replay $window[0..3]
$windowDeadline = [DateTimeOffset]::UtcNow.AddSeconds(130)
Replay @($requests | Where-Object Case -in @('Acceso denegado', 'Fallo aislado') | ForEach-Object Id)
foreach ($request in $requests | Where-Object Case -eq 'Secuencia') {
    Replay $request.Id
    Start-Sleep -Milliseconds 1100
}
Replay @($requests | Where-Object Case -eq 'Ráfaga' | ForEach-Object Id)
Write-Output 'Copia importada para acceso denegado, fallo aislado, secuencia y ráfaga.'

while ([DateTimeOffset]::UtcNow -lt $windowDeadline) {
    $remaining = [Math]::Ceiling(($windowDeadline - [DateTimeOffset]::UtcNow).TotalSeconds)
    Start-Sleep -Seconds ([Math]::Max(1, [Math]::Min(15, $remaining)))
}
Replay $window[4]

$password = $settings.LAB_INDEXER_PASSWORD
$indexRequest = @"
user = "admin:$password"
url = "https://wazuh.indexer:9200/wazuh-alerts-4.x-*/_search?size=100&sort=timestamp:desc&q=rule.id%3A%28110411%20OR%20110412%29"
"@
$deadline = [DateTimeOffset]::UtcNow.AddSeconds(60)
do {
    Start-Sleep -Seconds 5
    $response = $indexRequest | & docker.exe @compose exec -T wazuh.indexer curl --config - --globoff `
        --cacert /usr/share/wazuh-indexer/config/certs/root-ca.pem --silent --fail --max-time 8 2>$null
    $alerts = if ($LASTEXITCODE -eq 0 -and $response) {
        ($response | ConvertFrom-Json).hits.hits._source | Where-Object { $_.data.request_id -in $byTrace.Keys }
    }
    if (@($alerts).Count -ge 3) { break }
} while ([DateTimeOffset]::UtcNow -lt $deadline)

$finalHash = (Docker @compose exec -T backend sha256sum /var/lib/sgra/siem/events.jsonl).Split(' ')[0]
if ($finalHash -ne $originalHash) { throw 'El archivo original cambió durante la recuperación.' }
$report = @('', '## Recuperación y validación del indexador', '',
    'El analizador clasificó primero los registros originales como regla genérica 86600. En una copia se renombró el campo de hora a `event_time_utc` para evitar esa clasificación. La importación conservó la hora y el identificador de cada evento. No se reenviaron solicitudes HTTP.', '',
    ('SHA-256 del JSONL original antes y después de la importación: `{0}`.' -f $originalHash), '',
    '| Caso | Regla | Observado | Esperado | Resultado |', '| --- | --- | --- | --- | --- |')
$checks = @(
    @{Case = 'Acceso denegado'; Rule = '110412'; Count = 1}, @{Case = 'Secuencia'; Rule = '110411'; Count = 1},
    @{Case = 'Ráfaga'; Rule = '110411'; Count = 1}, @{Case = 'Fallo aislado'; Rule = '110411'; Count = 0},
    @{Case = 'Fuera de ventana'; Rule = '110411'; Count = 0}
)
$failures = 0
foreach ($check in $checks) {
    $ids = @($requests | Where-Object Case -eq $check.Case | ForEach-Object Id)
    $count = @($alerts | Where-Object { $_.data.request_id -in $ids -and [string]$_.rule.id -eq $check.Rule }).Count
    $result = if ($count -eq $check.Count) { 'Correcto' } else { $failures++; 'No confirmado' }
    $report += "| $($check.Case) | $($check.Rule) | $count | $($check.Count) | $result |"
    Write-Output "$result — $($check.Case) ($count/$($check.Count))"
}
$report += @('', '| Hora del evento UTC | Hora de la alerta UTC | Regla | Identificador de solicitud |', '| --- | --- | --- | --- |')
$report += $alerts | Sort-Object timestamp | ForEach-Object {
    $timestamp = if ($_.timestamp -is [DateTime]) { $_.timestamp.ToUniversalTime().ToString('o') } else { $_.timestamp }
    "| $($_.data.event_time_utc) | $timestamp | $($_.rule.id) | $($_.data.request_id) |"
}
Add-Content -LiteralPath $EvidencePath -Value $report -Encoding utf8NoBOM
if ($failures -gt 0) { exit 1 }
