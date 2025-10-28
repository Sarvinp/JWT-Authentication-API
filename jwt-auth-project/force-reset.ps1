# force-reset.ps1 - Force reset database
Write-Host "FORCE DATABASE RESET" -ForegroundColor Red
Write-Host "====================" -ForegroundColor Red

# Check if database file exists
if (Test-Path "database.sqlite") {
    Write-Host "Found database file" -ForegroundColor Yellow

    # Try to delete with force
    try {
        Remove-Item "database.sqlite" -Force
        Write-Host "SUCCESS: Database file deleted" -ForegroundColor Green
    } catch {
        Write-Host "ERROR: Could not delete file: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "Please close all programs that might be using the database" -ForegroundColor Yellow
        exit
    }
} else {
    Write-Host "No database file found" -ForegroundColor Yellow
}

# Also delete any backup files
Get-ChildItem -Path "." -Filter "*.sqlite*" | ForEach-Object {
    Write-Host "Deleting: $($_.Name)" -ForegroundColor Gray
    Remove-Item $_.Name -Force
}

Write-Host "`nDatabase reset complete!" -ForegroundColor Green
Write-Host "Now start fresh: npm start" -ForegroundColor Cyan