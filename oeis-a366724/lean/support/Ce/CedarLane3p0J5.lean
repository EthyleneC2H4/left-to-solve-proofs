import CedarLane3p0Base
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp555 : Ark.batch (row 32511000 3 0 hit3p0 stored3p0) 555 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p0atp975 : Ark.batch (row 32511000 3 0 hit3p0 stored3p0) 975 381=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p0j5 (X : Verdict) (v : ∀ y ∈ hit3p0, X y.1 y.2.1 y.2.2) : Pane 32511000 3 0 555 801 X :=
  (stitch (l:=555) (n:=420) (r₀:=975) (m:=381) (j:=801)
      (apply_pane (h:=32511000) (g:=3) (k:=0) (n:=420) (b:=555) (by decide) tested3p0 survey3p0atp555 v)
      (apply_pane (h:=32511000) (g:=3) (k:=0) (n:=381) (b:=975) (by decide) tested3p0 survey3p0atp975 v) (by decide) (by decide))


end A366724.Cedar
#print axioms A366724.Cedar.span3p0j5
