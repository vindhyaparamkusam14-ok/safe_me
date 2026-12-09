# SafeMe – Personal Safety Companion

**Tagline:** Stay Connected. Stay Prepared. Stay Safe.

## Repository Contents
- `index.html`: Complete, self-contained SafeMe web application (SOS countdown, Live Location Sharing, Safe Journey, Safety Check-In, Trusted Circle, Nearby Help via OpenStreetMap Overpass, Notification Centre, and Privacy Settings).
- `supabase_schema.sql`: PostgreSQL schema and Row Level Security (RLS) policies for Supabase deployment.
- `.github/workflows/deploy.yml`: Automated GitHub Actions workflow for GitHub Pages.
- `.nojekyll`: Disables Jekyll processing on GitHub Pages.

## Deploy to GitHub Pages
1. Create a new repository on GitHub and push all files in this folder to the `main` branch:
   ```bash
   git init
   git add .
   git commit -m "Initial SafeMe deployment"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<your-repo>.git
   git push -u origin main
   ```
2. In your GitHub repository, go to **Settings → Pages**.
3. Under **Build and deployment → Source**, select **GitHub Actions**.
4. The included `.github/workflows/deploy.yml` workflow will automatically publish your site at `https://<your-username>.github.io/<your-repo>/` (HTTPS is required for browser GPS/Geolocation).
