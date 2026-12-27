param([string]$Matrix='RC9-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Drift=1;Room=2;Stretch=4;Pair=3;Stack=7;Soft=11;Wide=19
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC8-Rules.csv" | Where-Object Name -eq 'Duo'
    if($c.InpRC2Rules -ne '89824259' -or $c.InpRC7Rules -ne '7' -or $c.InpRC8Rules -ne '3'){throw 'Expected RC8 Duo'}
    $c.Name=$name
    if($name -eq 'Trace'){$c.InpTesterIndependentLogPaths='true'}
    else{$c | Add-Member -NotePropertyName InpRC9Rules -NotePropertyValue ([int]$Rules[$name])}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
