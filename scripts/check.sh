#!/usr/bin/env bash
# scripts/check.sh - Validate the default-community source tree offline.
#
# Inputs: repository files and either Ruby's standard YAML library or yq.
# Side effects: none; this script does not use secrets, network, or publication.
# Related files: .github/workflows/ci.yml and .github/ISSUE_TEMPLATE/*.yml.

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

required_files=(
  LICENSE
  README.md
  GITHUB_ACCOUNT_MODEL.md
  CONTRIBUTING.md
  CODE_OF_CONDUCT.md
  SECURITY.md
  SUPPORT.md
  FUTURE_REPOSITORY_CHECKLIST.md
  .github/ISSUE_TEMPLATE/bug.yml
  .github/ISSUE_TEMPLATE/feature.yml
  .github/ISSUE_TEMPLATE/config.yml
  .github/PULL_REQUEST_TEMPLATE.md
  .github/workflows/ci.yml
  scripts/check.sh
)

for path in "${required_files[@]}"; do
  [[ -f "$path" ]] || { printf 'Missing required file: %s\n' "$path" >&2; exit 1; }
done

expected_license_sha256="9a66ed1f77d750a879b0e7b610bb15bb7c109fc1158448c0d7d543e7dbef421f"
actual_license_sha256="$(sha256sum LICENSE | cut -d ' ' -f 1)"
[[ "$actual_license_sha256" == "$expected_license_sha256" ]] || {
  printf 'LICENSE does not match the canonical Codegeist 0BSD text.\n' >&2
  exit 1
}

yaml_files=(
  .github/ISSUE_TEMPLATE/bug.yml
  .github/ISSUE_TEMPLATE/feature.yml
  .github/ISSUE_TEMPLATE/config.yml
  .github/workflows/ci.yml
)
if command -v ruby >/dev/null 2>&1; then
  ruby -ryaml -e '
    ARGV.each do |path|
      document = YAML.safe_load_file(
        path,
        permitted_classes: [],
        permitted_symbols: [],
        aliases: false
      )
      abort "#{path}: expected a YAML mapping" unless document.is_a?(Hash)
    end
  ' "${yaml_files[@]}"
elif command -v yq >/dev/null 2>&1; then
  for path in "${yaml_files[@]}"; do
    yq eval --exit-status 'tag == "!!map"' "$path" >/dev/null
  done
else
  printf 'YAML validation requires Ruby or yq.\n' >&2
  exit 1
fi

placeholder_pattern='\[NO''TE|TO''DO|T''BD|FIX''ME|<IN''SERT|PLACE''HOLDER'
if grep -RInE --exclude-dir=.git --exclude=check.sh "$placeholder_pattern" .; then
  printf 'Unresolved template placeholder found.\n' >&2
  exit 1
fi

[[ ! -e profile/README.md ]] || {
  printf 'Personal profile content must live in codegeist-ai/codegeist-ai.\n' >&2
  exit 1
}

grep -Fq 'GITHUB_ACCOUNT_MODEL.md' README.md || {
  printf 'README.md must link the canonical GitHub account model.\n' >&2
  exit 1
}

required_model_links=(
  https://github.com/codegeist-ai/codegeist
  https://github.com/codegeist-ai/codegeist-os
  https://github.com/codegeist-ai/codegeist-llm
)
for url in "${required_model_links[@]}"; do
  grep -Fq "$url" GITHUB_ACCOUNT_MODEL.md || {
    printf 'GITHUB_ACCOUNT_MODEL.md is missing repository: %s\n' "$url" >&2
    exit 1
  }
done

grep -Fq 'The expected current state is seven public repositories.' GITHUB_ACCOUNT_MODEL.md || {
  printf 'GITHUB_ACCOUNT_MODEL.md must record the seven-repository account state.\n' >&2
  exit 1
}

printf 'Community checks passed.\n'
