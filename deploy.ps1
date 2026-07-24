param(
  [Parameter(Mandatory = $true)]
  [string]$ProjectId,
  [string]$Region = "asia-south1",
  [string]$ServiceName = "saathi"
)

$ErrorActionPreference = "Stop"

gcloud config set project $ProjectId
gcloud services enable run.googleapis.com aiplatform.googleapis.com cloudbuild.googleapis.com

$serviceAccount = "saathi-runtime@$ProjectId.iam.gserviceaccount.com"
try {
  gcloud iam service-accounts create saathi-runtime --display-name "Saathi Cloud Run runtime"
} catch {
  Write-Host "Service account already exists; continuing."
}

gcloud projects add-iam-policy-binding $ProjectId --member="serviceAccount:$serviceAccount" --role="roles/aiplatform.user"

gcloud run deploy $ServiceName `
  --source . `
  --region $Region `
  --allow-unauthenticated `
  --service-account $serviceAccount `
  --set-env-vars "GOOGLE_CLOUD_PROJECT=$ProjectId,GOOGLE_CLOUD_LOCATION=global,GEMINI_MODEL=gemini-2.5-flash"
