import CedarLane3p7J0
import CedarLane3p7J1
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p7 (X : Verdict) (v : ∀ y ∈ hit3p7, X y.1 y.2.1 y.2.2) : Strip 32511000 3 7 1 X :=
  of_pane (stitch (l:=(-1355)) (n:=1562) (r₀:=207) (m:=1149) (j:=2711)
      (span3p7j0 X v)
      (span3p7j1 X v) (by decide) (by decide))

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p7
