<#
.SYNOPSIS
    Compila todos los ejemplos del curso con MSVC (requiere Visual Studio con C++).
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .github/scripts/build.ps1
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .github/scripts/build.ps1 -Filter "Puntero*"
#>
param(
    [string]$Filter = '*',
    [int]$Jobs = [Math]::Max(1, [Environment]::ProcessorCount - 1)
)

$ErrorActionPreference = 'Stop'
$env:VSCMD_SKIP_SENDTELEMETRY = '1'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$out = Join-Path $root 'build'

# Graphic usa C++/CLI con Windows Forms: se compila desde Visual Studio.
$excluded = @('Graphic')

# Carga el entorno de MSVC si cl.exe no esta disponible.
if (-not (Get-Command cl.exe -ErrorAction SilentlyContinue)) {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
    if (-not (Test-Path $vswhere)) { throw 'No se encontro Visual Studio.' }
    $vs = & $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
    if (-not $vs) { throw 'Visual Studio no tiene instaladas las herramientas de C++.' }
    $vcvars = Join-Path $vs 'VC\Auxiliary\Build\vcvars64.bat'
    cmd /c "`"$vcvars`" >nul && set" | ForEach-Object {
        if ($_ -match '^([^=]+)=(.*)$') { Set-Item -Path "env:$($Matches[1])" -Value $Matches[2] }
    }
}
$cl = (Get-Command cl.exe).Source

# Un programa por carpeta; si varios archivos tienen main(), uno por archivo.
$programs = @()
foreach ($dir in Get-ChildItem $root -Directory | Where-Object { $_.Name -like $Filter -and $excluded -notcontains $_.Name -and $_.FullName -ne $out }) {
    $sources = Get-ChildItem $dir.FullName -Recurse -File | Where-Object { $_.Extension -in '.c', '.cpp' }
    foreach ($group in $sources | Group-Object DirectoryName) {
        $withMain = @($group.Group | Where-Object { Select-String -LiteralPath $_.FullName -Pattern '^\s*(int|void)\s+main\s*\(' -Quiet })
        if ($withMain.Count -eq 0) {
            Write-Host "OMITIDO  $($dir.Name) (sin main)"
        } elseif ($withMain.Count -eq 1) {
            $programs += [pscustomobject]@{ Name = $dir.Name; Files = @($group.Group.FullName) }
        } else {
            foreach ($file in $withMain) {
                $programs += [pscustomobject]@{ Name = "$($dir.Name) - $($file.BaseName)"; Files = @($file.FullName) }
            }
        }
    }
}
if ($programs.Count -eq 0) { throw "Ningun ejemplo coincide con '$Filter'." }

$running = New-Object System.Collections.ArrayList
$failed = @()

function Complete-Program($item) {
    $log = $item.Stdout.Result + $item.Stderr.Result
    $item.Process.WaitForExit()
    if ($item.Process.ExitCode -eq 0) {
        Write-Host "OK       $($item.Name)"
        return
    }
    Write-Host "FALLO    $($item.Name)"
    Write-Host $log
    $item.Name
}

foreach ($program in $programs) {
    while ($running.Count -ge $Jobs) {
        $done = @($running | Where-Object { $_.Process.HasExited })
        if ($done.Count -eq 0) { Start-Sleep -Milliseconds 50; continue }
        foreach ($item in $done) { $failed += @(Complete-Program $item); $running.Remove($item) }
    }
    $target = Join-Path $out $program.Name
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    $info = New-Object System.Diagnostics.ProcessStartInfo $cl
    $info.Arguments = '/nologo /EHsc /W3 /std:c++14 /D_CRT_SECURE_NO_WARNINGS "/Fe:programa.exe" ' +
        (($program.Files | ForEach-Object { "`"$_`"" }) -join ' ')
    $info.WorkingDirectory = $target
    $info.UseShellExecute = $false
    $info.RedirectStandardOutput = $true
    $info.RedirectStandardError = $true
    $process = [System.Diagnostics.Process]::Start($info)
    [void]$running.Add([pscustomobject]@{
        Name = $program.Name; Process = $process
        Stdout = $process.StandardOutput.ReadToEndAsync(); Stderr = $process.StandardError.ReadToEndAsync()
    })
}
foreach ($item in $running) { $failed += @(Complete-Program $item) }

Write-Host ''
Write-Host "$($programs.Count - $failed.Count) de $($programs.Count) programas compilados en $out"
if ($failed.Count -gt 0) { exit 1 }
