import RowanLane1p0J0
import RowanLane1p0J1
namespace A366724.Rowan

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p0 (X : Verdict) (v : ∀ y ∈ hit1p0, X y.1 y.2.1 y.2.2) : Strip 4980000 1 0 1 X :=
  of_pane (stitch (l:=(-416)) (n:=528) (r₀:=112) (m:=305) (j:=833)
      (span1p0j0 X v)
      (span1p0j1 X v) (by decide) (by decide))

end A366724.Rowan
#print axioms A366724.Rowan.rowset1p0
