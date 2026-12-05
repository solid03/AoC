param (
    [System.IO.FileInfo] $Path = "$PSScriptRoot\input.txt"
)

$IDCounts = [system.collections.generic.dictionary[int, int]]::new()

foreach ($ID in (Get-Content -Path $Path)) {
    $IDCounts[$ID]++
}

$Smol3 = $IDCounts.GetEnumerator() |
    Sort-Object -Property 'Value' |
    Select-Object -first 3 -ExpandProperty 'Key'

$Smol3[0] * $Smol3[1] * $Smol3[2]
