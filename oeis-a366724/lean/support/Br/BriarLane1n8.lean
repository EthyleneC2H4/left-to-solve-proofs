import BriarLane1n8J0
import BriarLane1n8J1
import BriarLane1n8J2
import BriarLane1n8J3
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n8 (X : Verdict) (v : ∀ y ∈ hit1n8, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-8) 1 X :=
  of_pane (stitch (l:=(-1517)) (n:=2219) (r₀:=702) (m:=816) (j:=3035)
      (stitch (l:=(-1517)) (n:=1602) (r₀:=85) (m:=617) (j:=2219)
      (span1n8j0 X v)
      (span1n8j1 X v) (by decide) (by decide))
      (stitch (l:=702) (n:=618) (r₀:=1320) (m:=198) (j:=816)
      (span1n8j2 X v)
      (span1n8j3 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset1n8
