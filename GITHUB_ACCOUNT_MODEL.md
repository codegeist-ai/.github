# Codegeist GitHub Account And Repository Model

This document is the canonical explanation of how the public repositories under
the personal GitHub account [`codegeist-ai`](https://github.com/codegeist-ai) fit
together. It covers the two GitHub-special repositories, source ownership,
generated releases, contributor planning, shared policies, checks, security, and
the consequences of a future move to a GitHub organization.

## Quick Answer: Why `codegeist-ai/codegeist-ai` Exists

`codegeist-ai` is currently a personal GitHub account, not a GitHub organization.
GitHub renders a personal profile README only when the account owns a public
repository whose name exactly matches the account name:

```text
codegeist-ai / codegeist-ai
account         profile repository
```

The root `README.md` from
[`codegeist-ai/codegeist-ai`](https://github.com/codegeist-ai/codegeist-ai)
therefore appears on the public account page at
[`github.com/codegeist-ai`](https://github.com/codegeist-ai).

This profile repository is not the Codegeist product, a package, a mirror, or a
second copy of the source. It contains only profile/discovery documentation, its
license, and a small repository check.

The separate [`codegeist-ai/.github`](https://github.com/codegeist-ai/.github)
repository has another GitHub-special role: it supplies default community health
files to public repositories owned by the account. It does not render the personal
profile. A `.github/profile/README.md` is the organization-profile convention and
does not replace the username-matching repository for this personal account.

## Public Repository Inventory

| Repository | Responsibility | Editable source | Distribution | Normal check |
| --- | --- | --- | --- | --- |
| [`codegeist-ai/.github`](https://github.com/codegeist-ai/.github) | Account-wide community policies, issue forms, pull-request template, and repository baseline | `main` | GitHub inherits files directly | `bash scripts/check.sh` |
| [`codegeist-ai/codegeist-ai`](https://github.com/codegeist-ai/codegeist-ai) | Personal account profile and public repository map | `main` | Root `README.md` renders on the account profile | `bash scripts/check.sh` |
| [`codegeist-ai/codegeist`](https://github.com/codegeist-ai/codegeist) | Core Java CLI/TUI product, providers, MCP, local tools, installers, and user releases | `main` | Tagged GitHub Releases and downloadable artifacts | `task cli:check` |
| [`codegeist-ai/codegeist-agent-kit`](https://github.com/codegeist-ai/codegeist-agent-kit) | Reusable OpenCode rules, commands, skills, plugins, and configuration | `main` | Generated `release` branch consumed at `.opencode/` | `task test` |
| [`codegeist-ai/codegeist-devcontainer-kit`](https://github.com/codegeist-ai/codegeist-devcontainer-kit) | Reusable development image, initialization, Compose runtime, and workspace tooling | `main` | Generated `release` branch consumed at `.devcontainer/` | `task check` |
| [`codegeist-ai/codegeist-os`](https://github.com/codegeist-ai/codegeist-os) | AI-focused operating-system architecture and research | Gitea `main` | Public GitHub mirror; no released OS image yet | No dedicated normal check yet |
| [`codegeist-ai/codegeist-llm`](https://github.com/codegeist-ai/codegeist-llm) | Compact local-model research, provenance, evaluation, and reproducible artifacts | Gitea `main` | Public GitHub mirror and separately published model artifacts | `task test` |

All seven repositories contain Codegeist-owned material, but their current
license posture is not identical. The five GitHub-primary repositories carry a
root 0BSD `LICENSE`; `codegeist-llm` references the shared 0BSD license while
preserving separate upstream model, dataset, and artifact terms; `codegeist-os`
has not selected a project or distribution license. A license is never inherited
from `.github`.

## Ownership Decision Guide

Choose the repository by the behavior being changed:

| Change | Owning repository |
| --- | --- |
| Codegeist CLI/TUI behavior, provider integration, MCP, local tools, installers, or product release automation | `codegeist` |
| Generic OpenCode agent rules, commands, skills, plugins, MCP configuration, or shared AI workflow | `codegeist-agent-kit` |
| Devcontainer image, installed toolchain, browser launcher, Compose runtime, initialization, worktrees, or development-environment behavior | `codegeist-devcontainer-kit` |
| Codegeist OS architecture, integration, identities, isolation, policy, lifecycle, rollback, or recovery | `codegeist-os` |
| Model selection, training, provenance, evaluation, variants, or model artifact publication | `codegeist-llm` |
| Account-wide contribution, conduct, security, support, issue, or pull-request policy | `.github` |
| Text displayed on the personal GitHub account profile or the short ecosystem map | `codegeist-ai/codegeist-ai` |

Project-specific behavior does not belong in either shared kit. Consuming
repositories keep project-only OpenCode behavior in `.oc_local/` and documented
devcontainer overrides under `.codegeist/`.

## GitHub-Special Repository Behavior

### `.github`: Default Community Files

The public `.github` repository owns these account defaults:

- `CONTRIBUTING.md`
- `CODE_OF_CONDUCT.md`
- `SECURITY.md`
- `SUPPORT.md`
- `.github/ISSUE_TEMPLATE/*`
- `.github/PULL_REQUEST_TEMPLATE.md`

For standalone community files, GitHub applies a default only when the target
repository does not provide a local file of the same type. A local file takes
precedence. This is why GitHub-primary source repositories keep
repository-specific guidance where needed while inheriting account-wide conduct,
security, support, issue, and pull-request files.

Issue templates are a directory-level exception. If a repository adds any local
file under `.github/ISSUE_TEMPLATE/`, including `config.yml`, GitHub stops
inheriting the default issue-template directory. A repository that needs one custom
form must also copy or recreate every shared form and contact link it still wants.

The `.github` repository cannot provide another repository's license. Each
repository must document and maintain its actual license posture without
assuming inheritance from account-level files.

### `codegeist-ai/codegeist-ai`: Personal Profile

The username-matching repository owns the profile rendered at
[`github.com/codegeist-ai`](https://github.com/codegeist-ai). Its README should
stay concise and public-facing:

- present Codegeist AI as the umbrella project family and Codegeist as the coding
  agent;
- map the public repositories;
- direct contributors to the correct owner;
- link the Roadmap and shared contribution guide;
- link the public Codegeist model profile on Hugging Face;
- show each repository's normal check.

Detailed policies and maintenance contracts belong in `.github`, not in the
profile README. The profile repository deliberately relies on the inherited
community files from `.github`.

## Public Planning And Task Model

The public workflow is:

```text
Codegeist Roadmap -> owning repository Issue -> canonical local task -> branch -> pull request -> merge
```

Responsibilities are intentionally separate:

- The public [Codegeist Roadmap](https://github.com/users/codegeist-ai/projects/1)
  gives the cross-repository priority and status view.
- A repository Issue owns public discussion, assignment, labels, and the user- or
  maintainer-visible outcome.
- A canonical task under the owning repository's `docs/tasks/` owns detailed scope,
  acceptance criteria, file targets, non-goals, and verification.
- A pull request links the Issue and task, reports checks, and delivers the change.

Task IDs are repository-local. Always link the repository and complete path; do not
assume `T001` in one repository refers to `T001` in another.

The Roadmap uses these workflow states:

- `Backlog`
- `Ready`
- `In Progress`
- `In Review`
- `Done`

It also records repository, area, effort, and contribution level. `good first
issue` is reserved for genuinely beginner-safe work. Security policy, permissions,
secret handling, release mutation, and broad architecture remain maintainer-led.

Every source Issue advertised as `status:ready` has a canonical local task. Small
unplanned fixes may follow the owning repository's more specific guide, which
decides whether a new task is needed before a pull request. Existing tasks are
always linked. Small policy/profile documentation fixes in `.github` or
`codegeist-ai/codegeist-ai` may use the documented no-local-task exception.

## Source, Generated Releases, And Consumers

The two kit repositories separate source from distribution:

```text
source main
  -> source pull request and normal check
  -> maintainer release build
  -> generated release branch
  -> consumer submodule/gitlink update
  -> consumer pull request and check
```

Important constraints:

- Implement changes on the kit's source `main` branch.
- Never implement directly on a generated `release` branch.
- Never customize a kit by editing a consuming `.opencode/` or `.devcontainer/`
  submodule checkout.
- Publish the generated release only through that kit's documented release workflow.
- Update consumer gitlinks only after the matching release commit exists remotely.
- Keep source, release, and consumer updates traceable as separate steps.

The core `codegeist` repository uses tagged GitHub Releases rather than a generated
source-subset branch. Its release workflow builds the JAR, native archives,
installers, checksums, and the standalone license asset.

## Checks And Protected Branches

The five GitHub-primary repositories have deterministic normal checks and
matching required GitHub Actions contexts. The mirrored repositories retain
their source-host workflow and current check status in the same inventory:

| Repository | Local command | Required `main` check |
| --- | --- | --- |
| `.github` | `bash scripts/check.sh` | `check` |
| `codegeist-ai/codegeist-ai` | `bash scripts/check.sh` | `check` |
| `codegeist` | `task cli:check` | `JVM check` |
| `codegeist-agent-kit` | `task test` | `test` |
| `codegeist-devcontainer-kit` | `task check` | `Check` |
| `codegeist-os` | No dedicated normal check yet | Gitea-owned source workflow; GitHub is a mirror |
| `codegeist-llm` | `task test` | Gitea-owned source workflow; GitHub is a mirror |

The normal checks stay smaller than release or environment-heavy validation. For
example, core normal CI does not call providers, download models, use Docker, build
native images, or run QEMU. Devcontainer changes that affect images, browser
runtime, Docker/Compose, QEMU, or lifecycle behavior additionally require the full
`task tests-run` suite before release publication.

The five GitHub-primary public `main` branches currently enforce:

- changes through pull requests;
- the repository's proven required check;
- strict up-to-date branches before merge;
- linear history;
- resolved review conversations;
- no force pushes;
- no branch deletion;
- the same rules for the maintainer account.

`codegeist-os` and `codegeist-llm` use Gitea as their primary write target and
publish Git refs through GitHub mirrors. GitHub Issues, pull requests, branch
rules, secrets, and other platform state are not synchronized from Gitea and
must not be described as if those mirrors use the same GitHub-native workflow.

The required approval count is zero while there is only one maintainer. This keeps
the pull-request and CI gate without creating an impossible self-approval rule.

## Licensing And Third-Party Material

The five GitHub-primary repositories use the OSI-approved Zero-Clause BSD
License, SPDX identifier `0BSD`, for Codegeist-owned source and documentation.
Intentional contributions to those repositories are accepted under the same
terms without a CLA or DCO requirement. `codegeist-llm` and `codegeist-os` retain
the distinct license postures recorded in the inventory above.

The root license does not relicense third-party dependencies, vendored content,
submodules, notices, or upstream-derived material. Preserve every applicable
third-party license and attribution.

Both generated kit `release` branches include the canonical `LICENSE`. Core JAR and
native release packaging carries the same license through the existing release
workflow.

## Security, Conduct, And Support

- Suspected vulnerabilities must not be posted in public Issues, pull requests,
  tasks, the Roadmap, or Discord.
- Every public repository has GitHub private vulnerability reporting enabled.
- The confirmed private fallback for vulnerability and conduct reports is
  `dev@codegeist.ai`.
- Never include credentials, tokens, private keys, personal data, or sensitive
  configuration in reports or examples.
- Codegeist does not claim that the core tool runtime or development environment is
  a security sandbox.
- Reproducible bugs and scoped feature requests belong in the owning repository's
  Issues.
- Informal help belongs in the
  [Codegeist Discord](https://discord.gg/nh7XUkmsW7), but actionable work moves to
  GitHub Issues.

See [`SECURITY.md`](SECURITY.md), [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md), and
[`SUPPORT.md`](SUPPORT.md) for the complete policies.

## Maintaining The Two Account Repositories

To change shared policies or templates:

1. Work in `codegeist-ai/.github` on a branch from `main`.
2. Run `bash scripts/check.sh`.
3. Open a pull request and wait for the required `check` context.
4. Merge through the protected `main` branch.
5. Verify inheritance and community profiles in affected repositories.

To change the visible personal profile:

1. Work in `codegeist-ai/codegeist-ai` on a branch from `main`.
2. Edit the root `README.md`.
3. Run `bash scripts/check.sh`.
4. Open a pull request and wait for the required `check` context.
5. Merge and verify the rendered account page at
   [`github.com/codegeist-ai`](https://github.com/codegeist-ai).

For a cross-repository documentation change, publish and verify the target in
`.github` before merging any profile or source-repository document that links to
it. This ordering prevents public contributor guidance from temporarily pointing
at a missing policy or model document.

Do not copy profile content into `.github/profile/README.md` while `codegeist-ai`
remains a personal account. That path would describe an organization profile, not
the current account type.

## Adding Another Public Repository

Use [`FUTURE_REPOSITORY_CHECKLIST.md`](FUTURE_REPOSITORY_CHECKLIST.md) before
advertising work in a new public repository. At minimum, define ownership, add the
root license, verify inherited policies, document one normal check, prove CI, add
metadata, enable private reporting, publish task/Issue links, and protect `main`.

After adding a public repository, update both this inventory and the profile README
in `codegeist-ai/codegeist-ai`.

## Future Migration To A GitHub Organization

There are two distinct migration strategies. Prefer creating a new organization and
transferring repositories when retaining the personal account and its user data is
important. GitHub cannot create an organization named `codegeist-ai` while the
personal account owns that username. To preserve the public name, first rename the
personal account, then create the `codegeist-ai` organization, and finally transfer
the repositories. Repository transfer requires permission to create repositories in
the destination organization and may be limited by organization or enterprise
policy. Plan and verify GitHub's redirects before changing stable links.

GitHub also supports converting the existing personal account into an organization,
but conversion is permanent. Before conversion, create another personal account
that can sign in and become the organization owner, and make the account being
converted leave every organization it has joined. The converted account can no
longer be used to sign in as a person. Personal SSH keys, OAuth tokens, GitHub Apps,
gists, stars, follows, and other user data do not become organization data; review
GitHub Actions and every integration after conversion.

For either strategy, review this model explicitly rather than assuming the special
repositories behave identically:

- An organization profile uses `.github/profile/README.md`.
- The username-matching `codegeist-ai/codegeist-ai` repository would no longer be
  required to render the organization profile. Decide whether to archive, redirect,
  or repurpose it.
- The public `.github` repository can continue to provide organization-wide
  community defaults.
- Roadmap URLs may move from `/users/codegeist-ai/projects/...` to an organization
  project URL.
- Review repository ownership, team permissions, branch rules, security contacts,
  and required approvals for the new maintainer model.
- Update all stable documentation links and verify inheritance after the migration.

GitHub selects the profile mechanism by account type; the personal and organization
profile READMEs do not render concurrently for one account. Do not create
`.github/profile/README.md` before migration because GitHub will not use it for the
current personal profile and maintainers could edit the wrong source.

Read GitHub's current
[account conversion guide](https://docs.github.com/en/account-and-profile/how-tos/account-management/converting-a-user-into-an-organization)
and
[repository transfer guide](https://docs.github.com/en/repositories/creating-and-managing-repositories/transferring-a-repository)
before choosing a migration strategy.

## Audit Commands

Maintainers can inspect the public model with authenticated GitHub CLI commands:

```bash
gh repo list codegeist-ai --visibility public --limit 100
gh project item-list 1 --owner codegeist-ai
gh api repos/codegeist-ai/codegeist/community/profile
gh api repos/codegeist-ai/codegeist/license
gh api repos/codegeist-ai/codegeist/branches/main/protection
gh api repos/codegeist-ai/codegeist/private-vulnerability-reporting
```

Repeat repository-specific API checks for `.github`, `codegeist-ai`,
`codegeist`, `codegeist-agent-kit`, `codegeist-devcontainer-kit`, `codegeist-os`,
and `codegeist-llm`. The expected current state is seven public repositories.
Verify license detection, community profiles, private reporting, checks, and
branch rules per repository instead of assuming the GitHub-primary and mirrored
repositories have identical platform configuration.

## Related Documentation

- [`README.md`](README.md) - entrypoint for the default-community repository.
- [`CONTRIBUTING.md`](CONTRIBUTING.md) - account-wide contribution workflow.
- [`FUTURE_REPOSITORY_CHECKLIST.md`](FUTURE_REPOSITORY_CHECKLIST.md) - baseline for
  new public repositories.
- [`SECURITY.md`](SECURITY.md) - private vulnerability reporting.
- [`SUPPORT.md`](SUPPORT.md) - public support routing.
- [`codegeist-ai/codegeist-ai`](https://github.com/codegeist-ai/codegeist-ai) -
  source of the rendered personal profile.
- [`Codegeist Roadmap`](https://github.com/users/codegeist-ai/projects/1) - public
  cross-repository planning.
