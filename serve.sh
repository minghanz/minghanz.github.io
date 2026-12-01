#!/usr/bin/env bash
# Preview the website locally at http://localhost:4000 (Linux, macOS, Git Bash).
# Usage: ./serve.sh   (stop with Ctrl+C). See LOCAL-SETUP.md for the one-time setup.
set -e

# Work from the folder this file lives in, wherever it was started from.
cd "$(dirname "$0")"

if ! command -v bundle >/dev/null 2>&1; then
    echo "Ruby's 'bundle' command was not found. Follow the one-time setup in LOCAL-SETUP.md."
    exit 1
fi

# Install the site's Ruby packages the first time, or after Gemfile changes.
bundle check >/dev/null 2>&1 || bundle install

# _config.dev.yml switches links to localhost and turns off analytics.
exec bundle exec jekyll serve --config _config.yml,_config.dev.yml --livereload --open-url
