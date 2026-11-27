#!/usr/bin/env bash
set -euo pipefail

repository_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

forbidden_extensions='\.(apk|aab|apks|idsig|jks|keystore|p12|pem|key|smali)$'

if find "$repository_root" -type f | grep -E "$forbidden_extensions"; then
  echo "Public release contains a forbidden binary, signing file, or decompiled source file."
  exit 1
fi

if find "$repository_root" -type f -size +10M | grep -q .; then
  echo "Public release contains a file larger than 10 MB. Review it before publishing."
  exit 1
fi

echo "Public release boundary verified."

