
$ROOT = $PSScriptRoot

Write-Host "`n==========================================" -ForegroundColor Cyan
Write-Host "       FLASH SALE SYSTEM STOPPING" -ForegroundColor Yellow
Write-Host "==========================================" -ForegroundColor Cyan

# Services to stop
$ports = @(8761, 8080, 8081, 8082, 8083, 8084, 8085, 8086, 5173)

foreach ($port in $ports) {

    Write-Host "`nChecking port $port..." -ForegroundColor Yellow

    $connections = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue

    if ($connections) {

        $processIds = $connections | Select-Object -ExpandProperty OwningProcess -Unique

        foreach ($processId in $processIds) {

            try {
                $process = Get-Process -Id $processId -ErrorAction Stop

                Write-Host "Stopping $($process.ProcessName) (PID: $processId) on port $port..." -ForegroundColor Red

                Stop-Process -Id $processId -Force -ErrorAction Stop

                Write-Host "Stopped successfully." -ForegroundColor Green
            }
            catch {
                Write-Host "Could not stop PID $processId. Run PowerShell as Administrator if needed." -ForegroundColor Red
            }
        }
    }
    else {
        Write-Host "Nothing running on port $port." -ForegroundColor DarkGray
    }
}

Write-Host "`n==========================================" -ForegroundColor Green
Write-Host "       FLASH SALE SYSTEM STOPPED" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
