import BriarLane1p4Base
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp1020 : Ark.batch (row 8340000 1 4 hit1p4 stored1p4) 1020 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp1034 : Ark.batch (row 8340000 1 4 hit1p4 stored1p4) 1034 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp1048 : Ark.batch (row 8340000 1 4 hit1p4 stored1p4) 1048 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp1468 : Ark.batch (row 8340000 1 4 hit1p4 stored1p4) 1468 50=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p4j3 (X : Verdict) (v : ∀ y ∈ hit1p4, X y.1 y.2.1 y.2.2) : Pane 8340000 1 4 1020 498 X :=
  (stitch (l:=1020) (n:=28) (r₀:=1048) (m:=470) (j:=498)
      (stitch (l:=1020) (n:=14) (r₀:=1034) (m:=14) (j:=28)
      (apply_pane (h:=8340000) (g:=1) (k:=4) (n:=14) (b:=1020) (by decide) tested1p4 survey1p4atp1020 v)
      (apply_pane (h:=8340000) (g:=1) (k:=4) (n:=14) (b:=1034) (by decide) tested1p4 survey1p4atp1034 v) (by decide) (by decide))
      (stitch (l:=1048) (n:=420) (r₀:=1468) (m:=50) (j:=470)
      (apply_pane (h:=8340000) (g:=1) (k:=4) (n:=420) (b:=1048) (by decide) tested1p4 survey1p4atp1048 v)
      (apply_pane (h:=8340000) (g:=1) (k:=4) (n:=50) (b:=1468) (by decide) tested1p4 survey1p4atp1468 v) (by decide) (by decide)) (by decide) (by decide))


end A366724.Briar
#print axioms A366724.Briar.span1p4j3
