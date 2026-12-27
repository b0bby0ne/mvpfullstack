param([string]$Matrix='RC8-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Trend=1;Near=2;Guard=4;Duo=3;Shield=7;Soft=11;Broad=19
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC7-Mix.csv" | Where-Object Name -eq 'Trio'
    if($c.InpRC2Rules -ne '89824259' -or $c.InpRC7Rules -ne '7'){throw 'Expected RC7 Trio'}
    $c.Name=$name
    if($name -eq 'Trace'){$c.InpTesterIndependentLogPaths='true'}
    else{$c | Add-Member -NotePropertyName InpRC8Rules -NotePropertyValue ([int]$Rules[$name])}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
