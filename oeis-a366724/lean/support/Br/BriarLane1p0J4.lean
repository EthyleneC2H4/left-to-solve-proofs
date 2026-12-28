import BriarLane1p0Base
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp1092 : Ark.batch (row 8340000 1 0 hit1p0 stored1p0) 1092 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp1103 : Ark.batch (row 8340000 1 0 hit1p0 stored1p0) 1103 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp1113 : Ark.batch (row 8340000 1 0 hit1p0 stored1p0) 1113 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp1124 : Ark.batch (row 8340000 1 0 hit1p0 stored1p0) 1124 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp1135 : Ark.batch (row 8340000 1 0 hit1p0 stored1p0) 1135 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp1145 : Ark.batch (row 8340000 1 0 hit1p0 stored1p0) 1145 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp1156 : Ark.batch (row 8340000 1 0 hit1p0 stored1p0) 1156 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp1167 : Ark.batch (row 8340000 1 0 hit1p0 stored1p0) 1167 10=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p0atp1177 : Ark.batch (row 8340000 1 0 hit1p0 stored1p0) 1177 341=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p0j4 (X : Verdict) (v : ∀ y ∈ hit1p0, X y.1 y.2.1 y.2.2) : Pane 8340000 1 0 1092 426 X :=
  (stitch (l:=1092) (n:=43) (r₀:=1135) (m:=383) (j:=426)
      (stitch (l:=1092) (n:=21) (r₀:=1113) (m:=22) (j:=43)
      (stitch (l:=1092) (n:=11) (r₀:=1103) (m:=10) (j:=21)
      (apply_pane (h:=8340000) (g:=1) (k:=0) (n:=11) (b:=1092) (by decide) tested1p0 survey1p0atp1092 v)
      (apply_pane (h:=8340000) (g:=1) (k:=0) (n:=10) (b:=1103) (by decide) tested1p0 survey1p0atp1103 v) (by decide) (by decide))
      (stitch (l:=1113) (n:=11) (r₀:=1124) (m:=11) (j:=22)
      (apply_pane (h:=8340000) (g:=1) (k:=0) (n:=11) (b:=1113) (by decide) tested1p0 survey1p0atp1113 v)
      (apply_pane (h:=8340000) (g:=1) (k:=0) (n:=11) (b:=1124) (by decide) tested1p0 survey1p0atp1124 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1135) (n:=21) (r₀:=1156) (m:=362) (j:=383)
      (stitch (l:=1135) (n:=10) (r₀:=1145) (m:=11) (j:=21)
      (apply_pane (h:=8340000) (g:=1) (k:=0) (n:=10) (b:=1135) (by decide) tested1p0 survey1p0atp1135 v)
      (apply_pane (h:=8340000) (g:=1) (k:=0) (n:=11) (b:=1145) (by decide) tested1p0 survey1p0atp1145 v) (by decide) (by decide))
      (stitch (l:=1156) (n:=11) (r₀:=1167) (m:=351) (j:=362)
      (apply_pane (h:=8340000) (g:=1) (k:=0) (n:=11) (b:=1156) (by decide) tested1p0 survey1p0atp1156 v)
      (stitch (l:=1167) (n:=10) (r₀:=1177) (m:=341) (j:=351)
      (apply_pane (h:=8340000) (g:=1) (k:=0) (n:=10) (b:=1167) (by decide) tested1p0 survey1p0atp1167 v)
      (apply_pane (h:=8340000) (g:=1) (k:=0) (n:=341) (b:=1177) (by decide) tested1p0 survey1p0atp1177 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Briar
#print axioms A366724.Briar.span1p0j4
