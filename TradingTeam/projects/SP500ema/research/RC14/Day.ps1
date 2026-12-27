$ErrorActionPreference='Stop'
Push-Location "$PSScriptRoot/../.."
try {
    . ./build/Inspect-Tester.ps1
    $testerLogin=(Get-Content -LiteralPath ./build/tester-login.txt -Raw -ErrorAction Stop).Trim()
    if($testerLogin -notmatch '^[1-9][0-9]*$'){throw 'Invalid local tester login'}
    if($uiRoot.Current.Name -notmatch ("^"+$testerLogin+" - Exness-MT5Trial7: Demo Account - Hedge")){ throw 'Unexpected terminal' }
    $dir="tests/RC14/Day"
    $null=New-Item $dir -ItemType Directory -Force
    $lock="$dir/Locked.json"
    if(!(Test-Path $lock)){Copy-Item tests/RC14/Selection.json $lock}
    if((Get-FileHash $lock).Hash -ne (Get-FileHash tests/RC14/Selection.json).Hash){throw 'Selection changed'}
    $selection=Get-Content $lock -Raw | ConvertFrom-Json
    if($selection.observedThrough -ne '2026-12-17' -or $selection.version -ne '1.095'){throw 'Unexpected cut-off or version'}
    foreach($from in '2026.12.18','2026.12.19'){
      $to=if($from -eq '2026.12.18'){'2026.12.19'}else{'2026.12.24'}
    foreach($group in 'Base','Rules'){
        $name=if($group -eq 'Base'){'Trace'}else{$selection.name}
        $v=if($group -eq 'Base'){'1.094'}else{'1.095'}
        $log="build/Day14-$group-$from-$to.log"
        if((Test-Path $log) -and (Select-String -LiteralPath $log -Pattern "^$name .* SP500ema METRICS " -Quiet)){continue}
        Copy-Item "build/RC14-$group.csv" "build/Day14-$group.csv"
        & ./build/Run-Tester1033.ps1 -Matrix "Day14-$group.csv" -Version $v -FromDate $from -ToDate $to -Only @($name)
    }
    }
}finally{Pop-Location}
