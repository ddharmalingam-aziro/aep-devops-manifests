#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "usage: $0 <manifest-path> <image-repo> <image-tag>" >&2
  exit 1
fi

manifest_path="$1"
image_repo="$2"
image_tag="$3"

sed -i "s#image: ${image_repo}:.*#image: ${image_repo}:${image_tag}#g" "$manifest_path"
