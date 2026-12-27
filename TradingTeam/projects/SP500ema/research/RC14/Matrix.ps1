param([string]$Matrix='RC14-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Lock=1;Shield=2;Late=8;Sweep=4;Pair=11;Mix=15;Mild=31;Tight=47
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC13-Rules.csv" | Where-Object Name -eq 'Blend'
    if($c.InpRC13Rules -ne 15 -or $c.InpRC12Rules -ne 15 -or $c.InpRC11Rules -ne 3 -or $c.InpRC2Rules -ne '89824259' -or $c.InpRC7Rules -ne '7' -or $c.InpRC8Rules -ne '3' -or $c.InpRC9Rules -ne '7' -or $c.InpRC10Rules -ne '33'){throw 'Expected RC13 Blend'}
    $c.Name=$name
    if($name -eq 'Trace'){$c.InpTesterIndependentLogPaths='true'}
    else{$c | Add-Member -NotePropertyName InpRC14Rules -NotePropertyValue ([int]$Rules[$name])}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
