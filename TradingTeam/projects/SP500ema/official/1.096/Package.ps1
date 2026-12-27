$ErrorActionPreference='Stop'
Push-Location "$PSScriptRoot/../.."
try{
 $mt=Join-Path $env:APPDATA 'MetaQuotes/Terminal/4CF93EA8D9D62629F8449F3D53559542'
 $tag='SP500ema-1.096-Official-Demo'
 $dir=Join-Path $PWD "releases/$tag"
 $folder="$dir/MQL5/Experts/SP500ema"
 $null=New-Item -ItemType Directory -Force -Path $folder
 $file='SP500ema-1.096.ex5'
 $hash=(Get-FileHash "build/$file").Hash
 if($hash -ne (Get-FileHash "$mt/MQL5/Experts/SP500ema/$file").Hash){throw 'Installed EX5 differs'}
 Copy-Item "build/$file" $folder
 foreach($f in 'Start-Demo.ps1','Demo.set','Tester.set','Replay.txt','README-VI.md'){Copy-Item "$PSScriptRoot/$f" $dir}
 $summary=(Get-Content releases/SP500ema-1.081-Demo-RC1/Get-DemoForward.ps1 -Raw -Encoding UTF8).Replace('1081','1096').Replace('1\.081','1\.096')
 $summary|Set-Content "$dir/Get-DemoForward.ps1" -Encoding UTF8
 $log=Get-Content "$mt/MQL5/Logs/20261224.log" |Where-Object {$_ -match '20:48:01\.\d+\s+SP500ema-1\.096 \(US500m,M1\)'}
 if(!($log -match 'mode=DEMO') -or !($log -match 'Late verified rules=8 max=10') -or !($log -match 'protected=1 history=1 entries=1')){throw 'No demo confirmation'}
 $log|Set-Content "$dir/Startup.txt" -Encoding UTF8
 $unit=Get-Content build/mt5/MQL5/logs/20261224.log -Tail 30|Where-Object {$_ -match 'TESTS passed=536 failed=0'}|Select-Object -Last 1
 if(!$unit){throw 'Tests missing'}
 @("SHA256 $file $hash";$unit;Get-Content build/compile-1.096.log -Tail 1;Get-Content build/compile-tests-1.096.log -Tail 1)|Set-Content "$dir/Validation.txt" -Encoding UTF8
 $forward=& "$dir/Get-DemoForward.ps1"
 $forward|Where-Object Setup -eq 'ALL'|Format-Table
 $cfg=Get-Content "$mt/MQL5/Presets/SP500ema-1.096-Official-Demo.set" -Encoding Unicode
 $public=Get-Content "$dir/Demo.set" -Encoding Unicode
 if(Compare-Object $public ($cfg -replace '^InpDemoLogin=\d+$','InpDemoLogin=0' -replace '^InpEnableDemo=true$','InpEnableDemo=false')){throw 'Preset mismatch'}
 if('InpDemoLogin=0' -notin $public -or 'InpEnableDemo=false' -notin $public){throw 'Public preset unsafe'}
 Get-ChildItem $dir -File -Recurse |Where-Object Name -ne SHA256SUMS.txt|Sort-Object FullName|ForEach-Object {
 "$((Get-FileHash $_.FullName).Hash)  $($_.FullName.Substring($dir.Length+1).Replace('\','/'))"
 }|Set-Content "$dir/SHA256SUMS.txt" -Encoding ASCII
 Compress-Archive -LiteralPath $dir -DestinationPath "$dir.zip" -Force
 $dest=Join-Path $PWD ('build/verify-official-'+[guid]::NewGuid().ToString('N'))
 Expand-Archive "$dir.zip" $dest
 $manifest=Get-Content "$dest/$tag/SHA256SUMS.txt"
 foreach($row in $manifest){
    $expected,$path=$row -split '  ',2
    if((Get-FileHash -LiteralPath "$dest/$tag/$path").Hash -ne $expected){throw "Hash mismatch $path"}
 }
 "Verified $($manifest.Count) files. $dir.zip"
}finally{Pop-Location}
