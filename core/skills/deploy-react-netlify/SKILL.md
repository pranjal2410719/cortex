---
name: deploy-react-netlify
description: Provides expert guidance, workflows, and configuration templates for deploying React single-page applications (SPAs) to Netlify using the Netlify CLI or Git integration, with robust handling of routing redirects, environment variables, and build settings.
---

# Deploying React Applications to Netlify

This skill provides step-by-step instructions and configuration patterns to deploy modern React applications (Vite, Create React App, Next.js, etc.) to Netlify efficiently and with high reliability.

## 🚀 Core Deployment Methods

You can deploy React applications to Netlify using two primary strategies:

### 1. Continuous Deployment via Git Integration (Recommended)
This connects Netlify directly to a GitHub, GitLab, or Bitbucket repository for automatic builds and deployments on every push.

*   **Build command:** `npm run build` (or `yarn build` / `pnpm build`)
*   **Publish directory:** `dist` (for Vite) or `build` (for Create React App)

### 2. Manual Deployment via Netlify CLI
Use the CLI to deploy directly from a local terminal or custom CI/CD pipelines.

1. **Install Netlify CLI globally or locally:**
   ```bash
   npm install -g netlify-cli
   ```
2. **Log in to your Netlify account:**
   ```bash
   netlify login
   ```
3. **Build the production application:**
   ```bash
   npm run build
   ```
4. **Initialize/Link your Netlify site:**
   ```bash
   netlify init
   ```
5. **Deploy to a draft preview:**
   ```bash
   netlify deploy --dir=dist
   ```
6. **Deploy to live production:**
   ```bash
   netlify deploy --prod --dir=dist
   ```

---

## 🛠️ The Essential `netlify.toml` Configuration

To avoid routing errors and customize build settings, create a `netlify.toml` file at the root of your project directory:

```toml
[build]
  # The directory to run the build command in (default is root)
  publish = "dist"
  
  # The command to compile the React application
  command = "npm run build"

# CRITICAL: Prevent 404 errors on browser refresh in React SPAs (Vite, React Router)
[[redirects]]
  from = "/*"
  to = "/index.html"
  status = 200
```

---

## ⚠️ Common Gotchas & Fixes

### 1. Single Page App (SPA) 404 on Refresh
*   **The Issue:** When using React Router, refreshing any route other than `/` causes a Netlify `404 Not Found` error because Netlify tries to find a physical folder/file matching that URL path.
*   **The Solution:** Add the redirect rule in `netlify.toml` (shown above) or create a file named `_redirects` in your public asset directory (e.g., `public/_redirects` for Vite/CRA) with the following content:
    ```text
    /*    /index.html   200
    ```

### 2. Managing Environment Variables (`.env`)
*   **Local setup:** React projects typically use `VITE_` or `REACT_APP_` prefixes for environment variables.
*   **Netlify setup:**
    *   **Through UI:** Go to **Site Configuration > Environment Variables** and add your variables.
    *   **Through CLI:** Run `netlify env:set KEY VALUE`.
    *   **In `netlify.toml` (Optional for public keys):**
        ```toml
        [build.environment]
          VITE_API_URL = "https://api.production.com"
        ```

### 3. Vite Build Optimization
If deploying a Vite + React application, ensure that your `vite.config.js` does not have hardcoded absolute paths that could break asset loading on Netlify. A basic configurations should have:
```javascript
export default defineConfig({
  plugins: [react()],
  // Ensure base path is set to root '/'
  base: '/',
})
```
