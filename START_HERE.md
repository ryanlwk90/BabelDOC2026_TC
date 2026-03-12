# 🚀 START HERE - BabelDOC with OpenRouter

**Welcome!** This guide will get you translating PDFs in 5 minutes.

---

## 📋 What You Need

1. **OpenRouter Account** - Sign up at [openrouter.ai](https://openrouter.ai)
2. **API Key** - Get it from [openrouter.ai/keys](https://openrouter.ai/keys)
3. **Credits** - Add $5-10 to start (very affordable!)
4. **UV** - Fast Python package manager (recommended)

---

## ⚡ Quick Start (5 Minutes)

### Step 1: Install UV
```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
# Restart your terminal after installation
```

### Step 2: Setup Configuration
```bash
cd BabelDOC

# Copy environment template
cp .env.example .env

# Edit and add your API key
nano .env
# Change: OPENROUTER_API_KEY=sk-or-v1-YOUR_KEY_HERE
# To your actual key from openrouter.ai/keys

# Secure the file
chmod 600 .env
```

### Step 3: Test It
```bash
# Test on first page only
./run_babeldoc_uv.sh your_paper.pdf --pages "1"
```

### Step 4: Translate Full Document
```bash
./run_babeldoc_uv.sh your_paper.pdf
```

**Done!** Your translated PDF will be in `./output/`

---

## 🎯 What You Get

- **Input:** `paper.pdf` (English)
- **Output:** `paper.zh-CN.mono.pdf` (Chinese translation only)
- **Also:** `paper.zh-CN.dual.pdf` (side-by-side bilingual)

---

## 💰 How Much Does It Cost?

Using the default **DeepSeek Chat** model:

| Pages | Cost | Time |
|-------|------|------|
| 10 pages | ~$0.01 | ~2 min |
| 50 pages | ~$0.05 | ~10 min |
| 100 pages | ~$0.10 | ~20 min |

**Much cheaper than GPT-4!** 💸

---

## 🔧 Common Customizations

### Traditional Chinese Instead of Simplified
Edit `.env`:
```bash
LANG_OUT=zh-TW  # Change from zh-CN to zh-TW
```

### Only Monolingual PDF (No Dual)
Edit `.env`:
```bash
NO_DUAL=true  # Add this line
```

### Faster Translation (Requires $10+ credits)
Edit `.env`:
```bash
QPS=10  # Change from 4 to 10
```

### Best Value Model (Recommended)
Edit `.env`:
```bash
OPENROUTER_MODEL=deepseek/deepseek-chat
```

### Best Quality Model for Chinese
Edit `.env`:
```bash
OPENROUTER_MODEL=qwen/qwen-2.5-72b-instruct
```

### Premium Quality
Edit `.env`:
```bash
OPENROUTER_MODEL=anthropic/claude-3.5-sonnet
```

---

## 📚 Next Steps

### For More Control
Use a config file instead of `.env`:
```bash
cp config-optimized-paid.toml config.toml
nano config.toml  # Add your API key
chmod 600 config.toml
uv run babeldoc --config config.toml --files paper.pdf
```

### Choose Your Speed/Cost/Quality Balance
See **[CONFIG_GUIDE.md](CONFIG_GUIDE.md)** for 3 pre-made configs:
- **Optimized** (recommended): Best value
- **Ultra-Fast**: Fastest & cheapest
- **Premium**: Best quality

### Learn About Models
See **[COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md)** for detailed comparison.

### Security Best Practices
See **[SECURITY.md](SECURITY.md)** for security guidelines.

---

## 🆘 Troubleshooting

### "UV not found"
```bash
# Install UV
curl -LsSf https://astral.sh/uv/install.sh | sh

# Or with Homebrew
brew install uv
```

### "API key invalid"
- Check your key at [openrouter.ai/keys](https://openrouter.ai/keys)
- Make sure you copied it correctly to `.env`
- No spaces before or after the key

### "Rate limit error"
- You need more credits: [openrouter.ai/credits](https://openrouter.ai/credits)
- Or reduce QPS in `.env`: `QPS=2`

### "Translation quality poor"
- Try a better model: `OPENROUTER_MODEL=qwen/qwen-2.5-72b-instruct`
- See [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md) for options

---

## 📖 Full Documentation

| Guide | When to Read |
|-------|--------------|
| **START_HERE.md** (this file) | First time setup |
| **[QUICKSTART.md](QUICKSTART.md)** | Quick reference |
| **[README_OPENROUTER.md](README_OPENROUTER.md)** | Detailed OpenRouter setup |
| **[CONFIG_GUIDE.md](CONFIG_GUIDE.md)** | Choose best config |
| **[COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md)** | Model comparison |
| **[UV_GUIDE.md](UV_GUIDE.md)** | UV package manager |
| **[SECURITY.md](SECURITY.md)** | Security practices |

---

## ✅ Verify Your Setup

Run the verification script:
```bash
./verify_setup.sh
```

This checks:
- ✅ Template files exist
- ✅ Documentation complete
- ✅ `.gitignore` protects secrets
- ✅ UV installed
- ✅ Python version

---

## 🎉 You're Ready!

Start translating:
```bash
./run_babeldoc_uv.sh your_paper.pdf
```

**Happy translating!** 🚀📄🌍

---

## 💡 Pro Tips

1. **Test first page**: Always use `--pages "1"` to test before full translation
2. **Monitor costs**: Check usage at [openrouter.ai/activity](https://openrouter.ai/activity)
3. **Batch processing**: Translate multiple files at once
4. **Save money**: Use `google/gemini-flash-1.5` for drafts, premium models for finals
5. **Speed up**: Increase QPS if you have more credits

---

*Need help? Check the other guides or open an issue on GitHub.*
