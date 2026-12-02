#!/usr/bin/env sh

# SPDX-FileCopyrightText: © 2025 Sebastian Davids <sdavids@gmx.de>
# SPDX-License-Identifier: Apache-2.0

set -eu

nvm_version='0.41.0'

find . -type d -name node_modules -prune -exec rm -rf -- {} \;

tmpfile="$(mktemp)"
trap 'rm -f "${tmpfile}"' EXIT HUP INT TERM

curl --output "${tmpfile}" --location --fail --silent --show-error "https://raw.githubusercontent.com/nvm-sh/nvm/v${nvm_version}/install.sh"

bash "${tmpfile}"

# https://github.com/nvm-sh/nvm/tree/master#compatibility-issues
set +e

# shellcheck disable=SC1091
. "${HOME}/.nvm/nvm.sh"

nvm install

nvm use --silent

set -e

npm install --ignore-scripts=true --fund=false --audit=false

npm cache clean --force >/dev/null 2>&1
