param([switch]$Graphics,[switch]$Campaigns,[switch]$Bench)
$ErrorActionPreference='Stop'
$root=(Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$report=Join-Path $root 'Verifica-Carnage'
$profilePath=Join-Path $root '.tools/cprofile'
New-Item -ItemType Directory -Force -Path $profilePath,$report | Out-Null
$previousAppData=$env:APPDATA
$folder=Join-Path $root 'Build'
$target=Join-Path $folder 'IronRebellion-Carnage.exe'
$logs=[System.Collections.Generic.List[object]]::new()
function Start-CarnageCase([string]$name,[string]$flags) {
    $log=Join-Path $report "$name.log"
    $arguments="--verbose --log-file `"$log`" $flags"
    $p=Start-Process -FilePath $target -ArgumentList $arguments -WorkingDirectory $folder -WindowStyle Hidden -PassThru
    [PSCustomObject]@{Process=$p;Name=$name;Log=$log;Flags=$flags}
}
function Wait-CarnageCase($test) {
    $test.Process.WaitForExit()
    $problem=Select-String -LiteralPath $test.Log -Pattern 'ERROR:|^FAIL |^WARNING:|^END |^FAILED=|^BENCHMARK|^REEL |^STRESS |^DEATH |^VERIFY |^CARNAGE ' | Select-Object -First 9
    Write-Output "$($test.Name) exit=$($test.Process.ExitCode) $($problem.Line -join ' ')"
    $ok=$test.Process.ExitCode -eq 0 -and !($problem.Line -match 'ERROR:|^FAIL |^WARNING:|^FAILED=[1-9]')
    if ($test.Flags.Contains('--collaudo') -and !$test.Flags.Contains('--realtime')) {
        $end = if ($test.Flags.Contains('--level4')) { '^END (win|over IMPOSSIBILE stage=\d+ lives=0 hp=0 )' } else { '^END win' }
        if (!($problem.Line -match $end)) { $ok=$false }
    }
    if ($test.Flags.Contains('--audit') -and !($problem.Line -match '^FAILED=0$')) { $ok=$false }
    if ($test.Flags.Contains('--death-bench') -and !($problem.Line -match '^DEATH .*failures=0$')) { $ok=$false }
    $logs.Add([PSCustomObject]@{Case=$test.Name;Exit=$test.Process.ExitCode;Passed=$ok})
}
$fast='--headless --fixed-fps 60 --quit-after 60000 -- --collaudo'
$render='--disable-vsync --fixed-fps 60 --quit-after 60000'
try {
    $env:APPDATA=$profilePath
    if ($Graphics) {
        $mode='visual'
        Wait-CarnageCase (Start-CarnageCase 'launch' '-- --foto')
        Wait-CarnageCase (Start-CarnageCase 'showcase' "$render -- --carnage-gallery")
        Wait-CarnageCase (Start-CarnageCase 'reel' "$render -- --reel")
        Wait-CarnageCase (Start-CarnageCase 'gameplay' "$render -- --collaudo --foto --level1 --pad")
    } elseif ($Bench) {
        $mode='bench'
        Wait-CarnageCase (Start-CarnageCase 'death' '--quit-after 2200 -- --carnage-gallery --death-bench --foto')
        foreach ($name in 'stress','performance') {
            $case=Start-CarnageCase $name $(if ($name -eq 'stress') {'--quit-after 3000 -- --stress'} else {'-- --collaudo --realtime --spire --arc'})
            $memory=@()
            $time=[Diagnostics.Stopwatch]::StartNew()
            while (!$case.Process.HasExited) {
                $case.Process.Refresh()
                $memory+=[PSCustomObject]@{ElapsedMs=$time.ElapsedMilliseconds;PrivateBytes=$case.Process.PrivateMemorySize64;WorkingSet=$case.Process.WorkingSet64;PeakWorkingSet=$case.Process.PeakWorkingSet64}
                Start-Sleep -Milliseconds 250
            }
            $memory | Export-Csv -LiteralPath (Join-Path $report "$name-memory.csv") -NoTypeInformation
            Wait-CarnageCase $case
        }
    } elseif ($Campaigns) {
        $mode='campaigns'
        $pending=[System.Collections.Generic.Queue[object]]::new()
        foreach ($extra in '','--nosaw') {
            foreach ($level in 0,1,2,3,4) {
                foreach ($gun in 'pump','arc') {
                    $name="$gun-$level" + $(if($extra){'-nosaw'}else{''})
                    $flags="$fast --level$level $extra" + $(if($gun -eq 'arc'){' --arc'}else{''})
                    $pending.Enqueue((Start-CarnageCase $name $flags))
                    if($pending.Count -ge 3) { Wait-CarnageCase $pending.Dequeue() }
                }
            }
        }
        while($pending.Count) { Wait-CarnageCase $pending.Dequeue() }
    } else {
        $mode='audit'
        Wait-CarnageCase (Start-CarnageCase 'checks' '--headless --quit-after 500 -- --audit')
    }
    $logs | Export-Csv -LiteralPath (Join-Path $report "$mode.csv") -NoTypeInformation
    if ($logs.Passed -contains $false) {throw "Controlla i log in $report"}
} finally {
    $env:APPDATA=$previousAppData
}
