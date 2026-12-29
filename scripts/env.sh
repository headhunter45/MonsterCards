#!/usr/bin/env bash
#
# env.sh
#
# Shell environment for this repository: adds scripts/ to PATH and loads the
# project's shell functions. Works in bash and zsh.
#
# Usage:
#   source ./scripts/env.sh              # load the functions into this shell
#   ./scripts/env.sh <command> [args...] # run one command, e.g. test-all
#   ./scripts/env.sh project-help        # list the project's commands
#
# Files loaded, in order:
#   scripts/project-config.sh   the project's functions (tracked by Git)
#   scripts/env.local.sh        optional machine settings (ignored by Git)
#
# This file is identical in every project of the workspace. Put anything
# project-specific in project-config.sh.

# Resolve directory of this script portably across bash and zsh
if [ -n "${BASH_SOURCE[0]}" ]; then
    _SCRIPT_SRC="${BASH_SOURCE[0]}"
elif [ -n "${ZSH_VERSION}" ]; then
    _SCRIPT_SRC="${(%):-%x}"
else
    _SCRIPT_SRC="$0"
fi

SCRIPTS_DIR="$(cd "$(dirname "$_SCRIPT_SRC")" && pwd)"
REPO_ROOT="$(cd "$SCRIPTS_DIR/.." && pwd)"
export REPO_ROOT

case ":$PATH:" in
    *":$SCRIPTS_DIR:"*) ;;
    *) export PATH="$SCRIPTS_DIR:$PATH" ;;
esac

# --- Helpers shared by every project-config.sh ---

# Runs a function, copying its output to logs/<function>.log.
_run_logged() {
    local cmd="$1"
    shift
    local log_dir="$REPO_ROOT/logs"
    mkdir -p "$log_dir"
    local log_file="${log_dir}/${cmd}.log"
    echo "─── [${cmd}] (logging to logs/${cmd}.log) ───"
    local exit_code=0
    ( set -o pipefail; "$cmd" "$@" 2>&1 | tee "$log_file" ) || exit_code=$?
    if [ $exit_code -eq 0 ]; then
        echo "✔ [${cmd}] Completed successfully"
    else
        echo "✖ [${cmd}] Failed with exit code ${exit_code} (see logs/${cmd}.log)"
    fi
    return $exit_code
}

# _run_until_failure <label> <function>...  stops at the first failure.
_run_until_failure() {
    local label="$1" step
    shift
    echo "=== Running ${label} ==="
    for step in "$@"; do
        _run_logged "$step" || { echo "=== ${label} aborted: ${step} failed ==="; return 1; }
    done
    echo "=== ${label} finished successfully ==="
}

# _run_every <label> <function>...  runs all of them, then reports.
_run_every() {
    local label="$1" step failed=""
    shift
    echo "=== Running ${label} ==="
    for step in "$@"; do
        _run_logged "$step" || failed="$failed $step"
    done
    if [ -n "$failed" ]; then
        echo "=== ${label} finished with failures:${failed} (see logs/) ==="
        return 1
    fi
    echo "=== ${label} finished: everything passed ==="
}

# Puts Node <major> first on PATH, using nvm's installs when the current node is
# another version. Call it inside a subshell so your own shell is not changed.
_use_node() {
    local want="$1" dir
    export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
    case "$(node --version 2>/dev/null)" in
        "v${want}."*) return 0 ;;
    esac
    dir="$(find "${NVM_DIR:-$HOME/.nvm}/versions/node" -maxdepth 1 -name "v${want}.*" 2>/dev/null | sort -V | tail -n 1)"
    if [ -z "$dir" ]; then
        echo "Node ${want} is required. Install it with: nvm install ${want}" >&2
        return 1
    fi
    export PATH="$dir/bin:$PATH"
}

# Prints the version this commit builds as (from Git tags).
project-version() {
    "$SCRIPTS_DIR/compute-version.sh" "$@"
}

# Lists the functions defined in project-config.sh.
project-help() {
    echo "Commands (run with ./scripts/env.sh <command>, or source scripts/env.sh first):"
    awk '/^# /  { doc = substr($0, 3); next }
         /^[a-z][a-z0-9-]*\(\)/ { name = $1; sub(/\(\).*/, "", name); printf "  %-24s %s\n", name, doc }
         { doc = "" }' "$SCRIPTS_DIR/project-config.sh"
}

# --- Project functions, then optional machine settings ---

if [ -f "$SCRIPTS_DIR/project-config.sh" ]; then
    . "$SCRIPTS_DIR/project-config.sh"
fi
if [ -f "$SCRIPTS_DIR/env.local.sh" ]; then
    # shellcheck source=/dev/null
    . "$SCRIPTS_DIR/env.local.sh"
fi

# Detect whether this file is being sourced or executed directly
_IS_SOURCED=0
if [ -n "${ZSH_VERSION}" ]; then
    case "$ZSH_EVAL_CONTEXT" in
        *:file*) _IS_SOURCED=1 ;;
    esac
elif [ -n "${BASH_VERSION}" ]; then
    if [ "${BASH_SOURCE[0]}" != "$0" ]; then
        _IS_SOURCED=1
    fi
fi

if [ "$_IS_SOURCED" -eq 1 ]; then
    echo "Project environment loaded from $REPO_ROOT. Run project-help to list commands."
elif [ $# -gt 0 ]; then
    "$@"
else
    project-help
fi
