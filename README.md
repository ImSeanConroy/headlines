# Headlines - Just the important stuff.

Headlines is a full-stack news summary project that publishes a daily, AI-generated global briefing.
It combines a React frontend, AWS Lambda services, S3 storage, API Gateway, CloudFront, and Terraform-managed infrastructure.

![Project Colors Demo](.github/imgs/repo-img.png) 

## Table of Contents

- [About the Project](#about-the-project)
- [Features](#features)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
- [Development, Testing and Linting](#development-testing-and-linting)
- [Production Deployment Flow](#production-deployment-flow)
- [Project Structure](#project-structure)
- [Contributing](#contributing)
- [License](#license)
- [Support](#support)

## About the Project

Headlines presents six high-impact global developments and a single daily outlook summary. The frontend reads report data from a public API endpoint, while a scheduled Lambda refreshes report content every day using Gemini and writes the latest payload to S3.

## Features

- Daily global outlook plus six concise report cards.
- API-backed content delivery through API Gateway and Lambda.
- Scheduled report generation using EventBridge and Gemini.
- Static frontend hosting on S3 + CloudFront.
- Infrastructure as code via Terraform.
- CI/CD frontend deploy to S3 using GitHub Actions + AWS OIDC role assumption.

## Architecture

- Frontend: React + Vite in frontend.
- Read API: Lambda in backend/api-service reads payload JSON from S3.
- Update API: Lambda in backend/update-service generates and writes new JSON to S3.
- Scheduler: EventBridge invokes update-service daily (cron(0 7 * * ? *)).
- Delivery: CloudFront serves frontend from S3 at headlines.<your-domain>.
- API domain: API Gateway custom domain at reports.<your-domain>.
- IaC: Terraform in infrastructure creates buckets, IAM roles/policies, Lambdas, API Gateway, CloudFront, ACM certs, and outputs.

## Getting Started

### Prerequisites

Before getting started, ensure you have the follwoing:

- [Node.js (>=18)](https://nodejs.org/)
- [npm](https://www.npmjs.com/)
- [Docker](https://www.docker.com/)
- [AWS](https://docs.aws.amazon.com/cli/)
- [Terraform](https://developer.hashicorp.com/terraform)
- You own and control the DNS zone for your domain.
- You can create CNAME records for both subdomains:
  - headlines.<your-domain>
  - reports.<your-domain>
- Your AWS account already has the GitHub OIDC provider created.

### Frontend only (fastest local setup)

Use this when infrastructure is already deployed and you only want to work on UI/UX.

1. **Clone the repository:**

```bash
git clone https://github.com/ImSeanConroy/headlines.git
cd headlines
```

2. **Install frontend dependencies:**

```bash
cd frontend
npm install
```

3. **Configure frontend environment variables:** Copy the example env file and fill in your values:

```bash
cp .env.example .env
nano .env
```

4. **Start the frontend react application:**

```bash
npm run dev
```

### AWS Configuration (Terraform)

1. **Install backend dependencies and build Lambda artifacts:** Terraform uploads pre-built zip files from infrastructure/lambda. Rebuild them whenever backend code changes.

```bash
cd backend/api-service
npm install
npm run zip

cd ../update-service
npm install
npm run zip
```

2. **Configure Terraform variables:** Create or update infrastructure/terraform.tfvars:

```hcl
organisation_name = "<org-or-name>"
project_name      = "headlines"
environment       = "production"

github_user       = "<github-user-or-org>"
github_repo       = "headlines"

gemini_api_key    = "<gemini-api-key>"
domain            = "example.com"
```

3. **Initialize and apply Terraform**

```bash
cd infrastructure
terraform init
terraform plan
terraform apply
```

4. **Capture the following outputs after apply for use later:**

```
AWS_S3_BUCKET
AWS_ROLE_ARN
CLOUDFRONT_DISTRIBUTION_ID
HEADLINES_DNS_TARGET
REPORTS_DNS_TARGET
HEADLINES_DOMAIN
REPORTS_DOMAIN
```

5. **Validate ACM certificates and DNS:** Terraform creates ACM certificates for:

- `headlines.<your-domain>` (us-east-1, for CloudFront)
- `reports.<your-domain>` (eu-central-1, for API Gateway Regional)


You must complete DNS validation records in your DNS provider if they are not auto-managed.
Then create CNAME records:

- `headlines.<your-domain>` -> HEADLINES_DNS_TARGET
- `reports.<your-domain>` -> REPORTS_DNS_TARGET

5. **Configure GitHub Actions deployment:** The workflow in .github/workflows/deploy.yml deploys frontend/dist to S3 on push to main.

Set these repository variables:

- `AWS_S3_BUCKET`: from Terraform output AWS_S3_BUCKET
- `AWS_REGION`: the region where the frontend bucket exists
- `VITE_API_URL`: https://reports.<your-domain>/headlines

Set this repository secret:

- `AWS_ROLE_ARN`: from Terraform output AWS_ROLE_ARN

After that, push to main to trigger deployment.

6. **Upload or refresh report data:** The infrastructure creates payload.json in the artifacts bucket, and EventBridge updates it daily at 07:00 UTC via update-service Lambda. To trigger an immediate refresh manually:

```bash
aws lambda invoke \
  --function-name <organisation-project-environment-update-service> \
  --region eu-central-1 \
  --payload '{}' \
  /tmp/update-response.json
cat /tmp/update-response.json
```

## Development, Testing and Linting

Frontend quality checks:

```bash
cd frontend
npm run lint
npm run build
```

Backend checks (both services):

```bash
cd backend/api-service && npm install
cd ../update-service && npm install
```

*Note: there are currently no automated test scripts defined for backend services.*

## Production Deployment Flow

This repository currently uses split deployment responsibilities:

1. Terraform provisions and updates AWS infrastructure.
2. Backend Lambda code is packaged manually by running npm run zip in each backend service.
3. Frontend is auto-deployed by GitHub Actions to S3 when code is pushed to main.
4. CloudFront serves the updated site content.

Recommended release sequence:

1. Package backend Lambdas if backend code changed.
2. Run terraform plan and terraform apply for infra and Lambda artifact updates.
3. Push frontend changes to main to trigger S3 deployment.
4. Confirm:
   - `headlines.<your-domain>` loads frontend.
   - `reports.<your-domain>/headlines` returns JSON.

## Project Structure

```text
headlines/
├── frontend/                  # React + Vite UI
├── backend/
│   ├── api-service/           # Lambda: serves JSON report from S3
│   ├── update-service/        # Lambda: generates daily report and writes to S3
│   ├── sample-payload.json    # Sample data structure for report payload
│   └── PROMPT.md              # Prompt reference used for report generation
├── infrastructure/
│   ├── main.tf                # Core AWS resources
│   ├── variables.tf           # Terraform inputs
│   ├── outputs.tf             # Terraform outputs used for deploy wiring
│   └── lambda/                # Built Lambda zip artifacts and payload seed file
└── .github/workflows/
    └── deploy.yml             # Frontend CI/CD deployment to S3
```

## Contributing

Contributions are welcome. Please open an issue or fork the repository, create a new branch (`feature/your-feature-name`) and submit a pull request for any enhancements or bug fixes.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for information.

## Support

If you are having problems, please let me know by [raising a new issue](https://github.com/ImSeanConroy/headlines/issues/new/choose).
