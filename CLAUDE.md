# Project Instructions

## Project Overview
- Project name: Headlines
- Purpose: Publishes a daily, AI-generated global news briefing — one daily outlook summary plus six concise report cards.
- Main technologies:
  - Frontend: React 19, TypeScript, Vite, Tailwind CSS v4
  - Backend: Node.js AWS Lambdas (ES modules, `.mjs`), Gemini via `@google/genai`
  - Infrastructure: Terraform on AWS (S3, Lambda, API Gateway, EventBridge, CloudFront, ACM)
  - CI/CD: GitHub Actions deploys the frontend to S3 via AWS OIDC

## Architecture
- `backend/api-service` — Lambda that reads the report payload JSON from S3 and serves it through API Gateway (`reports.<domain>/headlines`).
- `backend/update-service` — Lambda that generates the daily report with Gemini and writes the payload to S3. Triggered by EventBridge daily at 07:00 UTC.
- `frontend` — reads report data from the API (`VITE_API_URL`) and is hosted on S3 + CloudFront (`headlines.<domain>`).
- The report payload shape is defined in `frontend/src/types/report.ts`, with an example in `backend/sample-payload.json`. Keep these and the update-service prompt (`backend/PROMPT.md`) consistent when changing the payload.

## Coding Standards
- Write clean, readable, maintainable code.
- Use meaningful variable and function names.
- Avoid unnecessary code duplication.
- Follow existing project conventions (TypeScript + function components/hooks in the frontend, plain ESM in Lambdas).
- Add comments where logic is complex.

## Project Structure
- `frontend/src/` - React application source
  - `components/` - UI components (`context`, `data`, `generic`, `reports`, `settings`, `types`)
  - `hooks/` - Custom hooks (e.g. `useDailyReport.ts`)
  - `types/` - Shared TypeScript types
  - `utils/` - Helper functions
- `backend/api-service/` - Read API Lambda
- `backend/update-service/` - Report generation Lambda
- `infrastructure/` - Terraform configuration; `infrastructure/lambda/` holds built Lambda zips and the seed payload
- `.github/workflows/deploy.yml` - Frontend deployment workflow

## Commands
- Frontend: `cd frontend && npm run dev | npm run lint | npm run build`
- Package a Lambda after backend changes: `cd backend/<service> && npm run zip` (writes to `infrastructure/lambda/<service>/function.zip`)
- Infrastructure: `cd infrastructure && terraform plan` — never run `terraform apply` without explicit approval.

## Development Rules
- Read existing code before making changes.
- Do not modify unrelated files.
- Explain significant architectural changes.
- Handle errors appropriately (Lambdas should return clear HTTP status codes and log failures).
- Keep changes focused and minimal.
- Never read out, log, or commit secrets: `infrastructure/terraform.tfvars`, `*.tfstate*`, and `.env` files contain credentials (e.g. the Gemini API key).
- Do not edit generated output (`frontend/dist`, `infrastructure/lambda/**/function.zip`) by hand.

## Testing
- There is currently no automated test suite. At minimum, run `npm run lint` and `npm run build` in `frontend/` after frontend changes.
- Add tests for new functionality where practical, and ask before adding a test framework.
- Do not claim tests or checks pass unless they have actually been run.

## Git
- Do not commit changes unless explicitly asked.
- Do not overwrite existing user changes.
- Write clear commit messages.
- Pushing to `main` triggers a production frontend deploy — do not push without explicit approval.

## Important Instructions
- Ask before introducing new dependencies.
- Follow the existing architecture.
- Prioritize security and performance.
