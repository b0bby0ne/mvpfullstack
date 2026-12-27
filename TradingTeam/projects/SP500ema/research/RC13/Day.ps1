$ErrorActionPreference='Stop'
Push-Location "$PSScriptRoot/../.."
try {
    . ./build/Inspect-Tester.ps1
    $testerLogin=(Get-Content -LiteralPath ./build/tester-login.txt -Raw -ErrorAction Stop).Trim()
    if($testerLogin -notmatch '^[1-9][0-9]*$'){throw 'Invalid local tester login'}
    if($uiRoot.Current.Name -notmatch ("^"+$testerLogin+" - Exness-MT5Trial7: Demo Account - Hedge")){ throw 'Unexpected terminal' }
    $dir="tests/RC13/Day"
    $null=New-Item $dir -ItemType Directory -Force
    $lock="$dir/Locked.json"
    if(!(Test-Path $lock)){Copy-Item tests/RC13/Selection.json $lock}
    if((Get-FileHash $lock).Hash -ne (Get-FileHash tests/RC13/Selection.json).Hash){throw 'Selection changed'}
    $selection=Get-Content $lock -Raw | ConvertFrom-Json
    if($selection.observedThrough -ne '2026-12-17' -or $selection.version -ne '1.094'){throw 'Unexpected cut-off or version'}
    foreach($group in 'Base','Rules'){
        $name=if($group -eq 'Base'){'Trace'}else{$selection.name}
        $v=if($group -eq 'Base'){'1.093'}else{'1.094'}
        $log="build/Day13-$group-2026.12.18-2026.12.19.log"
        if((Test-Path $log) -and (Select-String -LiteralPath $log -Pattern "^$name .* SP500ema METRICS " -Quiet)){continue}
        Copy-Item "build/RC13-$group.csv" "build/Day13-$group.csv"
        & ./build/Run-Tester1033.ps1 -Matrix "Day13-$group.csv" -Version $v -FromDate '2026.12.18' -ToDate '2026.12.19' -Only @($name)
    }
}finally{Pop-Location}
