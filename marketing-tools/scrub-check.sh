#!/usr/bin/env bash
# scrub-check.sh - scan a file or folder for things that should not go public.
# Usage: ./scrub-check.sh path/to/file.md
#        ./scrub-check.sh staging/
# Exit 0 = clean. Exit 1 = review the hits before you commit.

set -uo pipefail

TARGET="${1:-.}"
HITS=0

# Edit this list. Add every employer, vendor, colleague and internal system
# you do not want appearing in a public repo.
EMPLOYER='MUSC|Medical University of South Carolina|musc\.edu|OCM|Office of Communications'
VENDORS='Eloqua|Sitecore|Freshpaint|Canto|WebMD|Epic Cheers|Siteimprove|NRC Health|OneTrust|Doximity|IQVIA|OneStrategy|Clinch|Salesforce Marketing Cloud|Health Cloud|Snowflake'
PEOPLE='Hutto|Coyle|Spera|Wilbur|Allyzon|Morgan Holley|Ricard'
CONTACT='[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}|\(?[0-9]{3}\)?[ .-][0-9]{3}[ .-][0-9]{4}'
MONEY='\$[0-9][0-9,]*(\.[0-9]{2})?'
SECRETS='sk-[A-Za-z0-9_-]{16,}|ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----|api[_-]?key["'"'"' :=]|bearer [A-Za-z0-9._-]{20,}'
PATIENT='patient name|MRN|medical record number|PHI|date of birth|DOB'

scan () {
  local label="$1" pattern="$2"
  local out
  out=$(grep -rInE --binary-files=without-match "$pattern" "$TARGET" 2>/dev/null || true)
  if [[ -n "$out" ]]; then
    echo ""
    echo "=== $label ==="
    echo "$out"
    HITS=1
  fi
}

echo "Scanning: $TARGET"

scan "EMPLOYER REFERENCES" "$EMPLOYER"
scan "VENDOR AND CONTRACT NAMES" "$VENDORS"
scan "PEOPLE" "$PEOPLE"
scan "EMAILS AND PHONE NUMBERS" "$CONTACT"
scan "DOLLAR FIGURES" "$MONEY"
scan "POSSIBLE CREDENTIALS" "$SECRETS"
scan "HEALTH DATA TERMS" "$PATIENT"

echo ""
if [[ $HITS -eq 0 ]]; then
  echo "CLEAN. Safe to move into the repo."
  exit 0
else
  echo "REVIEW REQUIRED. Fix the hits above, then run again."
  exit 1
fi
