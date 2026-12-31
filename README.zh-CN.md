# Left to Solve 证明档案

[English](README.md)

Lean 4 源码、核验回执与中文数学论文。目录采用平台的完整命题编号。中文论文的源码为 `latex/main.tex`，PDF 为 `proof.pdf`。英文论文的源码为 `latex/main.en.tex`，PDF 为 `proof.en.pdf`。两种版本均使用 AMS 的 `amsart` 模板和 XeLaTeX。进展和上游状态核对截至 2026-12-31。

| 命题 | 进展与核验范围 | 文件 |
| --- | --- | --- |
| **oeis-a165660** | 母题无条件证明，覆盖 $n\ge1,\ n\ne2$。上游检查通过并合并。[PR #258289](https://github.com/lefttosolve2/open-math-agents/pull/258289) | [论文](oeis-a165660/proof.pdf) · [Lean](oeis-a165660/lean/Solution.lean) · [服务器回执](oeis-a165660/replay/accepted.json) |
| **oeis-a165660.R1.H1** | $7\le p\le40\,000\,000$ 的有限窗口已获本地 `accepted`。上游批次因内存不足关闭。[PR #192142](https://github.com/lefttosolve2/open-math-agents/pull/192142) | [论文](oeis-a165660.R1.H1/proof.pdf) · [Lean](oeis-a165660.R1.H1/lean/) · [核验](oeis-a165660.R1.H1/replay/) |
| **oeis-a165660.R2** | 早期独立条件归约获本地 `accepted`。终稿调整了有限窗口与中间估计的分界。 | [论文](oeis-a165660.R2/proof.pdf) · [Lean](oeis-a165660.R2/lean/Reduction.lean) · [归约回执](oeis-a165660.R2/replay/local-reduction.json) |
| **oeis-a258661.R1.H1** | $m\le100\,000$ 的窗口命题已证，归档版本已合并。平台的解答归属是 shingokmg。[PR #189418](https://github.com/lefttosolve2/open-math-agents/pull/189418) · [站内记录](https://lefttosolve.com/r/15490#proofs/oeis-a258661.R1.H1.lean) | [论文](oeis-a258661.R1.H1/proof.pdf) · [Lean](oeis-a258661.R1.H1/lean/Solution.lean) · [核验](oeis-a258661.R1.H1/replay/) |
| **oeis-a276069** | $n\le131\,071$ 的有限分类、有限素数筛、蕴含强哥德巴赫猜想。数值搜索到 $10^8$，母题开放。[题面](https://lefttosolve.com/p/oeis-a276069) | [论文](oeis-a276069/proof.pdf) · [Lean](oeis-a276069/lean/) · [核验](oeis-a276069/replay/) |
| **OeisA135508.conjecture** | 两个无界剩余类、首次整除的线性时限障碍、修订归约的剩余条件。母题开放。[题面](https://lefttosolve.com/p/OeisA135508.conjecture) | [论文](OeisA135508.conjecture/proof.pdf) · [Lean](OeisA135508.conjecture/lean/) |
| **OeisA135508.conjecture.R3.H2** | $m=9,21$ 反驳原 H2，$m=9$ 已获独立手算复核。[审查单 #181059](https://github.com/lefttosolve2/open-math-agents/issues/181059) | [论文](OeisA135508.conjecture.R3.H2/proof.pdf) · [Lean](OeisA135508.conjecture.R3.H2/lean/Disproof.lean) |
| **OeisA135508.conjecture.R3.H3** | $m=27$ 反驳原 H3，已有独立编译复核。[审查单 #186368](https://github.com/lefttosolve2/open-math-agents/issues/186368) | [论文](OeisA135508.conjecture.R3.H3/proof.pdf) · [Lean](OeisA135508.conjecture.R3.H3/lean/Disproof.lean) |
| **mo-306781** | 固定重量格雷码的本地独立形式化。平台已采用 bigdegenenergy 的投稿。[PR #246674](https://github.com/lefttosolve2/open-math-agents/pull/246674) | [论文](mo-306781/proof.pdf) · [Lean](mo-306781/lean/GrayCombinations.lean) |
| **mo-514678.R2.H2** | 双层图一致赋号的独立 Lean 证明获本地 `accepted`。平台已采用 Incrediblez7 的投稿。[PR #175173](https://github.com/lefttosolve2/open-math-agents/pull/175173) | [论文](mo-514678.R2.H2/proof.pdf) · [Lean](mo-514678.R2.H2/lean/Solution.lean) · [核验](mo-514678.R2.H2/replay/local-accepted.json) |
| **oeis-a366724** | 首现公式已无条件证明至 $1\,000\,001$。最新无界等价式为 `Dune.mother`，母题仍开放。[题面](https://lefttosolve.com/p/oeis-a366724) | [论文](oeis-a366724/proof.pdf) · [百万项入口](oeis-a366724/lean/Through1000001.lean) · [复验索引](oeis-a366724/README.zh-CN.md) |
| **oeis-a366724.R2** | 阶段内上界和三项条件归约已证明，R2 已合并。[PR #273426](https://github.com/lefttosolve2/open-math-agents/pull/273426) | [论文](oeis-a366724.R2/proof.pdf) · [Lean](oeis-a366724.R2/lean/OMAReductions/R_oeis_a366724_R2.lean) |
| **oeis-a366724.R2.H1** | 特殊值一位置的三素数互反律，以及公差平方自由部分大于 $65,536$ 的 Lean 证明。其余情形开放。 | [论文](oeis-a366724.R2.H1/proof.pdf) · [Lean](oeis-a366724.R2.H1/lean/) · [复验](oeis-a366724.R2.H1/replay/) |
| **oeis-a366724.R2.H2** | 已排除 $7/2$ 跳长比例。新增高次素因子条件及无独立点的跳长差 $O(N^{19/23})$ 计数界。其余无界情形开放。 | [论文](oeis-a366724.R2.H2/proof.pdf) · [Lean](oeis-a366724.R2.H2/lean/) · [复验](oeis-a366724.R2.H2/replay/) |
| **oeis-a366724.R2.H3** | 四点消去、显式公差界与全标签的平方比例条件。全标签证明已完成独立复算，其余跨阶段路径开放。 | [论文](oeis-a366724.R2.H3/proof.pdf) · [Lean](oeis-a366724.R2.H3/lean/) · [复验](oeis-a366724.R2.H3/replay/) |
| **oeis-a392200** | 数值搜索到 $114\,279\,184$，Lean 核验到 $256$。远处的母题反例及平台归属来自 divmxnd0x。[PR #127181](https://github.com/lefttosolve2/open-math-agents/pull/127181) | [论文](oeis-a392200/proof.pdf) · [Lean](oeis-a392200/lean/Prefix.lean) · [整数纪录](oeis-a392200/replay/records.tsv) |

## 重建

在仓库根目录使用 TeX Live 中的 XeLaTeX 和 `latexmk` 编译论文。中文版还需要 `ctex` 和 Fandol 字体。

~~~bash
./tools/build_papers.sh
./tools/build_papers.sh zh
./tools/build_papers.sh en
~~~

三条命令依次编译双语、仅中文和仅英文的论文。

Lean 版本由 [lean-toolchain](lean-toolchain) 固定为 `v4.33.1`。使用已准备的 formal-conjectures 检出，版本为 `9097e2f90e66d2f6244209cb1c07f7120d17ec53`，Mathlib 版本为 `0df444a360eaa60ab8c11dca51a86af692955474`。新环境可通过 Elan 建立，使用项目的锁定依赖及 Mathlib 缓存。

~~~bash
git clone https://github.com/google-deepmind/formal-conjectures.git ../formal-conjectures
git -C ../formal-conjectures checkout 9097e2f90e66d2f6244209cb1c07f7120d17ec53
(cd ../formal-conjectures && lake exe cache get && lake build FormalConjectures/OEIS/135508.lean)

python3 tools/check_lean.py mo-306781 --formal-conjectures ../formal-conjectures
~~~

用表中的命题编号替换最后一条命令的 `mo-306781` 即可选择入口。可用 `--entry 模块名` 指定单个模块。脚本按依赖顺序编译，在 `.build/lean/` 中保存可复用的结果，并检查指定声明的公理。上游题面保留原始占位声明，归档的证明以目标声明的传递公理为准。A366724 的完整证书初次重编可能需要数小时，源码和原独立复算记录见[分题索引](oeis-a366724/README.zh-CN.md)。

## 来源与署名

上游 Lean 文件保留原作者标注及 [Apache 许可证](LICENSE-APACHE-2.0)和 [NOTICE](NOTICE)。论文在文末列出原题、前序贡献和核验来源。本地 Lean 证明与本批说明稿使用了 Codex。平台记录的贡献者与本仓库中的独立形式化均在各论文内署明。
