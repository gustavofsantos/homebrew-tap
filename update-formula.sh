#!/bin/sh
# Points a formula at a release: update-formula.sh <name> <version> <directory with its archives>
set -eu
formula="$(dirname "$0")/Formula/$1.rb"
sed -i "s/^  version \".*\"/  version \"$2\"/" "$formula"
for platform in darwin-arm64 darwin-amd64 linux-arm64 linux-amd64; do
	digest=$(sha256sum "$3/$1-$2-$platform.tar.gz")
	sed -i "s/sha256 \".*\" # $platform\$/sha256 \"${digest%% *}\" # $platform/" "$formula"
done
