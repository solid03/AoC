param (
    [System.IO.FileInfo] $Path = "$PSScriptRoot\input.txt"
)

$IDCounts = [system.collections.generic.dictionary[int, int]]::new()

foreach ($ID in (Get-Content -Path $Path)) {
    $IDCounts[$ID]++
}

$Big3 = $IDCounts.GetEnumerator() |
    Sort-Object -Property 'Value' |
    Select-Object -Last 3 -ExpandProperty 'Key'

$Big3[0] * $Big3[1] * $Big3[2]
