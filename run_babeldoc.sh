#!/bin/bash
# BabelDOC Wrapper Script with .env Support
# This script loads environment variables from .env file and runs babeldoc

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if .env file exists
if [ ! -f .env ]; then
    echo -e "${RED}Error: .env file not found!${NC}"
    echo -e "${YELLOW}Please copy .env.example to .env and fill in your API key:${NC}"
    echo "  cp .env.example .env"
    echo "  nano .env  # or use your preferred editor"
    exit 1
fi

# Load environment variables from .env file
echo -e "${GREEN}Loading configuration from .env...${NC}"
export $(cat .env | grep -v '^#' | grep -v '^$' | xargs)

# Verify required variables
if [ -z "$OPENROUTER_API_KEY" ]; then
    echo -e "${RED}Error: OPENROUTER_API_KEY is not set in .env file${NC}"
    exit 1
fi

if [ -z "$OPENROUTER_BASE_URL" ]; then
    echo -e "${YELLOW}Warning: OPENROUTER_BASE_URL not set, using default${NC}"
    OPENROUTER_BASE_URL="https://openrouter.ai/api/v1"
fi

if [ -z "$OPENROUTER_MODEL" ]; then
    echo -e "${YELLOW}Warning: OPENROUTER_MODEL not set, using default${NC}"
    OPENROUTER_MODEL="anthropic/claude-3.5-sonnet"
fi

# Check if files are provided
if [ $# -eq 0 ]; then
    echo -e "${RED}Error: No PDF files specified${NC}"
    echo "Usage: $0 <pdf-file> [additional-files...]"
    echo "Example: $0 document.pdf"
    exit 1
fi

# Run babeldoc with environment variables
echo -e "${GREEN}Running babeldoc with OpenRouter...${NC}"
echo "  Model: $OPENROUTER_MODEL"
echo "  Files: $@"
echo ""

babeldoc \
    --openai \
    --openai-base-url "$OPENROUTER_BASE_URL" \
    --openai-api-key "$OPENROUTER_API_KEY" \
    --openai-model "$OPENROUTER_MODEL" \
    --lang-in "${LANG_IN:-en-US}" \
    --lang-out "${LANG_OUT:-zh-CN}" \
    --qps "${QPS:-4}" \
    --output "${OUTPUT_DIR:-./output}" \
    --files "$@"

echo -e "${GREEN}Done!${NC}"
