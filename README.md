# secure-path-demo

A tiny demo of one idea: **insecure code cannot be merged**.

- Every pull request into `main` runs the `secure-path` check.
- A branch rule on `main` says the check must pass before merging. Nobody can skip it, including the repo owner.
- The check fails if the pull request adds a library with a known **critical** security flaw.

In a real company this rule would be set once for the whole GitHub organisation, not repo by repo.
