param(
    [ValidateSet('connect', 'up', 'down', 'status', 'logs')]
    [string]$Action = 'connect',

    [string]$HostIp = '54.162.226.251',

    [string]$User = 'ubuntu',

    [string]$KeyPath = 'C:\Users\ruchi\OneDrive\Desktop\KL\CIS\Unified Monitoring Dashboard (VMs & Containers Simulation)\umd-key.pem'
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path $KeyPath)) {
    throw "Key file not found at: $KeyPath"
}

# Keep key access strict enough for OpenSSH on Windows.
icacls $KeyPath /inheritance:r | Out-Null
icacls $KeyPath /grant:r "$($env:USERNAME):(R)" | Out-Null

$remoteRepo = '~/Unified-Monitoring-Dashboard-VMs-Containers-Simulation-'
$sshBase = "ssh -i `"$KeyPath`" $User@$HostIp"

switch ($Action) {
    'connect' {
        Invoke-Expression $sshBase
    }

    'up' {
        $cmd = "$sshBase 'cd $remoteRepo; docker compose up -d'"
        Invoke-Expression $cmd
    }

    'down' {
        $cmd = "$sshBase 'cd $remoteRepo; docker compose down'"
        Invoke-Expression $cmd
    }

    'status' {
        $cmd = "$sshBase 'cd $remoteRepo; docker compose ps'"
        Invoke-Expression $cmd
    }

    'logs' {
        $cmd = "$sshBase 'cd $remoteRepo; docker compose logs --tail=80'"
        Invoke-Expression $cmd
    }
}
