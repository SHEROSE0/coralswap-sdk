#!/usr/bin/env bash
set -e

BRANCH_NAME="feat/staking-integration-tests"

echo "1. Creating/switching to branch: $BRANCH_NAME..."
git checkout "$BRANCH_NAME" 2>/dev/null || git checkout -b "$BRANCH_NAME"

echo "2. Staging all changes..."
git add .

echo "3. Committing changes..."
git commit -m "test(staking): add integration tests for staking module on testnet (#454)" || echo "No new changes to commit."

echo "4. Pushing branch to GitHub..."
git push -u origin "$BRANCH_NAME"

echo "5. Creating Pull Request..."
if command -v gh &> /dev/null; then
  gh pr create \
    --title "test(staking): add integration tests for staking module on testnet (#454)" \
    --body "## Context
Resolves #454 by adding end-to-end integration tests for the staking module against Stellar Testnet.

## What was implemented
- Added \`tests/integration/staking.integration.test.ts\` verifying:
  - LP token staking & delegation state tracking against real contracts.
  - Cooldown enforcement logic on \`unstake()\`.
  - Proper post-test cleanup/unstaking where cooldown permits.
- Added \`npm run test:integration:staking\` script to \`package.json\`.

## Verification
- Follows existing integration test patterns with \`STELLAR_TESTNET\` env gate."
else
  echo "GitHub CLI (gh) not found. Visit the link printed by Git above to open your PR!"
fi

echo "Done!"
