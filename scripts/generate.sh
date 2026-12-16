#!/usr/bin/env bash
# Generates the client from schema/exponential-core.openapi.json with OpenAPI Generator (the pinned image below)
# into build/openapi/, then copies the generated library into lib/ and the generated reference into docs/.
# Never edit the generated files (lib/exponentialcms-client.rb, lib/exponentialcms-client/, docs/,
# .openapi-generator/): change the generator settings in openapi-generator.yaml and run this again.
# The hand-written parts (lib/exponentialcms/, the gemspec, the specs) are not touched.
set -euo pipefail
cd "$(dirname "$0")/.."
IMAGE=docker.io/openapitools/openapi-generator-cli:v7.17.0
out=build/openapi
rm -rf "$out"
mkdir -p "$out"
# NORMALIZE_31SPEC: OpenAPI 3.1 nullable types (["string", "null"]) become nullable before generation, so the models
# composed with allOf (Content of ContentBase) keep them nullable too. objectId (RichTextLink) is content_object_id in
# Ruby: object_id is every Ruby object's own method.
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/w" "$IMAGE" generate --skip-validate-spec \
  --openapi-normalizer NORMALIZE_31SPEC=true \
  -i /w/schema/exponential-core.openapi.json -g ruby -c /w/openapi-generator.yaml -o "/w/$out" \
  --global-property apiTests=false,modelTests=false \
  --name-mappings objectId=content_object_id
rm -rf lib/exponentialcms-client lib/exponentialcms-client.rb docs .openapi-generator
mkdir -p lib
cp -R "$out/lib/exponentialcms-client" "$out/lib/exponentialcms-client.rb" lib/
cp -R "$out/docs" docs
cp -R "$out/.openapi-generator" .openapi-generator
echo "PASS generated with $(cat .openapi-generator/VERSION)"
