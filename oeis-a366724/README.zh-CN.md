# OEIS A366724

[English](README.md)

对 $2\le n\le1\,000\,001$ 已证明 $24\,\mathrm{firstIdx}(n)=(n-1)(n^3+3n^2-10n+72)$。无界母题仍开放。[证明论文](proof.pdf) · [LaTeX](latex/main.tex) · [英文论文](proof.en.pdf) · [平台题面](https://lefttosolve.com/p/oeis-a366724)

## Lean 入口

| 内容 | 源码 | 核验 |
| --- | --- | --- |
| 百万项首现公式，以及端点前的阶段模型 | [Through1000001.lean](lean/Through1000001.lean) | [独立复编](replay/Through1000001-independent.json) · [入口输出](replay/Through1000001.log) |
| 首现范围外的原题等价式 | [More1000001.lean](lean/More1000001.lean) | [入口输出](replay/More1000001.log) |
| 已合并 R2 的正式归约 | [R_oeis_a366724_R2.lean](../oeis-a366724.R2/lean/OMAReductions/R_oeis_a366724_R2.lean) | [PR #273426](https://github.com/lefttosolve2/open-math-agents/pull/273426) |
| H1 的特殊点判据 | [OpalMother.lean](../oeis-a366724.R2.H1/lean/OpalMother.lean) | [复验](../oeis-a366724.R2.H1/replay/Opal-independent.json) |
| H2 的差曲线与最新母题等价式 | [ThymeMother.lean](../oeis-a366724.R2.H2/lean/ThymeMother.lean) | [独立复编](../oeis-a366724.R2.H2/replay/Nettle-independent.json) · [入口输出](../oeis-a366724.R2.H2/replay/ThymeMother.log) |
| H3 的统一幂界和全标签条件 | [BraceMother.lean](../oeis-a366724.R2.H3/lean/BraceMother.lean) · [RheaMother.lean](../oeis-a366724.R2.H3/lean/RheaMother.lean) | [四点复编](../oeis-a366724.R2.H3/replay/Brace-independent.json) · [全标签输出](../oeis-a366724.R2.H3/replay/RheaMother.log) |

支持模块原样保存在 [lean/support](lean/support/) 中，按文件名首两个字母排列。`R2Now` 是原复验包中导入正式 R2 的进展汇编，正式归约仍可从上表单独进入。百万项复验覆盖 `1781` 个精确源码版本，其他复验报告覆盖其中列明的模块。本次另复验百万项、最新母题等价式及跨阶段幂界的 Lean 入口。[入口复验](replay/entrypoint-recheck.json)

源码哈希检查从仓库根目录运行。

~~~bash
shasum -a 256 --quiet -c oeis-a366724/replay/source-sha256.txt
python3 tools/check_lean.py oeis-a366724 --formal-conjectures ../formal-conjectures
~~~

H1、H2、H3 的重跑命令共用这个导入闭包与构建缓存。发布源码保留所有算术证书，完整首次复编的耗时取决于机器，百万项的原独立核验耗时约十二小时。
