# Saathi — Generative AI for Youth Mental Wellness

A deployable Google Cloud Run MVP for confidential, culturally sensitive mental-wellness support for young people in India. Chat history and mood check-ins stay in the user's browser; the server does not persist conversations.

## What it includes

- Gemini on Vertex AI, invoked only from the backend
- Deterministic self-harm / suicide guard before an AI request, with Indian crisis resources
- Prompt rules that prohibit diagnosis, medication advice, and false confidentiality claims
- Browser-local chat history, mood check-ins, privacy dialog, and one-click clear-chat
- Responsive single-page interface

## Deploy to Cloud Run

Prerequisites: a Google Cloud project with billing enabled and the `gcloud` CLI signed in. From this project folder, run:

```powershell
.\deploy.ps1 -ProjectId YOUR_PROJECT_ID
```

The script enables required APIs, creates a least-privilege Cloud Run runtime service account, grants it Vertex AI User access, and deploys the service. It will print the live HTTPS URL.

To run the steps manually instead:

```powershell
gcloud config set project YOUR_PROJECT_ID
gcloud services enable run.googleapis.com aiplatform.googleapis.com cloudbuild.googleapis.com
gcloud iam service-accounts create saathi-runtime --display-name "Saathi Cloud Run runtime"
gcloud projects add-iam-policy-binding YOUR_PROJECT_ID --member="serviceAccount:saathi-runtime@YOUR_PROJECT_ID.iam.gserviceaccount.com" --role="roles/aiplatform.user"
gcloud run deploy saathi --source . --region asia-south1 --allow-unauthenticated --service-account saathi-runtime@YOUR_PROJECT_ID.iam.gserviceaccount.com --set-env-vars GOOGLE_CLOUD_PROJECT=YOUR_PROJECT_ID,GOOGLE_CLOUD_LOCATION=global,GEMINI_MODEL=gemini-2.5-flash
```

Use the HTTPS URL printed by the deploy command. Do not put a Gemini API key in frontend code.

## Local run

```powershell
npm install
gcloud auth application-default login
$env:GOOGLE_CLOUD_PROJECT="YOUR_PROJECT_ID"
$env:GOOGLE_CLOUD_LOCATION="global"
npm start
```

Open `http://localhost:8080`. Without `GOOGLE_CLOUD_PROJECT`, the app intentionally runs in a safe demo mode rather than contacting Gemini.

## Important production work before a public launch

This is an MVP, not a clinical service. Have a licensed clinician review the safety policy, validate every supported language, establish an India-specific crisis escalation protocol, complete legal/privacy review, add monitoring and abuse controls, and conduct red-team testing before offering it as a real mental-health service.
