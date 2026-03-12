# 🚀 BabelDOC with UV - Complete Guide

## ✅ UV is Already Supported!

BabelDOC fully supports UV for both installation and development. UV is the recommended way to use BabelDOC.

**Your UV version**: `uv 0.9.26` ✅

---

## 📦 Installation Methods

### Method 1: UV Tool Install (Recommended for Users) ⭐

Install BabelDOC as a global tool using UV:

```bash
# Install BabelDOC with Python 3.12
uv tool install --python 3.12 BabelDOC

# Verify installation
babeldoc --help

# Use it directly
babeldoc --config config.toml --files paper.pdf
```

**Advantages:**
- ✅ Global installation, available everywhere
- ✅ Isolated from other Python projects
- ✅ Easy to update: `uv tool upgrade BabelDOC`
- ✅ Easy to uninstall: `uv tool uninstall BabelDOC`

### Method 2: UV Run from Source (Recommended for Development) ⭐

Run BabelDOC directly from source without installation:

```bash
# Clone the repository (if not already done)
cd /Users/rickylo/Babel_Translate/BabelDOC

# Run directly with UV
uv run babeldoc --config config.toml --files paper.pdf
```

**Advantages:**
- ✅ No installation needed
- ✅ Always uses latest source code
- ✅ UV manages dependencies automatically
- ✅ Perfect for development and testing

### Method 3: UV Sync (For Development)

For active development with a virtual environment:

```bash
cd /Users/rickylo/Babel_Translate/BabelDOC

# Create/sync virtual environment
uv sync

# Activate virtual environment
source .venv/bin/activate

# Run babeldoc
babeldoc --config config.toml --files paper.pdf
```

---

## 🎯 Usage with OpenRouter

### Using UV Tool Install

```bash
# 1. Install BabelDOC
uv tool install --python 3.12 BabelDOC

# 2. Create config
cd /Users/rickylo/Babel_Translate/BabelDOC
cp config.toml.example config.toml
nano config.toml  # Add your OpenRouter API key
chmod 600 config.toml

# 3. Use it
babeldoc --config config.toml --files paper.pdf
```

### Using UV Run from Source

```bash
# 1. Navigate to BabelDOC directory
cd /Users/rickylo/Babel_Translate/BabelDOC

# 2. Create config (if not already done)
cp config.toml.example config.toml
nano config.toml  # Add your OpenRouter API key
chmod 600 config.toml

# 3. Run with UV
uv run babeldoc --config config.toml --files paper.pdf
```

---

## 🔧 UV Commands Reference

### Installation & Updates

```bash
# Install as tool
uv tool install --python 3.12 BabelDOC

# Upgrade to latest version
uv tool upgrade BabelDOC

# Uninstall
uv tool uninstall BabelDOC

# List installed tools
uv tool list
```

### Running from Source

```bash
# Run without installation
uv run babeldoc --help

# Run with specific Python version
uv run --python 3.12 babeldoc --help

# Run with config file
uv run babeldoc --config config.toml --files paper.pdf

# Run with environment variables
uv run --env-file .env babeldoc --files paper.pdf
```

### Development

```bash
# Sync dependencies (creates .venv)
uv sync

# Sync with optional dependencies
uv sync --extra cuda
uv sync --extra directml

# Add a new dependency
uv add package-name

# Remove a dependency
uv remove package-name

# Update all dependencies
uv lock --upgrade
```

---

## 📝 Configuration with UV

### Option 1: Config File (Recommended)

```bash
# Create config
cp config.toml.example config.toml
nano config.toml

# Use with UV tool
babeldoc --config config.toml --files paper.pdf

# Use with UV run
uv run babeldoc --config config.toml --files paper.pdf
```

### Option 2: Environment Variables with UV

```bash
# Create .env file
cp .env.example .env
nano .env

# Run with environment file
uv run --env-file .env babeldoc --files paper.pdf
```

### Option 3: Inline Environment Variables

```bash
# Set environment variables inline
uv run \
  --env OPENROUTER_API_KEY="sk-or-v1-your-key" \
  --env OPENROUTER_MODEL="anthropic/claude-3.5-sonnet" \
  babeldoc \
    --openai \
    --openai-base-url "https://openrouter.ai/api/v1" \
    --openai-api-key "$OPENROUTER_API_KEY" \
    --openai-model "$OPENROUTER_MODEL" \
    --files paper.pdf
```

---

## 🎨 Complete Examples

### Example 1: Quick Translation (UV Tool)

```bash
# One-time setup
uv tool install --python 3.12 BabelDOC
cp config.toml.example config.toml
nano config.toml  # Add API key
chmod 600 config.toml

# Use it
babeldoc --config config.toml --files paper.pdf
```

### Example 2: Development Workflow (UV Run)

