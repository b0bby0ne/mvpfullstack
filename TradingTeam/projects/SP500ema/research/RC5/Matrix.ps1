param([string]$Matrix='RC5-Rules',[System.Collections.IDictionary]$Rules=[ordered]@{
    Room=524288;Heat=1048576;Flex=2097152;Wide=4194304
})
$ErrorActionPreference='Stop'
$dir=Join-Path $PSScriptRoot '../../build'
$cases=foreach($name in $Rules.Keys){
    $c=Import-Csv "$dir/RC4-Cap.csv" | Where-Object Name -eq 'Mid'
    if($c.InpRC2Rules -ne '171011'){throw 'Expected RC4 Mid'}
    $c.Name=$name
    $c.InpRC2Rules=171011 -bor [int]$Rules[$name]
    $c.InpTesterIndependentLogPaths=if($name -eq 'Trace'){'true'}else{'false'}
    $c
}
$cases | Export-Csv "$dir/$Matrix.csv" -NoTypeInformation
