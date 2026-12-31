# OEIS A366724

[简体中文](README.zh-CN.md) · [Proof archive](../README.md)

The first-occurrence formula $24\,\mathrm{firstIdx}(n)=(n-1)(n^3+3n^2-10n+72)$ is proved in Lean for $2\le n\le1\,000\,001$. Left to Solve still lists the unbounded conjecture and all three R2 premises as open as of December 31, 2026. [English PDF](proof.en.pdf) · [English LaTeX](latex/main.en.tex) · [中文 PDF](proof.pdf) · [中文 LaTeX](latex/main.tex) · [Problem](https://lefttosolve.com/p/oeis-a366724)

## Proofs and current reductions

| Result | Lean source | Verification and paper |
| --- | --- | --- |
| First-occurrence formula through $1\,000\,001$, with the phase description before the endpoint | [Through1000001.lean](lean/Through1000001.lean) | [Independent replay](replay/Through1000001-independent.json) · [Entry-point log](replay/Through1000001.log) |
| Current equivalence for the unbounded conjecture. The remaining predicates are `Aspen.remains`, `Dune.short_range`, `Sweetgum.long`, and `Brace.late` | [DuneMother.lean](lean/DuneMother.lean) | [Lean 4.33.1 audit](replay/DuneMother.log) |
| H1. The squarefree part of the exceptional gap exceeds $65,536$. The certificate covers $15,420$ through $65,535$, with earlier bounds and a separate check of the endpoint | [AspenFloor.lean](../oeis-a366724.R2.H1/lean/AspenFloor.lean) · [AspenMother.lean](../oeis-a366724.R2.H1/lean/AspenMother.lean) | [Independent Lean replay](../oeis-a366724.R2.H1/replay/Aspen-independent.json) · [Integer replay](../oeis-a366724.R2.H1/replay/Aspen-integer-replay.json) · [Paper](../oeis-a366724.R2.H1/proof.en.pdf) |
| H2. The jump ratio $7/2$ is excluded for every integer start and nonzero integer scaling | [DuneFinal.lean](../oeis-a366724.R2.H2/lean/DuneFinal.lean) · [JuncoAll.lean](../oeis-a366724.R2.H2/lean/JuncoAll.lean) | [Lean audit](../oeis-a366724.R2.H2/replay/DuneFinal.log) · [428-page coverage](../oeis-a366724.R2.H2/replay/Junco-coverage.json) · [Independent replay of the first 200 pages](../oeis-a366724.R2.H2/replay/Junco-first-200-independent.json) |
| H2. Refined seventh- and fifteenth-power conditions and a bound of order $N^{19/23}$ for jump differences without the specified independent points | [HickoryAll.lean](../oeis-a366724.R2.H2/lean/HickoryAll.lean) · [SweetgumAll.lean](../oeis-a366724.R2.H2/lean/SweetgumAll.lean) | [Hickory independent replay](../oeis-a366724.R2.H2/replay/Hickory-independent.json) · [Sweetgum audit](../oeis-a366724.R2.H2/replay/SweetgumAll.log) · [Paper](../oeis-a366724.R2.H2/proof.en.pdf) |
| H3. Uniform power bounds and square-ratio restrictions for every label | [BraceMother.lean](../oeis-a366724.R2.H3/lean/BraceMother.lean) · [RheaMother.lean](../oeis-a366724.R2.H3/lean/RheaMother.lean) | [Four-point replay](../oeis-a366724.R2.H3/replay/Brace-independent.json) · [All-label independent replay](../oeis-a366724.R2.H3/replay/Rhea-independent.json) · [Paper](../oeis-a366724.R2.H3/proof.en.pdf) |
| The formal R2 reduction merged upstream | [R_oeis_a366724_R2.lean](../oeis-a366724.R2/lean/OMAReductions/R_oeis_a366724_R2.lean) | [PR #273426](https://github.com/lefttosolve2/open-math-agents/pull/273426) |

Earlier interfaces and their receipts remain available for comparison. [More1000001.lean](lean/More1000001.lean) · [OpalMother.lean](../oeis-a366724.R2.H1/lean/OpalMother.lean) · [ThymeMother.lean](../oeis-a366724.R2.H2/lean/ThymeMother.lean) · [Earlier entry-point audits](replay/entrypoint-recheck.json) · [December 31 axiom audit](replay/2026-12-31-audit.log)

The supporting modules are organized by filename prefix. `R2Now` is the working compilation from the original replay bundle that imports the formal reduction. Run the checksum and Lean commands from the repository root. [Supporting modules](lean/support/)

~~~bash
shasum -a 256 --quiet -c oeis-a366724/replay/source-sha256.txt
python3 tools/check_lean.py oeis-a366724 --entry DuneMother --formal-conjectures ../formal-conjectures
~~~

The parent and R2 premise commands share the import closure and build cache. The finite-prefix independent replay covered 1,781 source files and took about twelve hours. The initial replay time for the larger closure depends on the host.
