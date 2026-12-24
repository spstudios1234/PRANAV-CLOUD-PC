#!/usr/bin/env bash
set -euo pipefail

PROJECT_REF="qidmuigqnvvhmvsqyxaz"

if ! command -v npx >/dev/null 2>&1; then
  echo "Node.js/npm is required. Install Node.js first, then run this script again."
  exit 1
fi

echo "Step 1/2: Sign in to Supabase CLI."
echo "When prompted, use a Supabase personal access token from your Supabase account."
npx --yes supabase login

echo "Step 2/2: Link this Codespace to the existing Supabase project."
npx --yes supabase link --project-ref "$PROJECT_REF"

echo "Supabase CLI link completed."
echo "This links the CLI in this Codespace; it does not keep the Codespace running."
