#!/usr/bin/env bash
# MCP Server Validation Script (Mac/Linux)
# Checks that MCP server packages can be resolved and tokens are configured.

set -euo pipefail

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
GRAY='\033[0;90m'
NC='\033[0m'

echo ""
echo -e "${CYAN}======================================"
echo "  MCP Server Validation"
echo -e "======================================${NC}"
echo ""

available=0
total=0

check_server() {
    local name=$1
    local package=$2
    local requires_auth=$3
    local env_var=${4:-}

    ((total++))
    printf "  Checking %s... " "$name"

    local version
    version=$(npm view "$package" version 2>/dev/null || echo "")

    if [ -n "$version" ]; then
        printf "${GREEN}[OK]${NC} v%s" "$version"

        if [ "$requires_auth" = "true" ] && [ -n "$env_var" ]; then
            local val="${!env_var:-}"
            if [ -n "$val" ]; then
                echo -e " ${GREEN}(auth: configured)${NC}"
            else
                echo -e " ${YELLOW}(auth: $env_var not set)${NC}"
            fi
        else
            echo -e " ${GRAY}(no auth needed)${NC}"
        fi
        ((available++))
    else
        echo -e "${RED}[NOT FOUND]${NC} Package $package not in registry"
    fi
}

check_server "GitHub"               "@modelcontextprotocol/server-github"      true  "GITHUB_TOKEN"
check_server "Azure"                "@azure/mcp"                               false
check_server "Playwright"           "@playwright/mcp"                          false
check_server "MarkItDown"           "@microsoft/markitdown-mcp"                false
check_server "Learn"                "@microsoft/learn-mcp"                     false
check_server "Work IQ"              "@microsoft/workiq-mcp"                    true  "WORKIQ_TENANT_ID"
check_server "Jira (on-prem)"       "@anthropic/mcp-server-jira"               true  "JIRA_URL"
check_server "Azure DevOps (on-prem)" "@anthropic/mcp-server-azure-devops"     true  "AZDO_ORG_URL"

echo ""
echo -e "${GRAY}──────────────────────────────────────${NC}"

if [ "$available" -eq "$total" ]; then
    echo -e "  Available: ${GREEN}$available / $total${NC}"
else
    echo -e "  Available: ${YELLOW}$available / $total${NC}"
fi
echo ""

# Check .vscode/mcp.json
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
MCP_JSON="$ROOT_DIR/.vscode/mcp.json"

if [ -f "$MCP_JSON" ]; then
    if python3 -c "import json; json.load(open('$MCP_JSON'))" 2>/dev/null; then
        echo -e "  .vscode/mcp.json: ${GREEN}valid JSON${NC}"
    else
        echo -e "  .vscode/mcp.json: ${RED}INVALID JSON — fix syntax errors${NC}"
    fi
else
    echo -e "  .vscode/mcp.json: ${RED}NOT FOUND${NC}"
fi

echo ""
