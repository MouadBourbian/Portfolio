# Portfolio

A bilingual personal portfolio built using Astro, TypeScript, Tailwind CSS and daisyUI. It contains a profile, social links, an about section and a tech stack, all in English and German.

## Getting Started

### Prerequisites

- Node.js 24.x
- npm 11.x

### Installation

```bash
git clone https://github.com/MouadBourbian/Portfolio.git
cd Portfolio
npm install
```

### Running Locally

```bash
npm run dev
```

Open http://localhost:4321/ to view the app.

## Available Scripts

- `npm run dev` – Runs the app in development mode.
- `npm run build` – Builds the app for production.
- `npm run check` – Runs Astro diagnostics.
- `npm run test:e2e` – Runs end-to-end tests using Playwright.
- `npm run format` – Formats the codebase using Prettier.
- `npm run format:check` – Checks code formatting without making changes.
- `npm run lint` – Runs linting checks.
- `npm run lint:fix` – Fixes linting issues automatically.

## Configuration

| Variable      | Required | Description                 | Default                 |
| ------------- | -------- | --------------------------- | ----------------------- |
| `CONTENT_DIR` | No       | Directory for content files | `./src/content`         |
| `PUBLIC_DIR`  | No       | Directory for public files  | `./public`              |
| `SITE_URL`    | No       | URL of the site             | `http://localhost:4321` |

## Documentation

- [Content repository](./docs/content-repository.md)
- [GitHub Actions and production environment](./docs/github.md)
- [Vercel and deployment](./docs/vercel.md)
