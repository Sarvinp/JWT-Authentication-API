# test-existing.ps1 - Test with existing user
Write-Host "Testing with existing user..." -ForegroundColor Green

$username = "alice"
$password = "alice123"

Write-Host "Using: $username / $password" -ForegroundColor Cyan

try {
    # Login
    $loginBody = @{
        username = $username
        password = $password
    } | ConvertTo-Json

    $loginResponse = Invoke-RestMethod -Uri "http://localhost:3000/login" -Method Post -Body $loginBody -ContentType "application/json"
    Write-Host "SUCCESS: Login successful" -ForegroundColor Green

    $token = $loginResponse.accessToken

    # Test protected route
    $headers = @{ "Authorization" = "Bearer $token" }
    $profile = Invoke-RestMethod -Uri "http://localhost:3000/profile" -Method Get -Headers $headers
    Write-Host "SUCCESS: Profile accessed" -ForegroundColor Green
    Write-Host "User: $($profile.user.username)" -ForegroundColor Cyan
    Write-Host "Email: $($profile.user.email)" -ForegroundColor Cyan

} catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
}