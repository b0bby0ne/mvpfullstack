param([string]$Matrix='RC13-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Snap=1;Band=2;Pull=8;Sweep=4;Core=11;Blend=15;Ease=31;Firm=47
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC12-Rules.csv" | Where-Object Name -eq 'Soft'
    if($c.InpRC12Rules -ne 15 -or $c.InpRC11Rules -ne 3 -or $c.InpRC2Rules -ne '89824259' -or $c.InpRC7Rules -ne '7' -or $c.InpRC8Rules -ne '3' -or $c.InpRC9Rules -ne '7' -or $c.InpRC10Rules -ne '33'){throw 'Expected RC12 Soft'}
    $c.Name=$name
    if($name -eq 'Trace'){$c.InpTesterIndependentLogPaths='true'}
    else{$c | Add-Member -NotePropertyName InpRC13Rules -NotePropertyValue ([int]$Rules[$name])}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
