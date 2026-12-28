# OEIS A366724

[简体中文](README.zh-CN.md) · [Proof archive](../README.md)

The first-occurrence formula $24\,\mathrm{firstIdx}(n)=(n-1)(n^3+3n^2-10n+72)$ is proved in Lean for $2\le n\le1\,000\,001$. The unbounded conjecture remains open. [English PDF](proof.en.pdf) · [English LaTeX](latex/main.en.tex) · [中文 PDF](proof.pdf) · [中文 LaTeX](latex/main.tex) · [Problem](https://lefttosolve.com/p/oeis-a366724)

## Lean entry points

| Result | Lean source | Verification |
| --- | --- | --- |
| First-occurrence formula through $1\,000\,001$, with the phase description before the endpoint | [Through1000001.lean](lean/Through1000001.lean) | [Independent replay](replay/Through1000001-independent.json) · [Entry-point log](replay/Through1000001.log) |
| An equivalent form of the unbounded conjecture after the finite prefix | [More1000001.lean](lean/More1000001.lean) | [Entry-point log](replay/More1000001.log) |
| The merged R2 reduction | [R_oeis_a366724_R2.lean](../oeis-a366724.R2/lean/OMAReductions/R_oeis_a366724_R2.lean) | [PR #273426](https://github.com/lefttosolve2/open-math-agents/pull/273426) |
| H1 reciprocity test for the exceptional initial position | [OpalMother.lean](../oeis-a366724.R2.H1/lean/OpalMother.lean) | [Independent replay](../oeis-a366724.R2.H1/replay/Opal-independent.json) |
| H2 curve conditions and the latest archived equivalence for the full conjecture | [ThymeMother.lean](../oeis-a366724.R2.H2/lean/ThymeMother.lean) | [Independent replay](../oeis-a366724.R2.H2/replay/Nettle-independent.json) · [Entry-point log](../oeis-a366724.R2.H2/replay/ThymeMother.log) |
| H3 uniform power bounds and restrictions for every label | [BraceMother.lean](../oeis-a366724.R2.H3/lean/BraceMother.lean) · [RheaMother.lean](../oeis-a366724.R2.H3/lean/RheaMother.lean) | [Four-point replay](../oeis-a366724.R2.H3/replay/Brace-independent.json) · [All-label log](../oeis-a366724.R2.H3/replay/RheaMother.log) |

The supporting modules are organized by the first two characters of their filenames. `R2Now` is the working compilation from the original replay bundle that imports the formal reduction linked above. The finite-prefix replay covered 1,781 exact source files. The archive also records rechecks of the finite-prefix entry point, the latest archived equivalence, and the cross-phase power bounds. [Supporting modules](lean/support/) · [Entry-point rechecks](replay/entrypoint-recheck.json)

Run the checksum and Lean commands from the repository root.

~~~bash
shasum -a 256 --quiet -c oeis-a366724/replay/source-sha256.txt
python3 tools/check_lean.py oeis-a366724 --formal-conjectures ../formal-conjectures
~~~

The H1, H2, and H3 replay commands share the import closure and build cache. The archive includes the arithmetic certificates. Full first-build time depends on the host. The original independent replay of the finite prefix took about twelve hours.
