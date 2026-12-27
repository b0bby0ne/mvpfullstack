param([Parameter(Mandatory=$true)][ValidatePattern('^1\.\d{3}$')][string]$Version,[int]$Cases,[string]$ExpertSource,[string]$ExecutionSource)
$ErrorActionPreference='Stop'
$project='D:/Agent/TradingTeam/projects/SP500ema'; $stage=Join-Path $project 'build/mt5'
$expert=Join-Path $stage 'MQL5/Experts/SP500ema'; $scripts=Join-Path $stage 'MQL5/Scripts/SP500ema'
$test=Join-Path $scripts 'tests/SP500emaSignalTests.mq5'
if(!$ExpertSource){$ExpertSource=(Join-Path $project 'src/SP500ema.mq5')}
if((Get-Content -LiteralPath $ExpertSource -TotalCount 2)[1] -ne ('#property version "{0}"' -f $Version)){throw 'Unexpected source version'}
Get-ChildItem -LiteralPath (Join-Path $project 'src') -File | Copy-Item -Destination $expert
Copy-Item -LiteralPath $ExpertSource -Destination (Join-Path $expert 'SP500ema.mq5')
if($ExecutionSource){Copy-Item -LiteralPath $ExecutionSource -Destination (Join-Path $expert 'SP500emaExecution.mqh')}
Get-ChildItem -LiteralPath (Join-Path $project 'src') -Filter '*.mqh' | Copy-Item -Destination (Join-Path $scripts 'src')
Copy-Item "$PSScriptRoot/SP500emaDemo.mqh" "$expert/SP500emaDemo.mqh"
Copy-Item "$PSScriptRoot/SP500emaDemo.mqh" "$scripts/src/SP500emaDemo.mqh"
Copy-Item "$PSScriptRoot/SP500emaSignalTests.mq5" $test
$targets=@(@{File=(Join-Path $expert 'SP500ema.mq5');Log=(Join-Path $project "build/compile-$Version.log")},@{File=$test;Log=(Join-Path $project "build/compile-tests-$Version.log")})
foreach($target in $targets){ $source=$target.File;$log=$target.Log;$proc=Start-Process -FilePath (Join-Path $stage 'MetaEditor64.exe') -WorkingDirectory $stage -ArgumentList @('/portable',"/compile:$source","/log:$log") -WindowStyle Hidden -PassThru;if(-not $proc.WaitForExit(15000)){throw 'Compile timeout'};$result=Get-Content -LiteralPath $log -Tail 1;if($result -notmatch '0 errors, 0 warnings'){Get-Content -LiteralPath $log -TotalCount 45;throw $result};"$(Split-Path $source -Leaf) $result" }
$built=Join-Path $project "build/SP500ema-$Version.ex5"
Copy-Item -LiteralPath (Join-Path $expert 'SP500ema.ex5') -Destination $built
Get-FileHash -LiteralPath $built | Select-Object -ExpandProperty Hash
$experiment=Join-Path $stage 'run-signal-tests.ini';$proc=Start-Process -FilePath (Join-Path $stage 'terminal64.exe') -WorkingDirectory $stage -ArgumentList @('/portable',"/config:$experiment") -WindowStyle Hidden -PassThru
if(-not $proc.WaitForExit(30000)){throw 'Test timeout'}
$logs=Join-Path $stage 'MQL5/logs';$result=Get-ChildItem -LiteralPath $logs -Filter '*.log' | Sort-Object LastWriteTime | ForEach-Object {Get-Content -LiteralPath $_.FullName -Tail 20 | Where-Object {$_ -match 'SP500ema TESTS|FAIL'}} | Select-Object -Last 3
if($result[-1] -notmatch "passed=$Cases failed=0"){throw "Test evidence invalid: $result"};$result[-1]
