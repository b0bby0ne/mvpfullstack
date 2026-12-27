param([string]$Ledger="$env:APPDATA\MetaQuotes\Terminal\4CF93EA8D9D62629F8449F3D53559542\MQL5\Files\SP500ema-1096-deals.csv")
$ErrorActionPreference='Stop'
$deals=@(Import-Csv -LiteralPath $Ledger)
if(@($deals | Group-Object deal | Where-Object Count -gt 1).Count){throw 'Duplicate deal id in ledger'}
$closed=@(foreach($group in ($deals | Group-Object position)){
    $entries=@($group.Group | Where-Object entry -eq '0')
    if(!$entries.Count -or $entries[0].comment -notmatch '^SP500ema 1\.096 .*?p (\d+)$'){throw "Unrecognized opening fill for $($group.Name)"}
    $mask=[int]$Matches[1]
    [decimal]$balance=0
    [decimal]$net=0
    foreach($fill in $group.Group){
        if($fill.entry -eq '0'){$balance+=[decimal]$fill.volume}
        elseif($fill.entry -in '1','3'){$balance-=[decimal]$fill.volume}
        else{throw "Unexpected operation on $($group.Name)"}
        foreach($key in 'profit','commission','swap','fee'){$net+=[decimal]$fill.$key}
    }
    if($balance -lt 0){throw "Missing entry for $($group.Name)"}
    if($balance -eq 0){[pscustomobject]@{Mask=$mask;Net=$net;Day=$group.Group[-1].server_time.Split(' ')[0]}}
})
$names='ALL','PB23','PB200','E01','E02','E03','E04','E05','E06','E07','SWEEP'
for($i=0;$i -lt $names.Count;++$i){
    $rows=@($closed | Where-Object {$i -eq 0 -or ($_.Mask -band (1 -shl ($i-1)))})
    [decimal]$gain=0
    [decimal]$loss=0
    $wins=0
    foreach($row in $rows){
        if($row.Net -gt 0){$gain+=$row.Net; ++$wins}else{$loss-=$row.Net}
    }
    [pscustomobject]@{
        Setup=$names[$i]; Closed=$rows.Count; DaysWithCloses=@($rows | Group-Object Day).Count
        NetUSD=$gain-$loss; PF=if($loss -gt 0){[Math]::Round(($gain/$loss),4)}else{$null}
        WinRatePct=if($rows.Count){[Math]::Round(100.0*$wins/$rows.Count,2)}else{$null}
    }
}

