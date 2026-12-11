# secure-path-demo

A tiny demo of one idea: **code reaches production only through the secure path**.

| Check | When it runs | What it does |
|---|---|---|
| `secure-path` (dependency review) | every pull request | blocks a new library with a known critical flaw |
| `secret-scan` (Gitleaks) | every pull request | blocks keys and tokens in the code |
| `image-scan` (Trivy) | pull requests that change the image | reports known flaws in the app image (report only) |
| `build` | every merge to `main` | builds the app image and signs a build record for it |
| `deploy` | on demand | refuses any image without a signed build record from `build` on `main` |

- A rule on `main` says `dependency-review` and `secret-scan` must pass before merging. Nobody can skip it, including the repo owner.
- `hand-built image (demo)` pushes an image with no signed build record, as a stand-in for an image someone built by hand. `deploy` refuses it.
- The deploy step itself is a stand-in: no real cloud account sits behind it.

In a real company these rules would be set once for the whole GitHub organisation, not repo by repo.
