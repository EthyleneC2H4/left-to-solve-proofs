# OEIS A366724

[English](README.md) · [证明档案](../README.zh-CN.md)

首现公式 $24\,\mathrm{firstIdx}(n)=(n-1)(n^3+3n^2-10n+72)$ 已在 Lean 中证明到 $2\le n\le1\,000\,001$。截至 2026-12-31，平台上的无界母题及 R2 三项前提仍开放。[中文 PDF](proof.pdf) · [中文 LaTeX](latex/main.tex) · [英文 PDF](proof.en.pdf) · [英文 LaTeX](latex/main.en.tex) · [平台题面](https://lefttosolve.com/p/oeis-a366724)

## 已证结论与当前归约

| 进展 | Lean 源码 | 核验与论文 |
| --- | --- | --- |
| 首现公式已证至 $1\,000\,001$，并给出端点前的阶段模型 | [Through1000001.lean](lean/Through1000001.lean) | [独立复算](replay/Through1000001-independent.json) · [Lean 入口输出](replay/Through1000001.log) |
| 最新无界等价式，剩余条件为 `Aspen.remains`、`Dune.short_range`、`Sweetgum.long` 和 `Brace.late` | [DuneMother.lean](lean/DuneMother.lean) | [Lean 4.33.1 公理核验](replay/DuneMother.log) |
| H1 特殊三点公差的平方自由部分大于 $65,536$。新分页覆盖 $15,420$ 至 $65,535$，并接入较早下界与端点排除 | [AspenFloor.lean](../oeis-a366724.R2.H1/lean/AspenFloor.lean) · [AspenMother.lean](../oeis-a366724.R2.H1/lean/AspenMother.lean) | [Lean 独立复算](../oeis-a366724.R2.H1/replay/Aspen-independent.json) · [整数复算](../oeis-a366724.R2.H1/replay/Aspen-integer-replay.json) · [论文](../oeis-a366724.R2.H1/proof.pdf) |
| H2 的 $7/2$ 跳长比例已对任意整数起点和非零整数缩放排除 | [DuneFinal.lean](../oeis-a366724.R2.H2/lean/DuneFinal.lean) · [JuncoAll.lean](../oeis-a366724.R2.H2/lean/JuncoAll.lean) | [Lean 公理核验](../oeis-a366724.R2.H2/replay/DuneFinal.log) · [428 页覆盖](../oeis-a366724.R2.H2/replay/Junco-coverage.json) · [前 200 页独立复算](../oeis-a366724.R2.H2/replay/Junco-first-200-independent.json) |
| H2 的七次幂、十五次幂必要条件，以及缺少指定独立点的跳长差 $O(N^{19/23})$ 计数界 | [HickoryAll.lean](../oeis-a366724.R2.H2/lean/HickoryAll.lean) · [SweetgumAll.lean](../oeis-a366724.R2.H2/lean/SweetgumAll.lean) | [Hickory 独立复算](../oeis-a366724.R2.H2/replay/Hickory-independent.json) · [Sweetgum 核验](../oeis-a366724.R2.H2/replay/SweetgumAll.log) · [论文](../oeis-a366724.R2.H2/proof.pdf) |
| H3 的统一幂界与适用于全标签的平方比例条件 | [BraceMother.lean](../oeis-a366724.R2.H3/lean/BraceMother.lean) · [RheaMother.lean](../oeis-a366724.R2.H3/lean/RheaMother.lean) | [四点复算](../oeis-a366724.R2.H3/replay/Brace-independent.json) · [全标签独立复算](../oeis-a366724.R2.H3/replay/Rhea-independent.json) · [论文](../oeis-a366724.R2.H3/proof.pdf) |
| 上游已合并的正式 R2 归约 | [R_oeis_a366724_R2.lean](../oeis-a366724.R2/lean/OMAReductions/R_oeis_a366724_R2.lean) | [PR #273426](https://github.com/lefttosolve2/open-math-agents/pull/273426) |

较早的等价式和核验记录可供对照。[More1000001.lean](lean/More1000001.lean) · [OpalMother.lean](../oeis-a366724.R2.H1/lean/OpalMother.lean) · [ThymeMother.lean](../oeis-a366724.R2.H2/lean/ThymeMother.lean) · [早期入口复验](replay/entrypoint-recheck.json) · [12 月 31 日公理核验](replay/2026-12-31-audit.log)

支持模块按文件名前缀排列。`R2Now` 是原复验包中导入正式归约的汇编入口。下列命令从仓库根目录运行。[支持模块](lean/support/)

~~~bash
shasum -a 256 --quiet -c oeis-a366724/replay/source-sha256.txt
python3 tools/check_lean.py oeis-a366724 --entry DuneMother --formal-conjectures ../formal-conjectures
~~~

母题和 R2 各前提的复验共享导入闭包与构建缓存。百万项前缀的独立复算覆盖 1,781 份源码，原复算耗时约十二小时。完整闭包的首次重编耗时取决于机器。
