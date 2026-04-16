# AEP DevOps Manifests

This repo is the Git source of truth for AEP DEV and QA Kubernetes manifests.

## Layout

- `envs/dev`: manifests for namespace `aep-ps` and `aiml-dev`
- `envs/qa`: manifests for namespace `aep-qa` and `aiml-qa`
- `services-map.yaml`: Harbor image to manifest mapping for Jenkins
- `environments.yaml`: branch and namespace metadata
- `scripts/`: helper scripts for image updates, backups, and rollout checks

## Rules

- do not commit live secret values
- use `secret-template.yaml` files only as placeholders
- Jenkins should update image tags only, not rewrite unrelated fields
- keep manifests free of host-specific `nodeSelector` pinning for normal app workloads

## Secret Handling

Files named `secret-template.yaml` are templates only.

Before applying to a cluster:

1. copy the template to a real secret manifest outside Git, or
2. create the Kubernetes Secret through your secret-management workflow

Do not replace template placeholders with live secret values in this repo.
