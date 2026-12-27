param([string]$Matrix='RC4-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Lock=15363;LateLock=269315;Reject=23555;Fail=39939;Fade=72707;Shallow=138243
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC-Replay.csv"
    $c.Name=$name
    $c | Add-Member -NotePropertyName InpRC2Rules -NotePropertyValue ([int]$Rules[$name])
    $c.InpTesterIndependentLogPaths=if($name -eq 'Trace'){'true'}else{'false'}
    if($name -in 'Trail','PairTrail','Balance'){$c.InpTesterSweepSellTrailingDistanceATR='1.00'}
    if($name -eq 'Balance'){$c.InpTesterE01SellMinBreakATR='0.75'}
    if($name -in 'Cap','Mid'){
        $c.InpTesterE01SellStopATR='12'
        $c.InpTesterE01SellSizingStopATR='14'
        $c.InpTesterSweepSellTrailingDistanceATR=if($name -eq 'Mid'){'1.25'}else{'1.00'}
    }
    if($name -eq 'Wick'){$c.InpTesterSweepSellWickStopBufferATR='0.50'}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
