# ✅ BabelDOC Traditional Chinese Setup Complete

**Date**: March 12, 2026  
**Configuration**: Traditional Chinese Translation with `_tc.pdf` Output

---

## 🎯 What's Been Configured

### 1. **Translation Settings**
- **Input Language**: English (en-US)
- **Output Language**: **Traditional Chinese (zh-TW)** ✨
- **Output Format**: Monolingual PDF only (no dual-language)
- **Output Naming**: `xxx_tc.pdf` (instead of `xxx.mono.pdf`)

### 2. **Model Configuration**
- **Translation Model**: `deepseek/deepseek-chat` (working, cost-effective)
- **Term Extraction**: `deepseek/deepseek-chat`
- **API Provider**: OpenRouter
- **Performance**: QPS=20 (ultra-fast mode)

### 3. **Files Created**

| File | Purpose | Status |
|------|---------|--------|
| `config-ultra-fast.toml` | Traditional Chinese config | ✅ Updated |
| `translate_to_tc.sh` | Wrapper script for TC translation | ✅ Created |
| `.env` | API credentials | ✅ Configured |

---

## 🚀 How to Use

### Quick Translation

```bash
./translate_to_tc.sh your_document.pdf
```

**Result**: `./output/your_document_tc.pdf` (Traditional Chinese)

### What Happens

1. Reads `your_document.pdf`
2. Translates to Traditional Chinese using DeepSeek Chat
3. Generates monolingual PDF only
4. Automatically renames to `your_document_tc.pdf`

---

## ⚙️ Configuration Details

### Model: DeepSeek Chat

```toml
openai-model = "deepseek/deepseek-chat"
openai-term-extraction-model = "deepseek/deepseek-chat"
```

**Why DeepSeek?**
- ✅ Works reliably on OpenRouter
- ✅ Cost-effective (~$0.14/M tokens)
- ✅ Good quality for Chinese translation
- ✅ Fast processing

**Note**: `google/gemini-flash-1.5` was causing 404 errors and has been replaced.

### Language Settings

```toml
lang-in = "en-US"
lang-out = "zh-TW"  # Traditional Chinese
```

### Output Control

```toml
no-dual = true   # Only generate monolingual PDF
no-mono = false  # Generate monolingual PDF
```

### Performance

```toml
qps = 20                    # 20 concurrent API calls
pool-max-workers = 20       # 20 translation workers
term-pool-max-workers = 20  # 20 term extraction workers
```

**Requirements**: $20+ in OpenRouter credits for QPS=20

---

## 📊 Performance & Cost

### Example: 8-page Document (somatosensory.pdf)

- **Time**: ~80 seconds
- **Tokens**: 20,632 total
  - Prompt: 17,194
  - Completion: 3,438
  - Term extraction: 6,455
- **Cost**: ~$0.003 (DeepSeek Chat)
- **Output**: 299KB PDF

### Cost Estimates

| Pages | Time | Cost (DeepSeek) |
|-------|------|-----------------|
| 10 | ~2 min | ~$0.004 |
| 50 | ~10 min | ~$0.02 |
| 100 | ~20 min | ~$0.04 |

---

## 🔧 Script Details: `translate_to_tc.sh`

### Features

- ✅ Uses `uv run babeldoc` for compatibility
- ✅ Reads `config-ultra-fast.toml` automatically
- ✅ Handles BabelDOC's actual output naming (e.g., `xxx.no_watermark.zh-TW.mono.pdf`)
- ✅ Automatically renames to `xxx_tc.pdf`
- ✅ Error checking and colored output
- ✅ Executable permissions set

### How It Works

```bash
#!/bin/bash
# 1. Runs BabelDOC with config
uv run babeldoc --config config-ultra-fast.toml --files input.pdf

# 2. Finds generated mono PDF (handles various naming patterns)
MONO_PDF=$(find ./output -name "input*.mono.pdf" -type f | head -1)

# 3. Renames to _tc.pdf
mv "$MONO_PDF" ./output/input_tc.pdf
```

---

## 🎨 Alternative Models

If you want to try different models, edit `config-ultra-fast.toml`:

### For Lowest Cost & Fastest Speed

```toml
# Note: Check OpenRouter for current working Gemini models
openai-model = "google/gemini-2.0-flash-exp"
```

### For Best Quality (Chinese)

```toml
openai-model = "qwen/qwen-2.5-72b-instruct"
# Cost: ~$0.002/page
```

### For Premium Quality

```toml
openai-model = "anthropic/claude-3.5-sonnet"
# Cost: ~$0.03/page
```

See [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md) for full comparison.

---

## 🌍 Language Variants

### Switch to Simplified Chinese

Edit `config-ultra-fast.toml`:

```toml
lang-out = "zh-CN"  # Change from zh-TW
```

### Other Languages

```toml
lang-out = "ja-JP"  # Japanese
lang-out = "ko-KR"  # Korean
lang-out = "es-ES"  # Spanish
```

---

## 📝 Example Usage

### Single File

```bash
./translate_to_tc.sh research_paper.pdf
# Output: ./output/research_paper_tc.pdf
```

### Multiple Files (Manual)

```bash
./translate_to_tc.sh paper1.pdf
./translate_to_tc.sh paper2.pdf
./translate_to_tc.sh paper3.pdf
```

### Batch Processing

```bash
for pdf in *.pdf; do
  ./translate_to_tc.sh "$pdf"
done
```

---

## 🔍 Verification

### Check Output

```bash
ls -lh output/
# Should show: xxx_tc.pdf files
```

### Verify Traditional Chinese

Open the PDF and check:
- Characters should be Traditional Chinese (繁體中文)
- Not Simplified Chinese (简体中文)

Example differences:
- Traditional: 學習、網絡、機器
- Simplified: 学习、网络、机器

---

## 🐛 Troubleshooting

### Issue: "No module named babeldoc"

**Solution**: Script now uses `uv run babeldoc` (fixed)

### Issue: "No endpoints found for google/gemini-flash-1.5"

**Solution**: Config now uses `deepseek/deepseek-chat` (fixed)

### Issue: "403 Forbidden" or Network Errors

**Solution**: Ensure you have internet access for OpenRouter API

### Issue: Output is in Simplified Chinese

**Solution**: Verify `config-ultra-fast.toml` has `lang-out = "zh-TW"`

### Issue: Wrong Output Filename

**Solution**: Script now handles all BabelDOC naming patterns automatically

---

## 📚 Related Documentation

- [QUICKSTART.md](QUICKSTART.md) - Quick start guide
- [README_OPENROUTER.md](README_OPENROUTER.md) - OpenRouter setup
- [CONFIG_GUIDE.md](CONFIG_GUIDE.md) - Configuration options
- [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md) - Model comparison
- [SECURITY.md](SECURITY.md) - Security best practices

---

## ✅ Setup Checklist

- [x] API key configured in `config-ultra-fast.toml`
- [x] Language set to Traditional Chinese (zh-TW)
- [x] Model changed to working `deepseek/deepseek-chat`
- [x] Output set to monolingual only
- [x] Script created: `translate_to_tc.sh`
- [x] Script made executable
- [x] Tested successfully on sample PDF
- [x] Output renamed to `_tc.pdf` format

---

## 🎉 You're All Set!

Start translating to Traditional Chinese:

```bash
./translate_to_tc.sh your_document.pdf
```

**Output**: `./output/your_document_tc.pdf` 🇹🇼

---

**Happy Translating!** 📄✨
