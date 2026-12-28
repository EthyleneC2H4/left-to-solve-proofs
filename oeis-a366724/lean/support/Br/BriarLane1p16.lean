import BriarLane1p16J0
import BriarLane1p16J1
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p16 (X : Verdict) (v : ∀ y ∈ hit1p16, X y.1 y.2.1 y.2.2) : Strip 8340000 1 16 1 X :=
  of_pane (stitch (l:=(-1517)) (n:=1838) (r₀:=321) (m:=1197) (j:=3035)
      (span1p16j0 X v)
      (span1p16j1 X v) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset1p16
