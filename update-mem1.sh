#!/bin/sh
# Points Formula/mem1.rb at a release: update-mem1.sh <version> <directory with its archives>
set -eu
formula="$(dirname "$0")/Formula/mem1.rb"
sed -i "s/^  version \".*\"/  version \"$1\"/" "$formula"
for platform in darwin-arm64 darwin-amd64 linux-arm64 linux-amd64; do
	digest=$(sha256sum "$2/mem1-$1-$platform.tar.gz")
	sed -i "s/sha256 \".*\" # $platform\$/sha256 \"${digest%% *}\" # $platform/" "$formula"
done
