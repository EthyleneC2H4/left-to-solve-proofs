import CedarLane3p3J0
import CedarLane3p3J1
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p3 (X : Verdict) (v : ∀ y ∈ hit3p3, X y.1 y.2.1 y.2.2) : Strip 32511000 3 3 1 X :=
  of_pane (stitch (l:=(-1355)) (n:=1332) (r₀:=(-23)) (m:=1379) (j:=2711)
      (span3p3j0 X v)
      (span3p3j1 X v) (by decide) (by decide))

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p3
