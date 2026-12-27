# Only create local MT5 Tester configuration files. No terminal calls.
$ErrorActionPreference='Stop'
Push-Location "$PSScriptRoot/../.."
try {
    $dir=(Resolve-Path tests/RC14).Path
    $selection=Get-Content "$dir/Selection.json" -Raw -Encoding UTF8 | ConvertFrom-Json
    $cases=Import-Csv "$dir/Screen.csv"
    $dest=Join-Path $dir 'Forward'
    $null=New-Item $dest -ItemType Directory -Force
    $names=@('Trace','Control','Mix','Pair',$selection.name,$selection.highestNet.name) | Select-Object -Unique
    $plan=foreach($name in $names){
        $case=@($cases | Where-Object name -eq $name)
        if($case.Count -ne 1){throw "Missing profile $name"}
        $v=if($name -eq 'Trace'){'1.094'}else{'1.095'}
        $src=@(Get-ChildItem "build/RC14-*-2026.01.01-2026.12.18-$name.ini")
        if($src.Count -ne 1){throw "Missing reference INI for $name"}
        $raw=Get-Content $src[0].FullName -Encoding Unicode
        foreach($expected in 'Model=4','ExecutionMode=200','Symbol=US500m','Period=M1','Optimization=0','FromDate=2026.01.01','ToDate=2026.12.18',"Expert=SP500ema\SP500ema-$v.ex5"){
            if($expected -notin $raw){throw "Invalid $expected in $name"}
        }
        $raw=@($raw | ForEach-Object {
            if($_ -like 'FromDate=*'){'FromDate=2026.12.25'}
            elseif($_ -like 'ToDate=*'){'ToDate=2027.01.16'}
            else{$_}
        })
        $file=Join-Path $dest "$name.ini"
        $raw | Set-Content $file -Encoding Unicode
        $check=Get-Content $file -Encoding Unicode
        $diff=@(Compare-Object (Get-Content $src[0].FullName -Encoding Unicode) $check)
        if($diff.Count -ne 4 -or 'FromDate=2026.12.25' -notin $check -or 'ToDate=2027.01.16' -notin $check){throw 'Invalid forward dates'}
        $set="$dir/Tester/US500m-M1-$v-$name.set"
        $exe="$dir/Tester/SP500ema-$v.ex5"
        [pscustomobject]@{
            name=$name;version=$v;from='2026.12.25';toExclusive='2027.01.16';status='PLANNED'
            configSha256=(Get-FileHash $file).Hash;presetSha256=(Get-FileHash $set).Hash;expertSha256=(Get-FileHash $exe).Hash
        }
    }
    if($plan.Count -ne $names.Count){throw 'Missing control'}
    $plan | Export-Csv "$dest/Plan.csv" -Encoding ASCII -NoTypeInformation
    "Prepared $(@($plan).Count) frozen configurations for future testing"
}finally{Pop-Location}
