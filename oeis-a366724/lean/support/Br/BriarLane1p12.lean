import BriarLane1p12J0
import BriarLane1p12J1
import BriarLane1p12J2
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p12 (X : Verdict) (v : ∀ y ∈ hit1p12, X y.1 y.2.1 y.2.2) : Strip 8340000 1 12 1 X :=
  of_pane (stitch (l:=(-1517)) (n:=1153) (r₀:=(-364)) (m:=1882) (j:=3035)
      (span1p12j0 X v)
      (stitch (l:=(-364)) (n:=644) (r₀:=280) (m:=1238) (j:=1882)
      (span1p12j1 X v)
      (span1p12j2 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset1p12
