# 🇹🇼 BabelDOC Traditional Chinese Translation Guide

Complete guide for translating PDFs to Traditional Chinese (繁體中文) with custom `_tc.pdf` output naming.

---

## 🎯 Quick Start

```bash
# Translate to Traditional Chinese
./translate_to_tc.sh your_document.pdf

# Output: ./output/your_document_tc.pdf
```

**That's it!** Your PDF is now in Traditional Chinese. 🎉

---

## 📋 What You Get

### Input
- `document.pdf` (English or other language)

### Output
- `document_tc.pdf` (Traditional Chinese only, no bilingual)

### Features
- ✅ Traditional Chinese characters (繁體中文)
- ✅ Clean `_tc.pdf` naming
- ✅ Monolingual output only
- ✅ Fast processing with DeepSeek Chat
- ✅ Cost-effective (~$0.001/page)

---

## 🔧 Setup (First Time Only)

### Prerequisites
1. **UV installed** (Python package manager)
2. **OpenRouter API key** with credits
3. **BabelDOC repository** cloned

### Configuration

Your setup is already complete! The following files are configured:

#### 1. `config-ultra-fast.toml`
```toml
[babeldoc]
# Language: Traditional Chinese
lang-in = "en-US"
lang-out = "zh-TW"  # Traditional Chinese

# Model: DeepSeek Chat (reliable)
openai-model = "deepseek/deepseek-chat"

# Output: Monolingual only
no-dual = true
no-mono = false

# Performance: Ultra-fast
qps = 20
pool-max-workers = 20
```

#### 2. `translate_to_tc.sh`
Wrapper script that:
- Uses `config-ultra-fast.toml`
- Runs translation
- Automatically renames output to `_tc.pdf`

#### 3. `.env`
Contains your OpenRouter API key (already configured)

---

## 📖 Usage Examples

### Single File

```bash
./translate_to_tc.sh paper.pdf
# Output: ./output/paper_tc.pdf
```

### Multiple Files

```bash
# Translate multiple files
./translate_to_tc.sh paper1.pdf
./translate_to_tc.sh paper2.pdf
./translate_to_tc.sh paper3.pdf
```

### Batch Processing

```bash
# Translate all PDFs in current directory
for pdf in *.pdf; do
  ./translate_to_tc.sh "$pdf"
done
```

### Specific Directory

```bash
# Translate all PDFs in a folder
for pdf in /path/to/papers/*.pdf; do
  ./translate_to_tc.sh "$pdf"
done
```

---

## 💰 Cost & Performance

### Example: 8-Page Document

| Metric | Value |
|--------|-------|
| Time | ~80 seconds |
| Tokens | 20,632 |
| Cost | ~$0.003 |
| Output Size | 299KB |

### Cost Estimates

| Pages | Time | Cost (DeepSeek) |
|-------|------|-----------------|
| 10 | ~2 min | ~$0.004 |
| 25 | ~5 min | ~$0.01 |
| 50 | ~10 min | ~$0.02 |
| 100 | ~20 min | ~$0.04 |
| 500 | ~100 min | ~$0.20 |

**Much cheaper than GPT-4!** 💸

---

## 🎨 Customization

### Change Translation Model

Edit `config-ultra-fast.toml`:

```toml
# Best value (current default)
openai-model = "deepseek/deepseek-chat"

# Best quality for Chinese
openai-model = "qwen/qwen-2.5-72b-instruct"

# Premium quality
openai-model = "anthropic/claude-3.5-sonnet"

# Balanced
openai-model = "openai/gpt-4o-mini"
```

### Adjust Speed

```toml
# Faster (requires more credits)
qps = 30
pool-max-workers = 30

# Slower (more conservative)
qps = 10
pool-max-workers = 10
```

### Switch to Simplified Chinese

```toml
lang-out = "zh-CN"  # Change from zh-TW
```

Then rename the script:
```bash
cp translate_to_tc.sh translate_to_sc.sh
# Edit the script to output _sc.pdf instead
```

### Include Bilingual Output

```toml
no-dual = false  # Change from true
```

This will generate both:
- `document_tc.pdf` (Traditional Chinese only)
- `document.no_watermark.zh-TW.dual.pdf` (Bilingual)

---

## 🔍 Verification

### Check Output Language

Open the PDF and verify characters:

**Traditional Chinese (Correct):**
- 學習 (learning)
- 網絡 (network)
- 機器 (machine)
- 資訊 (information)
- 電腦 (computer)

**Simplified Chinese (Wrong):**
- 学习 (learning)
- 网络 (network)
- 机器 (machine)
- 资讯 (information)
- 电脑 (computer)

### Check File Naming

```bash
ls -lh output/
# Should show: document_tc.pdf (not document.mono.pdf)
```

---

## 🐛 Troubleshooting

### Issue: Output is in Simplified Chinese

**Check**: `config-ultra-fast.toml` has `lang-out = "zh-TW"`

```bash
grep "lang-out" config-ultra-fast.toml
# Should show: lang-out = "zh-TW"
```

### Issue: Wrong filename (not _tc.pdf)

**Solution**: The script automatically handles renaming. If it fails:

```bash
# Manual rename
cd output
mv document.no_watermark.zh-TW.mono.pdf document_tc.pdf
```

### Issue: Translation failed

**Check logs** for errors:

```bash
# Run with debug mode
uv run babeldoc --config config-ultra-fast.toml --files test.pdf --debug
```

