import FjordAt2686
import CairnTo2731
import ChartLedger
namespace A366724.Fjord
open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

set_option maxRecDepth 12000 in
theorem sweep : Cairn.keep.all veto=true := by
  apply cons v1
  apply cons v2
  apply cons v17
  apply cons v101
  apply cons v202
  apply cons v237
  apply cons v239
  apply cons v307
  apply cons v471
  apply cons v527
  apply cons v557
  apply cons v589
  apply cons v614
  apply cons v859
  apply cons v877
  apply cons v883
  apply cons v901
  apply cons v907
  apply cons v947
  apply cons v967
  apply cons v1027
  apply cons v1033
  apply cons v1043
  apply cons v1054
  apply cons v1114
  apply cons v1178
  apply cons v1201
  apply cons v1267
  apply cons v1293
  apply cons v1333
  apply cons v1343
  apply cons v1403
  apply cons v1417
  apply cons v1671
  apply cons v1717
  apply cons v1747
  apply cons v1751
  apply cons v1766
  apply cons v1802
  apply cons v1823
  apply cons v1867
  apply cons v1901
  apply cons v1963
  apply cons v2071
  apply cons v2086
  apply cons v2111
  apply cons v2207
  apply cons v2221
  apply cons v2251
  apply cons v2329
  apply cons v2333
  apply cons v2371
  apply cons v2383
  apply cons v2402
  apply cons v2617
  apply cons v2666
  apply cons v2686
  rfl

theorem lower (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) : 2730 < n := by
  by_contra! a
  have t := screen Chart.complete Cairn.certified l h e u a
  exact against Chart.complete l h e u (List.all_eq_true.mp sweep n t)
end A366724.Fjord
#print axioms A366724.Fjord.sweep
#print axioms A366724.Fjord.lower

