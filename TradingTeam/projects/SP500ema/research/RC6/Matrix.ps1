param([string]$Matrix='RC6-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Chase=8388608;Stall=16777216;Lock=33554432;Guard=67108864;Slope=134217728
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC5-Mix.csv" | Where-Object Name -eq 'JointWide'
    if($c.InpRC2Rules -ne '5938179'){throw 'Expected RC5 JointWide'}
    $c.Name=$name
    $c.InpRC2Rules=5938179 -bor [int]$Rules[$name]
    $c.InpTesterIndependentLogPaths=if($name -eq 'Trace'){'true'}else{'false'}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
