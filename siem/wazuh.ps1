#requires -Version 7.2
[CmdletBinding()]
param([Parameter(Mandatory)][ValidateSet('Prepare', 'Up', 'Status', 'Stop', 'Test')][string]$Action)

$ErrorActionPreference = 'Stop'
$version = 'v4.14.11'
$privateDir = Join-Path $PSScriptRoot '.wazuh'
$checkout = Join-Path $privateDir 'wazuh-docker'
$singleNode = Join-Path $checkout 'single-node'
$vendorCompose = Join-Path $singleNode 'docker-compose.yml'
$managerPath = Join-Path $singleNode 'config/wazuh_cluster/wazuh_manager.conf'

function Invoke-Native {
    param([string]$Program, [string[]]$Arguments)
    & $Program @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Program terminó con código $LASTEXITCODE." }
}

if ($Action -eq 'Prepare') {
    New-Item -Path $privateDir -ItemType Directory -Force | Out-Null
    if (-not (Test-Path -LiteralPath (Join-Path $checkout '.git'))) {
        Invoke-Native git @('clone', '--depth', '1', '--branch', $version,
            'https://github.com/wazuh/wazuh-docker.git', $checkout)
    }
    $tag = Invoke-Native git @('-C', $checkout, 'describe', '--tags', '--exact-match', 'HEAD')
    if ($tag -ne $version) { throw "Se esperaba el checkout de Wazuh $version." }

    $vendorConfig = Get-Content -LiteralPath $managerPath -Raw
    $closingTag = '</ossec_config>'
    $closingIndex = $vendorConfig.IndexOf($closingTag, [StringComparison]::Ordinal)
    if ($closingIndex -lt 0) { throw 'No se encontró el cierre principal de ossec_config.' }
    [xml]$collector = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'collector.xml') -Raw
    $additions = ($collector.DocumentElement.ChildNodes | ForEach-Object OuterXml) -join "`n"
    $config = $vendorConfig.Insert($closingIndex, "$additions`n")
    Set-Content -LiteralPath (Join-Path $privateDir 'manager.conf') -Value $config -Encoding utf8NoBOM
    Write-Output 'Wazuh preparado. Genere los certificados y configure las credenciales según siem/README.md.'
    return
}

if (-not (Test-Path -LiteralPath (Join-Path $privateDir 'manager.conf'))) {
    throw 'Ejecute primero siem/wazuh.ps1 -Action Prepare.'
}

$env:SGRA_SIEM_DIR = $PSScriptRoot
$compose = @('compose', '-p', 'sgra-siem', '-f', $vendorCompose,
    '-f', (Join-Path $PSScriptRoot 'wazuh.compose.yml'))

switch ($Action) {
    'Up' {
        $settings = Get-Content -LiteralPath $vendorCompose -Raw
        if ($settings -match '(?m)\b(?:INDEXER_PASSWORD=SecretPassword|DASHBOARD_PASSWORD=kibanaserver|API_PASSWORD=MyS3cr37P450r\.\*-)') {
            throw 'Cambie las credenciales de ejemplo del indexador, el panel y la API antes de iniciar.'
        }
        $cert = Join-Path $singleNode 'config/wazuh_indexer_ssl_certs/wazuh.dashboard.pem'
        if (-not (Test-Path -LiteralPath $cert -PathType Leaf)) { throw 'Genere primero los certificados de Wazuh.' }
        Invoke-Native docker ($compose + @('config', '--quiet'))
        Invoke-Native docker ($compose + @('up', '-d'))
    }
    'Status' { Invoke-Native docker ($compose + @('ps')) }
    'Stop' { Invoke-Native docker ($compose + @('stop')) }
    'Test' {
        $cases = @(
            @{ Name = 'Denegación'; Events = @('deny'); Rules = @('110412') },
            @{ Name = 'Fallo aislado'; Events = @('a'); Rules = @('110410') },
            @{ Name = 'Cuenta distinta'; Events = @('a') * 4 + @('b'); Rules = @('110410') * 5 },
            @{ Name = 'Origen distinto'; Events = @('a') * 4 + @('c'); Rules = @('110410') * 5 },
            @{ Name = 'Cinco fallos correlacionados'; Events = @('a') * 5; Rules = @('110410') * 4 + @('110411') }
        )
        foreach ($case in $cases) {
            $lines = foreach ($event in $case.Events) {
                $actor = if ($event -eq 'b') { 'cuenta-ficticia-b' } else { 'cuenta-ficticia-a' }
                $origin = if ($event -eq 'c') { '192.0.2.2' } else { '192.0.2.1' }
                $type = if ($event -eq 'deny') { 'acceso_denegado' } else { 'autenticacion_fallida' }
                $outcome = if ($event -eq 'deny') { 'denegado' } else { 'fallido' }
                @{ service = 'sgra-backend'; event_type = $type; actor = $actor; origin = $origin; outcome = $outcome
                    event_time_utc = '2026-01-01T00:00:00Z'; action = 'acceder'; resource = 'api/ficticia'
                    request_id = [Guid]::NewGuid().ToString('N') } |
                    ConvertTo-Json -Compress
            }
            $output = $lines | & docker @compose exec -T wazuh.manager /var/ossec/bin/wazuh-logtest 2>&1
            if ($LASTEXITCODE -ne 0) { throw 'wazuh-logtest no terminó correctamente.' }
            $rules = [regex]::Matches(($output -join "`n"), "(?m)^\s*id: '(11041[012])'") |
                ForEach-Object { $_.Groups[1].Value }
            if (($rules -join ',') -ne ($case.Rules -join ',')) {
                throw "$($case.Name). Reglas observadas: $($rules -join ',')."
            }
            Write-Output "$($case.Name) — OK"
        }
    }
}
