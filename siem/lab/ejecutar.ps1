#requires -Version 7.2
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$EvidencePath,
    [Parameter(Mandatory)][string]$FixturePassword,
    [Parameter(Mandatory)][string]$IndexPassword,
    [Parameter(Mandatory)][string[]]$ComposeArgs
)

$ErrorActionPreference = 'Stop'
$base = 'http://127.0.0.1:14200'
$requests = [Collections.Generic.List[object]]::new()
$checks = [Collections.Generic.List[object]]::new()
$start = [DateTimeOffset]::UtcNow
$wrong = 'fixture-contraseña-deliberadamente-incorrecta'

function Record-Request($Case, $Method, $Path, $Expected, $Status, $RequestId) {
    $requests.Add([pscustomobject]@{ caso = $Case; metodo = $Method; ruta = $Path; esperado = $Expected
        recibido = [int]$Status; solicitud = [string]$RequestId; hora = [DateTimeOffset]::UtcNow.ToString('o') })
}

function Request($Case, $Method, $Path, $Expected, $Session, $Username, $Password) {
    $options = @{ Uri = "$base$Path"; Method = $Method; SkipHttpErrorCheck = $true; TimeoutSec = 12 }
    if ($Session) { $options.WebSession = $Session }
    if ($Username) {
        $options.ContentType = 'application/json; charset=utf-8'
        $options.Body = @{username = $Username; password = $Password} | ConvertTo-Json -Compress
    }
    $response = Invoke-WebRequest @options
    Record-Request $Case $Method $Path $Expected $response.StatusCode ($response.Headers['X-SGRA-Request-Id'] -join '')
}

function Check($Case, $Passed, $Detail) {
    $checks.Add([pscustomobject]@{ caso = $Case; correcto = [bool]$Passed; detalle = $Detail })
    $label = if ($Passed) { 'OK' } else { 'NO CONFIRMADO' }
    Write-Output "$label — $Case"
}

$normal = [Microsoft.PowerShell.Commands.WebRequestSession]::new()
$restricted = [Microsoft.PowerShell.Commands.WebRequestSession]::new()
Request 'POST legítimo' POST '/api/auth/login' 200 $normal 'laboratorio-control' $FixturePassword
Request 'Lectura permitida' GET '/api/lab/control' 200 $normal
Request 'Sin sesión' GET '/api/lab/control' 401
Request 'POST con cambio pendiente' POST '/api/auth/login' 200 $restricted 'laboratorio-restringido' $FixturePassword
Request 'Acceso denegado' GET '/api/lab/control' 403 $restricted
Request 'Fallo aislado' POST '/api/auth/login' 401 $null 'laboratorio-aislado' $wrong
1..4 | ForEach-Object { Request 'Fuera de ventana' POST '/api/auth/login' 401 $null 'laboratorio-ventana' $wrong }
$windowDeadline = [DateTimeOffset]::UtcNow.AddSeconds(125)

1..5 | ForEach-Object {
    Request 'Secuencia' POST '/api/auth/login' 401 $null 'laboratorio-secuencia' $wrong
    Start-Sleep -Milliseconds 1100
}

$handler = [Net.Http.HttpClientHandler]::new()
$handler.UseCookies = $false
$client = [Net.Http.HttpClient]::new($handler)
$client.Timeout = [TimeSpan]::FromSeconds(12)
try {
    $body = @{username = 'laboratorio-rafaga'; password = $wrong} | ConvertTo-Json -Compress
    $burst = 1..5 | ForEach-Object {
        $payload = [Net.Http.StringContent]::new($body, [Text.Encoding]::UTF8, 'application/json')
        $client.PostAsync("$base/api/auth/login", $payload)
    }
    foreach ($operation in $burst) {
        $response = $operation.GetAwaiter().GetResult()
        try {
            $id = $response.Headers.GetValues('X-SGRA-Request-Id') -join ''
            Record-Request 'Ráfaga' POST '/api/auth/login' 401 ([int]$response.StatusCode) $id
        } finally { $response.Dispose() }
    }
} finally { $client.Dispose() }

while ([DateTimeOffset]::UtcNow -lt $windowDeadline) {
    $seconds = [Math]::Ceiling(($windowDeadline - [DateTimeOffset]::UtcNow).TotalSeconds)
    Start-Sleep -Seconds ([Math]::Max(1, [Math]::Min(15, $seconds)))
}
Request 'Fuera de ventana' POST '/api/auth/login' 401 $null 'laboratorio-ventana' $wrong

$http = @($requests | Where-Object { $_.recibido -ne $_.esperado -or $_.solicitud -notmatch '^[a-f0-9]{32}$' })
$duplicates = @($requests.solicitud | Group-Object | Where-Object Count -gt 1)
Check 'Contratos HTTP y trazas' ($http.Count -eq 0 -and $duplicates.Count -eq 0) "$($requests.Count) solicitudes"

