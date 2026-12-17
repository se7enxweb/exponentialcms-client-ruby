#!/usr/bin/env bash
# Generates the client from schema/exponential-$CONTRACT.openapi.json with OpenAPI Generator (the pinned image below)
# into build/openapi/, then copies the generated library into lib/ and the generated reference into docs/.
# Never edit the generated files (lib/exponentialcms-client.rb, lib/exponentialcms-client/, docs/,
# .openapi-generator/): change the generator settings in openapi-generator.yaml and run this again.
# The hand-written parts (lib/exponentialcms/, the gemspec, the specs) are not touched.
set -euo pipefail
cd "$(dirname "$0")/.."
# CONTRACT=core|extended picks the kernel document (scripts/sync-contract.sh); default extended
CONTRACT=${CONTRACT:-extended}
case "$CONTRACT" in core|extended) ;; *) echo "FAIL CONTRACT=$CONTRACT: use core or extended" >&2; exit 1 ;; esac
IMAGE=docker.io/openapitools/openapi-generator-cli:v7.17.0
out=build/openapi
rm -rf "$out"
mkdir -p "$out"
python3 scripts/flatten-allof.py schema/exponential-$CONTRACT.openapi.json "$out/contract.json"
# NORMALIZE_31SPEC: OpenAPI 3.1 nullable types (["string", "null"]) become nullable before generation;
# flatten-allof.py keeps them for Content (allOf [ContentBase]) as well. objectId (RichTextLink) is content_object_id in
# Ruby: object_id is every Ruby object's own method.
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/w" "$IMAGE" generate --skip-validate-spec \
  --openapi-normalizer NORMALIZE_31SPEC=true \
  -i "/w/$out/contract.json" -g ruby -c /w/openapi-generator.yaml -o "/w/$out" \
  --global-property apiTests=false,modelTests=false \
  --name-mappings objectId=content_object_id
rm -rf lib/exponentialcms-client lib/exponentialcms-client.rb docs .openapi-generator
mkdir -p lib
cp -R "$out/lib/exponentialcms-client" "$out/lib/exponentialcms-client.rb" lib/
cp -R "$out/docs" docs
cp -R "$out/.openapi-generator" .openapi-generator
echo "PASS generated with $(cat .openapi-generator/VERSION)"
