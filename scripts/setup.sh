#!/usr/bin/env bash
# GitHub Copilot Hackathon — Environment Setup Script (Mac/Linux)
# Run this script to verify all prerequisites and set up the environment.

set -euo pipefail

SKIP_OPTIONAL=false
INSTALL_MISSING=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --skip-optional) SKIP_OPTIONAL=true; shift ;;
        --install) INSTALL_MISSING=true; shift ;;
        *) shift ;;
    esac
done

passed=0
warned=0
failed=0

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BLUE='\033[0;34m'
GRAY='\033[0;90m'
WHITE='\033[1;37m'
NC='\033[0m'

echo ""
echo -e "${CYAN}========================================"
echo "  GitHub Copilot Hackathon Setup Check  "
echo -e "========================================${NC}"
echo ""

check_command() {
    local name=$1
    local cmd=$2
    local required=${3:-true}

    if command -v "$(echo "$cmd" | awk '{print $1}')" &>/dev/null; then
        local version
        version=$($cmd 2>&1 | head -1 | grep -oE '[0-9]+\.[0-9]+[\.0-9]*' | head -1 || echo "detected")
        echo -e "  ${GREEN}[PASS]${NC} $name — v$version"
        ((passed++))
        return 0
    else
        if [ "$required" = true ]; then
            echo -e "  ${RED}[FAIL]${NC} $name — NOT FOUND"
            ((failed++))
        else
            echo -e "  ${YELLOW}[WARN]${NC} $name — not installed (optional)"
            ((warned++))
        fi
        return 1
    fi
}

# ─── Required Tools ───────────────────────────────────────
echo -e "${WHITE}Required Tools${NC}"
echo -e "${GRAY}──────────────${NC}"

check_command "Git" "git --version" || true
check_command "Node.js" "node --version" || true
check_command "npm" "npm --version" || true
check_command "Python" "python3 --version" || true
check_command ".NET SDK" "dotnet --version" || true
check_command "GitHub CLI" "gh --version" || true
check_command "Docker" "docker --version" || true
check_command "VS Code" "code --version" || true

echo ""

# ─── GitHub Copilot CLI ──────────────────────────────────
echo -e "${WHITE}GitHub Copilot CLI${NC}"
echo -e "${GRAY}──────────────────${NC}"

if gh extension list 2>&1 | grep -q "copilot"; then
    echo -e "  ${GREEN}[PASS]${NC} gh-copilot extension installed"
    ((passed++))
else
    echo -e "  ${RED}[FAIL]${NC} gh-copilot extension not found"
    echo -e "  ${GRAY}       Run: gh extension install github/gh-copilot${NC}"
    ((failed++))

    if [ "$INSTALL_MISSING" = true ]; then
        echo -e "  ${GRAY}       Installing gh-copilot...${NC}"
        gh extension install github/gh-copilot || true
    fi
fi

echo ""

# ─── Optional Tools ───────────────────────────────────────
if [ "$SKIP_OPTIONAL" = false ]; then
    echo -e "${WHITE}Optional Tools (for specific challenges)${NC}"
    echo -e "${GRAY}────────────────────────────────────────${NC}"

    check_command "Claude Code CLI" "claude --version" false || true
    check_command "Codex CLI" "codex --version" false || true
    check_command "uv (Python)" "uv --version" false || true
    check_command "Squad CLI" "squad --version" false || true

    if command -v specify &>/dev/null; then
        echo -e "  ${GREEN}[PASS]${NC} Specify CLI (SpecKit)"
        ((passed++))
    else
        echo -e "  ${YELLOW}[WARN]${NC} Specify CLI — not installed (needed for Challenge 5)"
        echo -e "  ${GRAY}       Run: uv tool install specify-cli --from git+https://github.com/github/spec-kit.git${NC}"
        ((warned++))
    fi

    echo ""
fi

# ─── GitHub Authentication ────────────────────────────────
echo -e "${WHITE}GitHub Authentication${NC}"
echo -e "${GRAY}────────────────────${NC}"

if gh auth status 2>&1 | grep -q "Logged in"; then
    echo -e "  ${GREEN}[PASS]${NC} GitHub CLI authenticated"
    ((passed++))
else
    echo -e "  ${YELLOW}[WARN]${NC} GitHub CLI not authenticated"
    echo -e "  ${GRAY}       Run: gh auth login${NC}"
    ((warned++))
fi

echo ""

# ─── Environment File ────────────────────────────────────
echo -e "${WHITE}Environment Configuration${NC}"
echo -e "${GRAY}────────────────────────${NC}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

if [ -f "$ROOT_DIR/.env" ]; then
    echo -e "  ${GREEN}[PASS]${NC} .env file exists"
    ((passed++))
else
    echo -e "  ${YELLOW}[WARN]${NC} .env file not found"
    echo -e "  ${GRAY}       Copy .env.example to .env and fill in your tokens${NC}"
    ((warned++))
fi

echo ""

# ─── SDK Environment ─────────────────────────────────────
echo -e "${WHITE}SDK Environment${NC}"
echo -e "${GRAY}───────────────${NC}"

SDK_DIR="$ROOT_DIR/environments/copilot-sdk"
if [ -d "$SDK_DIR/node_modules" ]; then
    echo -e "  ${GREEN}[PASS]${NC} SDK dependencies installed"
    ((passed++))
else
    echo -e "  ${BLUE}[INFO]${NC} SDK dependencies not yet installed"

    if [ "$INSTALL_MISSING" = true ]; then
        echo -e "  ${GRAY}       Installing...${NC}"
        (cd "$SDK_DIR" && npm install)
    else
        echo -e "  ${GRAY}       Run: cd environments/copilot-sdk && npm install${NC}"
    fi
    ((warned++))
fi

echo ""

# ─── Summary ─────────────────────────────────────────────
echo -e "${CYAN}========================================"
echo "  Setup Summary"
echo -e "========================================${NC}"
echo ""
echo -e "  Passed:   ${GREEN}$passed${NC}"
echo -e "  Warnings: ${YELLOW}$warned${NC}"
echo -e "  Failed:   ${RED}$failed${NC}"
echo ""

if [ "$failed" -eq 0 ]; then
    echo -e "  ${GREEN}✅ You're ready for the hackathon!${NC}"
elif [ "$failed" -le 2 ]; then
    echo -e "  ${YELLOW}⚠️  Almost ready — fix the failures above before starting.${NC}"
else
    echo -e "  ${RED}❌ Several required tools are missing. See docs/PREREQUISITES.md${NC}"
fi

echo ""
echo -e "  ${WHITE}Next steps:${NC}"
echo -e "  ${GRAY}1. Fix any failures above${NC}"
echo -e "  ${GRAY}2. Copy .env.example to .env and add your tokens${NC}"
echo -e "  ${GRAY}3. Open this folder in VS Code${NC}"
echo -e "  ${GRAY}4. Pick a challenge from docs/CHALLENGES.md${NC}"
echo ""
