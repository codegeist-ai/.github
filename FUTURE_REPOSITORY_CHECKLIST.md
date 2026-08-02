# Future Public Repository Checklist

Use this baseline when creating or opening another public repository under
`codegeist-ai`. Check inherited defaults as well as files stored directly in the
new repository. Read [`GITHUB_ACCOUNT_MODEL.md`](GITHUB_ACCOUNT_MODEL.md) first so
the new repository fits the existing ownership, planning, release, and policy
model.

## Purpose And Ownership

- [ ] Write a concise README that states the repository's purpose, intended
  users, scope, and relationship to other Codegeist repositories.
- [ ] Identify the owning repository for each major behavior; avoid duplicating
  source across projects.
- [ ] Add a root canonical 0BSD `LICENSE` with the appropriate Codegeist
  copyright notice.

## Contributor Foundation

- [ ] Confirm that effective contribution, conduct, security, support, Issue,
  and pull request files come from `codegeist-ai/.github` or deliberate local
  overrides.
- [ ] If any local `.github/ISSUE_TEMPLATE/` file is added, copy or recreate every
  shared form and contact link that should remain available because GitHub stops
  inheriting the entire default issue-template directory.
- [ ] Document one normal local check that contributors can run before a pull
  request.
- [ ] Document the local `docs/tasks/.../task.md` format and how tasks link to
  Issues and pull requests.
- [ ] Enable Issues when the repository accepts bug reports or feature work,
  and connect planned work to the
  [public roadmap](https://github.com/users/codegeist-ai/projects/1).
- [ ] Enable GitHub private vulnerability reporting when available and verify
  that the effective security policy points to a private channel.

## Repository Metadata

- [ ] Set an accurate description, homepage, and focused topics.
- [ ] Verify repository visibility, default branch, and relevant GitHub feature
  settings.
- [ ] Add direct stable links to related source, kit, documentation, and
  consumer repositories.

## Checks And Main

- [ ] Add repository-appropriate CI for pull requests and `main`; do not claim
  checks exist until they have run successfully.
- [ ] Prove required checks on a pull request and on `main` before enabling
  branch protection or a ruleset that requires them.
- [ ] After proof, protect `main` with reviewed pull requests and the verified
  required checks without blocking the documented release process.

## Releases And Consumers

- [ ] Decide whether releases use tags, artifacts, a generated `release`
  branch, or no release branch, and document that choice.
- [ ] If `release` is generated, keep `main` as source, automate or document
  generation, and prohibit direct release edits.
- [ ] Document the source -> generated release -> consumer gitlink sequence for
  cross-repository changes.
- [ ] Verify consumer pins and links only after the corresponding source and
  release states exist.
