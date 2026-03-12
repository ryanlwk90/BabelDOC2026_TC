#!/bin/bash
# BabelDOC UV Wrapper Script
# This script uses UV to run BabelDOC with .env support

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔═══════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  BabelDOC with UV                                         ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════════════════════╝${NC}"
echo ""

# Check if UV is installed
if ! command -v uv &> /dev/null; then
    echo -e "${RED}Error: UV is not installed!${NC}"
    echo -e "${YELLOW}Install UV with:${NC}"
    echo "  curl -LsSf https://astral.sh/uv/install.sh | sh"
    echo "  # or"
    echo "  brew install uv"
    exit 1
fi

echo -e "${GREEN}✓ UV found: $(uv --version)${NC}"

# Check for config file or .env file
CONFIG_METHOD=""
if [ -f "config.toml" ]; then
    echo -e "${GREEN}✓ Using config.toml${NC}"
    CONFIG_METHOD="--config config.toml"
elif [ -f ".env" ]; then
    echo -e "${GREEN}✓ Using .env file${NC}"
    # Load environment variables from .env file
    export $(cat .env | grep -v '^#' | grep -v '^$' | xargs)
    
    # Verify required variables
    if [ -z "$OPENROUTER_API_KEY" ]; then
        echo -e "${RED}Error: OPENROUTER_API_KEY is not set in .env file${NC}"
        exit 1
    fi
    
    CONFIG_METHOD="--openai --openai-base-url ${OPENROUTER_BASE_URL:-https://openrouter.ai/api/v1} --openai-api-key $OPENROUTER_API_KEY --openai-model ${OPENROUTER_MODEL:-anthropic/claude-3.5-sonnet}"
else
    echo -e "${RED}Error: No configuration found!${NC}"
    echo -e "${YELLOW}Please create either:${NC}"
    echo "  1. config.toml (recommended): cp config.toml.example config.toml"
    echo "  2. .env file: cp .env.example .env"
    exit 1
fi

# Check if files are provided
if [ $# -eq 0 ]; then
    echo -e "${RED}Error: No PDF files specified${NC}"
    echo "Usage: $0 <pdf-file> [additional-files...]"
    echo "Example: $0 document.pdf"
    exit 1
fi

# Build files argument
FILES_ARG=""
for file in "$@"; do
    FILES_ARG="$FILES_ARG --files $file"
done

# Run babeldoc with UV
echo -e "${GREEN}Running BabelDOC with UV...${NC}"
echo "  Files: $@"
echo ""

if [ -f "config.toml" ]; then
    # Use config file
    uv run babeldoc $CONFIG_METHOD $FILES_ARG
else
    # Use environment variables
    uv run babeldoc $CONFIG_METHOD $FILES_ARG
fi

echo ""
echo -e "${GREEN}✓ Done!${NC}"
