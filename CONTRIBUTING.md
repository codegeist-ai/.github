# Contributing To Codegeist

Thank you for improving Codegeist. This guide is the account-wide default;
instructions in the target repository take precedence when they are more
specific.

## Workflow

Source-repository implementation work follows one traceable path:

```text
Project -> repository Issue -> repository docs/tasks/.../task.md -> branch -> PR -> merge
```

1. Use the [public roadmap](https://github.com/users/codegeist-ai/projects/1) to
   understand priority and status.
2. Open or select an Issue in the repository that owns the change. Keep the
   Issue focused on the user-visible problem, outcome, and public discussion.
3. Link the Issue to its ready canonical `docs/tasks/.../task.md` before
   implementation begins. The task records acceptance criteria, file targets,
   and verification details close to the code.
4. Create a small branch from the current `main`, implement the task, and run
   the target repository's documented checks.
5. Open a pull request that links the Issue and task, explains the result, and
   reports verification.
6. Merge only after review and all checks required by that repository pass.

The roadmap is the public view of priorities, an Issue is the repository-level
unit of discussion, and a task file is the implementation contract. Source
implementation in `codegeist` or either shared kit requires all three links.

A tiny policy, profile, or documentation-only fix in `.github` or
`codegeist-ai/codegeist-ai` may omit a local task. Its pull request must still
link a repository Issue and state `No local task needed:` followed by a brief
reason. Existing tasks must always be linked; this exception does not apply to
source-repository implementation work.

## Forks, Branches, And Pull Requests

- Contributors without write access should fork the target repository, create a
  branch in the fork, and open a pull request against the target's `main`.
- Contributors with write access may use a branch in the target repository.
- Keep branches focused and up to date. Do not mix unrelated fixes.
- Explain behavior changes and update relevant documentation and tests.
- Link the repository Issue and canonical task in every source implementation
  pull request. Use the documented no-task exception only in the two account
  infrastructure repositories.

There is no single account-wide build command. Each repository documents its
normal local check in its README, contribution guide, task file, or automation
entrypoint. Run those repository-specific checks and include the commands and
results in the pull request.

## Contribution Terms

Codegeist uses the [0BSD license](LICENSE) for these shared materials. By
intentionally submitting a contribution to a Codegeist repository that uses
these defaults, you provide that contribution under 0BSD unless the target
repository explicitly states another license. No Contributor License Agreement
or Developer Certificate of Origin sign-off is required.

Only submit work you have the right to contribute, and credit sources when
required.

## Security

Do not report vulnerabilities in public Issues, pull requests, tasks, roadmap
items, or Discord. Follow the private process in
[`SECURITY.md`](SECURITY.md), and never include credentials, tokens, or
sensitive configuration in a report.

## Cross-Repository Changes

Shared kits separate editable source from generated consumer content:

1. Change the owning repository on `main` through its Issue, task, branch, and
   pull request workflow.
2. After the source change is merged, use that repository's documented release
   process to generate `release`; never edit the generated branch directly.
3. In each consumer repository, update the submodule or other gitlink to the new
   release commit through that consumer's own Issue, task, and pull request.

Keep source changes, release generation, and consumer gitlink updates in that
order so every pinned version is traceable.
