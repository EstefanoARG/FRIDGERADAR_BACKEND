$ip = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object {
    $_.IPAddress -notmatch '^127\.|^169\.' -and $_.PrefixOrigin -ne 'WellKnown'
} | Select-Object -First 1).IPAddress

Write-Host "========================================"
Write-Host "IP local: $ip"
Write-Host "========================================"
Write-Host "Backend:  http://$ip`:8000"
Write-Host "Celular:  http://$ip`:3000"
Write-Host "========================================"
Write-Host ""

& ".\venv\Scripts\python" -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
