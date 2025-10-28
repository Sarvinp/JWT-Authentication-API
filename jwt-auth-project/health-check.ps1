# health-check.ps1 - Quick server health check
Write-Host "Server Health Check" -ForegroundColor Green

$endpoints = @(
    "/",
    "/db/info",
    "/db/users",
    "/db/stats"
)

foreach ($endpoint in $endpoints) {
    $url = "http://localhost:3000$endpoint"
    try {
        $response = Invoke-WebRequest -Uri $url -Method Get
        Write-Host "✅ $endpoint - $($response.StatusCode)" -ForegroundColor Green
    } catch {
        Write-Host "❌ $endpoint - ERROR" -ForegroundColor Red
    }
}