#!/usr/bin/env bash
# tag-videos.sh — put m10-v<V>-end tags on an architecture repo's branch tips.
#
# The architecture repos are public and keep their branch names, so the course's
# one-tag-per-video convention is applied additively. See VIDEO-TAGS.md.
#
#   ./tag-videos.sh <repo-dir> <mapping-file> [--push]
#
# The mapping file is one "<branch> <video-number>" pair per line; blank lines and
# lines starting with # are ignored:
#
#   modular-monolith        4
#   modularity-3-eslint-rules  3
#
# Without --push the tags are created locally only, so you can read them back before
# anything reaches GitHub.

set -euo pipefail

repo=${1:-}
mapping=${2:-}
push=${3:-}
module=${MODULE:-10}

if [[ -z $repo || -z $mapping ]]; then
  echo "usage: $0 <repo-dir> <mapping-file> [--push]" >&2
  exit 1
fi
[[ -d $repo/.git ]] || { echo "$repo is not a git repository" >&2; exit 1; }
[[ -f $mapping ]]   || { echo "$mapping not found" >&2; exit 1; }

created=() skipped=() conflicts=()

while read -r branch video _rest; do
  [[ -z ${branch:-} || $branch == \#* ]] && continue

  if ! git -C "$repo" rev-parse --verify --quiet "refs/heads/$branch" >/dev/null; then
    echo "  ! $branch — no such branch, skipping" >&2
    continue
  fi

  tag="m${module}-v${video}-end"
  target=$(git -C "$repo" rev-parse "$branch")

  if existing=$(git -C "$repo" rev-parse --verify --quiet "refs/tags/$tag^{commit}"); then
    if [[ $existing == "$target" ]]; then
      skipped+=("$tag")
    else
      # A tag a student has already checked out must never change meaning.
      conflicts+=("$tag -> $branch (tag is on ${existing:0:8}, branch is ${target:0:8})")
    fi
    continue
  fi

  git -C "$repo" tag -a "$tag" "$branch" -m "Module $module, video $video — end state ($branch)"
  created+=("$tag -> $branch")
done < "$mapping"

printf '\n%s\n' "$repo"
for t in "${created[@]:-}";   do [[ -n $t ]] && echo "  + $t"; done
for t in "${skipped[@]:-}";   do [[ -n $t ]] && echo "  = $t (already correct)"; done
for t in "${conflicts[@]:-}"; do [[ -n $t ]] && echo "  ! $t"; done

if ((${#conflicts[@]})); then
  echo -e "\nrefusing to move existing tags — resolve the conflicts above first" >&2
  exit 1
fi

if [[ $push == "--push" ]]; then
  if ((${#created[@]})); then
    git -C "$repo" push origin "${created[@]%% ->*}"
    echo "  pushed ${#created[@]} tag(s)"
  else
    echo "  nothing new to push"
  fi
else
  echo -e "\n  local only — re-run with --push to publish"
fi
