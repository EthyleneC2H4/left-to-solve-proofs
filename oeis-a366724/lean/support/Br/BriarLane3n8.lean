import BriarLane3n8J0
import BriarLane3n8J1
import BriarLane3n8J2
import BriarLane3n8J3
import BriarLane3n8J4
import BriarLane3n8J5
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n8 (X : Verdict) (v : ∀ y ∈ hit3n8, X y.1 y.2.1 y.2.2) : Strip 17350000 3 (-8) 1 X :=
  of_pane (stitch (l:=(-3155)) (n:=4134) (r₀:=979) (m:=2177) (j:=6311)
      (stitch (l:=(-3155)) (n:=2900) (r₀:=(-255)) (m:=1234) (j:=4134)
      (span3n8j0 X v)
      (stitch (l:=(-255)) (n:=618) (r₀:=363) (m:=616) (j:=1234)
      (span3n8j1 X v)
      (span3n8j2 X v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=979) (n:=618) (r₀:=1597) (m:=1559) (j:=2177)
      (span3n8j3 X v)
      (stitch (l:=1597) (n:=617) (r₀:=2214) (m:=942) (j:=1559)
      (span3n8j4 X v)
      (span3n8j5 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset3n8
