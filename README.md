# Azure Pipelines — Baseline CI/CD Suite

An opinionated implementation of Microsoft’s "DevOps pipelines baseline architecture" for Azure DevOps pipelines. It implements the basic workflow: PR validation, CI, and gated CD with staging and production releases, plus monitoring and rollback support.

## What’s included
- PR pipeline (azure-pipelines-pr.yml): lint, restore, build, unit tests, security scans.
- CI pipeline (azure-pipelines-ci.yml): fetch secrets, build, unit & integration tests, produce artifacts.
- CD pipeline (azure-pipelines-cd.yml): automated promotion to staging, manual approval gate, deploy to production, and rollback steps.
- Health-check pipeline (azure-pipelines-HC.yml): scheduled pipeline that runs application health checks and alert hooks regularly.
- VM setup script (scripts/setup-vm.sh) — idempotent provisioning script to install runtime dependencies, agents, monitoring agents, and configure system settings for staging/production VMs.

## Key workflow
1. Developer opens PR → PR pipeline runs checks (lint, build, unit tests).
2. Merge to main triggers CI → CI builds, runs tests (unit + integration), runs security scans, publishes artifacts.
3. CD triggered on CI artifact → CD deploys to staging automatically, runs smoke/integration tests.
4. Manual approval → after staging validation, CD deploys to production; rollback job available to revert using slot swap or prior artifact.

## How to use
1. Configure Azure DevOps project, Service Connections, and Key Vault access.
2. Update pipeline YAML files with your repo paths, artifact names, and environment names.
3. Configure environment approvals and protection policies in Azure DevOps.
4. Run a PR to validate the PR pipeline, then merge to trigger CI/CD.

## Recommendations
- Protect main with branch policies and required checks.
- Use staging as a rollback environment or maintain a dedicated rollback environment.

