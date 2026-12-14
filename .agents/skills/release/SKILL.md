---
name: release
description: Prepare a coordinated clap-config-fallback release PR with release-plz. Use for automatic, minor, patch or exact version requests and release previews.
---

# Prepare the library release

Use release-plz 0.5.0 and cargo-semver-checks on PATH. Fetch origin/main and tags.
Check the latest reachable stable vX.Y.Z tag, workspace version and both crates.io versions
agree. If they differ, investigate an unfinished release before preparing another one.
Check for an existing release PR and reuse it for the same target.

Start from the reviewed origin/main SHA in an isolated worktree. Follow
[AGENTS.md](../../../AGENTS.md) for issues, tests and review. For a preview use a temporary
checkout and keep the results local.

1. Run `release-plz update` in the clean checkout. Inspect the proposed shared version
   and the commits and diff since the tag. Check for `!`, `BREAKING CHANGE:` and
   changes to generated code or documented configuration behavior that API checks can miss.
   Report skipped checks. Resolve potential unmarked breaks before choosing a version.
2. Select the target relative to the original version. For `$release auto`, use the
   minimum suggested by release-plz, accounting for the compatibility review. Before 1.0,
   compatible changes in 0.y.z (y > 0) take a patch and breaking changes take a minor.
   From 1.0 use patch for fixes, minor for features and major for breaks. If auto finds
   nothing to release, stop. For `$release` or `$release minor`, increment minor and
   reset patch. For `$release patch`, increment patch. Accept an explicit stable X.Y.Z.
   If a requested version fails to advance or falls below the required bump, explain why
   and ask before substituting a version.
3. For an override run `release-plz set-version X.Y.Z`. Verify both inherited versions,
   the root dependency on the derive crate, Cargo.lock and the README installation range.
   Update the README when the range changes. Keep no-serde-check private.
4. Use branch `release-plz-X.Y.Z` for the release PR. Commit the reviewed files as
   `chore: release X.Y.Z`. Run the repository checks, `cargo deny --locked check`
   and `cargo publish --workspace --locked --dry-run` from the clean commit.
   Verify both archives and the two aborted uploads. For a preview, stop here.
5. If main advanced, reassess and recheck the candidate. Open or update the PR with
   the issue, baseline, rationale, release notes, migration steps and verification results.
   Monitor CI. Leave merging to the maintainer. Only the main CI workflow publishes and tags.
