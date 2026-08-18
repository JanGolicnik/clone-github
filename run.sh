#!/usr/bin/env bash
ROOT=/home/jan/clone-github/repos
gh repo list --limit 1000 --json nameWithOwner,description | jq -r ".[] | [.nameWithOwner, .description] | @tsv" |
while IFS=$'\t' read -r name description; do
    dir="$ROOT/$name"
    if [ -d "$dir" ]; then
        git -C "${dir}" fetch --all --prune --verbose
    else
        git clone --mirror "git@github.com:$name.git" "${dir}"
    fi
done
