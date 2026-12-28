import BriarLane1p0J0
import BriarLane1p0J1
import BriarLane1p0J2
import BriarLane1p0J3
import BriarLane1p0J4
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p0 (X : Verdict) (v : ∀ y ∈ hit1p0, X y.1 y.2.1 y.2.2) : Strip 8340000 1 0 1 X :=
  of_pane (stitch (l:=(-1517)) (n:=1670) (r₀:=153) (m:=1365) (j:=3035)
      (stitch (l:=(-1517)) (n:=1200) (r₀:=(-317)) (m:=470) (j:=1670)
      (span1p0j0 X v)
      (span1p0j1 X v) (by decide) (by decide))
      (stitch (l:=153) (n:=470) (r₀:=623) (m:=895) (j:=1365)
      (span1p0j2 X v)
      (stitch (l:=623) (n:=469) (r₀:=1092) (m:=426) (j:=895)
      (span1p0j3 X v)
      (span1p0j4 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset1p0
