$ErrorActionPreference='Stop'
$root=Split-Path -Parent $PSScriptRoot
$rows=@(Import-Csv "$root/tests/PF_All_Net_Runs.csv" | Where-Object Profile -eq 'FinalE02Buy11Sell4')
if($rows.Count -ne 5){throw 'Expected five reference intervals'}
$result=foreach($row in $rows){
    $name="$root/build/RC-Replay-$($row.FromServerDate)-$($row.ToServerDateExclusive)"
    $data=@(Get-Content "$name.log" | Where-Object {$_ -match 'METRICS symbol=US500m'})
    if($data.Count -lt 2 -or ($data[0] -split 'METRICS ')[1] -ne ($data[-1] -split 'METRICS ')[1]){throw "Replay difference $name"}
    $map=@{}
    foreach($entry in ($data[-1] -split 'METRICS ')[1].Split(' ')){
        $k,$v=$entry.Split('='); $map[$k]=$v
    }
    if($map.closed -ne $row.Closed -or $map.profit_factor -ne $row.ProfitFactor -or
       $map.net_profit -ne $row.NetProfitUSD -or $map.equity_dd_pct -ne $row.EquityDrawdownPct -or
       $map.win_rate_pct -ne $row.WinRatePct){throw "Reference mismatch $name"}
    $ini=Get-Content "$name-FinalE02Buy11Sell4.ini"
    $params=@($ini | Where-Object {$_ -match '^Inp'} | ForEach-Object {($_ -split '\|\|',2)[0]})
    if(Compare-Object (Get-Content "$root/tests/SP500ema-PF-All-Net.set") $params -CaseSensitive){throw 'Preset mismatch'}
    if('ExecutionMode=200' -notin $ini -or 'Model=4' -notin $ini -or 'Expert=SP500ema\SP500ema-1.081.ex5' -notin $ini){throw 'Config mismatch'}
    $row | Select-Object FromServerDate,ToServerDateExclusive,Closed,WinRatePct,ProfitFactor,NetProfitUSD,EquityDrawdownPct,DelayMs,@{n='Match1080';e={$true}}
}
$result | Export-Csv "$root/tests/Demo_RC1_Replay.csv" -NoTypeInformation
$result | Format-Table -AutoSize
