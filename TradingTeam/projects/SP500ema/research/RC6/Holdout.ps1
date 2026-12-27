$ErrorActionPreference='Stop'
Push-Location "$PSScriptRoot/../.."
try {
    $choice=Get-Content tests/RC6/Selection.json -Raw | ConvertFrom-Json
    $leader=Import-Csv tests/RC6/Screen.csv | Where-Object name -eq $choice.name
    if($leader.flags -ne $choice.flags){throw 'Selection does not match the matrix'}
    $control=Import-Csv build/RC5-Mix.csv | Where-Object Name -eq 'JointWide'
    $profile=Get-ChildItem build/RC6-*.csv | ForEach-Object {Import-Csv $_.FullName} | Where-Object Name -eq $choice.name
    if(@($profile).Count -ne 1 -or $profile.InpRC2Rules -ne $choice.flags){throw 'Invalid candidate'}
    if($control.InpRC2Rules -ne '5938179'){throw 'Invalid control'}
    @($control,$profile) | Export-Csv build/Hold6-Check.csv -NoTypeInformation
    . ./build/Inspect-Tester.ps1
    $testerLogin=(Get-Content -LiteralPath ./build/tester-login.txt -Raw -ErrorAction Stop).Trim()
    if($testerLogin -notmatch '^[1-9][0-9]*$'){throw 'Invalid local tester login'}
    if($uiRoot.Current.Name -notmatch ("^"+$testerLogin+" - Exness-MT5Trial7: Demo Account - Hedge")){throw 'Expected demo tester'}
    $file='build/Hold6-Check-2026.12.16-2026.12.18.log'
    foreach($row in @($control,$profile)){
        $name=$row.Name
        if((Test-Path $file) -and (Select-String -LiteralPath $file -Pattern "^$name .* SP500ema METRICS " -Quiet)){continue}
        $v=if($name -eq 'JointWide'){'1.085'}else{'1.086'}
        & ./build/Run-Tester1033.ps1 -Matrix Hold6-Check.csv -Version $v -Only $name -FromDate 2026.12.16 -ToDate 2026.12.18
    }
} finally {Pop-Location}
