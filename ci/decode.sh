#!/bin/bash
set -e
mkdir -p src
for name in ExploitChain.m HomeVC.m CreditsVC.m; do
  cat ci/${name}.b64.part* | base64 -d > "src/$name"
  echo "decoded src/$name ($(wc -c < src/$name) bytes)"
done
