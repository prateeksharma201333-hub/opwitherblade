#!/usr/bin/env bash
# Builds OPWitherBlade.jar and copies it into ./dist/
# Usage: ./build.sh
set -e

cd "$(dirname "$0")"

if command -v mvn >/dev/null 2>&1; then
    echo "Using local Maven install..."
    mvn -q clean package
elif command -v docker >/dev/null 2>&1; then
    echo "No local Maven found - using Docker (maven:3.9-eclipse-temurin-17) instead..."
    docker run --rm -v "$PWD":/project -w /project maven:3.9-eclipse-temurin-17 mvn -q clean package
else
    echo "Neither Maven nor Docker were found on this machine."
    echo "Install Maven (https://maven.apache.org/install.html) or Docker, then re-run this script."
    exit 1
fi

mkdir -p dist
cp target/OPWitherBlade-*.jar dist/
echo ""
echo "Done! Plugin jar is at: dist/$(ls dist | grep OPWitherBlade)"
echo "Copy that file into your server's plugins/ folder and restart the server."
