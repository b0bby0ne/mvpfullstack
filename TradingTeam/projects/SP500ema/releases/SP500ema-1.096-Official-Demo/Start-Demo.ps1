param([Parameter(Mandatory=$true)][long]$DemoLogin)
$ErrorActionPreference='Stop'
$mt=Join-Path $env:APPDATA 'MetaQuotes/Terminal/4CF93EA8D9D62629F8449F3D53559542'
$exe='D:\Demo SMMA\terminal64.exe'
if((Get-Content "$mt/origin.txt" -Raw).Trim() -ne 'D:\Demo SMMA'){throw 'Terminal origin mismatch'}
if(Get-Process terminal64 -ErrorAction SilentlyContinue|Where-Object Path -eq $exe){throw 'Demo terminal already open. Do not start a second EA.'}
$cfg=Get-Content "$mt/config/common.ini"
if($DemoLogin -le 0 -or "Login=$DemoLogin" -notin $cfg -or 'Server=Exness-MT5Trial7' -notin $cfg){throw 'Demo login/server mismatch'}
$expert="$mt/MQL5/Experts/SP500ema/SP500ema-1.096.ex5"
if((Get-FileHash $expert).Hash -ne 'F92CE75B88B32FD358988423B917214BB38A2978997A7412DD064DEAE5009C63'){throw 'Wrong EX5'}
if((Get-FileHash "$PSScriptRoot/Demo.set").Hash -ne 'CB22A027A897FC8394A6428A92A3727BA253AADD369826F35E97AF9F4335F387'){throw 'Wrong preset'}
$profile='SP500ema-Official-1.096'
$charts="$mt/MQL5/Profiles/Charts/$profile"
if(!(Test-Path $charts)){$null=New-Item -Path $charts -ItemType Directory}
foreach($chart in Get-ChildItem -LiteralPath $charts -Filter '*.chr'){
    $text=Get-Content -LiteralPath $chart.FullName -Raw -Encoding Unicode
    if($text -match '<expert>|<script>' -or $text -notmatch '(?m)^symbol=US500m\r?$'){throw 'Unexpected active chart in dedicated profile'}
}
$set='SP500ema-1.096-Official-Demo.set'
$preset="$mt/MQL5/Presets/$set"
$lines=(Get-Content "$PSScriptRoot/Demo.set" -Encoding Unicode) -replace '^InpDemoLogin=0$',"InpDemoLogin=$DemoLogin" -replace '^InpEnableDemo=false$','InpEnableDemo=true'
foreach($v in 'InpTradeInTester=false','InpSymbol=US500m','InpDemoServer=Exness-MT5Trial7','InpEnableDemo=true',"InpDemoLogin=$DemoLogin",'InpRC14Rules=8','InpTesterMaxPositions=10','InpPauseEntries=false'){if($v -notin $lines){throw "Invalid demo setting $v"}}
if(Test-Path $preset){
 if(Compare-Object (Get-Content $preset -Encoding Unicode) $lines){throw 'Existing preset differs'}
}else{$lines|Set-Content $preset -Encoding Unicode}
$ini=Join-Path $mt 'config/SP500ema-1.096-Official-Demo.ini'
$content=@('[Common]',"Login=$DemoLogin",'Server=Exness-MT5Trial7','[Charts]',"ProfileLast=$profile",'[Experts]','Enabled=1','AllowDllImport=0','AllowLiveTrading=1','[StartUp]','Expert=SP500ema\SP500ema-1.096.ex5',"ExpertParameters=$set",'Symbol=US500m','Period=M1')
if(Test-Path $ini){
 if(Compare-Object (Get-Content $ini -Encoding Unicode) $content){throw 'Existing startup file differs'}
}else{$content|Set-Content $ini -Encoding Unicode}
$app=Start-Process -FilePath $exe -WorkingDirectory 'D:\Demo SMMA' -ArgumentList "/profile:$profile",('/config:"'+$ini+'"') -WindowStyle Hidden -PassThru
$app.Id
$app.StartTime
