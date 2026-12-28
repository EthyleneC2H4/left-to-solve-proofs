import CedarLane3n3Base
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n3atp526 : Ark.batch (row 32511000 3 (-9) hit3n3 stored3n3) 526 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n3atp568 : Ark.batch (row 32511000 3 (-9) hit3n3 stored3n3) 568 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n3atp988 : Ark.batch (row 32511000 3 (-9) hit3n3 stored3n3) 988 368=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n3j1 (X : Verdict) (v : ∀ y ∈ hit3n3, X y.1 y.2.1 y.2.2) : Pane 32511000 3 (-3) 526 830 X :=
  (stitch (l:=526) (n:=42) (r₀:=568) (m:=788) (j:=830)
      (apply_pane (h:=32511000) (g:=3) (k:=(-3)) (n:=42) (b:=526) (by decide) tested3n3 survey3n3atp526 v)
      (stitch (l:=568) (n:=420) (r₀:=988) (m:=368) (j:=788)
      (apply_pane (h:=32511000) (g:=3) (k:=(-3)) (n:=420) (b:=568) (by decide) tested3n3 survey3n3atp568 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-3)) (n:=368) (b:=988) (by decide) tested3n3 survey3n3atp988 v) (by decide) (by decide)) (by decide) (by decide))


end A366724.Cedar
#print axioms A366724.Cedar.span3n3j1
