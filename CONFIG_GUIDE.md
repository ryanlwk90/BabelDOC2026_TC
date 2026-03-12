# 📋 BabelDOC Configuration Guide for Paid OpenRouter Users

## 🎯 Pre-Made Configurations

We've created 3 optimized configurations for different use cases:

| Config File | Best For | Speed | Cost | Quality |
|-------------|----------|-------|------|---------|
| **config-optimized-paid.toml** ⭐ | Most users | ⚡⚡⚡ | 💰 | ⭐⭐⭐⭐ |
| **config-ultra-fast.toml** | Large batches | ⚡⚡⚡⚡ | 💰 | ⭐⭐⭐⭐ |
| **config-premium-quality.toml** | Academic papers | ⚡⚡ | 💰💰 | ⭐⭐⭐⭐⭐ |

---

## 1️⃣ Optimized Config (Recommended) ⭐

**File**: `config-optimized-paid.toml`

**Features:**
- Model: DeepSeek Chat (best value)
- QPS: 10 (requires $10+ credits)
- Cost: ~$0.001 per page
- Speed: 2.5x faster than default

**Use this for:**
- General translation tasks
- Academic papers
- Technical documents
- Daily use

**Setup:**
```bash
cp config-optimized-paid.toml config.toml
nano config.toml  # Add your API key
chmod 600 config.toml
babeldoc --config config.toml --files paper.pdf
```

---

## 2️⃣ Ultra-Fast Config

**File**: `config-ultra-fast.toml`

**Features:**
- Model: DeepSeek Chat (reliable & cost-effective)
- QPS: 20 (requires $20+ credits)
- Cost: ~$0.001 per page
- Speed: 5x faster than default

**Use this for:**
- Large batches (100+ pages)
- Time-sensitive translations
- Testing and development
- Traditional Chinese translation (configured)

**Note**: This config is optimized for Traditional Chinese (zh-TW) output with automatic `_tc.pdf` naming via the `translate_to_tc.sh` script.

**Setup:**
```bash
cp config-ultra-fast.toml config.toml
nano config.toml  # Add your API key
chmod 600 config.toml
babeldoc --config config.toml --files paper.pdf
```

---

## 3️⃣ Premium Quality Config

**File**: `config-premium-quality.toml`

**Features:**
- Model: Qwen 2.5 72B (excellent quality)
- QPS: 10 (requires $10+ credits)
- Cost: ~$0.002 per page
- Quality: Best for Chinese translations

**Use this for:**
- Academic publications
- Professional documents
- When quality matters most
- Chinese language translations

**Setup:**
```bash
cp config-premium-quality.toml config.toml
nano config.toml  # Add your API key
chmod 600 config.toml
babeldoc --config config.toml --files paper.pdf
```

---

## 🔧 Customization Guide

### Adjust Speed (QPS)

Your credit balance determines maximum safe QPS:

```toml
# $5 credits
qps = 5
pool-max-workers = 5

# $10 credits (recommended)
qps = 10
pool-max-workers = 10

# $20 credits (fast)
qps = 20
pool-max-workers = 20

# $50+ credits (maximum speed)
qps = 50
pool-max-workers = 50
```

### Switch Models

**For lowest cost:**
```toml
openai-model = "google/gemini-flash-1.5"
```

**For best value:**
```toml
openai-model = "deepseek/deepseek-chat"
```

**For Chinese translation:**
```toml
openai-model = "qwen/qwen-2.5-72b-instruct"
```

**For best quality:**
```toml
openai-model = "anthropic/claude-3.5-sonnet"
```

### Optimize Term Extraction

```toml
# Use cheapest model for term extraction
openai-term-extraction-model = "google/gemini-flash-1.5"

# Or disable if not needed
no-auto-extract-glossary = true
```

### Split Large Documents

```toml
# Automatically split documents over 50 pages
max-pages-per-part = 50

# For very large documents
max-pages-per-part = 30
```

---

## 📊 Performance Comparison

### 100-Page Document Translation

