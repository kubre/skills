#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "usage: fetch-pr-images.sh <owner/repo> <pr-number> <output-directory>" >&2
  exit 2
fi

repository=$1
number=$2
directory=$3

mkdir -p "$directory"

body=$(gh api "repos/$repository/pulls/$number" \
  -H 'Accept: application/vnd.github.full+json' --jq '.body_html // ""')

addresses=$(printf '%s' "$body" |
  { grep -o '<img[^>]*src="[^"]*"' || true; } |
  sed 's/.*src="//; s/"$//; s/&amp;/\&/g')

if [ -z "$addresses" ]; then
  echo "no images in the PR description"
  exit 0
fi

index=0
failed=0
while IFS= read -r address; do
  index=$((index + 1))
  target="$directory/image-$index"
  if ! curl --silent --show-error --fail --location --output "$target" "$address"; then
    echo "image $index could not be downloaded" >&2
    failed=1
    continue
  fi
  case "$(file --brief --mime-type "$target")" in
    image/png) extension=png ;;
    image/jpeg) extension=jpg ;;
    image/gif) extension=gif ;;
    image/webp) extension=webp ;;
    *) extension=bin ;;
  esac
  mv "$target" "$target.$extension"
  echo "$target.$extension"
done <<< "$addresses"

exit "$failed"
