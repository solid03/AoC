[CmdletBinding()]
param (
    [System.IO.FileInfo] $Path = "$PSScriptRoot/input.txt"
)

$Track = [System.Collections.Generic.Dictionary[char, int]]::new()
$Track.Add('r', 0)
$Track.Add('o', 1)
$Track.Add('y', 2)
$Track.Add('g', 3)
$Track.Add('b', 4)
$Track.Add('v', 5)

$Position = 'r'
$TotalDistance = 0
$Instructions = [System.IO.StreamReader]::new($Path.FullName)

while (-not $Instructions.EndOfStream) {
    $Destination = [char] $Instructions.Read()

    if ([System.Text.Encoding]::UTF8.GetBytes($Destination) -lt 97) { Write-Warning -Message 'Blank instruction' ; continue }
    $Index = $Track[$Destination] - $Track[$Position]

    $Distance = if ($Destination -eq $Position) { 6 }
    else {
        if ($Index -lt 0) { $Index = $Track.Count + $Index }
        try {
            [System.Linq.Enumerable]::ElementAt($Track.Values, $Index)
        } catch {
            Write-Error -Message "Index '$Index' is out of range."
        }
    }
    $TotalDistance += $Distance

    "'$Position' -> '$Destination' = $Distance : TotalDistance = $TotalDistance" | Write-Verbose

    $Position = $Destination
}

$TotalDistance