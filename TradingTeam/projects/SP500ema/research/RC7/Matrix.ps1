param([string]$Matrix='RC7-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Cost=1;Depth=2;Range=4;Lock=8
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC6-Mix.csv" | Where-Object Name -eq 'StallGuard'
    if($c.InpRC2Rules -ne '89824259'){throw 'Expected RC6 StallGuard'}
    $c.Name=$name
    if($name -eq 'Trace'){$c.InpTesterIndependentLogPaths='true'}
    else{$c | Add-Member -NotePropertyName InpRC7Rules -NotePropertyValue ([int]$Rules[$name])}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
