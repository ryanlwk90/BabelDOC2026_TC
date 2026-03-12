#!/bin/bash
# BabelDOC Traditional Chinese Translation Wrapper
# Translates PDF to Traditional Chinese and outputs as xxx_tc.pdf

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

if [ $# -eq 0 ]; then
    echo -e "${RED}Error: No PDF file specified${NC}"
    echo "Usage: $0 <pdf-file>"
    echo "Example: $0 document.pdf"
    exit 1
fi

INPUT_FILE="$1"
BASENAME="${INPUT_FILE%.pdf}"
OUTPUT_DIR="./output"
CONFIG_FILE="config-ultra-fast.toml"

if [ ! -f "$INPUT_FILE" ]; then
    echo -e "${RED}Error: File not found: $INPUT_FILE${NC}"
    exit 1
fi

if [ ! -f "$CONFIG_FILE" ]; then
    echo -e "${RED}Error: Config file not found: $CONFIG_FILE${NC}"
    exit 1
fi

echo -e "${GREEN}Starting Traditional Chinese translation...${NC}"
echo "  Input: $INPUT_FILE"
echo "  Config: $CONFIG_FILE"
echo ""

uv run babeldoc --config "$CONFIG_FILE" --files "$INPUT_FILE"

# Find the generated mono PDF (handles various naming patterns)
MONO_PDF=$(find "${OUTPUT_DIR}" -name "${BASENAME}*.mono.pdf" -type f | head -1)

if [ -n "$MONO_PDF" ]; then
    mv "$MONO_PDF" "${OUTPUT_DIR}/${BASENAME}_tc.pdf"
    echo ""
    echo -e "${GREEN}✓ Translation complete!${NC}"
    echo -e "${GREEN}  Output: ${OUTPUT_DIR}/${BASENAME}_tc.pdf${NC}"
else
    echo -e "${YELLOW}Warning: No mono PDF found in output directory${NC}"
    echo "  Looking for: ${OUTPUT_DIR}/${BASENAME}*.mono.pdf"
    exit 1
fi
