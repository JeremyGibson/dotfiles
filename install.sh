#!/bin/sh
chezmoi init --apply --source="$(cd "$(dirname "$0")" && pwd)"
