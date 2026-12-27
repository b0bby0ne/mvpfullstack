param([string]$Matrix='RC12-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Brake=1;Sell=2;Cost=4;Filter=6;Full=7;Soft=15;Wide=23
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC11-Rules.csv" | Where-Object Name -eq 'Entry'
    if($c.InpRC11Rules -ne 3 -or $c.InpRC2Rules -ne '89824259' -or $c.InpRC7Rules -ne '7' -or $c.InpRC8Rules -ne '3' -or $c.InpRC9Rules -ne '7' -or $c.InpRC10Rules -ne '33'){throw 'Expected RC11 Entry'}
    $c.Name=$name
    if($name -eq 'Trace'){$c.InpTesterIndependentLogPaths='true'}
    else{$c | Add-Member -NotePropertyName InpRC12Rules -NotePropertyValue ([int]$Rules[$name])}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
