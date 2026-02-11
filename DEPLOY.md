# Deployment Guide

## Deploying to Vercel

### Option 1: Using GitHub (Recommended)
1.  Initialize a git repository in this folder if you haven't already:
    ```bash
    git init
    git add .
    git commit -m "Initial commit"
    ```
2.  Push this code to a new repository on your GitHub account.
3.  Log in to [Vercel](https://vercel.com) and click **"Add New Project"**.
4.  Import your GitHub repository.
5.  Vercel will automatically detect `Vite` and configure the settings.
6.  Click **Deploy**.

### Option 2: Manual Upload (CLI)
1.  Install Vercel CLI: `npm i -g vercel`
2.  Run `vercel login`
3.  Run `vercel` inside this folder to deploy.

## Configuration Notes
- This project is configured to use `HashRouter` (URLs with `/#/`).
- `vite.config.ts` uses relative paths (`base: "./"`) which is safer for static hosting but works fine on Vercel too.
- A `vercel.json` file has been added to support Single Page Application (SPA) routing if you ever switch to `BrowserRouter`.

## Environment Variables
If you use Supabase or other APIs, ensure you add your Environment Variables (like `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`) in the Vercel Project Settings.
