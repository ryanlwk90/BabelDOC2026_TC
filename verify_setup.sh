#!/bin/bash
# BabelDOC Setup Verification Script
# Verifies that the secure setup is complete and correct

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔═══════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  BabelDOC Setup Verification                              ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════════════════════╝${NC}"
echo ""

ERRORS=0
WARNINGS=0

# Check 1: Template files exist
echo -e "${BLUE}[1/10]${NC} Checking template files..."
if [ -f "config.toml.example" ]; then
    echo -e "  ${GREEN}✓${NC} config.toml.example exists"
else
    echo -e "  ${RED}✗${NC} config.toml.example missing"
    ((ERRORS++))
fi

if [ -f ".env.example" ]; then
    echo -e "  ${GREEN}✓${NC} .env.example exists"
else
    echo -e "  ${RED}✗${NC} .env.example missing"
    ((ERRORS++))
fi

# Check 2: Shell script is executable
echo -e "${BLUE}[2/10]${NC} Checking shell script..."
if [ -x "run_babeldoc.sh" ]; then
    echo -e "  ${GREEN}✓${NC} run_babeldoc.sh is executable"
else
    echo -e "  ${YELLOW}⚠${NC} run_babeldoc.sh is not executable (run: chmod +x run_babeldoc.sh)"
    ((WARNINGS++))
fi

# Check 3: Documentation files exist
echo -e "${BLUE}[3/10]${NC} Checking documentation..."
for doc in "SECURITY.md" "QUICKSTART.md" "README_OPENROUTER.md" "SETUP_COMPLETE.md"; do
    if [ -f "$doc" ]; then
        echo -e "  ${GREEN}✓${NC} $doc exists"
    else
        echo -e "  ${RED}✗${NC} $doc missing"
        ((ERRORS++))
    fi
done

# Check 4: .gitignore has security rules
echo -e "${BLUE}[4/10]${NC} Checking .gitignore security rules..."
if grep -q "config.toml" .gitignore && grep -q "\.env" .gitignore; then
    echo -e "  ${GREEN}✓${NC} .gitignore has security rules"
else
    echo -e "  ${RED}✗${NC} .gitignore missing security rules"
    ((ERRORS++))
fi

# Check 5: No actual config files exist (good!)
echo -e "${BLUE}[5/10]${NC} Checking for sensitive files..."
if [ -f "config.toml" ]; then
    echo -e "  ${YELLOW}⚠${NC} config.toml exists (verify it has chmod 600)"
    if [ "$(stat -f %A config.toml 2>/dev/null)" = "600" ]; then
        echo -e "    ${GREEN}✓${NC} config.toml has correct permissions (600)"
    else
        echo -e "    ${RED}✗${NC} config.toml has wrong permissions (run: chmod 600 config.toml)"
        ((ERRORS++))
    fi
else
    echo -e "  ${GREEN}✓${NC} No config.toml yet (create from template when ready)"
fi

if [ -f ".env" ]; then
    echo -e "  ${YELLOW}⚠${NC} .env exists (verify it has chmod 600)"
    if [ "$(stat -f %A .env 2>/dev/null)" = "600" ]; then
        echo -e "    ${GREEN}✓${NC} .env has correct permissions (600)"
    else
        echo -e "    ${RED}✗${NC} .env has wrong permissions (run: chmod 600 .env)"
        ((ERRORS++))
    fi
else
    echo -e "  ${GREEN}✓${NC} No .env yet (create from template when ready)"
fi

# Check 6: Template files don't contain real keys
echo -e "${BLUE}[6/10]${NC} Checking template files for real keys..."
if grep -q "sk-or-v1-[a-zA-Z0-9]\{32,\}" config.toml.example 2>/dev/null; then
    echo -e "  ${RED}✗${NC} config.toml.example may contain a real API key!"
    ((ERRORS++))
else
    echo -e "  ${GREEN}✓${NC} config.toml.example has placeholder only"
fi

if [ -f ".env.example" ] && grep -q "sk-or-v1-[a-zA-Z0-9]\{32,\}" .env.example 2>/dev/null; then
    echo -e "  ${RED}✗${NC} .env.example may contain a real API key!"
    ((ERRORS++))
else
    echo -e "  ${GREEN}✓${NC} .env.example has placeholder only"
