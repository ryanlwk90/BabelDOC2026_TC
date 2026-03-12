# 🚀 BabelDOC with OpenRouter - Complete Setup Guide

## ✅ Security Review Completed

**Status**: ✅ **SECURE** - No security issues found  
**Date**: March 12, 2025  
**Reviewed**: API key handling, logging, exception handling, git history

### Security Highlights
- ✅ API keys are **never logged** to console or files
- ✅ No print statements expose credentials
- ✅ Exception handling doesn't leak secrets
- ✅ No hardcoded credentials in codebase
- ✅ Proper `.gitignore` configuration
- ✅ Clean git history (no leaked secrets)

---

## 📋 What's Been Set Up For You

I've created the following secure configuration files:

| File | Purpose | Commit to Git? |
|------|---------|----------------|
| `config.toml.example` | Template for TOML config | ✅ Yes |
| `.env.example` | Template for environment variables | ✅ Yes |
| `run_babeldoc.sh` | Shell script wrapper | ✅ Yes |
| `SECURITY.md` | Security guidelines | ✅ Yes |
| `QUICKSTART.md` | Quick start guide | ✅ Yes |
| `.gitignore` | Updated with security rules | ✅ Yes |
| `config.toml` | Your actual config (create this) | ❌ **NO** |
| `.env` | Your actual secrets (create this) | ❌ **NO** |

---

## 🎯 Quick Start (Choose One Method)

### Method 1: TOML Config File (Recommended) ⭐

**Best for**: Most users, simple setup, all features

```bash
# 1. Copy the template
cp config.toml.example config.toml

# 2. Edit with your OpenRouter API key
nano config.toml
# Replace: sk-or-v1-YOUR_OPENROUTER_API_KEY_HERE
# With your actual key from: https://openrouter.ai/keys

# 3. Secure the file (IMPORTANT!)
chmod 600 config.toml

# 4. Verify it's secure
ls -la config.toml
# Should show: -rw------- (owner read/write only)

# 5. Use it!
babeldoc --config config.toml --files your-document.pdf
```

### Method 2: Environment Variables

**Best for**: CI/CD, production, multiple environments

```bash
# 1. Copy the template
cp .env.example .env

# 2. Edit with your API key
nano .env

# 3. Secure the file
chmod 600 .env

# 4. Use the wrapper script
./run_babeldoc.sh your-document.pdf
```

### Method 3: Direct Command Line

**Best for**: One-off translations, testing

```bash
babeldoc \
  --openai \
  --openai-base-url "https://openrouter.ai/api/v1" \
  --openai-api-key "sk-or-v1-YOUR_KEY" \
  --openai-model "anthropic/claude-3.5-sonnet" \
  --files document.pdf
```

---

## 🎨 Example Configurations

### For Academic Papers (High Quality)

```toml
[babeldoc]
openai = true
openai-base-url = "https://openrouter.ai/api/v1"
openai-api-key = "sk-or-v1-YOUR_KEY"
openai-model = "anthropic/claude-3.5-sonnet"
lang-in = "en-US"
lang-out = "zh-CN"
qps = 4
output = "./translated_papers"
watermark-output-mode = "no_watermark"
```

### For Quick Testing (Economical)

```toml
[babeldoc]
openai = true
openai-base-url = "https://openrouter.ai/api/v1"
openai-api-key = "sk-or-v1-YOUR_KEY"
openai-model = "openai/gpt-4o-mini"
lang-in = "en-US"
lang-out = "zh-CN"
qps = 6
output = "./test_output"
```

### For Large Documents (Split Processing)

```toml
[babeldoc]
openai = true
openai-base-url = "https://openrouter.ai/api/v1"
openai-api-key = "sk-or-v1-YOUR_KEY"
openai-model = "anthropic/claude-3.5-sonnet"
lang-in = "en-US"
lang-out = "zh-CN"
qps = 4
max-pages-per-part = 30
output = "./large_docs"
```

---

## 🌟 Recommended Models (Most Cost-Effective)

| Model | Best For | Cost/Page* | Quality | Speed |
|-------|----------|-----------|---------|-------|
| `deepseek/deepseek-chat` ⭐ | **Best value overall** | $0.001 | ⭐⭐⭐⭐ | ⚡⚡⚡ |
| `qwen/qwen-2.5-72b-instruct` 💎 | High quality, Chinese | $0.002 | ⭐⭐⭐⭐⭐ | ⚡⚡⚡ |
| `meta-llama/llama-3.1-70b-instruct` | Popular open-source | $0.002 | ⭐⭐⭐⭐ | ⚡⚡⚡ |
| `openai/gpt-4o-mini` | Balanced | $0.002 | ⭐⭐⭐⭐ | ⚡⚡⚡ |
| `anthropic/claude-3-haiku` | Fast premium | $0.005 | ⭐⭐⭐⭐ | ⚡⚡⚡ |
| `mistralai/mistral-large-2407` | Premium quality | $0.015 | ⭐⭐⭐⭐⭐ | ⚡⚡⚡ |
| `anthropic/claude-3.5-sonnet` | Best quality | $0.03 | ⭐⭐⭐⭐⭐ | ⚡⚡ |

