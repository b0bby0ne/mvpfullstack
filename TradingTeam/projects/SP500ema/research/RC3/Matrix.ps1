param([string]$Matrix='RC3-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{Trace=0;Depth=128;Counter=256;Break=512;Cost=1024;Giveback=2048;Taper=4096})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC-Replay.csv"
    $c.Name=$name
    $c | Add-Member -NotePropertyName InpRC2Rules -NotePropertyValue ([int]$Rules[$name])
    $c.InpTesterIndependentLogPaths=if($name -eq 'Trace'){'true'}else{'false'}
    if($name -match 'StallPB'){$c.InpTesterIndependentExitHoursMask=0}
    if($name -match 'StallE01'){$c.InpTesterE01SellStallMinutes=2}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
