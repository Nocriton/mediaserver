# Unifi Network Analysis Script
# Queries Unifi Dream Station API for WLAN optimization

param(
    [string]$UnifiHost = "192.168.10.1",
    [string]$ApiKey = $env:UNIFI_API_KEY,  # Key nicht hardcoden — per Env-Var oder Parameter übergeben
    [string]$Username = "ai_agent",
    [switch]$SkipCertCheck = $true
)

if (-not $ApiKey) {
    Write-Error "Kein API-Key: -ApiKey übergeben oder UNIFI_API_KEY setzen."
    exit 1
}

# Disable certificate validation for self-signed certs
if ($SkipCertCheck) {
    if ($PSVersionTable.PSVersion.Major -ge 6) {
        $PSDefaultParameterValues['Invoke-RestMethod:SkipCertificateCheck'] = $true
        $PSDefaultParameterValues['Invoke-WebRequest:SkipCertificateCheck'] = $true
    } else {
        [System.Net.ServicePointManager]::ServerCertificateValidationCallback = {$true}
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    }
}

$BaseUrl = "https://$UnifiHost"
$Headers = @{
    "X-API-Key" = $ApiKey
    "Content-Type" = "application/json"
}

Write-Host "🔍 Connecting to Unifi Dream Station at $UnifiHost..." -ForegroundColor Cyan
Write-Host ""

