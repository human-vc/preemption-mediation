# Preemption as Democratic-Accountability Deficit

**Project:** How legislative nullification of voter initiatives drives state democratic decline.

**Author:** Jacob Crainic

---

## Abstract

This project tests whether state legislative preemption mediates the relationship between Republican trifecta control and democratic decline at the state level. The primary empirical strategy compares voter-approved ballot initiatives that were legislatively altered (~30) against those implemented as passed (~122), using coarsened exact matching, synthetic-control meta-analysis, and wild cluster bootstrap inference. Secondary analyses include a panel controlled-direct-effect mediation model and a quasi-experimental corroboration on state supreme court preemption reversals.

Full proposal: [`proposal/preemption-mediation-proposal.md`](proposal/preemption-mediation-proposal.md)

---

## Directory Structure

```
preemption-mediation/
├── README.md
├── install.sh                 # R + Python dependency installer
├── verify.sh                  # dependency verifier
├── proposal/                  # research proposal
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
│   ├── 03_power/              # power simulations
│   ├── 04_estimation/         # primary analyses
│   └── 05_figures/            # tables and plots
├── codebook/                  # per-case coding justifications
├── output/                    # results, tables, figures
├── docs/                      # supplementary docs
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

**API credentials.** Create a `.env` file in the project root with:

```
ANTHROPIC_API_KEY=sk-ant-...
```

Used for the LLM mechanical third-coder check. Get a key at https://console.anthropic.com/. The `.env` file is excluded from git via `.gitignore`.

**Reproducibility pinning:**

```bash
Rscript -e 'renv::init()'
```

Creates a project-local R package library with pinned versions in `renv.lock`.

---

## Dependencies

**R** (primary statistical environment):

- Matching and DiD: `MatchIt`, `fixest`, `did`, `didimputation`
- Synthetic control: `tidysynth`, `Synth`, `augsynth`, `synthdid`
- Meta-analysis: `metafor`
- Mediation: `mediation`, `DirectEffects`, `CMAverse`
- Sensitivity: `sensemakr`
- Inference: `clusterSEs`, `estimatr`
- Reliability: `irr`, `psych`
- Data: `tidyverse`, `data.table`, `haven`, `readxl`, `janitor`, `here`
- Visualization: `patchwork`, `scales`, `viridis`, `modelsummary`, `gt`, `kableExtra`
- Reproducibility: `renv`, `targets`

**Python** (LLM coding pipeline):

- `anthropic`, `python-dotenv`, `pydantic`, `pandas`, `requests`, `beautifulsoup4`, `lxml`

Full install in `install.sh`. GitHub-only packages (`augsynth`, `synthdid`, `CMAverse`) are pulled from upstream repos during install.

---

## License

TBD.
