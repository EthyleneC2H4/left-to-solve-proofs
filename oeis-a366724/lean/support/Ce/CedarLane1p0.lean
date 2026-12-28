import CedarLane1p0J0
import CedarLane1p0J1
import CedarLane1p0J2
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p0 (X : Verdict) (v : ∀ y ∈ hit1p0, X y.1 y.2.1 y.2.2) : Strip 15630000 1 0 1 X :=
  of_pane (stitch (l:=(-652)) (n:=471) (r₀:=(-181)) (m:=834) (j:=1305)
      (span1p0j0 X v)
      (stitch (l:=(-181)) (n:=266) (r₀:=85) (m:=568) (j:=834)
      (span1p0j1 X v)
      (span1p0j2 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p0
