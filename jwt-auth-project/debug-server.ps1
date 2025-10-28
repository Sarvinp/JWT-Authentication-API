# debug-server.ps1 - Check server status and test basic functionality
Write-Host "Server Debug Information" -ForegroundColor Green
Write-Host "========================" -ForegroundColor Green

# Test 1: Basic server connection
Write-Host "1. Testing basic server connection..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3000" -Method Get
    Write-Host "SUCCESS: Server responded with status $($response.StatusCode)" -ForegroundColor Green
    Write-Host "Response: $($response.Content)" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Could not connect to server" -ForegroundColor Red
    Write-Host "Make sure you're running: npm start" -ForegroundColor Yellow
    exit
}

# Test 2: Check database info
Write-Host "`n2. Testing database endpoints..." -ForegroundColor Yellow
try {
    $dbInfo = Invoke-RestMethod -Uri "http://localhost:3000/db/info" -Method Get
    Write-Host "SUCCESS: Database info endpoint working" -ForegroundColor Green
    Write-Host "Total users: $($dbInfo.database.userCount)" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Database info failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 3: Simple registration test with minimal data
Write-Host "`n3. Testing registration with minimal data..." -ForegroundColor Yellow
$simpleBody = '{"username":"debuguser","password":"debug123","email":"debug@test.com"}'
try {
    $regResponse = Invoke-WebRequest -Uri "http://localhost:3000/register" -Method Post -Body $simpleBody -ContentType "application/json"
    Write-Host "SUCCESS: Registration worked" -ForegroundColor Green
    Write-Host "Status: $($regResponse.StatusCode)" -ForegroundColor Cyan
    Write-Host "Response: $($regResponse.Content)" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Registration failed" -ForegroundColor Red
    Write-Host "Status Code: $($_.Exception.Response.StatusCode.value__)" -ForegroundColor Red
    Write-Host "Message: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`nDebug completed" -ForegroundColor Green