Get-CimInstance Win32_Process | Where-Object {
  $_.ProcessId -ne $PID -and (
    ($_.Name -eq 'node.exe' -and $_.CommandLine -match 'vc\.js') -or
    ($_.Name -eq 'vercel.exe' -and $_.CommandLine -match 'login') -or
    ($_.CommandLine -match 'login-wait\.ps1')
  )
} | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
Start-Sleep -Seconds 1
Write-Output "cleaned"
