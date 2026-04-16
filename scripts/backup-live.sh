#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "usage: $0 <namespace> <output-dir>" >&2
  exit 1
fi

namespace="$1"
output_dir="$2"

mkdir -p "$output_dir"
kubectl get deploy,svc,configmap,ingress -n "$namespace" -o yaml > "$output_dir/${namespace}-objects.yaml"
kubectl get deploy -n "$namespace" -o yaml > "$output_dir/${namespace}-deployments.yaml"
