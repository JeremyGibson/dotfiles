#!/bin/sh
cd "$(dirname "$0")"
chezmoi init --source="$(pwd)"
chezmoi init --apply --keep-going
