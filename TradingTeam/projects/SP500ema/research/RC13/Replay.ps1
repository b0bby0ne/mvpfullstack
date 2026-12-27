$ErrorActionPreference='Stop'
Push-Location "$PSScriptRoot/../.."
try {
    . ./build/Inspect-Tester.ps1
    $testerLogin=(Get-Content -LiteralPath ./build/tester-login.txt -Raw -ErrorAction Stop).Trim()
    if($testerLogin -notmatch '^[1-9][0-9]*$'){throw 'Invalid local tester login'}
    if($uiRoot.Current.Name -notmatch ("^"+$testerLogin+" - Exness-MT5Trial7: Demo Account - Hedge")){throw 'Expected demo tester'}
    Copy-Item build/RC13-Base.csv build/Replay13-Base.csv
    foreach($p in (Import-Csv tests/RC13/Periods.csv | Sort-Object FromServerDate -Descending)){
        $log="build/Replay13-Base-$($p.FromServerDate)-$($p.ToServerDateExclusive).log"
        if((Test-Path $log) -and (Select-String -LiteralPath $log -Pattern '^Trace .* SP500ema METRICS ' -Quiet)){continue}
        & ./build/Run-Tester1033.ps1 -Matrix Replay13-Base.csv -Version 1.093 -FromDate $p.FromServerDate -ToDate $p.ToServerDateExclusive
    }
} finally {Pop-Location}
