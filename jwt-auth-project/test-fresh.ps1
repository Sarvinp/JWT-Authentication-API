# test-fresh.ps1 - Test with fresh database
Write-Host "FRESH DATABASE TEST" -ForegroundColor Green
Write-Host "===================" -ForegroundColor Green

# Wait for server
Write-Host "Waiting for server..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# Test 1: Check empty database
Write-Host "1. Checking database state..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000" -Method Get
    Write-Host "SUCCESS: $($response.message)" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Server not ready" -ForegroundColor Red
    exit
}

# Test 2: Register user
Write-Host "2. Registering user..." -ForegroundColor Yellow
$userData = @{
    username = "testuser"
    password = "testpass123"
    email = "test@example.com"
} | ConvertTo-Json

try {
    $reg = Invoke-RestMethod -Uri "http://localhost:3000/register" -Method Post -Body $userData -ContentType "application/json"
    Write-Host "SUCCESS: Registered $($reg.user.username)" -ForegroundColor Green
    Write-Host "User ID: $($reg.user.id)" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Registration failed" -ForegroundColor Red
    Write-Host "Details: $($_.Exception.Message)" -ForegroundColor Red
    exit
}

# Test 3: Login
Write-Host "3. Logging in..." -ForegroundColor Yellow
$loginData = @{
    username = "testuser"
    password = "testpass123"
} | ConvertTo-Json

try {
    $login = Invoke-RestMethod -Uri "http://localhost:3000/login" -Method Post -Body $loginData -ContentType "application/json"
    Write-Host "SUCCESS: Login successful" -ForegroundColor Green
    Write-Host "Token received: $($login.token.Length) chars" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Login failed" -ForegroundColor Red
    exit
}

Write-Host "`n🎉 ALL TESTS PASSED! Fresh database is working!" -ForegroundColor Green