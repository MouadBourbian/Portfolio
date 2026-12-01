# GitHub repository setup

Create the [Vercel project](./vercel.md) to obtain the values required by the production workflow. To keep production content in a separate repository, follow the [content repository setup](./content-repository.md).

## Production environment

In the portfolio repository, go to **Settings > Environments > New environment** and create `production`.

Add these under **Environment secrets**.

| Variable             | Required                    | Description                                                                         | Default |
| -------------------- | --------------------------- | ----------------------------------------------------------------------------------- | ------- |
| `CONTENT_REPO_TOKEN` | Yes: If `CONTENT_REPO=true` | Fine-grained GitHub token with Read-Only Contents access to the content repository. | –       |
| `VERCEL_TOKEN`       | Yes                         | Vercel access token for the team that owns the project.                             | –       |

Add these under **Environment variables**.

| Variable            | Required                    | Description                                         | Default                                          |
| ------------------- | --------------------------- | --------------------------------------------------- | ------------------------------------------------ |
| `CONTENT_REPO`      | No                          | Set to `true` to use a separate content repository. | `false`                                          |
| `CONTENT_REPO_URL`  | Yes: If `CONTENT_REPO=true` | URL of the content repository.                      | –                                                |
| `CONTENT_DIR`       | Yes: If `CONTENT_REPO=true` | Path to the content directory in the repository.    | `src/content` (local), `content` (separate repo) |
| `PUBLIC_DIR`        | Yes: If `CONTENT_REPO=true` | Path to the public directory in the repository.     | `public`                                         |
| `SITE_URL`          | Yes                         | URL of the deployed site.                           | –                                                |
| `VERCEL_ORG_ID`     | Yes                         | Vercel organization ID.                             | –                                                |
| `VERCEL_PROJECT_ID` | Yes                         | Vercel project ID.                                  | –                                                |

See [Managing GitHub deployment environments](https://docs.github.com/en/actions/how-tos/deploy/configure-and-manage-deployments/manage-environments).

## Workflow triggers

| Workflow                                          | Trigger                               | What runs                                                                                        |
| ------------------------------------------------- | ------------------------------------- | ------------------------------------------------------------------------------------------------ |
| [CI](../.github/workflows/ci.yml)                 | Pull requests and pushes to `develop` | Astro diagnostics, ESLint, and Playwright tests with the sample content.                         |
| [Production](../.github/workflows/production.yml) | Pushes to `main`                      | Runs CI, builds the site with the configured content, and uploads the prebuilt output to Vercel. |

To publish content stored in the Portfolio Repository, merge or push the changes into the `main` branch. If you are using a separate content repository, ensure that its default branch is up to date with the latest content and public folder before merging or pushing changes into `main`. The workflow clones the content repository's default branch when deployment runs.

## Dependency updates

[Dependabot](../.github/dependabot.yml) opens pull requests on the following schedule:

| Ecosystem      | Schedule | Grouping                                                                                  |
| -------------- | -------- | ----------------------------------------------------------------------------------------- |
| npm            | Weekly   | Minor and patch updates are batched into one pull request; major updates open separately. |
| GitHub Actions | Monthly  | All updates are batched into one pull request.                                            |

In the portfolio repository, go to **Settings > Advanced Security** and enable:

- **Dependency graph**
- **Dependabot alerts** and **Malware alerts**
- **Dependabot security updates**

See [Configuring Dependabot security updates](https://docs.github.com/en/code-security/how-tos/secure-your-supply-chain/secure-your-dependencies/configure-security-updates).

## Repository security

In the portfolio repository, go to **Settings > Advanced Security** and enable:

- **Secret Protection** and **Push protection** to detect and block accidentally committed tokens.

See [About secret scanning](https://docs.github.com/en/code-security/secret-scanning/introduction/about-secret-scanning).
