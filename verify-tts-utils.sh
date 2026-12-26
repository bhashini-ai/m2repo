#!/usr/bin/env bash
# Resolve the same release as a new Jenkins agent, without touching ~/.m2/repository.
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
case "$#:${1:-}" in
  0:) url="file://$root" ;;
  1:--published) url=https://raw.githubusercontent.com/bhashini-ai/m2repo/repository ;;
  *) echo 'Usage: bash verify-tts-utils.sh [--published]' >&2; exit 2 ;;
esac
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
cd "$work"
mvn -B -C -ntp -Dmaven.repo.local="$work/cache" \
  org.apache.maven.plugins:maven-dependency-plugin:3.8.1:get \
  "-DremoteRepositories=bhashini-m2repo::default::$url" \
  -Dartifact=ai.bhashini.tts:TTS_Utils:1.0 -Dtransitive=true

cd cache/ai/bhashini/tts/TTS_Utils/1.0
for ext in jar pom; do
  grep -Fxq "TTS_Utils-1.0.$ext>bhashini-m2repo=" _remote.repositories ||
    { echo "Unexpected Maven source for $ext" >&2; exit 1; }
done
sha256sum -c - <<'CHECKSUMS'
8ed83ead760768844cd2977bbab49431ff15e7f11a55cbcc11be5f1e8e1a94ae  TTS_Utils-1.0.jar
d691b108ba91df8cd051d566e00deec2c99c3f60e9dfba300d0e4f6221737d88  TTS_Utils-1.0.pom
CHECKSUMS
