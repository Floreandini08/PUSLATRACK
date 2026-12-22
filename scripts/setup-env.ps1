param(
  [string]$SupabaseUrl,
  [string]$AnonKey,
  [string]$ServiceRoleKey,
  [string]$SiteUrl = "http://localhost:3000"
)

if (-not $SupabaseUrl -or -not $AnonKey) {
  Write-Error "Usage: .\scripts\setup-env.ps1 -SupabaseUrl <url> -AnonKey <anon-key> [-ServiceRoleKey <key>] [-SiteUrl <url>]"
  exit 1
}

$envPath = Join-Path $PSScriptRoot "..\.env.local"
$content = @(
  "# URL proyek Supabase"
  "NEXT_PUBLIC_SUPABASE_URL=$SupabaseUrl"
  ""
  "# Anon / publishable key"
  "NEXT_PUBLIC_SUPABASE_ANON_KEY=$AnonKey"
  ""
  "# Service role key (hanya server)"
  "SUPABASE_SERVICE_ROLE_KEY=$ServiceRoleKey"
  ""
  "# URL aplikasi untuk redirect email verifikasi"
  "NEXT_PUBLIC_SITE_URL=$SiteUrl"
) -join "`n"

Set-Content -LiteralPath $envPath -Value $content -Encoding UTF8
Write-Output ".env.local updated: $envPath"
Write-Output "Restart the dev server (npm run dev) so new env values are loaded."
