# Preemption as Democratic-Accountability Deficit

**Project:** How legislative nullification of voter initiatives drives state democratic decline.

**Author:** Jacob Crainic
**Status:** Pre-execution (Month 0 — design complete, Month 1 gates not yet run)

---

## Abstract

This project tests whether state legislative preemption mediates the relationship between Republican trifecta control and democratic decline at the state level. The primary empirical strategy compares voter-approved ballot initiatives that were legislatively altered (~30) against those implemented as passed (~122), using coarsened exact matching, synthetic-control meta-analysis, and wild cluster bootstrap inference. Secondary analyses include a panel controlled-direct-effect mediation model and a quasi-experimental corroboration on state supreme court preemption reversals.

Full proposal: [`proposal/preemption-mediation-proposal.md`](proposal/preemption-mediation-proposal.md)

---

## Month 1 Gate Status

| Gate | Status | Description |
|---|---|---|
| **Gate 1** — Ballotpedia data quality + coding reliability | ⏳ Pending | Two-coder κ ≥ 0.70 on severity scale |
| **Gate 2** — Outcome-selection power simulation | ⏳ Pending | λ × effect-size grid across three outcome levels |
| **Gate 3** — Judicial reversal SC meta-analysis power | ⏳ Pending | MDE ≤ 0.3 SD on SDI aggregate |
| **Gate 4** — Harmonization κ pilot (optional) | ⏳ Pending | 50 NLC bills re-coded against LawAtlas |

---

## Directory Structure

```
preemption-mediation/
├── README.md
├── install.sh                 # R + Python dependency installer
├── verify.sh                  # dependency verifier
├── proposal/                  # research proposal (v5.2)
├── data/
│   ├── raw/                   # untouched source downloads (gitignored)
│   │   ├── ballotpedia/
│   │   ├── lawatlas/
│   │   ├── sdi/
│   │   ├── cspp/
│   │   └── judicial/
│   └── processed/             # cleaned, merged analytical datasets
├── code/
│   ├── 01_data_prep/          # acquisition and cleaning
│   ├── 02_coding/             # severity coding pipeline (human + LLM)
│   ├── 03_power/              # Gate 2 power simulations
│   ├── 04_estimation/         # primary analyses
│   └── 05_figures/            # tables and plots
├── codebook/                  # per-case coding justifications
├── output/                    # results, tables, figures
├── docs/                      # supplementary docs, meeting notes
└── preregistration/           # OSF pre-reg drafts
```

---

## Setup

**Install dependencies (~15 minutes):**

```bash
bash install.sh
```

**Verify installation:**

```bash
bash verify.sh
```

Expected: 32 R packages loaded / 32 total, 7 Python packages loaded / 7 total, "All dependencies verified" at the bottom.

**API credentials.** Create a `.env` file in the project root with:

```
ANTHROPIC_API_KEY=sk-ant-...
```

Used for the LLM mechanical third-coder check in Gate 1. Get a key at https://console.anthropic.com/. The `.env` file is excluded from git via `.gitignore`.

**Reproducibility pinning** (once real code is written):

```bash
Rscript -e 'renv::init()'
```

This creates a project-local R package library with pinned versions in `renv.lock`.

---

## Dependencies

**R** (primary statistical environment):

- Matching and DiD: `MatchIt` (includes built-in CEM via `method = "cem"`), `fixest`, `did`, `didimputation`
- Synthetic control: `tidysynth`, `Synth`, `augsynth`, `synthdid`
- Meta-analysis: `metafor`
- Mediation: `mediation`, `DirectEffects`, `CMAverse`
- Sensitivity: `sensemakr`
- Inference: `clusterSEs` (Cameron-Gelbach-Miller 2008 wild cluster bootstrap), `estimatr`
- Reliability: `irr`, `psych`
- Data: `tidyverse`, `data.table`, `haven`, `readxl`, `janitor`, `here`
- Visualization: `patchwork`, `scales`, `viridis`, `modelsummary`, `gt`, `kableExtra`
- Reproducibility: `renv`, `targets`

**Python** (LLM coding pipeline):

- `anthropic`, `python-dotenv`, `pydantic`, `pandas`, `requests`, `beautifulsoup4`, `lxml`

Full install in `install.sh`. GitHub-only packages (`augsynth`, `synthdid`, `CMAverse`) are pulled from upstream repos during install.

---

## Reproduction

_Populated once analyses are written. Will follow the numeric prefix order in `code/`:_

1. `code/01_data_prep/` — acquire Ballotpedia, LawAtlas, SDI 2.0, CSPP
2. `code/02_coding/` — severity coding pipeline (human + LLM) with κ reliability check
3. `code/03_power/` — Gate 2 power simulation with empirical λ calibration
4. `code/04_estimation/` — primary DiD, SC meta-analysis, Blackwell CDE, judicial-reversal corroboration
5. `code/05_figures/` — tables and plots for the paper

---

## License

TBD.
