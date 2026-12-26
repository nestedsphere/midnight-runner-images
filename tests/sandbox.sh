#!/usr/bin/env bash
set -euo pipefail

test "$(id -u)" -ne 0
test -w "$HOME"
test -w /mise
mkdir /data/workspace /data/guest-logs
cd /data/workspace

git init -q
gh --version
gh stack --version
node --version
npm --version
go version
python --version
ruby --version
rg --version
jq --version
yq --version
helm version --short
test -r "$HOME/.agents/skills/mise/SKILL.md"
mise install jq@1.7.1
mise exec jq@1.7.1 -- jq --version
python -m venv "$HOME/test-venv"
printf 'int main(void) { return 0; }\n' | gcc -x c - -o "$HOME/test-gcc"
"$HOME/test-gcc"

pg_virtualenv bash -euc '
  test "$(psql -XAtc "SELECT 1")" = 1
  test "$(psql -XAtc "SHOW listen_addresses")" = localhost
  createdb sandbox_test
  test "$(psql -XAtd sandbox_test -c "SELECT current_database()")" = sandbox_test
  dropdb sandbox_test
  printf "%s\n" "$PGPORT" > postgres-test-port
'
if pg_isready -q -h localhost -p "$(cat postgres-test-port)"; then
  echo 'PostgreSQL is still running after pg_virtualenv exited.' >&2
  exit 1
fi
printf 'PostgreSQL query, database creation, and cleanup passed.\n'

test ! -e /usr/bin/chromium
npm install --no-audit --no-fund --no-save playwright@1.66.0
npx playwright install chromium
node --input-type=module <<'EOF'
import assert from 'node:assert/strict';
import { chromium } from 'playwright';

const browser = await chromium.launch();
try {
  const page = await browser.newPage();
  await page.goto('data:text/html,<title>Sandbox smoke test</title>');
  assert.equal(await page.title(), 'Sandbox smoke test');
  console.log('Playwright Chromium launched as the Sandbox user.');
} finally {
  await browser.close();
}
EOF