```bash
# Navigate to project
cd /Users/rickylo/Babel_Translate/BabelDOC

# Test on first page
uv run babeldoc --config config.toml --files paper.pdf --pages "1"

# Full translation
uv run babeldoc --config config.toml --files paper.pdf

# Multiple files
uv run babeldoc --config config.toml \
  --files paper1.pdf \
  --files paper2.pdf
```

### Example 3: Different Models

```bash
# Using config file (edit openai-model in config.toml)
uv run babeldoc --config config.toml --files paper.pdf

# Override model from command line
uv run babeldoc --config config.toml \
  --openai-model "openai/gpt-4o-mini" \
  --files paper.pdf
```

### Example 4: Batch Processing

```bash
# Create a script: batch_translate.sh
cat > batch_translate.sh << 'EOF'
#!/bin/bash
for pdf in papers/*.pdf; do
  echo "Translating: $pdf"
  uv run babeldoc --config config.toml --files "$pdf"
done
EOF

chmod +x batch_translate.sh
./batch_translate.sh
```

---

## 🔍 Troubleshooting UV

### UV Not Found

```bash
# Install UV
curl -LsSf https://astral.sh/uv/install.sh | sh

# Or with Homebrew
brew install uv

# Verify
uv --version
```

### Python Version Issues

```bash
# Specify Python version explicitly
uv tool install --python 3.12 BabelDOC

# Or for uv run
uv run --python 3.12 babeldoc --help
```

### Cache Issues

```bash
# Clear UV cache
uv cache clean

# Reinstall
uv tool uninstall BabelDOC
uv tool install --python 3.12 BabelDOC
```

### Dependency Conflicts

```bash
# Update lock file
uv lock --upgrade

# Sync with fresh install
rm -rf .venv
uv sync
```

---

## 🚀 Performance Tips

### 1. Use UV Tool for Production

```bash
# Faster startup than uv run
uv tool install --python 3.12 BabelDOC
babeldoc --config config.toml --files paper.pdf
```

### 2. Precompile Dependencies

```bash
# For development
uv sync
source .venv/bin/activate
babeldoc --config config.toml --files paper.pdf
```

### 3. Use UV Cache

```bash
# UV automatically caches packages
# First run: downloads dependencies
# Subsequent runs: uses cache (much faster)
uv run babeldoc --config config.toml --files paper.pdf
```

---

## 📊 Comparison: UV vs Other Methods

| Feature | UV Tool | UV Run | pip install |
|---------|---------|---------|-------------|
| Speed | ⚡⚡⚡ | ⚡⚡ | ⚡ |
| Isolation | ✅ | ✅ | ❌ |
| Global access | ✅ | ❌ | ✅ |
| Development | ⚠️ | ✅ | ⚠️ |
| Easy updates | ✅ | ✅ | ⚠️ |
| Dependency management | ✅ | ✅ | ⚠️ |

**Recommendation:**
- **Production/Daily use**: `uv tool install`
- **Development/Testing**: `uv run`
- **CI/CD**: `uv run` or `uv tool install`

---

## 🎓 Advanced UV Features

### 1. Multiple Python Versions

```bash
# Install with different Python versions
uv tool install --python 3.10 BabelDOC
uv tool install --python 3.11 BabelDOC
uv tool install --python 3.12 BabelDOC

# Run with specific version
uv run --python 3.12 babeldoc --help
```

### 2. Custom Installation Location

```bash
# Install to custom location
uv tool install --python 3.12 --target ~/.local/tools BabelDOC
```

### 3. Offline Installation

```bash
# Download dependencies
uv pip compile pyproject.toml -o requirements.txt
uv pip download -r requirements.txt -d ./wheels

# Install offline (on another machine)
uv tool install --python 3.12 --find-links ./wheels BabelDOC
```

### 4. Development with Editable Install

```bash
# Install in editable mode
cd /Users/rickylo/Babel_Translate/BabelDOC
uv pip install -e .

# Or use uv sync for development
uv sync
```

---

## 📚 Additional Resources

- **UV Documentation**: https://docs.astral.sh/uv/
- **BabelDOC README**: [README.md](README.md)
- **OpenRouter Setup**: [README_OPENROUTER.md](README_OPENROUTER.md)
- **Quick Start**: [QUICKSTART.md](QUICKSTART.md)
- **Security**: [SECURITY.md](SECURITY.md)

---

## ✨ Quick Reference

```bash
# Install
uv tool install --python 3.12 BabelDOC

# Run from source
uv run babeldoc --config config.toml --files paper.pdf

# Update
uv tool upgrade BabelDOC

# Uninstall
uv tool uninstall BabelDOC

# Development
uv sync
source .venv/bin/activate

# Check version
uv --version
babeldoc --help
```

---

**UV is fast, reliable, and the recommended way to use BabelDOC!** 🚀
