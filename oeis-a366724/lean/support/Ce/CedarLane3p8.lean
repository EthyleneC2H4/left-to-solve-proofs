import CedarLane3p8J0
import CedarLane3p8J1
import CedarLane3p8J2
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p8 (X : Verdict) (v : ∀ y ∈ hit3p8, X y.1 y.2.1 y.2.2) : Strip 32511000 3 8 1 X :=
  of_pane (stitch (l:=(-1355)) (n:=823) (r₀:=(-532)) (m:=1888) (j:=2711)
      (span3p8j0 X v)
      (stitch (l:=(-532)) (n:=456) (r₀:=(-76)) (m:=1432) (j:=1888)
      (span3p8j1 X v)
      (span3p8j2 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p8
