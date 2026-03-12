# 📚 BabelDOC Documentation Index

Complete guide to all documentation files in this repository.

---

## 🚀 Getting Started

Start here if you're new to BabelDOC:

| Document | Purpose | Read Time |
|----------|---------|-----------|
| **[START_HERE.md](START_HERE.md)** | First-time setup guide | 5 min |
| **[QUICKSTART.md](QUICKSTART.md)** | Quick reference for common tasks | 3 min |
| **[README.md](README.md)** | Main project documentation | 10 min |

---

## 🇹🇼 Traditional Chinese Translation

Specialized guides for Traditional Chinese translation:

| Document | Purpose | Read Time |
|----------|---------|-----------|
| **[README_TC.md](README_TC.md)** | Complete Traditional Chinese guide | 10 min |
| **[SETUP_COMPLETE_TC.md](SETUP_COMPLETE_TC.md)** | TC setup details & verification | 5 min |

### Quick Start for Traditional Chinese

```bash
# 1. Read the setup guide
cat SETUP_COMPLETE_TC.md

# 2. Translate your document
./translate_to_tc.sh your_document.pdf

# 3. Get output
ls output/your_document_tc.pdf
```

---

## ⚙️ Configuration

Guides for configuring BabelDOC:

| Document | Purpose | Read Time |
|----------|---------|-----------|
| **[CONFIG_GUIDE.md](CONFIG_GUIDE.md)** | Choose & customize configs | 8 min |
| **[COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md)** | Model comparison & costs | 5 min |
| **[UV_GUIDE.md](UV_GUIDE.md)** | UV package manager guide | 5 min |

### Pre-Made Configurations

| Config File | Best For | Model | Speed |
|-------------|----------|-------|-------|
| `config-optimized-paid.toml` | General use | DeepSeek | ⚡⚡⚡ |
| `config-ultra-fast.toml` | Large batches, TC | DeepSeek | ⚡⚡⚡⚡ |
| `config-premium-quality.toml` | Best quality | Qwen 2.5 | ⚡⚡ |

---

## 🔌 OpenRouter Integration

Guides for using OpenRouter API:

| Document | Purpose | Read Time |
|----------|---------|-----------|
| **[README_OPENROUTER.md](README_OPENROUTER.md)** | Complete OpenRouter setup | 10 min |
| **[COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md)** | Model costs & recommendations | 5 min |

### Recommended Models

1. **Best Value**: `deepseek/deepseek-chat` (~$0.001/page)
2. **Best Quality**: `qwen/qwen-2.5-72b-instruct` (~$0.002/page)
3. **Premium**: `anthropic/claude-3.5-sonnet` (~$0.03/page)

---

## 🔒 Security

Security and best practices:

| Document | Purpose | Read Time |
|----------|---------|-----------|
| **[SECURITY.md](SECURITY.md)** | Security guidelines | 5 min |
| **[.github/SECURITY_CHECKLIST.md](.github/SECURITY_CHECKLIST.md)** | Security verification | 3 min |

### Security Checklist

- [ ] API keys in config files (not hardcoded)
- [ ] Config files have `chmod 600` permissions
- [ ] Config files in `.gitignore`
- [ ] No secrets in git history
- [ ] Regular API key rotation

---

## 🛠️ Scripts & Tools

Available scripts in this repository:

| Script | Purpose | Usage |
|--------|---------|-------|
| `translate_to_tc.sh` | Traditional Chinese translation | `./translate_to_tc.sh file.pdf` |
| `run_babeldoc.sh` | Run with `.env` config | `./run_babeldoc.sh file.pdf` |
| `run_babeldoc_uv.sh` | Run with UV & config | `./run_babeldoc_uv.sh file.pdf` |
| `verify_setup.sh` | Verify installation | `./verify_setup.sh` |

---

## 📖 Usage Guides

### Basic Translation

```bash
# Using config file
babeldoc --config config.toml --files paper.pdf

# Using wrapper script
./run_babeldoc.sh paper.pdf

# Traditional Chinese
./translate_to_tc.sh paper.pdf
```

### Multiple Files

```bash
babeldoc --config config.toml \
  --files paper1.pdf \
  --files paper2.pdf \
  --files paper3.pdf
```

### Specific Pages

```bash
babeldoc --config config.toml \
  --files paper.pdf \
  --pages "1-5,10,15-20"
```

---

## 🎯 Use Case Guides

### For Academic Papers

1. Read: [README_OPENROUTER.md](README_OPENROUTER.md)
2. Use: `config-premium-quality.toml`
3. Model: `qwen/qwen-2.5-72b-instruct`

### For Large Batches

1. Read: [CONFIG_GUIDE.md](CONFIG_GUIDE.md)
2. Use: `config-ultra-fast.toml`
3. Model: `deepseek/deepseek-chat`

### For Traditional Chinese

1. Read: [README_TC.md](README_TC.md)
2. Use: `translate_to_tc.sh`
3. Config: `config-ultra-fast.toml` (pre-configured)

### For Testing/Development

1. Read: [QUICKSTART.md](QUICKSTART.md)
2. Use: `config-optimized-paid.toml`
3. Model: `deepseek/deepseek-chat`

---

## 🐛 Troubleshooting

### Common Issues

| Issue | Solution | Document |
|-------|----------|----------|
| API key errors | Check config file | [SECURITY.md](SECURITY.md) |
| Model not found | Use working models | [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md) |
| Rate limits | Reduce QPS | [CONFIG_GUIDE.md](CONFIG_GUIDE.md) |
| Wrong language | Check `lang-out` | [README_TC.md](README_TC.md) |
| UV not found | Install UV | [UV_GUIDE.md](UV_GUIDE.md) |

