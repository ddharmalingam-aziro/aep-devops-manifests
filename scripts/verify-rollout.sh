#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "usage: $0 <namespace> <deployment>" >&2
  exit 1
fi

namespace="$1"
deployment="$2"

kubectl rollout status "deploy/${deployment}" -n "$namespace"
kubectl get pods -n "$namespace" -o wide
kubectl get events -n "$namespace" --sort-by=.metadata.creationTimestamp | tail -n 100
