# diagnosticar.ps1 - Muestra el crash-report más reciente o el final de logs/debug.log
$ultimoCrash = Get-ChildItem -Path "crash-reports\*.txt" -ErrorAction SilentlyContinue |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1

if ($ultimoCrash) {
    Write-Host "Crash report detectado: $($ultimoCrash.Name)" -ForegroundColor Red
    Get-Content $ultimoCrash.FullName -Tail 120
} elseif (Test-Path "logs\debug.log") {
    Write-Host "Sin crash report. Mostrando últimas 80 líneas de logs/debug.log:" -ForegroundColor Yellow
    Get-Content "logs\debug.log" -Tail 80
} else {
    Write-Host "No se encontraron archivos en crash-reports ni logs\debug.log." -ForegroundColor Cyan
}