import BriarLane1p8J0
import BriarLane1p8J1
import BriarLane1p8J2
import BriarLane1p8J3
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p8 (X : Verdict) (v : ∀ y ∈ hit1p8, X y.1 y.2.1 y.2.2) : Strip 8340000 1 8 1 X :=
  of_pane (stitch (l:=(-1517)) (n:=1712) (r₀:=195) (m:=1323) (j:=3035)
      (stitch (l:=(-1517)) (n:=1095) (r₀:=(-422)) (m:=617) (j:=1712)
      (span1p8j0 X v)
      (span1p8j1 X v) (by decide) (by decide))
      (stitch (l:=195) (n:=617) (r₀:=812) (m:=706) (j:=1323)
      (span1p8j2 X v)
      (span1p8j3 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset1p8
