import BriarLane3p0J0
import BriarLane3p0J1
import BriarLane3p0J2
import BriarLane3p0J3
import BriarLane3p0J4
import BriarLane3p0J5
import BriarLane3p0J6
import BriarLane3p0J7
import BriarLane3p0J8
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p0 (X : Verdict) (v : ∀ y ∈ hit3p0, X y.1 y.2.1 y.2.2) : Strip 17350000 3 0 1 X :=
  of_pane (stitch (l:=(-3155)) (n:=3406) (r₀:=251) (m:=2905) (j:=6311)
      (stitch (l:=(-3155)) (n:=2467) (r₀:=(-688)) (m:=939) (j:=3406)
      (stitch (l:=(-3155)) (n:=1998) (r₀:=(-1157)) (m:=469) (j:=2467)
      (span3p0j0 X v)
      (span3p0j1 X v) (by decide) (by decide))
      (stitch (l:=(-688)) (n:=469) (r₀:=(-219)) (m:=470) (j:=939)
      (span3p0j2 X v)
      (span3p0j3 X v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=251) (n:=938) (r₀:=1189) (m:=1967) (j:=2905)
      (stitch (l:=251) (n:=469) (r₀:=720) (m:=469) (j:=938)
      (span3p0j4 X v)
      (span3p0j5 X v) (by decide) (by decide))
      (stitch (l:=1189) (n:=470) (r₀:=1659) (m:=1497) (j:=1967)
      (span3p0j6 X v)
      (stitch (l:=1659) (n:=469) (r₀:=2128) (m:=1028) (j:=1497)
      (span3p0j7 X v)
      (span3p0j8 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset3p0
