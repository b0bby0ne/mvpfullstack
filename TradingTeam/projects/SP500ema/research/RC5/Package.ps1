$ErrorActionPreference='Stop'
Push-Location "$PSScriptRoot/../.."
try {
    $dir=(Resolve-Path tests/RC5).Path
    $out=Join-Path $dir 'Tester'
    $null=New-Item $out -ItemType Directory -Force
    $runs=Import-Csv "$dir/Runs.csv"
    $cases=Import-Csv "$dir/Screen.csv"
    if($cases.Count -ne 8 -or $runs.Count -ne $cases.Count*5){throw 'Incomplete runs'}
    $mid=@(Get-Content tests/RC4/Tester/US500m-M1-1.084-Mid.set | Where-Object {$_ -match '^Inp' -and $_ -notmatch '^Inp(EnableDemo|DemoLogin|PauseEntries|RC2Rules|TesterIndependentLogPaths)='})
    foreach($r in $cases){
        $name=$r.name
        $files=@(Get-ChildItem "build/RC5-*-*-$name.ini")
        if($files.Count -ne 5){throw "Expected 5 configurations for $name"}
        $preset=$null
        foreach($f in $files){
            $values=@(Get-Content -LiteralPath $f.FullName -Encoding Unicode | Where-Object {$_ -match '^Inp'} | ForEach-Object {($_ -split '\|\|')[0]})
            if($values.Count -ne 242 -or "InpRC2Rules=$($r.flags)" -notin $values -or 'InpTesterMaxPositions=10' -notin $values){throw "Invalid inputs for $name"}
            $fixed=@($values | Where-Object {$_ -notmatch '^Inp(RC2Rules|TesterIndependentLogPaths)='})
            if(Compare-Object $mid $fixed){throw "Unexpected deviation from Mid for $name"}
            if($null -ne $preset -and (Compare-Object $preset $values)){throw "Inputs vary by period for $name"}
            $preset=$values
        }
        $v=if($name -eq 'Trace'){'1.084'}else{'1.085'}
        @('InpEnableDemo=false','InpDemoLogin=0','InpPauseEntries=false')+$preset | Set-Content "$out/US500m-M1-$v-$name.set" -Encoding Unicode
    }
    Get-ChildItem build/RC5-*.csv | Copy-Item -Destination $dir
    (Get-Content research/RC5/README.md -Encoding UTF8 -Raw).Replace('../../tests/RC5/','./') | Set-Content "$dir/README.md" -Encoding UTF8
    $validation=@(Get-Content build/compile-1.085.log -Tail 1;Get-Content build/compile-tests-1.085.log -Tail 1)
    $unit=Get-ChildItem build/mt5/MQL5/logs/*.log | Sort-Object LastWriteTime | ForEach-Object {Get-Content $_.FullName -Tail 30} | Where-Object {$_ -match 'SP500ema TESTS passed=268 failed=0'} | Select-Object -Last 1
    if(!$unit){throw 'Unit evidence missing'}
    $validation+=$unit
    $validation+="Verified $($runs.Count) tester inputs against the Mid preset. Only rule flags and diagnostic logging vary."
    foreach($v in '1.084','1.085'){
        $file="SP500ema-$v.ex5"
        Copy-Item "build/$file" -Destination $out
        $validation+="SHA256 $file $((Get-FileHash "$out/$file").Hash)"
    }
    $validation | Set-Content "$dir/Validation.txt" -Encoding UTF8
    Get-ChildItem $dir -File -Recurse | Where-Object Name -ne 'SHA256SUMS.txt' | Sort-Object FullName | ForEach-Object {
        "$((Get-FileHash $_.FullName).Hash)  $($_.FullName.Substring($dir.Length+1).Replace('\','/'))"
    } | Set-Content "$dir/SHA256SUMS.txt" -Encoding ASCII
    $archive="releases/SP500ema-1.085-Tester-RC5.zip"
    Compress-Archive -LiteralPath $dir -DestinationPath $archive -Force
    $verify=Join-Path 'build' ('verify-RC5-'+[guid]::NewGuid().ToString('N'))
    Expand-Archive -LiteralPath $archive -DestinationPath $verify
    $manifest=Get-Content "$verify/RC5/SHA256SUMS.txt"
    foreach($line in $manifest){
        $expected,$relative=$line -split '  ',2
        if((Get-FileHash -LiteralPath "$verify/RC5/$relative").Hash -ne $expected){throw "Checksum mismatch $relative"}
    }
    "Verified $($manifest.Count) files from $archive"
} finally {Pop-Location}
