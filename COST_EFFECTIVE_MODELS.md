# 💰 Cost-Effective LLM Models for BabelDOC

## 🎯 Best Value Models (Recommended)

### 1. DeepSeek Chat ⭐ BEST OVERALL VALUE
```toml
openai-model = "deepseek/deepseek-chat"
```
- **Cost**: $0.14 per million tokens (input), $0.28 per million tokens (output)
- **Quality**: ⭐⭐⭐⭐ Excellent for most documents
- **Speed**: ⚡⚡⚡ Fast
- **Best for**: General translation, academic papers, technical documents
- **Estimated cost per page**: ~$0.001-0.002

**Why choose this?** Best balance of quality and cost. Excellent for most translation tasks.

---

### 2. Google Gemini Flash 1.5 ⚡ FASTEST & CHEAPEST
```toml
openai-model = "google/gemini-flash-1.5"
```
- **Cost**: $0.075 per million tokens (input), $0.30 per million tokens (output)
- **Quality**: ⭐⭐⭐⭐ Very good
- **Speed**: ⚡⚡⚡⚡ Very fast
- **Best for**: Large batches, quick translations, testing
- **Estimated cost per page**: ~$0.0005-0.001

**Why choose this?** Fastest and cheapest option with surprisingly good quality.

---

### 3. Qwen 2.5 72B Instruct 💎 HIGH QUALITY
```toml
openai-model = "qwen/qwen-2.5-72b-instruct"
```
- **Cost**: $0.35 per million tokens (input), $0.40 per million tokens (output)
- **Quality**: ⭐⭐⭐⭐⭐ Excellent, especially for Chinese
- **Speed**: ⚡⚡⚡ Fast
- **Best for**: Chinese translations, technical documents
- **Estimated cost per page**: ~$0.002-0.003

**Why choose this?** Excellent quality, especially for Chinese language. Great for academic papers.

---

### 4. Meta Llama 3.1 70B Instruct 🔥 POPULAR CHOICE
```toml
openai-model = "meta-llama/llama-3.1-70b-instruct"
```
- **Cost**: $0.35 per million tokens (input), $0.40 per million tokens (output)
- **Quality**: ⭐⭐⭐⭐ Very good
- **Speed**: ⚡⚡⚡ Fast
- **Best for**: General translation, open-source preference
- **Estimated cost per page**: ~$0.002-0.003

**Why choose this?** Popular open-source model with good quality.

---

### 5. Mistral Large 2 🎯 BALANCED
```toml
openai-model = "mistralai/mistral-large-2407"
```
- **Cost**: $2 per million tokens (input), $6 per million tokens (output)
- **Quality**: ⭐⭐⭐⭐⭐ Excellent
- **Speed**: ⚡⚡⚡ Fast
- **Best for**: High-quality translations at reasonable cost
- **Estimated cost per page**: ~$0.01-0.02

**Why choose this?** Premium quality at mid-tier pricing.

---

## 💰 Cost Comparison Table

| Model | Input Cost | Output Cost | Quality | Speed | Cost/Page* |
|-------|-----------|-------------|---------|-------|-----------|
| **google/gemini-flash-1.5** | $0.075/M | $0.30/M | ⭐⭐⭐⭐ | ⚡⚡⚡⚡ | $0.0005 |
| **deepseek/deepseek-chat** ⭐ | $0.14/M | $0.28/M | ⭐⭐⭐⭐ | ⚡⚡⚡ | $0.001 |
| **qwen/qwen-2.5-72b-instruct** | $0.35/M | $0.40/M | ⭐⭐⭐⭐⭐ | ⚡⚡⚡ | $0.002 |
| **meta-llama/llama-3.1-70b-instruct** | $0.35/M | $0.40/M | ⭐⭐⭐⭐ | ⚡⚡⚡ | $0.002 |
| **openai/gpt-4o-mini** | $0.15/M | $0.60/M | ⭐⭐⭐⭐ | ⚡⚡⚡ | $0.002 |
| **anthropic/claude-3-haiku** | $0.25/M | $1.25/M | ⭐⭐⭐⭐ | ⚡⚡⚡ | $0.005 |
| **google/gemini-pro-1.5** | $1.25/M | $5/M | ⭐⭐⭐⭐⭐ | ⚡⚡ | $0.01 |
| **mistralai/mistral-large-2407** | $2/M | $6/M | ⭐⭐⭐⭐⭐ | ⚡⚡⚡ | $0.015 |
| **openai/gpt-4o** | $2.50/M | $10/M | ⭐⭐⭐⭐⭐ | ⚡⚡ | $0.02 |
| **anthropic/claude-3.5-sonnet** | $3/M | $15/M | ⭐⭐⭐⭐⭐ | ⚡⚡ | $0.03 |

*Estimated cost per typical academic paper page (~500 words)

---

## 🎓 Recommendations by Use Case

### For Budget-Conscious Users
```toml
# Cheapest option with good quality
openai-model = "google/gemini-flash-1.5"

# Best value overall
openai-model = "deepseek/deepseek-chat"
```

### For Academic Papers (English → Chinese)
```toml
# Excellent for Chinese
openai-model = "qwen/qwen-2.5-72b-instruct"

# Best value
openai-model = "deepseek/deepseek-chat"
```

