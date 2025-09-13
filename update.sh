#!/bin/bash

# The get latetst version from GitHub
# Update manually when new available
VERSION=0.0.1

echo "Downloading shodan OpenAPI spec"
curl -sL https://developer.shodan.io/api/openapi.json -O openapi.json

echo "Cleaning up old client library"
rm -rf build/*

echo "Generating client library using openapi-generator"
docker run --rm \
    --user $(id -u):$(id -g) \
  -v ${PWD}:/local openapitools/openapi-generator-cli generate \
  -i /local/openapi.json \
  -g ruby \
  -o /local/build \
  --package-name shodan \
  --additional-properties=packageVersion=$VERSION,\
gemName=shodan,\
gemSummary="Shodan API Client",\
gemDescription="Shodan API Client",\
moduleName="ShodanApi",\
gemVersion=$VERSION\
  --skip-validate-spec

echo "Building gem"
cd build
gem build shodan.gemspec
