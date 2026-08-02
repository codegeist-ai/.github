# Codegeist Community Defaults

This is the public GitHub `.github` repository for the personal account
[`codegeist-ai`](https://github.com/codegeist-ai). It owns default
community-health files used by public Codegeist repositories when a repository
does not provide its own version.

Start with [`GITHUB_ACCOUNT_MODEL.md`](GITHUB_ACCOUNT_MODEL.md) for the complete
explanation of why both `.github` and `codegeist-ai/codegeist-ai` exist, what each
public repository owns, and how planning, releases, policies, checks, and branch
protection work together.

Repository-specific files take precedence over these defaults. Maintainers
should keep local instructions when a project needs different build, release,
support, or security details.

The visible personal profile is maintained separately in
[`codegeist-ai/codegeist-ai`](https://github.com/codegeist-ai/codegeist-ai),
whose root `README.md` renders on the account profile. A `profile/README.md` in
this repository would apply to an organization profile, not this personal
account.

## Contents

- [`CONTRIBUTING.md`](CONTRIBUTING.md) defines the shared contribution flow.
- [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md) sets community expectations.
- [`SECURITY.md`](SECURITY.md) explains private vulnerability reporting.
- [`SUPPORT.md`](SUPPORT.md) routes bugs, feature work, and informal help.
- [`.github/ISSUE_TEMPLATE/`](.github/ISSUE_TEMPLATE/) and
  [`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md)
  provide shared issue and pull request templates.
- [`FUTURE_REPOSITORY_CHECKLIST.md`](FUTURE_REPOSITORY_CHECKLIST.md) is the
  baseline for new public repositories.
- [`GITHUB_ACCOUNT_MODEL.md`](GITHUB_ACCOUNT_MODEL.md) is the canonical account,
  repository, planning, release, and maintenance model.

## Normal Check

Run the deterministic offline validation before opening a pull request:

```bash
bash scripts/check.sh
```

Codegeist-owned material in this repository is available under the
[0BSD license](LICENSE).