### For Technical Documents
```toml
# Great for technical content
openai-model = "deepseek/deepseek-chat"

# Alternative
openai-model = "qwen/qwen-2.5-72b-instruct"
```

### For Large Batches (100+ pages)
```toml
# Fastest and cheapest
openai-model = "google/gemini-flash-1.5"

# Good balance
openai-model = "deepseek/deepseek-chat"
```

### For Testing/Development
```toml
# Cheapest for testing
openai-model = "google/gemini-flash-1.5"
```

### For Best Quality (Budget Flexible)
```toml
# Premium quality at reasonable cost
openai-model = "mistralai/mistral-large-2407"

# Top tier
openai-model = "anthropic/claude-3.5-sonnet"
```

---

## 💡 Cost Saving Tips

### 1. Use Cheaper Models for Term Extraction
```toml
# Main translation model
openai-model = "qwen/qwen-2.5-72b-instruct"

# Cheaper model for term extraction
openai-term-extraction-model = "google/gemini-flash-1.5"
```

### 2. Test on Sample Pages First
```bash
# Test on first page only
babeldoc --config config.toml --files paper.pdf --pages "1"

# If quality is good, proceed with full document
babeldoc --config config.toml --files paper.pdf
```

### 3. Use Caching (Automatic)
BabelDOC automatically caches translations. Re-running the same content is free!

### 4. Batch Processing
Process multiple documents in one session to maximize efficiency:
```bash
babeldoc --config config.toml \
  --files paper1.pdf \
  --files paper2.pdf \
  --files paper3.pdf
```

### 5. Adjust QPS for Rate Limits
```toml
# Lower QPS = fewer concurrent requests = lower costs
qps = 2
```

---

## 📊 Real-World Cost Examples

### Example 1: 10-Page Academic Paper
**Using DeepSeek Chat:**
- Input tokens: ~5,000 tokens
- Output tokens: ~5,000 tokens (bilingual)
- Cost: (5,000 × $0.14 + 5,000 × $0.28) / 1,000,000 = **$0.0021**

**Using Gemini Flash:**
- Cost: (5,000 × $0.075 + 5,000 × $0.30) / 1,000,000 = **$0.0019**

### Example 2: 100-Page Technical Document
**Using DeepSeek Chat:**
- Input tokens: ~50,000 tokens
- Output tokens: ~50,000 tokens
- Cost: (50,000 × $0.14 + 50,000 × $0.28) / 1,000,000 = **$0.021**

**Using Gemini Flash:**
- Cost: (50,000 × $0.075 + 50,000 × $0.30) / 1,000,000 = **$0.019**

### Example 3: 500-Page Book
**Using DeepSeek Chat:**
- Input tokens: ~250,000 tokens
- Output tokens: ~250,000 tokens
- Cost: (250,000 × $0.14 + 250,000 × $0.28) / 1,000,000 = **$0.105**

**Using Gemini Flash:**
- Cost: (250,000 × $0.075 + 250,000 × $0.30) / 1,000,000 = **$0.094**

---

## 🔄 How to Switch Models

### Method 1: Edit Config File
```bash
nano config.toml

# Change this line:
openai-model = "deepseek/deepseek-chat"
```

### Method 2: Command Line Override
```bash
babeldoc --config config.toml \
  --openai-model "google/gemini-flash-1.5" \
  --files paper.pdf
```

### Method 3: Create Multiple Configs
```bash
# Budget config
cp config.toml.example config-budget.toml
# Set: openai-model = "google/gemini-flash-1.5"

# Quality config
cp config.toml.example config-quality.toml
# Set: openai-model = "qwen/qwen-2.5-72b-instruct"

# Use them
babeldoc --config config-budget.toml --files paper.pdf
babeldoc --config config-quality.toml --files paper.pdf
```

---

## 🎯 Our Recommendation

**For 90% of users, we recommend:**

```toml
openai-model = "deepseek/deepseek-chat"
```

**Why?**
- ✅ Excellent quality (comparable to GPT-4)
- ✅ Very affordable ($0.14/M input tokens)
- ✅ Fast processing
- ✅ Great for academic and technical content
- ✅ Good multilingual support
- ✅ Reliable and stable

**For the absolute cheapest option:**

```toml
openai-model = "google/gemini-flash-1.5"
```

**Why?**
- ✅ Cheapest option ($0.075/M input tokens)
- ✅ Fastest processing
- ✅ Surprisingly good quality
- ✅ Perfect for large batches

---

## 📈 Monitor Your Costs

Check your usage at: **https://openrouter.ai/activity**

- View real-time costs
- Track token usage
- Set budget alerts
- Compare model performance

---

## 🆘 Need Help Choosing?

**Start with DeepSeek Chat** - it's the best value for most users.

If you need:
- **Cheaper**: Switch to Gemini Flash
- **Better quality**: Upgrade to Qwen 2.5 72B
- **Best quality**: Use Claude 3.5 Sonnet or GPT-4o

**Test first!** Always test on 1-2 pages before processing large documents:
```bash
babeldoc --config config.toml --files paper.pdf --pages "1-2"
```

---

**Updated**: March 12, 2025  
**Prices**: Based on OpenRouter pricing (subject to change)  
**Source**: https://openrouter.ai/models
