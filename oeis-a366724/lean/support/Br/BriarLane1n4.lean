import BriarLane1n4J0
import BriarLane1n4J1
import BriarLane1n4J2
import BriarLane1n4J3
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n4 (X : Verdict) (v : ∀ y ∈ hit1n4, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-4) 1 X :=
  of_pane (stitch (l:=(-1517)) (n:=2147) (r₀:=630) (m:=888) (j:=3035)
      (stitch (l:=(-1517)) (n:=1503) (r₀:=(-14)) (m:=644) (j:=2147)
      (span1n4j0 X v)
      (span1n4j1 X v) (by decide) (by decide))
      (stitch (l:=630) (n:=644) (r₀:=1274) (m:=244) (j:=888)
      (span1n4j2 X v)
      (span1n4j3 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset1n4
