#!/usr/bin/env bash
# install.sh — install all R and Python dependencies for the preemption-mediation project
# Usage: bash install.sh
# Requirements: R >= 4.3, Python >= 3.10, Git

echo "============================================================"
echo "Preemption-Mediation Project — Dependency Installer"
echo "============================================================"

# ── Prerequisite checks ──────────────────────────────────────

echo ""
echo "[1/4] Checking prerequisites..."

missing=0

if ! command -v R >/dev/null 2>&1; then
  echo "  FAIL: R not found. Install via: brew install --cask r"
  missing=1
else
  echo "  OK: R $(R --version 2>&1 | head -1 | awk '{print $3}')"
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "  FAIL: Python 3 not found. Install via: brew install python"
  missing=1
else
  echo "  OK: Python $(python3 --version 2>&1 | awk '{print $2}')"
fi

if ! command -v git >/dev/null 2>&1; then
  echo "  FAIL: Git not found. Install via: brew install git"
  missing=1
else
  echo "  OK: Git $(git --version 2>&1 | awk '{print $3}')"
fi

if [ $missing -eq 1 ]; then
  echo ""
  echo "Install missing prerequisites, then re-run this script."
  exit 1
fi

# ── R packages ───────────────────────────────────────────────

echo ""
echo "[2/4] Installing R packages (~15 min on a fast connection)..."
echo ""

Rscript --no-save - <<'RSCRIPT'
options(repos = c(CRAN = "https://cloud.r-project.org"))
options(Ncpus = parallel::detectCores())

cran_pkgs <- c(
  # Matching and difference-in-differences
  "MatchIt", "cem", "fixest", "did", "didimputation",
  # Synthetic control
  "tidysynth", "Synth",
  # Meta-analysis
  "metafor",
  # Mediation and sensitivity
  "mediation", "DirectEffects", "sensemakr",
  # Inference
  "fwildclusterboot", "estimatr",
  # Reliability (Gate 1 kappa)
  "irr", "psych",
  # Data manipulation and I/O
  "tidyverse", "data.table", "haven", "readxl", "janitor", "here",
  # Visualization and tables
  "patchwork", "scales", "viridis", "modelsummary", "gt", "kableExtra",
  # Reproducibility
  "renv", "targets",
  # GitHub installer
  "remotes"
)

installed <- rownames(installed.packages())
to_install <- setdiff(cran_pkgs, installed)

if (length(to_install) > 0) {
  cat("Installing", length(to_install), "CRAN packages\n\n")
  failed_cran <- character()
  for (pkg in to_install) {
    ok <- tryCatch(
      { install.packages(pkg); TRUE },
      error = function(e) { cat("  FAIL", pkg, ":", conditionMessage(e), "\n"); FALSE }
    )
    if (!ok) failed_cran <- c(failed_cran, pkg)
  }
  if (length(failed_cran) > 0) {
    cat("\n  CRAN packages that failed:", paste(failed_cran, collapse = ", "), "\n")
    cat("  Retry manually with install.packages()\n")
  } else {
    cat("\n  OK: all CRAN packages installed\n")
  }
} else {
  cat("OK: all CRAN packages already installed\n")
}

cat("\nGitHub-only packages\n")

gh_pkgs <- list(
  augsynth = "ebenmichael/augsynth",
  synthdid = "synth-inference/synthdid",
  CMAverse = "BS1125/CMAverse"
)

installed <- rownames(installed.packages())
for (name in names(gh_pkgs)) {
  if (!name %in% installed) {
    cat("Installing", name, "from", gh_pkgs[[name]], "\n")
    tryCatch(
      remotes::install_github(gh_pkgs[[name]], upgrade = "never", quiet = TRUE),
      error = function(e) {
        cat("  FAIL", name, ":", conditionMessage(e), "\n")
        cat("  (robustness-only package; main analysis still runs)\n")
      }
    )
  } else {
    cat("  OK", name, "already installed\n")
  }
}

cat("\nR package installation complete\n")
RSCRIPT

# ── Python packages ──────────────────────────────────────────

echo ""
echo "[3/4] Installing Python packages..."

python3 -m pip install --quiet --upgrade pip >/dev/null 2>&1 || true

python3 -m pip install --quiet \
  anthropic \
  python-dotenv \
  pydantic \
  pandas \
  requests \
  beautifulsoup4 \
  lxml

if [ $? -eq 0 ]; then
  echo "  OK: Python packages installed (anthropic, python-dotenv, pydantic, pandas, requests, beautifulsoup4, lxml)"
else
  echo "  FAIL: Some Python packages failed"
  echo "  Retry: python3 -m pip install anthropic python-dotenv pydantic pandas requests beautifulsoup4 lxml"
fi

# ── Optional Quarto check ────────────────────────────────────

echo ""
echo "[4/4] Checking optional tools..."

if command -v quarto >/dev/null 2>&1; then
  echo "  OK: Quarto $(quarto --version 2>&1) installed"
else
  echo "  WARN: Quarto not installed (optional but recommended)"
  echo "        Install with: brew install quarto"
fi

# ── Done ─────────────────────────────────────────────────────

echo ""
echo "============================================================"
echo "Installation complete"
echo "============================================================"
echo ""
echo "Next steps:"
echo "  1. Create a .env file in your project root with:"
echo "       ANTHROPIC_API_KEY=sk-ant-..."
echo "     (get one at https://console.anthropic.com/)"
echo ""
echo "  2. Run the verifier to confirm all packages load cleanly:"
echo "       bash /Users/jacobcrainic/Downloads/verify.sh"
echo ""
echo "  3. Initialize renv once you have a project directory:"
echo "       Rscript -e 'renv::init()'"
echo ""
