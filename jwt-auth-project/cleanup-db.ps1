# cleanup-db.ps1 - Cleanup test users
Write-Host "Database Cleanup" -ForegroundColor Green
Write-Host "================" -ForegroundColor Green

try {
    # Get all users
    $users = Invoke-RestMethod -Uri "http://localhost:3000/db/users" -Method Get

    $testUsers = $users.users | Where-Object { $_.username -like "testuser*" -or $_.username -like "psuser" }

    if ($testUsers.Count -eq 0) {
        Write-Host "No test users found to clean up" -ForegroundColor Yellow
        exit
    }

    Write-Host "Found $($testUsers.Count) test users to remove:" -ForegroundColor Yellow

    foreach ($user in $testUsers) {
        Write-Host "Removing: $($user.username) (ID: $($user.id))" -ForegroundColor White
        try {
            Invoke-RestMethod -Uri "http://localhost:3000/db/users/$($user.id)" -Method Delete
            Write-Host "  SUCCESS: Removed" -ForegroundColor Green
        } catch {
            Write-Host "  ERROR: Could not remove" -ForegroundColor Red
        }
    }

    Write-Host "Cleanup completed" -ForegroundColor Green

} catch {
    Write-Host "ERROR: Could not connect to server" -ForegroundColor Red
    Write-Host "Make sure server is running: npm start" -ForegroundColor Yellow
}