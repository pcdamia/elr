#!/bin/bash
# Run from repo root. Stops tracking .md files (except README.md) so they stay local.

set -e

# If repo root is elr-rn:
if [ -d ".git" ] && [ -f "elr-rn/package.json" ]; then
  cd elr-rn
fi

# If we're inside elr-rn:
if [ -f "package.json" ]; then
  git rm --cached CHECKLIST.md 2>/dev/null || true
  git rm --cached CODE_SIGNING_FIX.md 2>/dev/null || true
  git rm --cached DEVICE_SETUP.md 2>/dev/null || true
  git rm --cached FIX_EXPO_ISSUE.md 2>/dev/null || true
  git rm --cached PROJECT_PLAN.md 2>/dev/null || true
  git rm --cached QUICK_START.md 2>/dev/null || true
  git rm --cached SETUP_INSTRUCTIONS.md 2>/dev/null || true
  git rm --cached SIMULATOR_FIX.md 2>/dev/null || true
  echo "Done. Commit with: git add -A && git commit -m 'chore: stop tracking internal docs' && git push"
  exit 0
fi

# Repo root is parent (elr)
if [ -d "elr-rn" ]; then
  git rm --cached elr-rn/CHECKLIST.md 2>/dev/null || true
  git rm --cached elr-rn/CODE_SIGNING_FIX.md 2>/dev/null || true
  git rm --cached elr-rn/DEVICE_SETUP.md 2>/dev/null || true
  git rm --cached elr-rn/FIX_EXPO_ISSUE.md 2>/dev/null || true
  git rm --cached elr-rn/PROJECT_PLAN.md 2>/dev/null || true
  git rm --cached elr-rn/QUICK_START.md 2>/dev/null || true
  git rm --cached elr-rn/SETUP_INSTRUCTIONS.md 2>/dev/null || true
  git rm --cached elr-rn/SIMULATOR_FIX.md 2>/dev/null || true
  echo "Done. Commit with: git add -A && git commit -m 'chore: stop tracking internal docs' && git push"
  exit 0
fi

echo "Run this script from the repo root (elr or elr-rn)."
