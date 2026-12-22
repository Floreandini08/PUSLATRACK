vercel login 2>&1 | ForEach-Object { Add-Content -Path "D:\APPS\PUSLATRACK\puslattrack\out.txt" -Value $_ }
