#!/usr/bin/env bash
# verify.sh — check that all R and Python packages from install.sh load successfully
# Usage: bash verify.sh

echo "============================================================"
echo "Preemption-Mediation Project — Dependency Verifier"
echo "============================================================"

# ── R package verification ──────────────────────────────────

echo ""
echo "[1/2] Verifying R packages..."
echo ""

Rscript --no-save - <<'RSCRIPT'
cran_pkgs <- c(
  # Matching and DiD (CEM handled by MatchIt's built-in method)
  "MatchIt", "fixest", "did", "didimputation",
  # Synthetic control
  "tidysynth", "Synth",
  # Meta-analysis
  "metafor",
  # Mediation and sensitivity
  "mediation", "DirectEffects", "sensemakr",
  # Inference (clusterSEs implements CGM 2008 wild cluster bootstrap)
  "clusterSEs", "estimatr",
  # Reliability
  "irr", "psych",
  # Data
  "tidyverse", "data.table", "haven", "readxl", "janitor", "here",
  # Viz and tables
  "patchwork", "scales", "viridis", "modelsummary", "gt", "kableExtra",
  # Reproducibility
  "renv", "targets", "remotes"
)

gh_pkgs <- c("augsynth", "synthdid", "CMAverse")

all_pkgs <- c(cran_pkgs, gh_pkgs)

loaded <- character()
failed <- character()

for (pkg in all_pkgs) {
  ok <- suppressWarnings(suppressMessages(
    tryCatch({ library(pkg, character.only = TRUE); TRUE },
             error = function(e) FALSE)
  ))
  if (ok) {
    loaded <- c(loaded, pkg)
  } else {
    failed <- c(failed, pkg)
  }
}

cat(sprintf("R packages: %d loaded / %d total\n\n", length(loaded), length(all_pkgs)))

if (length(failed) > 0) {
  cat("FAILED to load:\n")
  for (p in failed) cat("  -", p, "\n")
  cat("\nRetry CRAN: install.packages(c(",
      paste0('"', failed, '"', collapse = ", "), "))\n")
  cat("Retry GitHub: remotes::install_github() — see install.sh for source URLs\n")
  quit(status = 1)
} else {
  cat("OK: all R packages loaded successfully\n")
}
RSCRIPT

r_exit=$?

# ── Python package verification ──────────────────────────────

echo ""
echo "[2/2] Verifying Python packages..."
echo ""

python3 - <<'PYTHON'
import importlib
import sys

# Note: some packages import under different names than their pip name
packages = [
    ("anthropic", "anthropic"),
    ("python-dotenv", "dotenv"),
    ("pydantic", "pydantic"),
    ("pandas", "pandas"),
    ("requests", "requests"),
    ("beautifulsoup4", "bs4"),
    ("lxml", "lxml"),
]

loaded = []
failed = []

for pip_name, import_name in packages:
    try:
        importlib.import_module(import_name)
        loaded.append(pip_name)
    except ImportError as e:
        failed.append((pip_name, str(e)))

print(f"Python packages: {len(loaded)} loaded / {len(packages)} total\n")

if failed:
    print("FAILED to import:")
    for p, err in failed:
        print(f"  - {p}: {err}")
    retry_names = " ".join(p for p, _ in failed)
    print(f"\nRetry install: python3 -m pip install {retry_names}")
    sys.exit(1)
else:
    print("OK: all Python packages imported successfully")
PYTHON

py_exit=$?

# ── Summary ──────────────────────────────────────────────────

echo ""
echo "============================================================"
if [ $py_exit -eq 0 ] && [ $r_exit -eq 0 ]; then
  echo "All dependencies verified"
  echo "============================================================"
  exit 0
else
  echo "Some dependencies failed — see errors above"
  echo "============================================================"
  exit 1
fi
