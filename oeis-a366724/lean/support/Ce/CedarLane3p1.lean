import CedarLane3p1J0
import CedarLane3p1J1
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p1 (X : Verdict) (v : ∀ y ∈ hit3p1, X y.1 y.2.1 y.2.2) : Strip 32511000 3 1 1 X :=
  of_pane (stitch (l:=(-1355)) (n:=1340) (r₀:=(-15)) (m:=1371) (j:=2711)
      (span3p1j0 X v)
      (span3p1j1 X v) (by decide) (by decide))

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p1
