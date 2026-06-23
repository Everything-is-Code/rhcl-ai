#!/usr/bin/env bash
# RHCL program E2E lab wrapper — delegates to ApiShift orchestrator.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APISHIFT_ROOT="${APISHIFT_ROOT:-$(cd "${SCRIPT_DIR}/../../apishift" 2>/dev/null && pwd || true)}"
TARGET="${APISHIFT_ROOT}/scripts/e2e-seed-export-analyze.sh"

if [[ ! -x "${TARGET}" ]]; then
	echo "ApiShift E2E script not found at ${TARGET}" >&2
	echo "Set APISHIFT_ROOT to your apishift checkout." >&2
	exit 1
fi

exec "${TARGET}" "$@"
