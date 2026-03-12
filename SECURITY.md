# Security Guidelines for BabelDOC

## 🔒 API Key Security

### ✅ What BabelDOC Does Right

1. **No Logging of Credentials**: API keys are never logged to console or files
2. **No Print Statements**: Sensitive data is not exposed through print statements
3. **Safe Exception Handling**: Error messages don't leak credentials
4. **No Hardcoded Keys**: All credentials must be provided via CLI or config

### 🛡️ Best Practices for Users

#### 1. Use Configuration Files

**Option A: TOML Config (Recommended)**
```bash
# Copy template
cp config.toml.example config.toml

# Edit with your API key
nano config.toml

# Secure the file (owner read/write only)
chmod 600 config.toml

# Use it
babeldoc --config config.toml --files document.pdf
```

**Option B: Environment Variables**
```bash
# Copy template
cp .env.example .env

# Edit with your API key
nano .env

# Secure the file
chmod 600 .env

# Use the wrapper script
chmod +x run_babeldoc.sh
./run_babeldoc.sh document.pdf
```

#### 2. Protect Your Configuration Files

```bash
# Set restrictive permissions
chmod 600 config.toml
chmod 600 .env

# Verify permissions
ls -la config.toml .env
# Should show: -rw------- (600)
```

#### 3. Never Commit Secrets to Git

The `.gitignore` file is already configured to exclude:
- `config.toml`
- `.env` and `*.env`
- `*secret*`
- `*credential*`

**Always verify before committing:**
```bash
# Check what will be committed
git status

# Make sure no config files are listed
git diff --cached
```

#### 4. Use Template Files for Sharing

Share these template files (no real keys):
- `config.toml.example`
- `.env.example`

**Never share:**
- `config.toml` (contains real keys)
- `.env` (contains real keys)

#### 5. Rotate API Keys Regularly

If you suspect your API key has been exposed:

1. **Immediately revoke** the old key at [OpenRouter](https://openrouter.ai/keys)
2. **Generate** a new key
3. **Update** your `config.toml` or `.env` file
4. **Check git history** for accidental commits:
   ```bash
   git log --all --full-history -- config.toml .env
   ```

#### 6. Production Environment Best Practices

For production deployments:

```bash
# Use environment variables (most secure)
export OPENROUTER_API_KEY="sk-or-v1-your-key"

# Or use a secrets manager
# - AWS Secrets Manager
# - HashiCorp Vault
# - Azure Key Vault
# - Google Secret Manager
```

## 🚨 What to Do If You Accidentally Commit a Secret

1. **Immediately revoke** the exposed API key
2. **Remove from git history** using `git-filter-repo`:
   ```bash
   # Install git-filter-repo
   pip install git-filter-repo
   
   # Remove the file from history
   git filter-repo --path config.toml --invert-paths
   
   # Force push (if already pushed to remote)
   git push origin --force --all
   ```
3. **Generate** a new API key
4. **Update** your configuration

## 📋 Security Checklist

Before running BabelDOC in production:

- [ ] Config files have 600 permissions (`chmod 600`)
- [ ] Config files are in `.gitignore`
- [ ] No secrets in git history
- [ ] API keys are rotated regularly
- [ ] Using environment variables for production
- [ ] Template files (`.example`) have no real keys
- [ ] Team members know not to commit secrets

## 🔍 Verified Security Properties

Based on code audit (2025-03-12):

✅ **API keys never logged** - Only model name and language settings are logged  
✅ **No print statements** - All output uses proper logging  
✅ **Safe exception handling** - Errors don't expose credentials  
✅ **Token counts only** - Only usage statistics are logged, not actual tokens  
✅ **No hardcoded credentials** - All keys must be provided by user  

## 📞 Reporting Security Issues

If you discover a security vulnerability in BabelDOC:

1. **Do NOT** open a public issue
2. Email the maintainers directly (see README)
3. Include details about the vulnerability
4. Allow time for a fix before public disclosure

## 📚 Additional Resources

- [OpenRouter API Keys](https://openrouter.ai/keys)
- [OWASP API Security](https://owasp.org/www-project-api-security/)
- [Git Secrets Management](https://git-scm.com/book/en/v2/Git-Tools-Credential-Storage)
