param([string]$Matrix='RC10-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Gate=1;Buffer=2;Deep=4;Tight=8;Blend=3;Soft=17;Wide=5
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC9-Rules.csv" | Where-Object Name -eq 'Stack'
    if($c.InpRC2Rules -ne '89824259' -or $c.InpRC7Rules -ne '7' -or $c.InpRC8Rules -ne '3' -or $c.InpRC9Rules -ne '7'){throw 'Expected RC9 Stack'}
    $c.Name=$name
    if($name -eq 'Trace'){$c.InpTesterIndependentLogPaths='true'}
    else{$c | Add-Member -NotePropertyName InpRC10Rules -NotePropertyValue ([int]$Rules[$name])}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
