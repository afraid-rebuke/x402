#!/usr/bin/env bash
set -euo pipefail

fail() {
  echo "❌ $1" >&2
  exit 1
}

has() {
  command -v "$1" >/dev/null 2>&1
}

echo "🔎 x402 preflight checks"

# Node + package manager
has node || fail "Node.js is not installed. Install Node.js (LTS recommended) and re-run."
echo "✅ node: $(node -v)"

if has pnpm; then
  echo "✅ pnpm: $(pnpm -v)"
elif has yarn; then
  echo "✅ yarn: $(yarn -v)"
elif has npm; then
  echo "✅ npm: $(npm -v)"
else
  fail "No package manager found (pnpm, yarn, or npm). Install one and re-run."
fi

# Python (optional but commonly used for tooling)
if has python3; then
  echo "✅ python3: $(python3 -V)"
elif has python; then
  echo "✅ python: $(python -V)"
else
  echo "⚠️  Python is not installed (optional). Some tooling may require Python 3."
fi

echo "🎉 Preflight complete."
