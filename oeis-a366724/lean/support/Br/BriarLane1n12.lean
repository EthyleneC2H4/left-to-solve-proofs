import BriarLane1n12J0
import BriarLane1n12J1
import BriarLane1n12J2
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n12 (X : Verdict) (v : ∀ y ∈ hit1n12, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-12) 1 X :=
  of_pane (stitch (l:=(-1517)) (n:=1757) (r₀:=240) (m:=1278) (j:=3035)
      (span1n12j0 X v)
      (stitch (l:=240) (n:=644) (r₀:=884) (m:=634) (j:=1278)
      (span1n12j1 X v)
      (span1n12j2 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset1n12
