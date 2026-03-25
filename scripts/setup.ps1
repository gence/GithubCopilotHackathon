# GitHub Copilot Hackathon — Environment Setup Script (Windows)
# Run this script to verify all prerequisites and set up the environment.

param(
    [switch]$SkipOptional,
    [switch]$InstallMissing
)

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GitHub Copilot Hackathon Setup Check  " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$passed = 0
$warned = 0
$failed = 0

function Test-Command {
    param(
        [string]$Name,
        [string]$Command,
        [string]$MinVersion,
        [bool]$Required = $true
    )

    try {
        $output = Invoke-Expression $Command 2>&1 | Out-String
        $versionMatch = [regex]::Match($output, '(\d+\.\d+[\.\d]*)')
        $version = if ($versionMatch.Success) { $versionMatch.Value } else { "detected" }

        Write-Host "  [PASS] " -ForegroundColor Green -NoNewline
        Write-Host "$Name — v$version"
        $script:passed++
        return $true
    }
    catch {
        if ($Required) {
            Write-Host "  [FAIL] " -ForegroundColor Red -NoNewline
            Write-Host "$Name — NOT FOUND"
            $script:failed++
        }
        else {
            Write-Host "  [WARN] " -ForegroundColor Yellow -NoNewline
            Write-Host "$Name — not installed (optional)"
            $script:warned++
        }
        return $false
    }
}

# ─── Required Tools ───────────────────────────────────────
Write-Host "Required Tools" -ForegroundColor White
Write-Host "──────────────" -ForegroundColor DarkGray

Test-Command -Name "Git" -Command "git --version"
Test-Command -Name "Node.js" -Command "node --version"
Test-Command -Name "npm" -Command "npm --version"
Test-Command -Name "Python" -Command "python --version"
Test-Command -Name ".NET SDK" -Command "dotnet --version"
Test-Command -Name "GitHub CLI" -Command "gh --version"
Test-Command -Name "Docker" -Command "docker --version"
Test-Command -Name "VS Code" -Command "code --version"

Write-Host ""

# ─── GitHub Copilot CLI ──────────────────────────────────
Write-Host "GitHub Copilot CLI" -ForegroundColor White
Write-Host "──────────────────" -ForegroundColor DarkGray

$ghCopilot = $false
try {
    $ghExtensions = gh extension list 2>&1 | Out-String
    if ($ghExtensions -match "copilot") {
        Write-Host "  [PASS] " -ForegroundColor Green -NoNewline
        Write-Host "gh-copilot extension installed"
        $passed++
        $ghCopilot = $true
    }
    else {
        Write-Host "  [FAIL] " -ForegroundColor Red -NoNewline
        Write-Host "gh-copilot extension not found"
        $failed++

        if ($InstallMissing) {
            Write-Host "         Installing gh-copilot..." -ForegroundColor DarkGray
            gh extension install github/gh-copilot
        }
        else {
            Write-Host "         Run: gh extension install github/gh-copilot" -ForegroundColor DarkGray
        }
    }
}
catch {
    Write-Host "  [FAIL] " -ForegroundColor Red -NoNewline
    Write-Host "Could not check gh extensions (is gh installed?)"
    $failed++
}

Write-Host ""

# ─── Optional Tools ───────────────────────────────────────
if (-not $SkipOptional) {
    Write-Host "Optional Tools (for specific challenges)" -ForegroundColor White
    Write-Host "────────────────────────────────────────" -ForegroundColor DarkGray

    Test-Command -Name "Claude Code CLI" -Command "claude --version" -Required $false
    Test-Command -Name "Codex CLI" -Command "codex --version" -Required $false
    Test-Command -Name "uv (Python)" -Command "uv --version" -Required $false
    Test-Command -Name "Squad CLI" -Command "squad --version" -Required $false

    # Check for Specify CLI
    try {
        $specOutput = specify check 2>&1 | Out-String
        Write-Host "  [PASS] " -ForegroundColor Green -NoNewline
        Write-Host "Specify CLI (SpecKit)"
        $passed++
    }
    catch {
        Write-Host "  [WARN] " -ForegroundColor Yellow -NoNewline
        Write-Host "Specify CLI — not installed (needed for Challenge 5)"
        Write-Host "         Run: uv tool install specify-cli --from git+https://github.com/github/spec-kit.git" -ForegroundColor DarkGray
        $warned++
    }

    Write-Host ""
}