### Debug Mode

```bash
babeldoc --config config.toml --files paper.pdf --debug
```

---

## 📊 Cost Comparison

| Model | Cost/Page | Quality | Speed | Best For |
|-------|-----------|---------|-------|----------|
| DeepSeek Chat | $0.001 | ⭐⭐⭐⭐ | ⚡⚡⚡ | General use |
| Qwen 2.5 72B | $0.002 | ⭐⭐⭐⭐⭐ | ⚡⚡⚡ | Chinese quality |
| GPT-4o Mini | $0.002 | ⭐⭐⭐⭐ | ⚡⚡⚡ | Balanced |
| Claude 3.5 | $0.03 | ⭐⭐⭐⭐⭐ | ⚡⚡ | Premium |

See [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md) for details.

---

## 🔄 Migration Guides

### From Gemini Flash to DeepSeek

The `google/gemini-flash-1.5` model is no longer reliably available. Use `deepseek/deepseek-chat` instead:

```toml
# Old (may not work)
openai-model = "google/gemini-flash-1.5"

# New (working)
openai-model = "deepseek/deepseek-chat"
```

All pre-made configs have been updated.

---

## 📝 Template Files

Configuration templates (safe to commit):

| Template | Purpose | Copy To |
|----------|---------|---------|
| `config.toml.example` | TOML config template | `config.toml` |
| `.env.example` | Environment variables template | `.env` |

**Important**: Never commit `config.toml` or `.env` (contains secrets)!

---

## 🎓 Learning Path

### Beginner (30 minutes)

1. [START_HERE.md](START_HERE.md) - Setup
2. [QUICKSTART.md](QUICKSTART.md) - First translation
3. [SECURITY.md](SECURITY.md) - Secure your setup

### Intermediate (1 hour)

4. [README_OPENROUTER.md](README_OPENROUTER.md) - OpenRouter details
5. [CONFIG_GUIDE.md](CONFIG_GUIDE.md) - Customize config
6. [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md) - Choose models

### Advanced (2 hours)

7. [README.md](README.md) - Full documentation
8. [README_TC.md](README_TC.md) - Language-specific setup
9. [UV_GUIDE.md](UV_GUIDE.md) - Advanced UV usage

---

## 🔗 External Resources

### OpenRouter

- [OpenRouter Homepage](https://openrouter.ai)
- [API Keys](https://openrouter.ai/keys)
- [Model List](https://openrouter.ai/models)
- [Activity Dashboard](https://openrouter.ai/activity)
- [Documentation](https://openrouter.ai/docs)

### BabelDOC

- [GitHub Repository](https://github.com/funstory-ai/BabelDOC)
- [Issues](https://github.com/funstory-ai/BabelDOC/issues)
- [Telegram Community](https://t.me/+Z9_SgnxmsmA5NzBl)
- [Online Service](https://app.immersivetranslate.com/babel-doc/)

### UV Package Manager

- [UV Homepage](https://github.com/astral-sh/uv)
- [UV Installation](https://github.com/astral-sh/uv#installation)
- [UV Documentation](https://github.com/astral-sh/uv#documentation)

---

## 📋 Quick Reference

### Essential Commands

```bash
# Install BabelDOC
uv tool install --python 3.12 BabelDOC

# Setup config
cp config.toml.example config.toml
nano config.toml
chmod 600 config.toml

# Translate
babeldoc --config config.toml --files paper.pdf

# Traditional Chinese
./translate_to_tc.sh paper.pdf

# Debug
babeldoc --config config.toml --files paper.pdf --debug
```

### Essential Config Options

```toml
[babeldoc]
# Language
lang-in = "en-US"
lang-out = "zh-TW"  # or zh-CN, ja-JP, etc.

# Model
openai-model = "deepseek/deepseek-chat"

# Speed
qps = 10

# Output
no-dual = true  # Only monolingual
output = "./output"
```

---

## 🆘 Getting Help

### Self-Help

1. **Search this index** for your topic
2. **Read relevant documentation**
3. **Check troubleshooting sections**
4. **Try debug mode**

### Community Help

1. **Telegram**: [Join community](https://t.me/+Z9_SgnxmsmA5NzBl)
2. **GitHub Issues**: [Report bugs](https://github.com/funstory-ai/BabelDOC/issues)
3. **Documentation**: Check all guides first

---

## ✅ Documentation Status

| Category | Status | Last Updated |
|----------|--------|--------------|
| Getting Started | ✅ Complete | 2026-03-12 |
| Traditional Chinese | ✅ Complete | 2026-03-12 |
| Configuration | ✅ Complete | 2026-03-12 |
| OpenRouter | ✅ Complete | 2026-03-12 |
| Security | ✅ Complete | 2026-03-12 |
| Troubleshooting | ✅ Complete | 2026-03-12 |

---

## 🎉 You're All Set!

Choose your path:

- **New User?** Start with [START_HERE.md](START_HERE.md)
- **Traditional Chinese?** Go to [README_TC.md](README_TC.md)
- **Configuration?** Check [CONFIG_GUIDE.md](CONFIG_GUIDE.md)
- **Models?** See [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md)

**Happy Translating!** 📄✨

---

*This index is maintained to help you navigate all BabelDOC documentation.*  
*Last updated: March 12, 2026*
