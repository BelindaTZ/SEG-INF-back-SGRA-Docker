#requires -Version 7.2
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string] $Frontend,
    [string] $Seed
)

$ErrorActionPreference = 'Stop'
if (-not $IsWindows) { throw 'Ejecuta este instalador desde PowerShell en Windows.' }
$root = (Resolve-Path "$PSScriptRoot/../..").Path
$frontCompose = (Resolve-Path (Join-Path $Frontend 'compose.yml')).Path
$seedPath = if ($Seed) { (Resolve-Path -LiteralPath $Seed).Path }
$migration = (Resolve-Path "$root/database/migrations/005_lectura_periodos_y_logo_sgra_app.sql").Path
$pg = 'sgra-postgres-local'
$db = 'SGRA-PRUEBA-03'
$psql = @('exec', '-i', $pg, 'psql', '-Xqw', '-U', 'postgres', '-h', '/var/run/postgresql', '-v', 'ON_ERROR_STOP=1')
$compose = @('compose', '-f', "$root/compose.yml")

function Invoke-Docker {
    param([string[]] $Arguments)
    & docker @Arguments
    if ($LASTEXITCODE -ne 0) { throw "Docker fallo en: $($Arguments[0]). Codigo: $LASTEXITCODE." }
}

# Do not send SQL dumps or NUL-delimited credentials through a PowerShell text pipeline.
function Invoke-DockerStream {
    param([string[]] $Arguments, [scriptblock] $WriteInput, [System.IO.Stream] $Output)
    $info = [System.Diagnostics.ProcessStartInfo]::new('docker')
    $info.UseShellExecute = $false
    $info.RedirectStandardInput = $null -ne $WriteInput
    $info.RedirectStandardOutput = $null -ne $Output
    foreach ($arg in $Arguments) { $info.ArgumentList.Add($arg) }
    $process = [System.Diagnostics.Process]::Start($info)
    try {
        if ($Output) { $copy = $process.StandardOutput.BaseStream.CopyToAsync($Output) }
        if ($WriteInput) {
            try { & $WriteInput $process.StandardInput.BaseStream }
            finally { $process.StandardInput.BaseStream.Close() }
        }
        if ($Output) { $copy.GetAwaiter().GetResult() }
        $process.WaitForExit()
        if ($process.ExitCode -ne 0) { throw "Docker fallo en: $($Arguments[0]). Codigo: $($process.ExitCode)." }
    } finally {
        if (-not $process.HasExited) { $process.Kill($true) }
        $process.Dispose()
    }
}

function Write-FileBytes($Path, $Stream) {
    $inputFile = [IO.File]::OpenRead($Path)
    try { $inputFile.CopyTo($Stream) }
    finally { $inputFile.Dispose() }
}

function Protect-Path($Path, [bool] $Directory) {
    $Path = (Resolve-Path -LiteralPath $Path).ProviderPath
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent().User
    $acl = if ($Directory) { [Security.AccessControl.DirectorySecurity]::new() }
           else { [Security.AccessControl.FileSecurity]::new() }
    $acl.SetAccessRuleProtection($true, $false)
    $inheritance = if ($Directory) { 'ContainerInherit, ObjectInherit' } else { 'None' }
    foreach ($sid in @($identity, [Security.Principal.SecurityIdentifier]::new('S-1-5-18'))) {
        $acl.AddAccessRule([Security.AccessControl.FileSystemAccessRule]::new(
            $sid, 'FullControl', $inheritance, 'None', 'Allow'))
    }
    if ($Directory) {
        [System.IO.FileSystemAclExtensions]::SetAccessControl(
            [System.IO.DirectoryInfo]::new($Path), $acl
        )
    } else {
        [System.IO.FileSystemAclExtensions]::SetAccessControl(
            [System.IO.FileInfo]::new($Path), $acl
        )
}
}

function Save-DockerOutput($Path, [string[]] $Arguments, [scriptblock] $WriteInput) {
    $file = [IO.File]::Create($Path)
    try { Invoke-DockerStream -Arguments $Arguments -WriteInput $WriteInput -Output $file }
    finally { $file.Dispose() }
}

