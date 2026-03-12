# BabelDOC Quick Start Guide with OpenRouter

## 🚀 Setup (5 minutes)

### Step 0: Install BabelDOC with UV (Recommended)

```bash
# Install BabelDOC as a global tool
uv tool install --python 3.12 BabelDOC

# Verify installation
babeldoc --help
```

**Alternative**: Use `uv run babeldoc` to run from source without installation.

### Step 1: Get Your OpenRouter API Key

1. Visit [OpenRouter](https://openrouter.ai/keys)
2. Sign up or log in
3. Create a new API key
4. Copy the key (starts with `sk-or-v1-`)

### Step 2: Choose Your Setup Method

#### Method A: TOML Config File (Recommended) ⭐

```bash
# 1. Copy the template
cp config.toml.example config.toml

# 2. Edit with your API key
nano config.toml
# Replace: sk-or-v1-YOUR_OPENROUTER_API_KEY_HERE
# With your actual key

# 3. Secure the file
chmod 600 config.toml

# 4. Done! Use it:
babeldoc --config config.toml --files document.pdf
```

#### Method B: Environment Variables + Shell Script

```bash
# 1. Copy the template
cp .env.example .env

# 2. Edit with your API key
nano .env
# Replace: sk-or-v1-YOUR_OPENROUTER_API_KEY_HERE
# With your actual key

# 3. Secure the file
chmod 600 .env

# 4. Make script executable
chmod +x run_babeldoc.sh

# 5. Done! Use it:
./run_babeldoc.sh document.pdf
```

## 📖 Usage Examples

### Basic Translation

```bash
# Using config file
babeldoc --config config.toml --files paper.pdf

# Using shell script
./run_babeldoc.sh paper.pdf
```

### Multiple Files

```bash
babeldoc --config config.toml \
  --files paper1.pdf \
  --files paper2.pdf \
  --files paper3.pdf
```

### Translate Specific Pages

```bash
babeldoc --config config.toml \
  --files paper.pdf \
  --pages "1-5,10,15-20"
```

### Different Models

Edit your `config.toml` and change the model:

```toml
# Best value (recommended for most users) ⭐
openai-model = "deepseek/deepseek-chat"

# High quality for Chinese
openai-model = "qwen/qwen-2.5-72b-instruct"

# Popular open-source
openai-model = "meta-llama/llama-3.1-70b-instruct"

# Balanced
openai-model = "openai/gpt-4o-mini"

# Premium quality
openai-model = "anthropic/claude-3.5-sonnet"

# Note: google/gemini-flash-1.5 may not be available on all OpenRouter accounts
# Check https://openrouter.ai/models for current model availability
```

**💰 Cost Comparison**: See [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md) for detailed pricing and recommendations.

All models: https://openrouter.ai/models

### Different Languages

```toml
# English to Chinese (default)
lang-in = "en-US"
lang-out = "zh-CN"

# English to Japanese
lang-in = "en-US"
lang-out = "ja-JP"

# Chinese to English
lang-in = "zh-CN"
lang-out = "en-US"
```

## 🎯 Common Options

### Output Control

```toml
# Output directory
output = "./translated_pdfs"

# Only translated pages (no bilingual)
no-dual = true

# Only bilingual (no monolingual)
no-mono = true

# No watermark
watermark-output-mode = "no_watermark"
```

### Performance Tuning

```toml
# Increase rate limit (if your API allows)
qps = 10

# Split large documents
max-pages-per-part = 50
```

### Compatibility Options

```toml
# If you have PDF compatibility issues
enhance-compatibility = true

# Or enable individual options
skip-clean = true
dual-translate-first = true
disable-rich-text-translate = true
```

## 🔧 Troubleshooting

### "API key not found" Error

```bash
# Check your config file
cat config.toml | grep api-key

# Make sure the key starts with: sk-or-v1-
```

### Rate Limit Errors

```toml
# Reduce QPS in config.toml
qps = 2
```

### PDF Compatibility Issues

```toml
# Try compatibility mode
enhance-compatibility = true
```

### Large Files

```toml
# Split into smaller parts
max-pages-per-part = 30
```

## 📊 Cost Estimation

Approximate costs per page (varies by model):

| Model | Cost/Page | Quality | Speed |
|-------|-----------|---------|-------|
| deepseek/deepseek-chat | $0.001 | Good | Fast |
| openai/gpt-4o-mini | $0.002 | Good | Fast |
| anthropic/claude-3.5-sonnet | $0.01 | Excellent | Medium |
| openai/gpt-4o | $0.02 | Excellent | Medium |

*Estimates for typical academic papers. Actual costs vary by content.*

## 🔒 Security Reminders

✅ **DO:**
- Keep `config.toml` and `.env` private (chmod 600)
- Use template files for sharing
- Rotate API keys regularly

❌ **DON'T:**
- Commit `config.toml` or `.env` to git
- Share your API keys
- Use production keys for testing

## 🆘 Getting Help

1. **Documentation**: Check [README.md](README.md)
2. **Security**: Read [SECURITY.md](SECURITY.md)
3. **Issues**: [GitHub Issues](https://github.com/funstory-ai/BabelDOC/issues)
4. **Community**: [Telegram](https://t.me/+Z9_SgnxmsmA5NzBl)

## 🎓 Advanced Usage

### Custom Glossary

```bash
# Create glossary CSV
echo "source,target,tgt_lng" > glossary.csv
echo "neural network,神经网络,zh-CN" >> glossary.csv
echo "machine learning,机器学习,zh-CN" >> glossary.csv

# Use it
babeldoc --config config.toml \
  --glossary-files glossary.csv \
  --files paper.pdf
```

### Debug Mode

```bash
# Enable debug logging
babeldoc --config config.toml \
  --debug \
  --files paper.pdf
```

### Custom System Prompt

```toml
# In config.toml
custom-system-prompt = "You are a professional academic translator specializing in computer science."
```

## ✨ Tips for Best Results

1. **Use high-quality models** for academic papers
2. **Enable glossaries** for technical terms
3. **Split large documents** for better reliability
4. **Test on a few pages first** before processing entire documents
5. **Keep your API key secure** - never commit to git!

---

**Ready to translate?** 🚀

```bash
# Quick start
cp config.toml.example config.toml
nano config.toml  # Add your API key
chmod 600 config.toml
babeldoc --config config.toml --files your-paper.pdf
```
