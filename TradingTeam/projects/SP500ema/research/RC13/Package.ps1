$ErrorActionPreference='Stop'
Push-Location "$PSScriptRoot/../.."
try {
    $dir=(Resolve-Path tests/RC13).Path
    $out=Join-Path $dir 'Tester'
    $null=New-Item $out -ItemType Directory -Force
    $runs=Import-Csv "$dir/Runs.csv"
    $cases=Import-Csv "$dir/Screen.csv"
    if($cases.Count -ne 9 -or $runs.Count -ne $cases.Count*6){throw 'Incomplete runs'}
    $mid=@(Get-Content tests/RC12/Tester/US500m-M1-1.093-Soft.set | Where-Object {$_ -match '^Inp' -and $_ -notmatch '^Inp(EnableDemo|DemoLogin|PauseEntries|RC13Rules|TesterIndependentLogPaths)='})
    foreach($r in $cases){
        $name=$r.name
        $files=@(Get-ChildItem "build/RC13-*-*-$name.ini")
        if($files.Count -ne 6){throw "Expected 6 configurations for $name"}
        $preset=$null
        foreach($f in $files){
            $values=@(Get-Content -LiteralPath $f.FullName -Encoding Unicode | Where-Object {$_ -match '^Inp'} | ForEach-Object {($_ -split '\|\|')[0]})
            if(($values.Count -ne (248+[int]($name -ne "Trace"))) -or "InpRC12Rules=15" -notin $values -or "InpRC2Rules=89824259" -notin $values -or ($name -ne "Trace" -and "InpRC13Rules=$($r.flags)" -notin $values) -or 'InpTesterMaxPositions=10' -notin $values){throw "Invalid inputs for $name"}
            $fixed=@($values | Where-Object {$_ -notmatch '^Inp(RC13Rules|TesterIndependentLogPaths)='})
            if(Compare-Object $mid $fixed){throw "Unexpected deviation from Soft for $name"}
            if($null -ne $preset -and (Compare-Object $preset $values)){throw "Inputs vary by period for $name"}
            $preset=$values
        }
        $v=if($name -eq 'Trace'){'1.093'}else{'1.094'}
        @('InpEnableDemo=false','InpDemoLogin=0','InpPauseEntries=false')+$preset | Set-Content "$out/US500m-M1-$v-$name.set" -Encoding Unicode
    }
    Get-ChildItem build/RC13-*.csv | Copy-Item -Destination $dir
    (Get-Content research/RC13/README.md -Encoding UTF8 -Raw).Replace('../../tests/RC13/','./') | Set-Content "$dir/README.md" -Encoding UTF8
    $validation=@()
    foreach($version in '1.094'){
        $passed=508
        $unit=Get-ChildItem build/mt5/MQL5/logs/*.log | Sort-Object LastWriteTime | ForEach-Object {Get-Content $_.FullName -Tail 150} | Where-Object {$_ -match "SP500ema TESTS passed=$passed failed=0"} | Select-Object -Last 1
        if(!$unit){throw "Unit evidence missing for $version"}
        $validation+=@($version;Get-Content "build/compile-$version.log" -Tail 1;Get-Content "build/compile-tests-$version.log" -Tail 1;$unit)
    }
    $checked=node research/RC13/check.mjs
    if($LASTEXITCODE -ne 0){throw 'Report or ledger mismatch'}
    $validation+=$checked
    $validation+="Verified $($runs.Count) tester inputs against the Soft preset. Only rule flags and diagnostic logging vary."
    $day=node research/RC13/review.mjs
    if($LASTEXITCODE -ne 0){throw 'Day or replay mismatch'}
    $validation+=$day
    foreach($v in '1.093','1.094'){
        $file="SP500ema-$v.ex5"
        Copy-Item "build/$file" -Destination $out
        $validation+="SHA256 $file $((Get-FileHash "$out/$file").Hash)"
    }
    $validation | Set-Content "$dir/Validation.txt" -Encoding UTF8
    & ./research/RC13/PrepareForward.ps1
    foreach($file in (Get-ChildItem -Path $dir -Recurse -Filter '*.md')){
        foreach($m in [regex]::Matches((Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8),'\]\(([^)]+)\)')){
            if(!(Test-Path -LiteralPath (Join-Path $file.DirectoryName $m.Groups[1].Value))){throw "Broken reference $($m.Groups[1].Value)"}
        }
    }
    foreach($file in 'Results.md','Report.html'){
        if(Select-String -LiteralPath "$dir/$file" -Pattern '\b(undefined|NaN|Infinity)\b' -Quiet){throw "Invalid value in $file"}
    }
    Get-ChildItem $dir -File -Recurse | Where-Object Name -ne 'SHA256SUMS.txt' | Sort-Object FullName | ForEach-Object {
        "$((Get-FileHash $_.FullName).Hash)  $($_.FullName.Substring($dir.Length+1).Replace('\','/'))"
    } | Set-Content "$dir/SHA256SUMS.txt" -Encoding ASCII
    $archive="releases/SP500ema-1.094-Tester-RC13.zip"
    Compress-Archive -LiteralPath $dir -DestinationPath $archive -Force
    $verify=Join-Path 'build' ('verify-RC13-'+[guid]::NewGuid().ToString('N'))
    Expand-Archive -LiteralPath $archive -DestinationPath $verify
    $manifest=Get-Content "$verify/RC13/SHA256SUMS.txt"
    foreach($line in $manifest){
        $expected,$relative=$line -split '  ',2
        if((Get-FileHash -LiteralPath "$verify/RC13/$relative").Hash -ne $expected){throw "Checksum mismatch $relative"}
    }
    "Verified $($manifest.Count) files from $archive"
} finally {Pop-Location}