Common causes:
- Invalid API key
- Insufficient credits
- Network issues
- Model unavailable

### Issue: "No module named babeldoc"

**Solution**: Script uses `uv run babeldoc` which handles this automatically.

If still fails:
```bash
# Reinstall BabelDOC
uv sync
```

### Issue: Slow translation

**Solutions**:

1. Increase QPS (requires more credits):
```toml
qps = 30
```

2. Use faster model:
```toml
openai-model = "openai/gpt-4o-mini"
```

3. Split large documents:
```toml
max-pages-per-part = 30
```

---

## 📊 Model Comparison

| Model | Cost/Page | Quality | Speed | Best For |
|-------|-----------|---------|-------|----------|
| `deepseek/deepseek-chat` ⭐ | $0.001 | ⭐⭐⭐⭐ | ⚡⚡⚡ | General use |
| `qwen/qwen-2.5-72b-instruct` 💎 | $0.002 | ⭐⭐⭐⭐⭐ | ⚡⚡⚡ | Chinese quality |
| `openai/gpt-4o-mini` | $0.002 | ⭐⭐⭐⭐ | ⚡⚡⚡ | Balanced |
| `anthropic/claude-3.5-sonnet` | $0.03 | ⭐⭐⭐⭐⭐ | ⚡⚡ | Premium |

**Recommendation**: Stick with `deepseek/deepseek-chat` for best value.

---

## 🎓 Advanced Usage

### Custom Glossary for Technical Terms

```bash
# Create glossary
cat > tech_glossary.csv << EOF
source,target,tgt_lng
neural network,神經網絡,zh-TW
machine learning,機器學習,zh-TW
deep learning,深度學習,zh-TW
artificial intelligence,人工智慧,zh-TW
EOF

# Use it
uv run babeldoc \
  --config config-ultra-fast.toml \
  --glossary-files tech_glossary.csv \
  --files paper.pdf
```

### Translate Specific Pages Only

```bash
# First 5 pages
uv run babeldoc \
  --config config-ultra-fast.toml \
  --files paper.pdf \
  --pages "1-5"

# Pages 1, 3, 5-10
uv run babeldoc \
  --config config-ultra-fast.toml \
  --files paper.pdf \
  --pages "1,3,5-10"
```

### Split Large Documents

For documents over 100 pages:

```toml
# In config-ultra-fast.toml
max-pages-per-part = 30
```

This automatically:
1. Splits document into 30-page parts
2. Translates each part
3. Merges back into single PDF

---

## 🔒 Security

### Protect Your API Key

```bash
# Secure config file
chmod 600 config-ultra-fast.toml

# Never commit to git
git status
# Should NOT show config-ultra-fast.toml
```

### Rotate API Keys Regularly

1. Generate new key at [OpenRouter](https://openrouter.ai/keys)
2. Update `config-ultra-fast.toml`
3. Delete old key

---

## 📚 Related Documentation

- [SETUP_COMPLETE_TC.md](SETUP_COMPLETE_TC.md) - Setup details
- [CONFIG_GUIDE.md](CONFIG_GUIDE.md) - Configuration options
- [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md) - Model comparison
- [QUICKSTART.md](QUICKSTART.md) - Quick start guide
- [SECURITY.md](SECURITY.md) - Security best practices

---

## 💡 Tips & Best Practices

### 1. Test First Page

Always test on first page before full translation:

```bash
uv run babeldoc \
  --config config-ultra-fast.toml \
  --files paper.pdf \
  --pages "1"
```

### 2. Monitor Costs

Check your usage at [OpenRouter Activity](https://openrouter.ai/activity)

### 3. Batch Similar Documents

Process similar documents together for better term consistency.

### 4. Use Glossaries

For technical papers, create glossaries to ensure consistent terminology.

### 5. Quality vs Speed

- **Draft**: Use `deepseek/deepseek-chat`
- **Final**: Use `qwen/qwen-2.5-72b-instruct`

---

## 🆘 Getting Help

### Documentation
- Check this guide first
- Read [SETUP_COMPLETE_TC.md](SETUP_COMPLETE_TC.md)
- Review [CONFIG_GUIDE.md](CONFIG_GUIDE.md)

### Community
- [Telegram](https://t.me/+Z9_SgnxmsmA5NzBl)
- [GitHub Issues](https://github.com/funstory-ai/BabelDOC/issues)

### Common Questions

**Q: Can I translate to other languages?**  
A: Yes! Change `lang-out` in config. See [supported languages](https://funstory-ai.github.io/BabelDOC/supported_languages/).

**Q: How do I get Simplified Chinese instead?**  
A: Change `lang-out = "zh-CN"` in config.

**Q: Can I translate from Chinese to English?**  
A: Yes! Set `lang-in = "zh-TW"` and `lang-out = "en-US"`.

**Q: Is my API key secure?**  
A: Yes, if you `chmod 600` your config and don't commit it to git.

---

## ✅ Quick Checklist

Before translating:

- [ ] API key configured
- [ ] Config file secured (`chmod 600`)
- [ ] Sufficient OpenRouter credits
- [ ] Test on first page
- [ ] Output directory exists

---

## 🎉 You're Ready!

Start translating to Traditional Chinese:

```bash
./translate_to_tc.sh your_document.pdf
```

**Output**: `./output/your_document_tc.pdf` 🇹🇼

---

**Happy Translating!** 📄✨

*Last updated: March 12, 2026*
