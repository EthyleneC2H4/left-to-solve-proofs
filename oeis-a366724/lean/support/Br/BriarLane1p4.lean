import BriarLane1p4J0
import BriarLane1p4J1
import BriarLane1p4J2
import BriarLane1p4J3
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p4 (X : Verdict) (v : ∀ y ∈ hit1p4, X y.1 y.2.1 y.2.2) : Strip 8340000 1 4 1 X :=
  of_pane (stitch (l:=(-1517)) (n:=1893) (r₀:=376) (m:=1142) (j:=3035)
      (stitch (l:=(-1517)) (n:=1249) (r₀:=(-268)) (m:=644) (j:=1893)
      (span1p4j0 X v)
      (span1p4j1 X v) (by decide) (by decide))
      (stitch (l:=376) (n:=644) (r₀:=1020) (m:=498) (j:=1142)
      (span1p4j2 X v)
      (span1p4j3 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset1p4
