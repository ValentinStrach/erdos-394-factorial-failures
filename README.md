# Erdős problem 394, factorial variant: lower density bounds for the failures

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25571708.svg)](https://doi.org/10.5281/zenodo.25571708)

Archived on Zenodo: version 1.0.0, DOI [10.5281/zenodo.25571709](https://doi.org/10.5281/zenodo.25571709); all versions, DOI [10.5281/zenodo.25571708](https://doi.org/10.5281/zenodo.25571708).

Preprint (CC BY 4.0) on alphaXiv, version 1: [2612.erdos-394-factorial-failures](https://www.alphaxiv.org/abs/2612.erdos-394-factorial-failures), DOI [10.83249/50t6-3951](https://doi.org/10.83249/50t6-3951); copy in [`note/`](note/erdos-394-factorial-failures-preprint.pdf). Not peer reviewed; no human mathematician has reviewed the arguments.

Let `t_k(N)` be the least `m ≥ 1` with `N | m(m+1)…(m+k−1)`. Erdős and Hall (1978) asked whether infinitely many `n` satisfy `t_k(n!) < t_(k−1)(n!) − 1` for every `2 ≤ k < n`. Call `n` a *failure* otherwise. Martini proved in Lean that failures have lower density ≥ 29/240.

| Result | Kind |
|---|---|
| Lower density of failures ≥ 38011/181440 ≈ 0.2095 (residues mod 9!) | Lean 4 proof, standard axioms (`lean/`) |
| Lower density of failures > 0.4922 (exact count of residues mod 40!) | computation, not formalised; two algorithms agreeing for 3 ≤ M ≤ 40 (`counting/`, `data/`) |
| Limit of the method: ≈ 0.505 at M = 43, ≈ 0.95 at length 30000 | random sampling, proves nothing (`sampling/`) |
| 43 has the property (claim of Bitmatico, Zenodo 10.5281/zenodo.25569132) | independent recomputation of the 41 values (`check_43/`) |

The question of Erdős and Hall stays open.

## Contents

- `note/`: preprint (LaTeX and PDF).
- `data/counts_3_40.txt`: `|R_M|`, `M!`, the reduced fraction and the percentage for 3 ≤ M ≤ 40.
- `counting/first/`: first program (`densite_echecs.py`, exact to 21!, comments in French) and the search of the first failures (`premiers_echecs.c`, all n from 14 to 39 fail).
- `counting/independent/`: programs of a separate agent (Python and C), with logs (to 24!).
- `counting/codex/`: Codex's algorithms `records.cpp` and `prefix.cpp` (128-bit, to 33!), brute force, checks, counts; `Rapport.md` is its report (in French).
- `counting/extension/`: our 256-bit, multithreaded, disk-sharded versions `rshard2.cpp` (records) and `pshard.cpp` (prefix), the plain 256-bit versions, `counts_34_40.txt` and logs.
- `sampling/`: exact sampler of the limit measure (`mc2.c`, `mc.py`) and its outputs.
- `lean/`: our Lean files. They are not a standalone Lake project: they build on top of N. F. Martini's library `Erdos394Gap` (https://github.com/rolottr/erdos-394-factorial-gap, commit 8550ea4, Lean 4.37.0, Mathlib v4.37.0); see `lean/README.md` for the build steps.
- `check_43/`: independent check that 43 has the property.

## Reproduce the count

```
g++ -O2 -pthread counting/extension/rshard2.cpp -o rshard2
./rshard2 M workdir CAP THREADS BUCKETS     # e.g. ./rshard2 33 /tmp/w 48000000 4 256
g++ -O2 -pthread counting/extension/pshard.cpp -o pshard   # same arguments, second algorithm
```

M = 40 takes about 15 minutes on 4 cores with 15 GB of memory and up to about 20 GB of disk; the cost grows by a factor of about 2.2 per step of M.

## Contributions and use of AI

Directed by Valentin Strach (Progresser en maths). Reduction, first programs, Lean extension, 256-bit parallel versions, sampler, check of n = 43 and text by Claude (Anthropic, models Claude Opus 5.6 and Claude Opus 5.5, in Claude Code); both models served in the same working session, and we do not separate their parts. A second Claude agent, given only the statement, wrote the programs in `counting/independent/`. Codex (OpenAI, GPT-6.3 Astra), given only the statement, confirmed the bounds and designed the records and prefix algorithms. The tail formula and the Lean library `Erdos394Gap` are N. F. Martini's. Comparisons between programs are AI counter-expertise, not peer review.

## License

Code: Apache 2.0 (`LICENSE`). Preprint: CC BY 4.0.
