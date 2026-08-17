# CashFlow Coach

Cash-flow planning prototype (Workshop 5 — second app). A single self-contained SPA
(dashboard, tax set-aside, emergency buffer, and an "ask the coach" assistant view).

Deployed to **Google Cloud Run** (instructor-approved alternative to AWS App Runner),
mirroring the deployment flow used for the first app, PulseDeck.

## Run locally

```bash
npm install
npm run dev        # http://localhost:5173
```

## Production build

```bash
npm run build      # outputs static files to /dist
npm start          # serves /dist on http://localhost:8080 (serve -s)
```

## Deployment (Google Cloud Run)

The app ships with a multi-stage `Dockerfile` (build the Vite app → serve `/dist`
on `$PORT`, which Cloud Run sets to 8080).

```bash
# 1. Push code to GitHub
gh repo create cashflow-coach-app --public --source . --remote origin --push

# 2. Deploy to Cloud Run (builds from source, returns a public URL)
gcloud run deploy cashflow-coach \
  --source . \
  --region us-central1 \
  --allow-unauthenticated \
  --port 8080
```

## Cost safety & cleanup (after grading)

Cloud Run scales to zero, so idle cost is ~$0. To remove entirely:

```bash
gcloud run services delete cashflow-coach --region us-central1
```
