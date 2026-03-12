# Security Checklist for Contributors

## Before Committing

- [ ] No `config.toml` files (only `config.toml.example`)
- [ ] No `.env` files (only `.env.example`)
- [ ] No API keys in any files
- [ ] No hardcoded credentials
- [ ] Template files have placeholder values only
- [ ] Ran `git status` to verify no sensitive files

## Before Pushing

- [ ] Reviewed all changes with `git diff`
- [ ] Checked commit messages don't contain secrets
- [ ] Verified `.gitignore` is working
- [ ] No sensitive data in git history

## For Reviewers

- [ ] No credentials in PR
- [ ] Template files only have examples
- [ ] Security documentation is up to date
- [ ] No logging of sensitive data added

## Emergency Response

If secrets are committed:

1. **Immediately revoke** the exposed key
2. **Remove from history**: `git filter-repo --path <file> --invert-paths`
3. **Force push**: `git push --force`
4. **Generate new key**
5. **Update documentation**

