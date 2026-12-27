#!/usr/bin/env bash
# 🧬 Project Shared Release Validation Gatekeeper
# Verifies the shared Flutter package + Python helpers: flutter analyze/test,
# Python syntax compilation, shell syntax, version hygiene and secret
# cleanliness. A missing tool or asset is reported, never assumed to be fine.
set -uo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"
VERSION_FILE="$PROJECT_DIR/.version"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}🧬 Launching Shared Validation Gatekeeper...${NC}"

TEST_ONLY=0
while [[ $# -gt 0 ]]; do
    case "$1" in
        --test-only) TEST_ONLY=1 ;;
        -h|--help)
            echo "Usage: $0 [--test-only]"
            echo "  --test-only  run all checks, do not bump .version"
            exit 0
            ;;
        *)
            echo -e "${RED}❌ Unknown argument '$1' — refusing to run with an unparsed command line.${NC}"
            echo "Usage: $0 [--test-only]"
            exit 1
            ;;
    esac
    shift
done

FAILURES=0
ok()   { echo -e "${GREEN}✅ $1${NC}"; }
fail() { echo -e "${RED}❌ $1${NC}"; FAILURES=$((FAILURES + 1)); }
warn() { echo -e "${YELLOW}⚠️  $1${NC}"; }

# 1. Version bootstrap + strict format gate.
if [ ! -f "$VERSION_FILE" ]; then
    echo "1.0.0" > "$VERSION_FILE"
fi
CURRENT_VERSION=$(tr -d '[:space:]' < "$VERSION_FILE")
echo -e "${YELLOW}📍 Current Version: $CURRENT_VERSION${NC}"

if [[ "$CURRENT_VERSION" =~ ^([0-9]+)\.([0-9]+)\.([0-9]+)$ ]]; then
    patch="${BASH_REMATCH[3]}"
    if [ "$patch" -gt 999 ]; then
        fail ".version patch component must be <= 999: $CURRENT_VERSION"
    else
        ok ".version format valid: $CURRENT_VERSION"
    fi
else
    fail ".version '$CURRENT_VERSION' is not MAJOR.MINOR.PATCH — refusing to release on an unparseable version."
fi

# 2. Structural check.
if [ -f "README.md" ]; then
    ok "README.md present"
else
    warn "README.md missing — structural check not applicable"
fi
if [ -f "pubspec.yaml" ]; then
    ok "pubspec.yaml present"
else
    fail "pubspec.yaml missing — Flutter package manifest is required"
fi
if [ -f "analysis_options.yaml" ]; then
    ok "analysis_options.yaml present"
else
    warn "analysis_options.yaml missing — lint config check not applicable"
fi
if [ -d "lib" ]; then
    ok "lib/ source directory present"
else
    fail "lib/ source directory missing"
fi

# 3. Shell syntax verification.
for sh_file in dev.sh validate-release.sh; do
    if [ ! -f "$sh_file" ]; then
        warn "$sh_file missing — check skipped"
    elif bash -n "$sh_file" >/dev/null 2>&1; then
        ok "shell syntax: $sh_file"
    else
        fail "shell syntax error in $sh_file"
    fi
done

# 4. Flutter toolchain: analyze + test.
if command -v flutter >/dev/null 2>&1; then
    ok "flutter on PATH ($(flutter --version 2>/dev/null | head -n 1))"
    if [ -f "pubspec.yaml" ]; then
        if flutter analyze >/dev/null 2>&1; then
            ok "flutter analyze passed"
        else
            fail "flutter analyze reported issues"
        fi
        if flutter test >/dev/null 2>&1; then
            ok "flutter test passed"
        else
            fail "flutter test reported failures"
        fi
    else
        warn "no pubspec.yaml — flutter analyze/test skipped"
    fi
else
    warn "flutter not on PATH — Flutter analyze/test checks skipped"
fi

# 5. Python checks.
if command -v python3 >/dev/null 2>&1; then
    ok "python3 on PATH ($(python3 --version 2>/dev/null))"
    py_ok=1
    for py_file in $(find . -maxdepth 2 -name '*.py' -not -path './.git/*' -not -path '*/.dart_tool/*' -not -path '*/__pycache__/*' -not -path '*/build/*' 2>/dev/null | sort); do
        if python3 -m py_compile "$py_file" >/dev/null 2>&1; then
            ok "python syntax: $py_file"
        else
            fail "python syntax error in $py_file"
            py_ok=0
        fi
    done
    if [ "$py_ok" -eq 1 ] && [ -f "test/test_observability.py" ]; then
        ok "python test file present: test/test_observability.py"
    fi
else
    warn "python3 not on PATH — Python compile checks skipped"
fi

# 6. Secret hygiene (only in a queryable git checkout).
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    tracked_secrets=$(git ls-files 2>/dev/null | grep -E '(^|/)(key\.properties|local\.properties|.*\.(jks|keystore|p12|pem))$' || true)
    if [ -n "$tracked_secrets" ]; then
        fail "tracked credential/machine-local file(s) must never be committed: $tracked_secrets"
    else
        ok "no tracked signing/credential files"
    fi
    tracked_caches=$(git ls-files 2>/dev/null | grep -E '(^|/)(\.gradle|\.dart_tool|build|node_modules)/|\.iml$' || true)
    if [ -n "$tracked_caches" ]; then
        fail "tracked build cache / IDE file(s) must never be committed: $(printf '%s' "$tracked_caches" | head -n 5 | tr '\n' ' ')"
    else
        ok "no tracked build caches or IDE files"
    fi
else
    warn "not a queryable git checkout — secret hygiene checks skipped"
fi

# 7. Verdict.
if [ "$FAILURES" -ne 0 ]; then
    echo -e "\n===================================================="
    echo -e "${RED}🚫 SHARED RELEASE BLOCKED — ${FAILURES} check(s) failed${NC}"
    echo -e "===================================================="
    exit 1
fi

# 8. Bump patch version on successful validation (unless --test-only).
if [ "$TEST_ONLY" -eq 1 ]; then
    echo -e "${YELLOW}⚠️  --test-only: checks passed, .version NOT bumped.${NC}"
    exit 0
fi
if [[ "$CURRENT_VERSION" =~ ^([0-9]+)\.([0-9]+)\.([0-9]+)$ ]]; then
    epoch="${BASH_REMATCH[1]}"
    major="${BASH_REMATCH[2]}"
    patch="${BASH_REMATCH[3]}"
    NEXT_PATCH=$((10#$patch + 1))
    NEXT_VERSION="$epoch.$major.$NEXT_PATCH"
    if ! echo "$NEXT_VERSION" > "$VERSION_FILE"; then
        echo -e "${RED}❌ Could not write $VERSION_FILE — version bump failed.${NC}"
        exit 1
    fi
    echo -e "\n===================================================="
    echo -e "${GREEN}🚀 SHARED VALIDATED & LOCKED${NC}"
    echo -e "Version bumped: v$CURRENT_VERSION -> v$NEXT_VERSION"
    echo -e "===================================================="
    exit 0
fi
echo -e "${RED}❌ Refusing to bump an unparseable .version.${NC}"
exit 1
