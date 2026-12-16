#requires -Version 7.2
[CmdletBinding()]
param([Parameter(Mandatory)][string]$EvidencePath)

$ErrorActionPreference = 'Stop'
$siemDir = Split-Path $PSScriptRoot
$private = Join-Path $siemDir '.wazuh'
$stack = Join-Path $private 'corrida'
$upstream = Join-Path $private 'wazuh-docker/single-node'
$env:SGRA_SIEM_DIR = $siemDir

function Docker {
    & docker.exe @args
    if ($LASTEXITCODE -ne 0) { throw "Docker terminó con código $LASTEXITCODE." }
}

function New-Key {
    [Convert]::ToHexString([Security.Cryptography.RandomNumberGenerator]::GetBytes(32)).ToLowerInvariant()
}

if (-not (Test-Path -LiteralPath $stack -PathType Container)) {
    Copy-Item -LiteralPath $upstream -Destination $stack -Recurse
}

$envFile = Join-Path $stack '.env.corrida'
$vendor = Join-Path $stack 'docker-compose.yml'
$compose = @('compose', '-p', 'sgra-siem-corrida', '--env-file', $envFile, '-f', $vendor,
    '-f', (Join-Path $siemDir 'wazuh.compose.yml'), '-f', (Join-Path $PSScriptRoot 'corrida.compose.yml'))

if (-not (Test-Path -LiteralPath $envFile)) {
    $internalUsers = Join-Path $stack 'config/wazuh_indexer/internal_users.yml'
    $originalUsers = Get-Content -LiteralPath $internalUsers -Raw
    $names = [regex]::Matches($originalUsers, '(?m)^(?!_)([a-zA-Z0-9_-]+):\s*\r?\n[ \t]+hash:') |
        ForEach-Object { $_.Groups[1].Value }
    if ('admin' -notin $names -or 'kibanaserver' -notin $names) { throw 'Usuarios del indexador no reconocidos.' }
    $passwords = @{}
    foreach ($name in $names) { $passwords[$name] = New-Key }
    $hashSource = Join-Path $PSScriptRoot 'HashPasswords.java'
    $hashes = $names | ForEach-Object { $passwords[$_] } | & docker.exe run --rm -i --network none `
        --mount "type=bind,source=$hashSource,target=/tmp/HashPasswords.java,readonly" `
        sgra-siem-backend-build:local bash -ec 'exec java -cp "$(find /root/.m2 -name "spring-security-crypto-*.jar" -print -quit)" /tmp/HashPasswords.java'
    if ($LASTEXITCODE -ne 0 -or @($hashes).Count -ne @($names).Count) { throw 'No se pudieron generar los hashes.' }
    $rewrittenUsers = [regex]::Replace($originalUsers, '(?m)^(?!_)([a-zA-Z0-9_-]+):(\s*\r?\n[ \t]+hash:)\s*[^\r\n]+', {
        param($match)
        $hash = $hashes[[array]::IndexOf([string[]]$names, $match.Groups[1].Value)]
        '{0}:{1} "{2}"' -f $match.Groups[1].Value, $match.Groups[2].Value, $hash
    })
    Set-Content -LiteralPath $internalUsers -Value $rewrittenUsers -Encoding utf8NoBOM

    $apiPassword = 'Sgra1!' + (New-Key).Substring(0, 24)
    $patched = (Get-Content -LiteralPath $vendor -Raw).Replace('INDEXER_PASSWORD=SecretPassword', 'INDEXER_PASSWORD=${LAB_INDEXER_PASSWORD:?}')
    $patched = $patched.Replace('DASHBOARD_PASSWORD=kibanaserver', 'DASHBOARD_PASSWORD=${LAB_DASHBOARD_PASSWORD:?}')
    $patched = $patched.Replace('API_PASSWORD=MyS3cr37P450r.*-', 'API_PASSWORD=${LAB_WAZUH_API_PASSWORD:?}')
    Set-Content -LiteralPath $vendor -Value $patched -Encoding utf8NoBOM
    $dashConfig = Join-Path $stack 'config/wazuh_dashboard/wazuh.yml'
    $dashText = (Get-Content -LiteralPath $dashConfig -Raw).Replace('MyS3cr37P450r.*-', $apiPassword)
    Set-Content -LiteralPath $dashConfig -Value $dashText -Encoding utf8NoBOM

    @("LAB_INDEXER_PASSWORD=$($passwords['admin'])", "LAB_DASHBOARD_PASSWORD=$($passwords['kibanaserver'])",
        "LAB_WAZUH_API_PASSWORD=$apiPassword", "LAB_HMAC_KEY=$(New-Key)", "LAB_PROXY_TOKEN=$(New-Key)",
        "LAB_PASSWORD=$(New-Key)") | Set-Content -LiteralPath $envFile -Encoding utf8NoBOM
}
$privateValues = Get-Content -LiteralPath $envFile -Raw | ConvertFrom-StringData

if (-not (Test-Path -LiteralPath (Join-Path $stack 'config/wazuh_indexer_ssl_certs/wazuh.dashboard.pem'))) {
    Docker compose -p sgra-siem-corrida -f (Join-Path $stack 'generate-indexer-certs.yml') run --rm generator
}
Docker @compose config --quiet
Docker @compose up -d backend frontend

$base = 'http://127.0.0.1:14200'
$deadline = [DateTimeOffset]::UtcNow.AddMinutes(5)
do {
    try {
        $probe = Invoke-WebRequest "$base/api/auth/me" -SkipHttpErrorCheck -TimeoutSec 4
        if ([int]$probe.StatusCode -eq 401) { break }
    } catch { Write-Verbose $_ }
    Start-Sleep -Seconds 3
} while ([DateTimeOffset]::UtcNow -lt $deadline)
if ([int]$probe.StatusCode -ne 401) {
    Docker @compose logs --no-color --tail 45 backend
    throw 'El backend de pruebas no inició.'
}

Docker @compose exec -T backend test -f /var/lib/sgra/siem/events.jsonl
Docker @compose up -d wazuh.indexer wazuh.manager wazuh.dashboard
$collectorDeadline = [DateTimeOffset]::UtcNow.AddMinutes(3)
do {
    & docker.exe @compose exec -T wazuh.manager grep -q 'Analyzing file:.*events.jsonl' /var/ossec/logs/ossec.log 2>$null
    if ($LASTEXITCODE -eq 0) { break }
    Start-Sleep -Seconds 3
} while ([DateTimeOffset]::UtcNow -lt $collectorDeadline)
if ($LASTEXITCODE -ne 0) { throw 'Wazuh no confirmó la lectura de events.jsonl.' }

& (Join-Path $PSScriptRoot 'ejecutar.ps1') -EvidencePath $EvidencePath -FixturePassword $privateValues.LAB_PASSWORD `
    -IndexPassword $privateValues.LAB_INDEXER_PASSWORD -ComposeArgs $compose
