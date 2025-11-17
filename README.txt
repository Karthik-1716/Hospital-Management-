Hospital Deployment Package
===========================

Contents:
- hospital-frontend (if uploaded)
- hospital-backend (if uploaded)
- hospital-chart (Helm chart configured with templates and values.yaml)

What I did:
- Created a Helm chart (hospital-chart) with Deployment and Service templates for frontend and backend
- Added readiness and liveness probes, configurable images, ports and replica counts via values.yaml
- Packaged everything into a single zip for you to download and use
- NOTE: I did not push anything to GitHub or deploy to a cluster (per your request).

How to use:
1. Inspect or modify values.yaml to set your image names/tags:
   - frontend.image, frontend.tag, frontend.replicas, frontend.port, frontend.service.nodePort
   - backend.image, backend.tag, backend.replicas, backend.port
2. Build Docker images for frontend/backend and push to a registry accessible by your cluster, or load images into your cluster nodes.
3. Install the chart locally against your cluster:
   helm install hospital-release ./hospital-chart
4. Verify with kubectl get pods, kubectl get svc