# MCP Server Validation Script (Windows)
# Checks that MCP server packages can be resolved and tokens are configured.

param([switch]$Verbose)

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "  MCP Server Validation" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

$servers = @(
    @{ Name = "GitHub";               Package = "@modelcontextprotocol/server-github"; RequiresAuth = $true;  EnvVar = "GITHUB_TOKEN" },
    @{ Name = "Azure";                Package = "@azure/mcp";                          RequiresAuth = $false; EnvVar = $null },
    @{ Name = "Playwright";           Package = "@playwright/mcp";                     RequiresAuth = $false; EnvVar = $null },
    @{ Name = "MarkItDown";           Package = "@microsoft/markitdown-mcp";           RequiresAuth = $false; EnvVar = $null },
    @{ Name = "Learn";                Package = "@microsoft/learn-mcp";                RequiresAuth = $false; EnvVar = $null },
    @{ Name = "Work IQ";              Package = "@microsoft/workiq-mcp";               RequiresAuth = $true;  EnvVar = "WORKIQ_TENANT_ID" },
    @{ Name = "Jira (on-prem)";       Package = "@anthropic/mcp-server-jira";          RequiresAuth = $true;  EnvVar = "JIRA_URL" },
    @{ Name = "Azure DevOps (on-prem)"; Package = "@anthropic/mcp-server-azure-devops"; RequiresAuth = $true;  EnvVar = "AZDO_ORG_URL" }
)

$available = 0
$missing = 0

foreach ($server in $servers) {
    $name = $server.Name
    $pkg = $server.Package

    # Check if the npm package can be resolved
    Write-Host "  Checking $name... " -NoNewline

    try {
        $info = npm view $pkg version 2>&1 | Out-String
        if ($info -match '\d+\.\d+') {
            $version = ($info -split "`n")[0].Trim()
            Write-Host "[OK] " -ForegroundColor Green -NoNewline
            Write-Host "v$version" -NoNewline

            # Check auth if required
            if ($server.RequiresAuth) {
                $envVal = [Environment]::GetEnvironmentVariable($server.EnvVar)
                if ($envVal) {
                    Write-Host " (auth: configured)" -ForegroundColor Green
                }
                else {
                    Write-Host " (auth: $($server.EnvVar) not set)" -ForegroundColor Yellow
                }
            }
            else {
                Write-Host " (no auth needed)" -ForegroundColor DarkGray
            }
            $available++
        }
        else {
            Write-Host "[NOT FOUND] " -ForegroundColor Red -NoNewline
            Write-Host "Package $pkg not in registry"
            $missing++
        }
    }
    catch {
        Write-Host "[ERROR] " -ForegroundColor Red -NoNewline
        Write-Host "Could not check $pkg"
        $missing++
    }
}

Write-Host ""
Write-Host "──────────────────────────────────────" -ForegroundColor DarkGray
Write-Host "  Available: $available / $($servers.Count)" -ForegroundColor $(if ($available -eq $servers.Count) { "Green" } else { "Yellow" })
Write-Host ""

# Check .vscode/mcp.json exists
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$rootDir = Split-Path -Parent $scriptDir
$mcpJson = Join-Path $rootDir ".vscode\mcp.json"

if (Test-Path $mcpJson) {
    try {
        $null = Get-Content $mcpJson | ConvertFrom-Json
        Write-Host "  .vscode/mcp.json: " -NoNewline
        Write-Host "valid JSON" -ForegroundColor Green
    }
    catch {
        Write-Host "  .vscode/mcp.json: " -NoNewline
        Write-Host "INVALID JSON — fix syntax errors" -ForegroundColor Red
    }
}
else {
    Write-Host "  .vscode/mcp.json: " -NoNewline
    Write-Host "NOT FOUND" -ForegroundColor Red
}

Write-Host ""