# Output directory
$OutputDir = Join-Path $PSScriptRoot "output"
if (-not (Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir | Out-Null
}

function Invoke-UnifiApi {
    param(
        [string]$Endpoint,
        [string]$Method = "GET",
        [object]$Body = $null
    )
    
    $Uri = "$BaseUrl$Endpoint"
    
    try {
        $params = @{
            Uri = $Uri
            Method = $Method
            Headers = $Headers
            ErrorAction = "Stop"
        }
        
        if ($Body) {
            $params.Body = ($Body | ConvertTo-Json -Depth 10)
        }
        
        $response = Invoke-RestMethod @params
        return $response
    } catch {
        Write-Host "❌ Error calling $Endpoint : $_" -ForegroundColor Red
        return $null
    }
}

# Try to get site info first
Write-Host "📡 Fetching site information..." -ForegroundColor Yellow
$sites = Invoke-UnifiApi -Endpoint "/proxy/network/api/self/sites"

if ($sites) {
    Write-Host "✅ Found $($sites.data.Count) site(s)" -ForegroundColor Green
    $sites.data | ConvertTo-Json -Depth 10 | Out-File (Join-Path $OutputDir "sites.json")
    
    # Use first site (usually 'default')
    $siteName = $sites.data[0].name
} else {
    Write-Host "⚠️ Trying with default site name..." -ForegroundColor Yellow
    $siteName = "default"
}

Write-Host "🏢 Using site: $siteName" -ForegroundColor Cyan
Write-Host ""

# Get all devices (Access Points, Switches, etc.)
Write-Host "📡 Fetching devices..." -ForegroundColor Yellow
$devices = Invoke-UnifiApi -Endpoint "/proxy/network/api/s/$siteName/stat/device"
if ($devices) {
    Write-Host "✅ Found $($devices.data.Count) device(s)" -ForegroundColor Green
    $devices.data | ConvertTo-Json -Depth 10 | Out-File (Join-Path $OutputDir "devices.json")
} else {
    Write-Host "❌ Could not fetch devices" -ForegroundColor Red
}

# Get WLAN configuration
Write-Host "📶 Fetching WLAN configuration..." -ForegroundColor Yellow
$wlans = Invoke-UnifiApi -Endpoint "/proxy/network/api/s/$siteName/rest/wlanconf"
if ($wlans) {
    Write-Host "✅ Found $($wlans.data.Count) WLAN(s)" -ForegroundColor Green
    $wlans.data | ConvertTo-Json -Depth 10 | Out-File (Join-Path $OutputDir "wlans.json")
} else {
    Write-Host "❌ Could not fetch WLANs" -ForegroundColor Red
}

# Get all connected clients
Write-Host "👥 Fetching connected clients..." -ForegroundColor Yellow
$clients = Invoke-UnifiApi -Endpoint "/proxy/network/api/s/$siteName/stat/sta"
if ($clients) {
    Write-Host "✅ Found $($clients.data.Count) connected client(s)" -ForegroundColor Green
    $clients.data | ConvertTo-Json -Depth 10 | Out-File (Join-Path $OutputDir "clients.json")
} else {
    Write-Host "❌ Could not fetch clients" -ForegroundColor Red
}

# Get RF environment / RF scan data
Write-Host "📻 Fetching RF environment..." -ForegroundColor Yellow
$rfenv = Invoke-UnifiApi -Endpoint "/proxy/network/api/s/$siteName/stat/rogueap"
if ($rfenv) {
    Write-Host "✅ Found $($rfenv.data.Count) neighboring AP(s)" -ForegroundColor Green
    $rfenv.data | ConvertTo-Json -Depth 10 | Out-File (Join-Path $OutputDir "rf_environment.json")
} else {
    Write-Host "⚠️ Could not fetch RF environment" -ForegroundColor Yellow
}

# Get system stats
Write-Host "📊 Fetching system health..." -ForegroundColor Yellow
$health = Invoke-UnifiApi -Endpoint "/proxy/network/api/s/$siteName/stat/health"
if ($health) {
    Write-Host "✅ System health retrieved" -ForegroundColor Green
    $health.data | ConvertTo-Json -Depth 10 | Out-File (Join-Path $OutputDir "health.json")
} else {
    Write-Host "⚠️ Could not fetch health data" -ForegroundColor Yellow
}

# Get network configuration
Write-Host "🌐 Fetching network configuration..." -ForegroundColor Yellow
$networks = Invoke-UnifiApi -Endpoint "/proxy/network/api/s/$siteName/rest/networkconf"
if ($networks) {
    Write-Host "✅ Found $($networks.data.Count) network(s)" -ForegroundColor Green
    $networks.data | ConvertTo-Json -Depth 10 | Out-File (Join-Path $OutputDir "networks.json")
} else {
    Write-Host "⚠️ Could not fetch networks" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=" * 80 -ForegroundColor Cyan
Write-Host "📊 ANALYSIS SUMMARY" -ForegroundColor Cyan
Write-Host "=" * 80 -ForegroundColor Cyan
Write-Host ""

# Analyze Access Points
if ($devices -and $devices.data) {
    $aps = $devices.data | Where-Object { $_.type -eq "uap" }
    Write-Host "🔷 ACCESS POINTS ($($aps.Count)):" -ForegroundColor Green
    foreach ($ap in $aps) {
        Write-Host "  📍 $($ap.name) ($($ap.model))" -ForegroundColor White
        Write-Host "    State: $($ap.state) | Uptime: $([math]::Round($ap.uptime/3600,1))h" -ForegroundColor Gray
        Write-Host "    IP: $($ap.ip) | Version: $($ap.version)" -ForegroundColor Gray
        
        if ($ap.radio_table) {
            foreach ($radio in $ap.radio_table) {
                $band = if ($radio.name -eq "ng") { "2.4GHz" } else { "5GHz" }
                Write-Host "    📡 $band : Channel $($radio.channel) | TX Power: $($radio.tx_power) dBm" -ForegroundColor Cyan
                if ($radio.current_antenna_gain) {
                    Write-Host "       Antenna Gain: $($radio.current_antenna_gain) dBi" -ForegroundColor Gray
                }
            }
        }
        Write-Host ""
    }
}

# Analyze WLANs
if ($wlans -and $wlans.data) {
    Write-Host "🔷 WLAN NETWORKS ($($wlans.data.Count)):" -ForegroundColor Green
    foreach ($wlan in $wlans.data) {
        $enabled = if ($wlan.enabled) { "✅" } else { "❌" }
        Write-Host "  $enabled $($wlan.name) (SSID: $($wlan.x_passphrase ? '***' : 'Open'))" -ForegroundColor White
        Write-Host "    Security: $($wlan.security)" -ForegroundColor Gray
        Write-Host "    Band: $($wlan.wlan_band)" -ForegroundColor Gray
        if ($wlan.minrate_ng_enabled) {
            Write-Host "    Min Rate 2.4GHz: $($wlan.minrate_ng_data_rate_kbps/1000) Mbps" -ForegroundColor Cyan
        }
        if ($wlan.minrate_na_enabled) {
            Write-Host "    Min Rate 5GHz: $($wlan.minrate_na_data_rate_kbps/1000) Mbps" -ForegroundColor Cyan
        }
        Write-Host ""
    }
}

# Analyze Clients
if ($clients -and $clients.data) {
    Write-Host "🔷 CONNECTED CLIENTS ($($clients.data.Count)):" -ForegroundColor Green
    
    $by_band = $clients.data | Group-Object radio
    foreach ($group in $by_band) {
        $band = if ($group.Name -eq "ng") { "2.4GHz" } else { "5GHz" }
        Write-Host "  📡 $band : $($group.Count) client(s)" -ForegroundColor Cyan
    }
    
    Write-Host ""
    Write-Host "  Top 5 Clients by Signal Strength:" -ForegroundColor Yellow
    $clients.data | Sort-Object signal -Descending | Select-Object -First 5 | ForEach-Object {
        $band = if ($_.radio -eq "ng") { "2.4GHz" } else { "5GHz" }
        Write-Host "    📱 $($_.hostname ?? $_.mac) : $($_.signal) dBm ($band)" -ForegroundColor White
    }
    
    Write-Host ""
    Write-Host "  Bottom 5 Clients by Signal Strength:" -ForegroundColor Yellow
    $clients.data | Sort-Object signal | Select-Object -First 5 | ForEach-Object {
        $band = if ($_.radio -eq "ng") { "2.4GHz" } else { "5GHz" }
        $color = if ($_.signal -lt -70) { "Red" } elseif ($_.signal -lt -60) { "Yellow" } else { "White" }
        Write-Host "    📱 $($_.hostname ?? $_.mac) : $($_.signal) dBm ($band)" -ForegroundColor $color
    }
}

# Analyze RF Environment
if ($rfenv -and $rfenv.data) {
    Write-Host ""
    Write-Host "🔷 RF ENVIRONMENT ($($rfenv.data.Count) neighboring APs):" -ForegroundColor Green
    
    $channels_24 = $rfenv.data | Where-Object { $_.radio -eq "ng" } | Group-Object channel | Sort-Object Count -Descending
    $channels_5 = $rfenv.data | Where-Object { $_.radio -eq "na" } | Group-Object channel | Sort-Object Count -Descending
    
    if ($channels_24) {
        Write-Host "  📡 2.4GHz Channel Usage:" -ForegroundColor Cyan
        $channels_24 | Select-Object -First 5 | ForEach-Object {
            Write-Host "    Channel $($_.Name): $($_.Count) AP(s)" -ForegroundColor White
        }
    }
    
    if ($channels_5) {
        Write-Host "  📡 5GHz Channel Usage:" -ForegroundColor Cyan
        $channels_5 | Select-Object -First 5 | ForEach-Object {
            Write-Host "    Channel $($_.Name): $($_.Count) AP(s)" -ForegroundColor White
        }
    }
}

Write-Host ""
Write-Host "=" * 80 -ForegroundColor Cyan
Write-Host "✅ Analysis complete! Data saved to: $OutputDir" -ForegroundColor Green
Write-Host "=" * 80 -ForegroundColor Cyan
