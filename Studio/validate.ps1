param([switch]$Graphics)
$ErrorActionPreference='Stop'
$root=(Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$report=Join-Path $root 'Verifica'
$profilePath=Join-Path $root '.tools/v6profile'
New-Item -ItemType Directory -Force -Path $profilePath,$report | Out-Null
$previousAppData=$env:APPDATA
function Invoke-IronTest([string]$name,[string]$flags) {
    $log=Join-Path $report "$name.log"
    $arguments="--verbose --log-file `"$log`" $flags"
    $process=Start-Process -FilePath (Join-Path $root 'Build/IronRebellion.exe') -ArgumentList $arguments -WorkingDirectory (Join-Path $root 'Build') -WindowStyle Hidden -PassThru -Wait
    $problem=Select-String -LiteralPath $log -Pattern 'ERROR:|^FAIL |^WARNING:|^END |^FAILED=|^BENCHMARK|^REEL ' | Select-Object -First 5
    Write-Output "$name exit=$($process.ExitCode) $($problem.Line -join ' ')"
    if ($process.ExitCode -ne 0 -or ($problem.Line -match 'ERROR:|^FAIL |^WARNING:|^FAILED=[1-9]')) { throw "See $log" }
    if ($flags.Contains('--collaudo') -and !$flags.Contains('--realtime') -and !$flags.Contains('--gun') -and !($problem.Line -match '^END win')) {throw "No win in $name"}
}
try {
    $env:APPDATA=$profilePath
    $fast='--headless --fixed-fps 60 --quit-after 60000 -- --collaudo'
    $render='--disable-vsync --fixed-fps 60 --quit-after 60000'
    if ($Graphics) {
        Invoke-IronTest 'launch' '-- --foto'
        Invoke-IronTest 'gallery' "$render -- --gallery"
        Invoke-IronTest 'reel' "$render -- --reel"
        Invoke-IronTest 'normale' "$render -- --collaudo --foto --level1"
        Invoke-IronTest 'performance' '-- --collaudo --realtime --spire --arc'
    } else {
        Invoke-IronTest 'checks' '--headless --quit-after 500 -- --audit'
        foreach ($level in 0,1,2,3) {
            $name=@('facile','normale','difficile','incubo')[$level]
            if ($level -ne 1) {Invoke-IronTest $name "$fast --level$level"}
            Invoke-IronTest "revolver-$name" "$fast --arc --level$level"
            Invoke-IronTest "mission$level" "$fast --mission$level --level1 --arc"
        }
        Invoke-IronTest 'pad' "$fast --pad --level1"
        Invoke-IronTest 'solo' "$fast --blade --level1"
        Invoke-IronTest 'pompa' "$fast --gun --level1"
    }
} finally {
    $env:APPDATA=$previousAppData
}
