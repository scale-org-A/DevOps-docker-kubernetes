param(
  [string]$File = 'k8s/observability/grafana-dashboard-pedidos.json'
)

if (-not $env:GRAFANA_URL -or -not $env:GRAFANA_API_KEY) {
  Write-Error 'Set GRAFANA_URL and GRAFANA_API_KEY environment variables'
  exit 2
}
if (-not (Test-Path $File)) {
  Write-Error "File not found: $File"
  exit 2
}
$dashboard = Get-Content -Raw -Path $File | ConvertFrom-Json
$payload = @{ dashboard = $dashboard; overwrite = $true } | ConvertTo-Json -Depth 100
$headers = @{ Authorization = "Bearer $($env:GRAFANA_API_KEY)"; 'Content-Type' = 'application/json' }
try {
  $response = Invoke-RestMethod -Uri "$($env:GRAFANA_URL.TrimEnd('/'))/api/dashboards/db" -Method Post -Headers $headers -Body $payload
  $response | ConvertTo-Json -Depth 20
} catch {
  $err = $_
  if ($err.Exception -and $err.Exception.Response) {
    try {
      $stream = $err.Exception.Response.GetResponseStream()
      $reader = New-Object System.IO.StreamReader($stream)
      $body = $reader.ReadToEnd()
      Write-Error "Import failed. HTTP response body: $body"
    } catch {
      Write-Error "Import failed and response body could not be read: $err"
    }
  } else {
    Write-Error "Import failed: $err"
  }
  exit 1
}
