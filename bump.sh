#!/usr/bin/env bash
# Points a cask at the newest GitHub release of its app: ./bump.sh quicknote
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
name="${1:?cask name}"
cask="Casks/${name}.rb"
file="$(sed -nE 's#^  url ".*/([^/"]+)"$#\1#p' "${cask}")"
release="$(gh api "repos/faalbane/${name}/releases/latest" \
  --jq "[.tag_name, (.assets[] | select(.name == \"${file}\") | .digest)] | join(\" \")")"
read -r tag digest <<<"${release}"
if [[ "${digest}" != sha256:* ]]
then
  echo "the newest release of ${name} has no ${file}" >&2
  exit 1
fi
sed -i '' -e "s/^  version \".*\"/  version \"${tag#v}\"/" -e "s/^  sha256 \".*\"/  sha256 \"${digest#sha256:}\"/" "${cask}"
