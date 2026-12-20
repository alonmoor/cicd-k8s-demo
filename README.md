# cicd-k8s-demo

CI/CD to Kubernetes: GitHub Actions (CI) + ArgoCD (CD, GitOps).

Flow: git push -> tests -> docker build & push (tag = short SHA) -> CI updates k8s/kustomization.yaml -> ArgoCD detects the Git change -> rolling update in the cluster.

## Layout
- app/                      Flask app + tests
- Dockerfile                image build
- k8s/                      Kubernetes manifests (Kustomize)
- argocd/application.yaml   ArgoCD Application watching k8s/
- .github/workflows/ci.yaml the CI pipeline

## Required GitHub secrets
- DOCKERHUB_USERNAME
- DOCKERHUB_TOKEN (Docker Hub access token, not your password)
