# view-database.ps1 - Database Viewer
Write-Host "Database Viewer" -ForegroundColor Green
Write-Host "================" -ForegroundColor Green

if (Test-Path "database.sqlite") {
    $fileSize = (Get-Item "database.sqlite").Length
    Write-Host "Database file found: $([math]::Round($fileSize/1KB, 2)) KB" -ForegroundColor Green
} else {
    Write-Host "Database file not found" -ForegroundColor Red
    Write-Host "Run npm start first" -ForegroundColor Yellow
    exit
}

try {
    Write-Host "Fetching users from API..." -ForegroundColor Yellow
    $users = Invoke-RestMethod -Uri "http://localhost:3000/db/users" -Method Get

    Write-Host "Total users: $($users.count)" -ForegroundColor Cyan
    Write-Host ""

    foreach ($user in $users.users) {
        Write-Host "ID: $($user.id)" -ForegroundColor White
        Write-Host "Username: $($user.username)" -ForegroundColor White
        Write-Host "Email: $($user.email)" -ForegroundColor White
        Write-Host "Created: $($user.createdAt)" -ForegroundColor Gray
        Write-Host "---"
    }
} catch {
    Write-Host "ERROR: Could not fetch data" -ForegroundColor Red
    Write-Host "Make sure server is running: npm start" -ForegroundColor Yellow
}