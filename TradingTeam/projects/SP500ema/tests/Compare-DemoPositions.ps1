param([Parameter(Mandatory=$true)][string]$Journal)
$ErrorActionPreference='Stop'
$last=Get-Item -LiteralPath $Journal
$fs=[IO.File]::Open($last.FullName,[IO.FileMode]::Open,[IO.FileAccess]::Read,[IO.FileShare]::ReadWrite); $st=[IO.StreamReader]::new($fs,[Text.Encoding]::Unicode); 
$frames=@{}
$key=$null
try {
    while(!$st.EndOfStream){
        $line=$st.ReadLine()
        if($line -match 'testing of .*SP500ema-(1\.08[01])\.ex5 from ([\d.]+) 00:00 to ([\d.]+) 00:00 started with inputs'){
            $key=$Matches[1]+'_'+$Matches[2]+'_'+$Matches[3]
            $frames[$key]=[Collections.Generic.List[string]]::new()
        }elseif($key -and $line -match 'SP500ema ((?:INDEPENDENT |POSITION |PRIMARY_POSITION |INDEPENDENT_EXIT |PF_COST |METRICS ).+)$'){
            $frames[$key].Add($Matches[1])
            if($Matches[1].StartsWith('METRICS ')){$key=$null}
        }
    }
}finally{$st.Dispose()}
$rows=Import-Csv "$PSScriptRoot/Demo_RC1_Replay.csv"
$result=foreach($row in $rows){
    $period=$row.FromServerDate+'_'+$row.ToServerDateExclusive
    $base=$frames['1.080_'+$period]
    $rc=$frames['1.081_'+$period]
    if(!$base -or !$rc -or $base.Count -ne $rc.Count){throw "Incomplete evidence $period"}
    for($i=0;$i -lt $base.Count;++$i){if($base[$i] -cne $rc[$i]){throw "Mismatch $period row $i"}}
    $positions=@($rc | Where-Object {$_ -like 'POSITION *'}).Count
    if($positions -ne [int]$row.Closed){throw "Count mismatch $period"}
    $summary=$rc | Where-Object {$_ -like 'INDEPENDENT *'}
    if($summary -notmatch 'peak=(\d+) mixed=\w+ trail_updates=(\d+)'){throw "Trail evidence missing $period"}
    [pscustomobject]@{Period=$period;MatchedPositions=$positions;MatchedJournalRows=$rc.Count;PeakPositions=$Matches[1];TrailUpdates=$Matches[2]}
}
$result | Export-Csv "$PSScriptRoot/Demo_RC1_Positions.csv" -NoTypeInformation
$result
