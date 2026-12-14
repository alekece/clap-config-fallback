# Review Instructions

Read this file from the base branch. For a PR that introduces this file, use the base branch's repository guidance.

## What Counts as Important

- A change that bypasses clap as the final parser, validator, or error reporter, or breaks documented fallback precedence, configuration shapes, or feature gates.
- A change that breaks the shared library and derive contract, including generated code that fails for supported downstream callers.
- A panic on malformed input or a diagnostic that exposes configuration secrets.
- An unmarked breaking change to public APIs, generated code, features, or documented CLI and configuration behavior. Check for `!` before the colon in the PR and breaking commit titles, a migration note in the PR, and a `BREAKING CHANGE:` commit footer.
- A change that breaks the declared minimum Rust version or skips, weakens, or misroutes CI coverage.
- A missed acceptance criterion, verification that fails to establish the requested behavior, or documentation that disagrees with the code or repository rules.

Style and naming are nits at most.

## What to Check

- New behavior has tests that cover the observable contract. Bug fixes have a regression test that fails without the fix. For docs and CI configuration, use checks appropriate to the change.
- Changes to the library or derive API preserve the documented behavior for callers. Review feature configurations and generated code when the change affects them.
- Public documentation describes the contract callers rely on. Use the README for usage and supported configuration, and Rust API docs for detailed contracts and examples.

## How to Report

- Report at most three nits. Focus dependency reviews on meaningful lockfile changes and the resulting dependency graph.
- Let CI report routine formatting, lint, type, and test failures. Flag missing coverage or checks that test the wrong behavior.
- Give a file and line for each finding. Distinguish confirmed behavior from a hypothesis.
- Label pre-existing problems separately and keep them non-blocking. Avoid duplicating findings.
- Start the summary with the count by severity and say when there are no findings.
