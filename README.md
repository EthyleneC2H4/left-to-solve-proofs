# Left to Solve Proof Archive

[简体中文](README.zh-CN.md)

This archive contains Lean 4 proofs, verification records, and mathematical notes in English and Chinese. Each directory uses the full Left to Solve problem identifier. The English paper uses `latex/main.en.tex` and `proof.en.pdf`. The Chinese paper uses `latex/main.tex` and `proof.pdf`. Both editions use the AMS `amsart` class. Current progress and upstream statuses are recorded as of December 31, 2026.

| Problem | Status and scope | Files |
| --- | --- | --- |
| **oeis-a165660** | The unconditional proof covers $n\ge1$ with $n\ne2$. The upstream checker accepted it and the proof merged. [PR #258289](https://github.com/lefttosolve2/open-math-agents/pull/258289) | [English PDF](oeis-a165660/proof.en.pdf) · [中文 PDF](oeis-a165660/proof.pdf) · [Lean](oeis-a165660/lean/Solution.lean) · [Server receipt](oeis-a165660/replay/accepted.json) |
| **oeis-a165660.R1.H1** | The local checker accepted the finite window proof for primes $7\le p\le40\,000\,000$. The upstream batch exceeded its memory budget and was closed. [PR #192142](https://github.com/lefttosolve2/open-math-agents/pull/192142) | [English PDF](oeis-a165660.R1.H1/proof.en.pdf) · [中文 PDF](oeis-a165660.R1.H1/proof.pdf) · [Lean](oeis-a165660.R1.H1/lean/) · [Verification](oeis-a165660.R1.H1/replay/) |
| **oeis-a165660.R2** | The local checker accepted this earlier conditional reduction. The merged parent proof revised the finite window cutoff and the start of the intermediate estimate. | [English PDF](oeis-a165660.R2/proof.en.pdf) · [中文 PDF](oeis-a165660.R2/proof.pdf) · [Lean](oeis-a165660.R2/lean/Reduction.lean) · [Reduction receipt](oeis-a165660.R2/replay/local-reduction.json) |
| **oeis-a258661.R1.H1** | The window theorem for $m\le100\,000$ is proved. The archived version merged, and the platform credits shingokmg with the solution. [PR #189418](https://github.com/lefttosolve2/open-math-agents/pull/189418) · [Platform record](https://lefttosolve.com/r/15490#proofs/oeis-a258661.R1.H1.lean) | [English PDF](oeis-a258661.R1.H1/proof.en.pdf) · [中文 PDF](oeis-a258661.R1.H1/proof.pdf) · [Lean](oeis-a258661.R1.H1/lean/Solution.lean) · [Verification](oeis-a258661.R1.H1/replay/) |
| **oeis-a276069** | Finite classification through $n=131\,071$, a finite-prime sieve theorem, and a formal implication to strong Goldbach. The independent search goes through $10^8$. The full conjecture remains open. [Problem](https://lefttosolve.com/p/oeis-a276069) | [English PDF](oeis-a276069/proof.en.pdf) · [中文 PDF](oeis-a276069/proof.pdf) · [Lean](oeis-a276069/lean/) · [Verification](oeis-a276069/replay/) |
| **OeisA135508.conjecture** | Two unbounded residue classes, failure of every fixed linear first-divisibility deadline, and exact remaining conditions for a repaired reduction. The full conjecture remains open. [Problem](https://lefttosolve.com/p/OeisA135508.conjecture) | [English PDF](OeisA135508.conjecture/proof.en.pdf) · [中文 PDF](OeisA135508.conjecture/proof.pdf) · [Lean](OeisA135508.conjecture/lean/) |
| **OeisA135508.conjecture.R3.H2** | The inputs $m=9,21$ refute the original H2. The case $m=9$ was independently checked by hand. [Review issue #181059](https://github.com/lefttosolve2/open-math-agents/issues/181059) | [English PDF](OeisA135508.conjecture.R3.H2/proof.en.pdf) · [中文 PDF](OeisA135508.conjecture.R3.H2/proof.pdf) · [Lean](OeisA135508.conjecture.R3.H2/lean/Disproof.lean) |
| **OeisA135508.conjecture.R3.H3** | The input $m=27$ refutes the original H3. An independent Lean check is recorded in the review. [Review issue #186368](https://github.com/lefttosolve2/open-math-agents/issues/186368) | [English PDF](OeisA135508.conjecture.R3.H3/proof.en.pdf) · [中文 PDF](OeisA135508.conjecture.R3.H3/proof.pdf) · [Lean](OeisA135508.conjecture.R3.H3/lean/Disproof.lean) |
| **mo-306781** | Independent local formalization of fixed-weight Gray codes. The platform adopted bigdegenenergy's submission. [PR #246674](https://github.com/lefttosolve2/open-math-agents/pull/246674) | [English PDF](mo-306781/proof.en.pdf) · [中文 PDF](mo-306781/proof.pdf) · [Lean](mo-306781/lean/GrayCombinations.lean) |
| **mo-514678.R2.H2** | The local checker accepted the independent sign-assignment proof using a two-layer graph. The platform adopted Incrediblez7's submission. [PR #175173](https://github.com/lefttosolve2/open-math-agents/pull/175173) | [English PDF](mo-514678.R2.H2/proof.en.pdf) · [中文 PDF](mo-514678.R2.H2/proof.pdf) · [Lean](mo-514678.R2.H2/lean/Solution.lean) · [Receipt](mo-514678.R2.H2/replay/local-accepted.json) |
| **oeis-a366724** | Unconditional Lean proof of the first-occurrence formula through $1\,000\,001$. The current unbounded equivalence is `Dune.mother`. The conjecture remains open. [Problem](https://lefttosolve.com/p/oeis-a366724) | [English PDF](oeis-a366724/proof.en.pdf) · [中文 PDF](oeis-a366724/proof.pdf) · [Lean entry point](oeis-a366724/lean/Through1000001.lean) · [Verification index](oeis-a366724/README.md) |
| **oeis-a366724.R2** | The within-phase upper bound is proved and the three-premise reduction merged. [PR #273426](https://github.com/lefttosolve2/open-math-agents/pull/273426) | [English PDF](oeis-a366724.R2/proof.en.pdf) · [中文 PDF](oeis-a366724.R2/proof.pdf) · [Lean](oeis-a366724.R2/lean/OMAReductions/R_oeis_a366724_R2.lean) |
| **oeis-a366724.R2.H1** | The three-prime reciprocity test and a Lean proof that the squarefree part of the exceptional gap exceeds $65,536$. The remaining cases are open. | [English PDF](oeis-a366724.R2.H1/proof.en.pdf) · [中文 PDF](oeis-a366724.R2.H1/proof.pdf) · [Lean](oeis-a366724.R2.H1/lean/) · [Verification](oeis-a366724.R2.H1/replay/) |
| **oeis-a366724.R2.H2** | The ratio $7/2$ is excluded. Refined prime-power conditions and an $O(N^{19/23})$ bound count jump differences without the independent points. The unbounded cases remain open. | [English PDF](oeis-a366724.R2.H2/proof.en.pdf) · [中文 PDF](oeis-a366724.R2.H2/proof.pdf) · [Lean](oeis-a366724.R2.H2/lean/) · [Verification](oeis-a366724.R2.H2/replay/) |
| **oeis-a366724.R2.H3** | Four-point elimination, explicit step-size bounds, and square-ratio restrictions for every label. The all-label proof was independently replayed. The remaining paths are open. | [English PDF](oeis-a366724.R2.H3/proof.en.pdf) · [中文 PDF](oeis-a366724.R2.H3/proof.pdf) · [Lean](oeis-a366724.R2.H3/lean/) · [Verification](oeis-a366724.R2.H3/replay/) |
| **oeis-a392200** | Independent computation through $114\,279\,184$ and Lean verification through $256$. divmxnd0x supplied the counterexample to the full conjecture. [PR #127181](https://github.com/lefttosolve2/open-math-agents/pull/127181) | [English PDF](oeis-a392200/proof.en.pdf) · [中文 PDF](oeis-a392200/proof.pdf) · [Lean](oeis-a392200/lean/Prefix.lean) · [Record values](oeis-a392200/replay/records.tsv) |

## Rebuild the papers

Run the script from the repository root using XeLaTeX and `latexmk` from TeX Live. The Chinese edition also needs `ctex` and the Fandol fonts.

~~~bash
./tools/build_papers.sh       # Both editions
./tools/build_papers.sh en    # English only
./tools/build_papers.sh zh    # Chinese only
~~~

## Replay Lean checks

The [toolchain file](lean-toolchain) pins Lean `v4.33.1`. Use formal-conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53` and Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`. With Elan installed, prepare the pinned formal-conjectures checkout and its Mathlib cache.

~~~bash
git clone https://github.com/google-deepmind/formal-conjectures.git ../formal-conjectures
git -C ../formal-conjectures checkout 9097e2f90e66d2f6244209cb1c07f7120d17ec53
(cd ../formal-conjectures && lake exe cache get && lake build FormalConjectures/OEIS/135508.lean)

python3 tools/check_lean.py mo-306781 --formal-conjectures ../formal-conjectures
~~~

Replace `mo-306781` with a problem identifier from the table. Use `--entry MODULE` to select an individual Lean module. The script compiles dependencies in order, caches artifacts under `.build/lean/`, and checks the axioms of the selected declarations. The upstream problem files preserve their original placeholders. The audits report the transitive axioms of the archived proof targets. A complete first build of the A366724 certificates can take hours. [A366724 replay and source index](oeis-a366724/README.md)

## Sources and credit

The archived upstream Lean files retain authorship notices and the associated licensing information. The papers credit the original problems, prior arguments, and independent submissions. Codex assisted with the local Lean development and the bilingual notes. [Apache License](LICENSE-APACHE-2.0) · [NOTICE](NOTICE)
