# test-complete.ps1 - Complete API Test with Fresh Database
Write-Host "Complete API Test" -ForegroundColor Green
Write-Host "=================" -ForegroundColor Green

# Wait a moment for server to fully start
Write-Host "Waiting for server to be ready..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

# Test 1: Basic connection
Write-Host "1. Testing server connection..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000" -Method Get
    Write-Host "SUCCESS: $($response.message)" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Server not responding" -ForegroundColor Red
    exit
}

# Test 2: Check initial database state
Write-Host "2. Checking database state..." -ForegroundColor Yellow
try {
    $dbInfo = Invoke-RestMethod -Uri "http://localhost:3000/db/info" -Method Get
    Write-Host "Database users: $($dbInfo.database.userCount)" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Database info failed" -ForegroundColor Red
}

# Test 3: Register first user
Write-Host "3. Registering first user..." -ForegroundColor Yellow
$user1 = @{
    username = "firstuser"
    password = "firstpass123"
    email = "first@example.com"
} | ConvertTo-Json

try {
    $reg1 = Invoke-RestMethod -Uri "http://localhost:3000/register" -Method Post -Body $user1 -ContentType "application/json"
    Write-Host "SUCCESS: Registered $($reg1.user.username)" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Registration failed - $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Check server terminal for detailed error" -ForegroundColor Yellow
    exit
}

# Test 4: Login
Write-Host "4. Logging in..." -ForegroundColor Yellow
$loginBody = @{
    username = "firstuser"
    password = "firstpass123"
} | ConvertTo-Json

try {
    $login = Invoke-RestMethod -Uri "http://localhost:3000/login" -Method Post -Body $loginBody -ContentType "application/json"
    Write-Host "SUCCESS: Login successful" -ForegroundColor Green
    $token = $login.accessToken
    Write-Host "Token received: $($token.Length) characters" -ForegroundColor Cyan
} catch {
    Write-Host "ERROR: Login failed - $($_.Exception.Message)" -ForegroundColor Red
    exit
}

# Test 5: Protected routes
Write-Host "5. Testing protected routes..." -ForegroundColor Yellow
$headers = @{ "Authorization" = "Bearer $token" }

try {
    $profile = Invoke-RestMethod -Uri "http://localhost:3000/profile" -Method Get -Headers $headers
    Write-Host "SUCCESS: Profile accessed" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Profile access failed" -ForegroundColor Red
}

try {
    $dashboard = Invoke-RestMethod -Uri "http://localhost:3000/dashboard" -Method Get -Headers $headers
    Write-Host "SUCCESS: Dashboard accessed" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Dashboard access failed" -ForegroundColor Red
}

# Test 6: Final database check
Write-Host "6. Final database check..." -ForegroundColor Yellow
try {
    $finalInfo = Invoke-RestMethod -Uri "http://localhost:3000/db/info" -Method Get
    Write-Host "Final user count: $($finalInfo.database.userCount)" -ForegroundColor Cyan

    $users = Invoke-RestMethod -Uri "http://localhost:3000/db/users" -Method Get
    Write-Host "Users in database:" -ForegroundColor Cyan
    foreach ($user in $users.users) {
        Write-Host "  - $($user.username) ($($user.email))" -ForegroundColor White
    }
} catch {
    Write-Host "ERROR: Final check failed" -ForegroundColor Red
}

Write-Host "`nTest completed!" -ForegroundColor Green