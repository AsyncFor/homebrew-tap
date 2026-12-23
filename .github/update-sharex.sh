#!/usr/bin/env bash
# Points Casks/sharex.rb at the latest ShareX release of AsyncFor/ShareOSX. Changes nothing when it is already current.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
cask=Casks/sharex.rb
release="$(gh api repos/AsyncFor/ShareOSX/releases/latest)"
tag="$(jq -r .tag_name <<<"$release")"
version="${tag#macos-v}"
[[ "$tag" == macos-v* && "$version" =~ ^[0-9]+(\.[0-9]+)+$ ]] || { echo "Unexpected release tag: $tag" >&2; exit 1; }

checksum() {
  local digest
  digest="$(jq -r --arg name "ShareX-$version-macos-$1.zip" '.assets[] | select(.name == $name) | .digest // ""' <<<"$release")"
  [[ "$digest" =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "Release $tag has no checksum for $1." >&2; exit 1; }
  echo "${digest#sha256:}"
}

arm="$(checksum arm64)"
intel="$(checksum x64)"
updated="$(sed -E \
  -e "s/^(  version )\"[^\"]*\"/\1\"$version\"/" \
  -e "s/(arm: +)\"[0-9a-f]{64}\"/\1\"$arm\"/" \
  -e "s/(intel: +)\"[0-9a-f]{64}\"/\1\"$intel\"/" "$cask")"

for value in "version \"$version\"" "$arm" "$intel"; do
  [[ "$updated" == *"$value"* ]] || { echo "Could not update $cask: $value is missing." >&2; exit 1; }
done

printf '%s\n' "$updated" >"$cask"
echo "$version"