| Config | Model | QPS | Time | Cost |
|--------|-------|-----|------|------|
| **Ultra-Fast** | Gemini Flash | 20 | ~5 min | $0.05 |
| **Optimized** ⭐ | DeepSeek | 10 | ~10 min | $0.10 |
| **Premium** | Qwen 2.5 72B | 10 | ~15 min | $0.20 |
| Default | GPT-4o-mini | 4 | ~25 min | $0.20 |

---

## 🎯 Quick Decision Guide

### Choose **Optimized Config** if:
- ✅ You want best value
- ✅ You need good quality
- ✅ You have $10+ credits
- ✅ General purpose translation

### Choose **Ultra-Fast Config** if:
- ✅ You need fastest speed
- ✅ You're processing large batches
- ✅ You have $20+ credits
- ✅ Cost is primary concern

### Choose **Premium Quality Config** if:
- ✅ Quality is most important
- ✅ Academic/professional documents
- ✅ Chinese language translation
- ✅ Budget is flexible

---

## 🚀 Getting Started

### Step 1: Choose Your Config

```bash
# For most users (recommended)
cp config-optimized-paid.toml config.toml

# For speed
cp config-ultra-fast.toml config.toml

# For quality
cp config-premium-quality.toml config.toml
```

### Step 2: Add Your API Key

```bash
nano config.toml
# Replace: sk-or-v1-YOUR_OPENROUTER_API_KEY_HERE
# With your actual key
```

### Step 3: Secure It

```bash
chmod 600 config.toml
```

### Step 4: Test First

```bash
# Test on first page
babeldoc --config config.toml --files test.pdf --pages "1"

# If no errors, proceed with full document
babeldoc --config config.toml --files paper.pdf
```

---

## 🔍 Monitoring & Troubleshooting

### Check for Rate Limit Errors

```bash
# Watch for 429 errors
babeldoc --config config.toml --files paper.pdf 2>&1 | grep -i "rate\|429"
```

### If You Get Rate Limit Errors

**Option 1: Reduce QPS**
```toml
# Lower from 10 to 6
qps = 6
pool-max-workers = 6
```

**Option 2: Add More Credits**
- Visit: https://openrouter.ai/credits
- Add $10-20 more

**Option 3: Switch Model**
```toml
# Some models have higher rate limits
openai-model = "google/gemini-flash-1.5"
```

### Monitor Your Usage

Visit: **https://openrouter.ai/activity**
- Real-time request rates
- Cost tracking
- Rate limit status

---

## 💡 Advanced Tips

### 1. Create Multiple Configs

```bash
# Budget config
cp config-ultra-fast.toml config-budget.toml

# Quality config  
cp config-premium-quality.toml config-quality.toml

# Use them
babeldoc --config config-budget.toml --files draft.pdf
babeldoc --config config-quality.toml --files final.pdf
```

### 2. Use Different Models for Different Languages

```bash
# For Chinese translation
nano config-chinese.toml
# Set: openai-model = "qwen/qwen-2.5-72b-instruct"

# For Japanese translation
nano config-japanese.toml
# Set: openai-model = "openai/gpt-4o-mini"
```

### 3. Batch Processing Script

```bash
cat > batch_translate.sh << 'EOF'
#!/bin/bash
for pdf in papers/*.pdf; do
  echo "Translating: $pdf"
  babeldoc --config config.toml --files "$pdf"
done
EOF

chmod +x batch_translate.sh
./batch_translate.sh
```

---

## 📚 Additional Resources

- **Cost Analysis**: [COST_EFFECTIVE_MODELS.md](COST_EFFECTIVE_MODELS.md)
- **Security Guide**: [SECURITY.md](SECURITY.md)
- **UV Guide**: [UV_GUIDE.md](UV_GUIDE.md)
- **Quick Start**: [START_HERE.md](START_HERE.md)

---

## ✅ Summary

**For paid OpenRouter users:**

1. **Start with `config-optimized-paid.toml`** (best value)
2. **Add your API key** and secure the file
3. **Test on a small document** first
4. **Monitor for rate limit errors**
5. **Adjust QPS** based on your credit balance

**You're ready for fast, cost-effective translation!** 🚀💰