$file = & docker.exe @ComposeArgs exec -T backend cat /var/lib/sgra/siem/events.jsonl
if ($LASTEXITCODE -ne 0) { throw 'No se pudo leer la evidencia JSONL.' }
$ids = @($requests.solicitud)
$events = @($file | ForEach-Object { ConvertFrom-Json -InputObject $_ } | Where-Object { $_.request_id -in $ids })
$expectedEvents = @($requests | Where-Object { $_.caso -in @('Fallo aislado', 'Fuera de ventana', 'Secuencia', 'Ráfaga', 'Acceso denegado') })
$eventIds = @($events.request_id | Sort-Object)
$expectedIds = @($expectedEvents.solicitud | Sort-Object)
$secretPattern = 'laboratorio-(control|restringido|aislado|secuencia|rafaga|ventana)|(?:JSESSIONID|deliberadamente)'
Check 'Normalización y exclusión de secretos' (($eventIds -join ',') -eq ($expectedIds -join ',') `
    -and -not (($file -join "`n") -match $secretPattern) `
    -and @($events | Where-Object { $_.actor -notmatch '^[a-f0-9]{64}$' }).Count -eq 0) "$($events.Count) eventos"

$indexRequest = @"
user = "admin:$IndexPassword"
url = "https://wazuh.indexer:9200/wazuh-alerts-4.x-*/_search?size=100&sort=timestamp:desc&q=rule.id%3A%28110411%20OR%20110412%29"
"@
function Read-Alerts {
    $response = $indexRequest | & docker.exe @ComposeArgs exec -T wazuh.indexer curl --config - --globoff `
        --cacert /usr/share/wazuh-indexer/config/certs/root-ca.pem --silent --fail --max-time 6 2>$null
    if ($LASTEXITCODE -eq 0 -and $response) {
        $script:queryResponded = $true
        return ($response | ConvertFrom-Json).hits.hits._source | Where-Object { $_.data.request_id -in $ids }
    }
}

$script:queryResponded = $false
$pollDeadline = [DateTimeOffset]::UtcNow.AddSeconds(90)
do {
    $alerts = @(Read-Alerts)
    if ($alerts.Count -ge 3) { break }
    Start-Sleep -Seconds 5
} while ([DateTimeOffset]::UtcNow -lt $pollDeadline)

function Check-Alert($Case, $Rule, $Count) {
    $traceIds = @($requests | Where-Object caso -eq $Case | ForEach-Object solicitud)
    $matching = @($alerts | Where-Object { $_.data.request_id -in $traceIds -and [string]$_.rule.id -eq $Rule })
    $positiveControl = @($alerts | Where-Object { [string]$_.rule.id -eq $Rule }).Count -gt 0
    Check $Case ($matching.Count -eq $Count -and ($Count -gt 0 -or $positiveControl)) `
        "Regla $Rule; $($matching.Count) alertas indexadas; $Count esperadas"
}

Check 'Indexador disponible' $script:queryResponded "$($alerts.Count) alertas de esta corrida"
Check-Alert 'Acceso denegado' '110412' 1
Check-Alert 'Secuencia' '110411' 1
Check-Alert 'Ráfaga' '110411' 1
Check-Alert 'Fallo aislado' '110411' 0
Check-Alert 'Fuera de ventana' '110411' 0

$dashboard = & docker.exe @ComposeArgs exec -T wazuh.dashboard curl --silent --max-time 8 --output /dev/null `
    --write-out '%{http_code}' --cacert /usr/share/wazuh-dashboard/certs/root-ca.pem 'https://wazuh.dashboard:5601/api/status' 2>$null
Check 'Panel Wazuh disponible' ($dashboard -in @('200', '302', '401')) "HTTP $dashboard"

$notes = @(
    '# Corrida del SIEM de SGRA', '', "Inicio UTC $($start.ToString('o'))", '',
    'Se enviaron solicitudes HTTP reales a Nginx y al controlador y servicio de autenticación de SGRA. El laboratorio sustituyó los repositorios de PostgreSQL por cuentas ficticias. Wazuh, su indexador y el proxy se ejecutaron en contenedores separados.', '',
    '| Verificación | Resultado | Observación |', '| --- | --- | --- |'
)
$notes += $checks | ForEach-Object { "| $($_.caso) | $(if ($_.correcto) {'Correcto'} else {'No confirmado'}) | $($_.detalle) |" }
$notes += @('', '## Solicitudes HTTP', '', '| Hora UTC | Caso | Método y ruta | Estado | Identificador |', '| --- | --- | --- | --- | --- |')
$notes += $requests | ForEach-Object { "| $($_.hora) | $($_.caso) | $($_.metodo) $($_.ruta) | $($_.recibido) | $($_.solicitud) |" }
$notes += @('', '## Alertas indexadas', '', '| Hora | Regla | Nivel | Identificador |', '| --- | --- | --- | --- |')
$notes += $alerts | Sort-Object timestamp | ForEach-Object { "| $($_.timestamp) | $($_.rule.id) | $($_.rule.level) | $($_.data.request_id) |" }
Set-Content -LiteralPath $EvidencePath -Value $notes -Encoding utf8NoBOM
Write-Output "Evidencia: $EvidencePath"
if (@($checks | Where-Object { -not $_.correcto }).Count -gt 0) { exit 1 }
