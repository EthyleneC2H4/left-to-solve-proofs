import CedarLane3n3J0
import CedarLane3n3J1
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n3 (X : Verdict) (v : ∀ y ∈ hit3n3, X y.1 y.2.1 y.2.2) : Strip 32511000 3 (-3) 1 X :=
  of_pane (stitch (l:=(-1355)) (n:=1881) (r₀:=526) (m:=830) (j:=2711)
      (span3n3j0 X v)
      (span3n3j1 X v) (by decide) (by decide))

end A366724.Cedar
#print axioms A366724.Cedar.rowset3n3
