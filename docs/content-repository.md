# Content repository

By default, the portfolio uses the sample files in `src/content/` and `public/`. You can replace these files or use custom directories by setting `CONTENT_DIR` and `PUBLIC_DIR`. To use a separate GitHub repository for production content and public assets, set `CONTENT_REPO` to `true`. The production workflow then clones that repository's default branch for the build.

## Create the repository

1. On GitHub, choose **New repository** and create a private repository such as `portfolio-content`.
2. Clone the repository locally and create the directories `content/` and `public/`.
3. Copy [src/content/](../src/content/) into `content/` and [public/](../public/) into `public/` in the new repository.
4. Replace the sample text, social links, assets, and so on. Commit and push the files to the default branch of the content repository.

See [Creating a GitHub repository](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-new-repository).

```text
portfolio-content/
├── public/
│   ├── favicon.ico
│   ├── favicon.svg
│   └── profile.webp
└── content/
    ├── about/
    │   ├── de.md
    │   └── en.md
    ├── imprint/
    │   ├── de.md
    │   └── en.md
    ├── legal/
    │   ├── de.md
    │   └── en.md
    ├── privacy/
    │   ├── de.md
    │   └── en.md
    ├── profile/
    │   ├── de.json
    │   ├── en.json
    │   └── index.json
    ├── socials/
    │   └── index.json
    └── technologies/
        └── index.json
```

Files named `{de|en}.{md|json}` contain language-specific content and can be extended as additional languages are supported. Files named `index.json` contain content shared across all languages, such as social links and technologies. Follow the [content schemas](../src/content.config.ts) for the expected fields.

## Legal pages

Provide `privacy/{de|en}.md`, `imprint/{de|en}.md` and `legal/{de|en}.md` for all supported languages. The page headings are provided by the translations in `src/i18n/ui.ts`, so start each Markdown document with a level-two heading (`##`). No frontmatter is required.

The included legal documents are Swiss sample templates and must be adapted to the actual operating circumstances and applicable legal requirements before deployment.

## Create a read-only token

1. In your GitHub account, go to **Settings > Developer settings > Personal access tokens > Fine-grained tokens** and select **Generate new token**.
2. Enter a token name, choose an expiration, and select your account as the **Resource owner**.
3. Under **Repository access**, choose **Only select repositories** and select the content repository.
4. Under **Repository permissions**, set **Contents** to **Read-only**. GitHub adds **Metadata** access automatically.
5. Generate the token and save it as the `CONTENT_REPO_TOKEN` secret in the portfolio repository's [`production` environment](./github.md#production-environment).
6. Save the content repository's URL as `CONTENT_REPO_URL` and ensure `CONTENT_REPO` is set to `true` in the portfolio repository's [`production` environment](./github.md#production-environment).

See [Fine-grained personal access tokens](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token).
