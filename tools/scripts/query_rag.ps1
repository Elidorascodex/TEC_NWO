param(
    [Parameter(Mandatory=$true)][string]$Query,
    [int]$TopK = 5,
    [string]$BaseUrl = "http://127.0.0.1:8765"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$body = @{ query = $Query; top_k = $TopK } | ConvertTo-Json -Depth 4
Write-Host "POST $BaseUrl/search" -ForegroundColor Cyan
$resp = Invoke-RestMethod -Method Post -Uri "$BaseUrl/search" -Body $body -ContentType 'application/json'

if ($resp) {
    if ($resp.results) {
        $resp.results | ForEach-Object -Begin { $i = 1 } -Process {
            Write-Host ("[{0}] {1} (score: {2})" -f $i, $_.text.Substring(0, [Math]::Min($_.text.Length, 160)).Replace("`n"," "), $_.score) -ForegroundColor Green
            $i++
        }
    } else {
        $resp | ConvertTo-Json -Depth 6
    }
}
