param([string]$Matrix='RC11-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Late=1;Heat=2;Cap=4;Entry=3;Joint=7;Soft=15;Wide=23
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC10-Extra.csv" | Where-Object Name -eq 'Pause'
    if($c.InpRC2Rules -ne '89824259' -or $c.InpRC7Rules -ne '7' -or $c.InpRC8Rules -ne '3' -or $c.InpRC9Rules -ne '7' -or $c.InpRC10Rules -ne '33'){throw 'Expected RC10 Pause'}
    $c.Name=$name
    if($name -eq 'Trace'){$c.InpTesterIndependentLogPaths='true'}
    else{$c | Add-Member -NotePropertyName InpRC11Rules -NotePropertyValue ([int]$Rules[$name])}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
