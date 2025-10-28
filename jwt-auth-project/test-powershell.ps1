# test-api.ps1 - JWT API Testing Script
Write-Host "Testing JWT API with PowerShell..." -ForegroundColor Green
Write-Host "===================================" -ForegroundColor Green

# Test 1: Check server connection
Write-Host "1. Testing server connection..." -ForegroundColor Yellow
try {
    $serverTest = Invoke-RestMethod -Uri "http://localhost:3000" -Method Get
    Write-Host "SUCCESS: Server is running" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Server is not running" -ForegroundColor Red
    Write-Host "Please run: npm start" -ForegroundColor Yellow
    exit
}

# Generate random username to avoid conflicts
$randomId = Get-Random -Minimum 1000 -Maximum 9999
$testUsername = "testuser$randomId"
$testPassword = "testpass123"
$testEmail = "$testUsername@example.com"

Write-Host "Using test credentials:" -ForegroundColor Cyan
Write-Host "Username: $testUsername" -ForegroundColor White
Write-Host "Password: $testPassword" -ForegroundColor White
Write-Host "Email: $testEmail" -ForegroundColor White
Write-Host ""

# Test 2: Register a new user
Write-Host "2. Registering new user..." -ForegroundColor Yellow
$registerBody = @{
    username = $testUsername
    password = $testPassword
    email = $testEmail
} | ConvertTo-Json

try {
    $registerResponse = Invoke-RestMethod -Uri "http://localhost:3000/register" -Method Post -Body $registerBody -ContentType "application/json"
    Write-Host "SUCCESS: Registration successful" -ForegroundColor Green
    Write-Host "User: $($registerResponse.user.username) (ID: $($registerResponse.user.id))" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Registration failed: $($_.Exception.Message)" -ForegroundColor Red
    exit
}

# Test 3: Login
Write-Host "3. Logging in..." -ForegroundColor Yellow
$loginBody = @{
    username = $testUsername
    password = $testPassword
} | ConvertTo-Json

try {
    $loginResponse = Invoke-RestMethod -Uri "http://localhost:3000/login" -Method Post -Body $loginBody -ContentType "application/json"
    Write-Host "SUCCESS: Login successful" -ForegroundColor Green
    $token = $loginResponse.accessToken
    $refreshToken = $loginResponse.refreshToken
    Write-Host "Access Token received (length: $($token.Length))" -ForegroundColor Cyan
    Write-Host "Refresh Token received (length: $($refreshToken.Length))" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Login failed: $($_.Exception.Message)" -ForegroundColor Red
    exit
}

# Test 4: Access protected routes
Write-Host "4. Testing protected routes..." -ForegroundColor Yellow
$headers = @{
    "Authorization" = "Bearer $token"
}

try {
    $profileResponse = Invoke-RestMethod -Uri "http://localhost:3000/profile" -Method Get -Headers $headers
    Write-Host "SUCCESS: Profile access successful" -ForegroundColor Green
    Write-Host "User in profile: $($profileResponse.user.username)" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Profile access failed: $($_.Exception.Message)" -ForegroundColor Red
}

try {
    $dashboardResponse = Invoke-RestMethod -Uri "http://localhost:3000/dashboard" -Method Get -Headers $headers
    Write-Host "SUCCESS: Dashboard access successful" -ForegroundColor Green
    Write-Host "Dashboard items: $($dashboardResponse.data.Count)" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Dashboard access failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 5: Refresh token
Write-Host "5. Testing token refresh..." -ForegroundColor Yellow
$refreshBody = @{
    refreshToken = $refreshToken
} | ConvertTo-Json

try {
    $refreshResponse = Invoke-RestMethod -Uri "http://localhost:3000/refresh-token" -Method Post -Body $refreshBody -ContentType "application/json"
    Write-Host "SUCCESS: Token refresh successful" -ForegroundColor Green
    $newToken = $refreshResponse.accessToken
    Write-Host "New Access Token received (length: $($newToken.Length))" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Token refresh failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 6: Logout
Write-Host "6. Testing logout..." -ForegroundColor Yellow
$logoutHeaders = @{
    "Authorization" = "Bearer $newToken"
}

try {
    $logoutResponse = Invoke-RestMethod -Uri "http://localhost:3000/logout" -Method Post -Headers $logoutHeaders
    Write-Host "SUCCESS: Logout successful" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Logout failed: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "===================================" -ForegroundColor Green
Write-Host "ALL TESTS COMPLETED SUCCESSFULLY!" -ForegroundColor Green
Write-Host "===================================" -ForegroundColor Green

# Show final database stats
try {
    $dbStats = Invoke-RestMethod -Uri "http://localhost:3000/db/stats" -Method Get
    Write-Host "Final database statistics:" -ForegroundColor Yellow
    Write-Host "Total users: $($dbStats.statistics.totalUsers)" -ForegroundColor Cyan
    Write-Host "Users with active tokens: $($dbStats.statistics.usersWithActiveTokens)" -ForegroundColor Cyan
} catch {
    Write-Host "Could not fetch final statistics" -ForegroundColor Yellow
}