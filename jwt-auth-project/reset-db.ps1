# reset-db.ps1 - Safe database reset
Write-Host "Database Reset Utility" -ForegroundColor Green
Write-Host "======================" -ForegroundColor Green

if (Test-Path "database.sqlite") {
    Write-Host "Found database file: database.sqlite" -ForegroundColor Yellow

    # Check if file is locked
    try {
        $file = [System.IO.File]::OpenWrite("database.sqlite")
        $file.Close()
        Write-Host "Database file is not locked" -ForegroundColor Green
    } catch {
        Write-Host "WARNING: Database file is locked by another process" -ForegroundColor Red
        Write-Host "Please stop your server first (Ctrl+C in the terminal running npm start)" -ForegroundColor Yellow
        exit
    }

    # Delete the file
    Remove-Item "database.sqlite"
    Write-Host "Database file deleted" -ForegroundColor Green
} else {
    Write-Host "No database file found" -ForegroundColor Yellow
}

Write-Host "`nNext steps:" -ForegroundColor Cyan
Write-Host "1. Start fresh server: npm start" -ForegroundColor White
Write-Host "2. Run test: .\test-complete.ps1" -ForegroundColor White