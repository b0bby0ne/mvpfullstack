param([Parameter(Mandatory=$true)][ValidatePattern('^RC10-\w+$')][string]$Matrix,
      [ValidateSet('1.089','1.090','1.091')][string]$Version='1.090',
      [string[]]$Only,[string[]]$Dates)
$ErrorActionPreference='Stop'
Push-Location "$PSScriptRoot/../.."
try {
    . ./build/Inspect-Tester.ps1
    if ($uiRoot.Current.Name -notmatch 'Exness-MT5Trial7: Demo Account - Hedge') {throw 'Expected demo tester'}
    $v=$Version
    $names=@(Import-Csv "build/$Matrix.csv" | Where-Object {!$Only -or $_.Name -in $Only} | Select-Object -ExpandProperty Name)
    if(!$names.Count){throw 'No cases'}
    $rows=Import-Csv tests/RC10/Periods.csv | Where-Object {!$Dates -or $_.FromServerDate -in $Dates}
    foreach($r in ($rows | Sort-Object @{Expression={if($_.Label -eq 'Y26'){0}elseif($_.Label -eq 'Y25'){1}else{2}}},Label)){
        $log="build/$Matrix-$($r.FromServerDate)-$($r.ToServerDateExclusive).log"
        $cases=@($names | Where-Object {!(Test-Path $log) -or !(Select-String -LiteralPath $log -Pattern "^$_ .* SP500ema METRICS " -Quiet)})
        if(!$cases.Count){continue}
        & ./build/Run-Tester1033.ps1 -Version $v -Matrix "$Matrix.csv" -Only $cases -FromDate $r.FromServerDate -ToDate $r.ToServerDateExclusive
    }
} finally {Pop-Location}
