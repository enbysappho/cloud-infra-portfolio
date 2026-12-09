#!/usr/bin/env bash
# Run before every push: fails if a private key or credential-looking text is staged.
set -e
if git ls-files | grep -Ei '\.(pem|ppk|key|tfstate)$'; then echo "Key or state file tracked!"; exit 1; fi
if git grep -nEi '(HW_SECRET_KEY|secret_key|BEGIN (RSA )?PRIVATE KEY)\s*[=:]?\s*["'\'']?[A-Za-z0-9/+=-]{16,}' -- . ':!scripts_check_secrets.sh'; then echo "Possible secret found!"; exit 1; fi
echo "No secrets found."