*Estimated per typical page. **See [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md) for detailed comparison.**

💡 **Our Recommendation**: Use `deepseek/deepseek-chat` for best value and reliability.

⚠️ **Note**: Some models like `google/gemini-flash-1.5` may not be available on all OpenRouter accounts. Check [OpenRouter Models](https://openrouter.ai/models) for current availability.

Full model list: https://openrouter.ai/models

---

## 🔒 Security Checklist

Before you start, verify:

- [ ] Copied `config.toml.example` to `config.toml`
- [ ] Added your real API key to `config.toml`
- [ ] Set permissions: `chmod 600 config.toml`
- [ ] Verified `config.toml` is in `.gitignore`
- [ ] Never committed `config.toml` to git
- [ ] Read `SECURITY.md` for best practices

---

## 📖 Usage Examples

### Basic Translation

```bash
babeldoc --config config.toml --files paper.pdf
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

### With Custom Glossary

```bash
# Create glossary
echo "source,target,tgt_lng" > tech_terms.csv
echo "neural network,神经网络,zh-CN" >> tech_terms.csv
echo "machine learning,机器学习,zh-CN" >> tech_terms.csv

# Use it
babeldoc --config config.toml \
  --glossary-files tech_terms.csv \
  --files paper.pdf
```

### Debug Mode

```bash
babeldoc --config config.toml \
  --debug \
  --files paper.pdf
```

---

## 🐛 Troubleshooting

### "API key not found" Error

```bash
# Check your config
cat config.toml | grep api-key

# Make sure it starts with: sk-or-v1-
```

### Rate Limit Errors

```toml
# Reduce QPS in config.toml
qps = 2
```

### PDF Compatibility Issues

```toml
# Enable compatibility mode
enhance-compatibility = true
```

### Permission Denied

```bash
# Fix file permissions
chmod 600 config.toml
chmod +x run_babeldoc.sh
```

---

## 💡 Pro Tips

1. **Test First**: Try translating 1-2 pages before processing entire documents
   ```bash
   babeldoc --config config.toml --files paper.pdf --pages "1-2"
   ```

2. **Use Cheaper Models for Testing**: Switch to `gpt-4o-mini` or `deepseek-chat` for initial tests

3. **Split Large Documents**: Use `max-pages-per-part = 30` for documents over 50 pages

4. **Create Glossaries**: For technical papers, create custom glossaries for domain-specific terms

5. **Monitor Costs**: Check your OpenRouter dashboard regularly: https://openrouter.ai/activity

---

## 📚 Additional Resources

- **Quick Start**: See [QUICKSTART.md](QUICKSTART.md)
- **Security Guide**: See [SECURITY.md](SECURITY.md)
- **Main README**: See [README.md](README.md)
- **OpenRouter Docs**: https://openrouter.ai/docs
- **Model Comparison**: https://openrouter.ai/models
- **Community**: https://t.me/+Z9_SgnxmsmA5NzBl

---

## 🎓 What's Next?

1. **Get your API key**: https://openrouter.ai/keys
2. **Create your config**: `cp config.toml.example config.toml`
3. **Add your key**: `nano config.toml`
4. **Secure it**: `chmod 600 config.toml`
5. **Translate**: `babeldoc --config config.toml --files paper.pdf`

---

## ⚠️ Important Reminders

### ✅ DO:
- Keep `config.toml` and `.env` private (chmod 600)
- Use template files (`.example`) for sharing
- Rotate API keys regularly
- Test on small documents first
- Monitor your API usage and costs

### ❌ DON'T:
- Commit `config.toml` or `.env` to git
- Share your API keys publicly
- Use production keys for testing
- Process very large documents without splitting
- Ignore rate limits

---

## 🆘 Need Help?

1. **Check the docs**: [QUICKSTART.md](QUICKSTART.md) and [SECURITY.md](SECURITY.md)
2. **Search issues**: https://github.com/funstory-ai/BabelDOC/issues
3. **Ask the community**: https://t.me/+Z9_SgnxmsmA5NzBl
4. **Report bugs**: https://github.com/funstory-ai/BabelDOC/issues/new

---

## ✨ You're All Set!

Everything is configured securely. Just add your API key and start translating! 🚀

```bash
# Quick start with UV (recommended)
uv tool install --python 3.12 BabelDOC && \
cp config.toml.example config.toml && \
nano config.toml && \
chmod 600 config.toml && \
babeldoc --config config.toml --files your-paper.pdf

# Or run from source without installation
cp config.toml.example config.toml && \
nano config.toml && \
chmod 600 config.toml && \
uv run babeldoc --config config.toml --files your-paper.pdf
```

**Happy translating!** 📄✨