fi

# Check 7: Git status
echo -e "${BLUE}[7/10]${NC} Checking git status..."
if git rev-parse --git-dir > /dev/null 2>&1; then
    if git status --porcelain | grep -q "config.toml$\|^.env$"; then
        echo -e "  ${RED}✗${NC} Sensitive files are staged/tracked in git!"
        ((ERRORS++))
    else
        echo -e "  ${GREEN}✓${NC} No sensitive files in git"
    fi
else
    echo -e "  ${YELLOW}⚠${NC} Not a git repository"
    ((WARNINGS++))
fi

# Check 8: BabelDOC is installed or can run
echo -e "${BLUE}[8/10]${NC} Checking BabelDOC installation..."
if command -v babeldoc &> /dev/null; then
    echo -e "  ${GREEN}✓${NC} babeldoc command is available"
    VERSION=$(babeldoc --help 2>&1 | head -1 || echo "unknown")
    echo -e "    Version: $VERSION"
elif [ -f "pyproject.toml" ] && command -v uv &> /dev/null; then
    echo -e "  ${GREEN}✓${NC} Can run with 'uv run babeldoc' (source available)"
    echo -e "    ${BLUE}Tip:${NC} Install globally with: uv tool install --python 3.12 BabelDOC"
else
    echo -e "  ${YELLOW}⚠${NC} babeldoc not available"
    echo -e "    Install with: uv tool install --python 3.12 BabelDOC"
    ((WARNINGS++))
fi

# Check 9: Python version
echo -e "${BLUE}[9/10]${NC} Checking Python version..."
if command -v python3 &> /dev/null; then
    PY_VERSION=$(python3 --version)
    echo -e "  ${GREEN}✓${NC} Python installed: $PY_VERSION"
else
    echo -e "  ${YELLOW}⚠${NC} Python 3 not found"
    ((WARNINGS++))
fi

# Check 10: UV is installed
echo -e "${BLUE}[10/10]${NC} Checking uv installation..."
if command -v uv &> /dev/null; then
    UV_VERSION=$(uv --version)
    echo -e "  ${GREEN}✓${NC} uv installed: $UV_VERSION"
    
    # Check if BabelDOC is installed as UV tool
    if uv tool list 2>/dev/null | grep -q "babeldoc"; then
        echo -e "  ${GREEN}✓${NC} BabelDOC installed as UV tool"
    else
        echo -e "  ${YELLOW}ℹ${NC} BabelDOC not installed as UV tool (can use 'uv run' instead)"
    fi
else
    echo -e "  ${RED}✗${NC} uv not found (highly recommended!)"
    echo -e "    Install with: curl -LsSf https://astral.sh/uv/install.sh | sh"
    ((ERRORS++))
fi

# Summary
echo ""
echo -e "${BLUE}╔═══════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  Verification Summary                                     ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════════════════════╝${NC}"
echo ""

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}✅ All checks passed! Setup is complete and secure.${NC}"
    echo ""
    echo -e "${BLUE}Next steps:${NC}"
    echo "  1. Get API key: https://openrouter.ai/keys"
    echo "  2. Create config: cp config.toml.example config.toml"
    echo "  3. Add your key: nano config.toml"
    echo "  4. Secure it: chmod 600 config.toml"
    echo "  5. Install: uv tool install --python 3.12 BabelDOC"
    echo "  6. Test it: babeldoc --config config.toml --files test.pdf"
    echo ""
    echo -e "${BLUE}Or run from source without installation:${NC}"
    echo "  uv run babeldoc --config config.toml --files test.pdf"
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}⚠ Setup complete with $WARNINGS warning(s)${NC}"
    echo ""
    echo -e "${BLUE}You can proceed, but review the warnings above.${NC}"
else
    echo -e "${RED}✗ Setup incomplete: $ERRORS error(s), $WARNINGS warning(s)${NC}"
    echo ""
    echo -e "${BLUE}Please fix the errors above before proceeding.${NC}"
    exit 1
fi

echo ""
echo -e "${BLUE}📚 Documentation:${NC}"
echo "  • README_OPENROUTER.md - Complete guide"
echo "  • QUICKSTART.md - 5-minute setup"
echo "  • SECURITY.md - Security best practices"
echo ""