# ─── GitHub Authentication ────────────────────────────────
Write-Host "GitHub Authentication" -ForegroundColor White
Write-Host "────────────────────" -ForegroundColor DarkGray

try {
    $authStatus = gh auth status 2>&1 | Out-String
    if ($authStatus -match "Logged in") {
        Write-Host "  [PASS] " -ForegroundColor Green -NoNewline
        Write-Host "GitHub CLI authenticated"
        $passed++
    }
    else {
        Write-Host "  [WARN] " -ForegroundColor Yellow -NoNewline
        Write-Host "GitHub CLI not authenticated"
        Write-Host "         Run: gh auth login" -ForegroundColor DarkGray
        $warned++
    }
}
catch {
    Write-Host "  [WARN] " -ForegroundColor Yellow -NoNewline
    Write-Host "Could not check GitHub auth status"
    $warned++
}

Write-Host ""

# ─── Environment File ────────────────────────────────────
Write-Host "Environment Configuration" -ForegroundColor White
Write-Host "────────────────────────" -ForegroundColor DarkGray

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$rootDir = Split-Path -Parent $scriptDir

if (Test-Path (Join-Path $rootDir ".env")) {
    Write-Host "  [PASS] " -ForegroundColor Green -NoNewline
    Write-Host ".env file exists"
    $passed++
}
else {
    Write-Host "  [WARN] " -ForegroundColor Yellow -NoNewline
    Write-Host ".env file not found"
    Write-Host "         Copy .env.example to .env and fill in your tokens" -ForegroundColor DarkGray
    $warned++
}

Write-Host ""

# ─── SDK Environment ─────────────────────────────────────
Write-Host "SDK Environment" -ForegroundColor White
Write-Host "───────────────" -ForegroundColor DarkGray

$sdkDir = Join-Path $rootDir "environments\copilot-sdk"
if (Test-Path (Join-Path $sdkDir "node_modules")) {
    Write-Host "  [PASS] " -ForegroundColor Green -NoNewline
    Write-Host "SDK dependencies installed"
    $passed++
}
else {
    Write-Host "  [INFO] " -ForegroundColor Blue -NoNewline
    Write-Host "SDK dependencies not yet installed"

    if ($InstallMissing) {
        Write-Host "         Installing..." -ForegroundColor DarkGray
        Push-Location $sdkDir
        npm install
        Pop-Location
    }
    else {
        Write-Host "         Run: cd environments/copilot-sdk && npm install" -ForegroundColor DarkGray
    }
    $warned++
}

Write-Host ""

# ─── Summary ─────────────────────────────────────────────
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Setup Summary" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Passed:   $passed" -ForegroundColor Green
Write-Host "  Warnings: $warned" -ForegroundColor Yellow
Write-Host "  Failed:   $failed" -ForegroundColor Red
Write-Host ""

if ($failed -eq 0) {
    Write-Host "  ✅ You're ready for the hackathon!" -ForegroundColor Green
}
elseif ($failed -le 2) {
    Write-Host "  ⚠️  Almost ready — fix the failures above before starting." -ForegroundColor Yellow
}
else {
    Write-Host "  ❌ Several required tools are missing. See docs/PREREQUISITES.md" -ForegroundColor Red
}

Write-Host ""
Write-Host "  Next steps:" -ForegroundColor White
Write-Host "  1. Fix any failures above" -ForegroundColor DarkGray
Write-Host "  2. Copy .env.example to .env and add your tokens" -ForegroundColor DarkGray
Write-Host "  3. Open this folder in VS Code" -ForegroundColor DarkGray
Write-Host "  4. Pick a challenge from docs/CHALLENGES.md" -ForegroundColor DarkGray
Write-Host ""