$previousEnvFile = $env:SGRA_BACKEND_ENV
$previousProfiles = $env:SGRA_BACKEND_PROFILES
Push-Location $root
try {
    foreach ($envFile in @('database/.env.postgres', '.env.docker.local')) {
        if (-not (Test-Path -LiteralPath $envFile -PathType Leaf)) {
            throw "Falta $envFile. Crealo desde su plantilla y completa las credenciales locales."
        }
        Protect-Path $envFile $false
    }
    $env:SGRA_BACKEND_ENV = '.env.docker.local'
    $env:SGRA_BACKEND_PROFILES = 'docker-local,postgres-local'
    if ((Invoke-Docker @('info', '--format', '{{.OSType}}')) -ne 'linux') {
        throw 'Docker Desktop debe estar en modo de contenedores Linux.'
    }
    Invoke-Docker ($compose + @('config', '--quiet'))
    Invoke-Docker @('compose', '-f', $frontCompose, 'config', '--quiet')

    $scripts = (Resolve-Path 'database/scripts').Path
    $data = (Resolve-Path 'database/data').Path
    $tools = $PSScriptRoot
    $packageMounts = @('--mount', "type=bind,source=$scripts,target=/database/scripts,readonly",
        '--mount', "type=bind,source=$data,target=/database/data,readonly",
        '--mount', "type=bind,source=$tools,target=/database/tools,readonly")
    $python = 'python:3.13-slim'
    Invoke-Docker (@('run', '--rm', '--network', 'none', '-w', '/database/scripts') +
        $packageMounts + @($python, 'sha256sum', '--quiet', '-c', 'integridad.sha256'))

    if ('sgra-network' -notin (Invoke-Docker @('network', 'ls', '--format', '{{.Name}}'))) {
        Invoke-Docker @('network', 'create', 'sgra-network')
    }
    Invoke-Docker @('compose', '-f', 'database/compose.yml', 'up', '-d', '--wait', 'postgres')
    $identityFormat = '{{.Name}} {{.State.Health.Status}} {{.HostConfig.NetworkMode}} {{index .Config.Labels "com.docker.compose.project"}}/{{index .Config.Labels "com.docker.compose.service"}} {{range .Mounts}}{{.Name}} {{end}}'
    $identity = Invoke-Docker @('inspect', '-f', $identityFormat, $pg)
    if ($identity -notmatch '^/sgra-postgres-local healthy sgra-network sgra-database/postgres (?:.* )?sgra-postgres-data(?: |$)') {
        throw 'Destino rechazado: no coincide con el PostgreSQL local de SGRA.'
    }
    $empty = Invoke-Docker ($psql + @('-At', '-d', 'postgres', '-c', @'
SELECT current_user = 'postgres'
   AND current_setting('server_version_num')::int / 10000 = 17
   AND NOT EXISTS (SELECT FROM pg_database WHERE datname NOT IN ('postgres','template0','template1'))
   AND NOT EXISTS (SELECT FROM pg_roles WHERE rolname <> 'postgres' AND rolname !~ '^pg_');
'@))
    if ($empty -ne 't') { throw 'Instalacion inicial rechazada: PostgreSQL 17 debe tener solo las bases y roles iniciales.' }

    Invoke-DockerStream ($psql + @('--single-transaction', '-d', 'postgres', '-f', '-')) {
        param($stream) Write-FileBytes "$scripts/roles.sql" $stream
    }
    Invoke-DockerStream ($psql + @('-d', 'postgres', '-f', '-')) {
        param($stream) Write-FileBytes "$scripts/base-datos.sql" $stream
    }
    Invoke-DockerStream ($psql + @('--single-transaction', '-d', $db, '-f', '-')) {
        param($stream)
        foreach ($entry in Get-Content -LiteralPath "$scripts/orden.txt") {
            Write-FileBytes (Join-Path $scripts $entry) $stream
        }
    }

    $work = (New-Item -ItemType Directory -Path (Join-Path $env:LOCALAPPDATA "SGRA-$([guid]::NewGuid())")).FullName
    try {
        Protect-Path $work $true
        $dump = @('exec', $pg, 'pg_dump', '-w', '-h', '/var/run/postgresql', '-U', 'postgres', '--restrict-key=SGRAVerificacion')
        Save-DockerOutput "$work/esquema.sql" ($dump + @('--schema-only', '--create', $db))
        Save-DockerOutput "$work/datos.sql" ($dump + @('--data-only', $db))
        Save-DockerOutput "$work/roles-vivos.sql" @('exec', $pg, 'pg_dumpall', '-w', '-h', '/var/run/postgresql', '-U', 'postgres', '--roles-only', '--no-role-passwords', '--restrict-key=SGRAVerificacion')
        Save-DockerOutput "$work/metadatos.tsv" ($psql + @('-At', '-d', $db, '-f', '-')) {
            param($stream) Write-FileBytes "$tools/metadatos.sql" $stream
        }
        Invoke-Docker (@('run', '--rm', '--network', 'none', '-w', '/database',
            '--mount', "type=bind,source=$work,target=/verificacion,readonly") +
            $packageMounts + @($python, 'python', 'tools/catalogo.py', 'verificar', '/verificacion'))
    } finally {
        Remove-Item -LiteralPath $work -Recurse
    }

    Invoke-DockerStream ($psql + @('-d', $db, '-f', '-')) {
        param($stream) Write-FileBytes $migration $stream
    }
    if ($seedPath) {
        Invoke-DockerStream ($psql + @('-d', $db, '-f', '-')) {
            param($stream) Write-FileBytes $seedPath $stream
        }
    }
    foreach ($role in @('sgra_app', 'sgra_backup')) {
        Write-Host "Introduce la contrasena local de $role (la misma de .env.docker.local)."
        Invoke-Docker @('exec', '-it', $pg, 'psql', '-Xw', '-v', 'ON_ERROR_STOP=1',
            '-U', 'postgres', '-d', 'postgres', '-c', "\password $role")
    }

    Invoke-Docker ($compose + @('build', 'backend'))
    $bootstrap = Invoke-Docker ($compose + @('run', '-d', '--no-deps', '--entrypoint', 'sleep', 'backend', 'infinity')) | Select-Object -Last 1
    try {
        $backendProject = Invoke-Docker @('inspect', '-f', '{{index .Config.Labels "com.docker.compose.project"}}/{{index .Config.Labels "com.docker.compose.service"}}', $bootstrap)
        $address = Invoke-Docker @('inspect', '-f', '{{with index .NetworkSettings.Networks "sgra-network"}}{{.IPAddress}}{{end}}', $pg)
        $resolved = @(Invoke-Docker @('exec', $bootstrap, 'getent', 'ahostsv4', 'postgres') |
            ForEach-Object { ($_ -split '\s+')[0] } | Sort-Object -Unique)
        if ($backendProject -ne 'sgra-backend/backend' -or -not $address -or
            $resolved.Count -ne 1 -or $resolved[0] -ne $address -or
            (Invoke-Docker @('exec', $bootstrap, 'printenv', 'SGRA_DB_URL')) -cne "jdbc:postgresql://postgres:5432/$db" -or
            (Invoke-Docker @('exec', $bootstrap, 'printenv', 'SGRA_DB_SSL_MODE')) -cne 'disable') {
            throw 'Destino rechazado: el backend no coincide con el PostgreSQL local.'
        }
        foreach ($setting in @('SGRA_BACKUP_SCHEDULE_ENABLED', 'SGRA_REMINDER_ENABLED')) {
            if ((Invoke-Docker @('exec', $bootstrap, 'printenv', $setting)) -cne 'false') {
                throw "Configura $setting=false antes de iniciar el backend."
            }
        }
        $compileWork = (New-Item -ItemType Directory -Path (Join-Path $env:LOCALAPPDATA "SGRA-$([guid]::NewGuid())")).FullName
        try {
            Protect-Path $compileWork $true
            Invoke-Docker @('cp', "${bootstrap}:/app/sgra.jar", "$compileWork/sgra.jar")
            Invoke-Docker @('run', '--rm', '--network', 'none', '-w', '/work',
                '--mount', "type=bind,source=$compileWork,target=/work",
                '--mount', "type=bind,source=$tools,target=/tools,readonly",
                'eclipse-temurin:21-jdk', 'sh', '-ec',
                'jar xf sgra.jar BOOT-INF; mkdir classes; javac -cp "BOOT-INF/classes:BOOT-INF/lib/*" -d classes /tools/SincronizarRoles.java')
            $image = Invoke-Docker @('inspect', '-f', '{{.Image}}', $bootstrap)
            Invoke-DockerStream @('run', '--rm', '-i', '--network', "container:$pg",
                '--mount', "type=bind,source=$compileWork/classes,target=/tmp/sgra-sync,readonly",
                '--entrypoint', 'java', $image, '-Dloader.path=/tmp/sgra-sync',
                '-Dloader.main=SincronizarRoles', '-cp', '/app/sgra.jar',
                'org.springframework.boot.loader.launch.PropertiesLauncher', '--activas') {
                param($stream)
                Invoke-DockerStream @('exec', $pg, 'printenv', '-0', 'POSTGRES_PASSWORD') -Output $stream
                Invoke-DockerStream @('exec', $bootstrap, 'printenv', '-0', 'SGRA_DB_PASSWORD', 'SGRA_MASTER_KEY') -Output $stream
            }
        } finally {
            Remove-Item -LiteralPath $compileWork -Recurse
        }
    } finally {
        Invoke-Docker @('rm', '-f', $bootstrap)
    }
    Invoke-Docker ($compose + @('up', '-d', '--wait', 'backend'))
    Invoke-Docker @('compose', '-f', $frontCompose, 'up', '--build', '-d', '--wait', 'frontend')
    Write-Host 'SGRA disponible en http://localhost:4200'
} finally {
    $env:SGRA_BACKEND_ENV = $previousEnvFile
    $env:SGRA_BACKEND_PROFILES = $previousProfiles
    Pop-Location
}
