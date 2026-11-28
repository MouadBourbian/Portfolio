# Vercel setup

GitHub Actions builds the site with Astro's Vercel adapter and deploys `.vercel/output` using `vercel deploy --prebuilt --prod`. The [project configuration](../vercel.json) disables Vercel's Git-triggered deployments.

## Team setup

Vercel provides a [default team](https://vercel.com/docs/accounts#default-team) during account setup. If you need a separate team, see [Creating a team](https://vercel.com/docs/accounts#creating-a-team).

### Find your team ID

1. Open the [Vercel dashboard](https://vercel.com/dashboard) and select your team.
2. Navigate to **Settings > General > Team ID**.
3. Copy the ID into the GitHub production environment as `VERCEL_ORG_ID`.

See [Find your team ID](https://vercel.com/docs/accounts#find-your-team-id).

## Project setup

1. Open [New Project](https://vercel.com/new).
2. Select _Only need Web Analytics or Speed Insights? Create an empty project._
3. Choose your team, enter a project name (e.g. `portfolio`), and create the project.
4. Open the project's **Settings > General > Project ID**.
5. Copy the ID into the GitHub production environment as `VERCEL_PROJECT_ID`.
6. Under **Settings > Build and Deployment**, set **Node.js Version** to **24.x**.

See [Creating a project](https://vercel.com/docs/projects/managing-projects#creating-a-project) and [Project settings](https://vercel.com/docs/project-configuration/project-settings#general-settings).

## Deployment token

1. Open [Account Tokens](https://vercel.com/account/tokens).
2. Create a token scoped to your team and choose an expiration.
3. Save the token as `VERCEL_TOKEN` in the GitHub production environment secrets.

## Domain setup

Use the project's default `vercel.app` domain or configure a [custom domain](https://vercel.com/docs/domains/set-up-custom-domain) under **Settings > Domains**.

Set the GitHub production variable `SITE_URL` to the HTTPS URL of your production domain.
