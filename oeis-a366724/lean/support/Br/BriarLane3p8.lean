import BriarLane3p8J0
import BriarLane3p8J1
import BriarLane3p8J2
import BriarLane3p8J3
import BriarLane3p8J4
import BriarLane3p8J5
import BriarLane3p8J6
namespace A366724.Briar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p8 (X : Verdict) (v : ∀ y ∈ hit3p8, X y.1 y.2.1 y.2.2) : Strip 17350000 3 8 1 X :=
  of_pane (stitch (l:=(-3155)) (n:=2716) (r₀:=(-439)) (m:=3595) (j:=6311)
      (stitch (l:=(-3155)) (n:=1481) (r₀:=(-1674)) (m:=1235) (j:=2716)
      (span3p8j0 X v)
      (stitch (l:=(-1674)) (n:=618) (r₀:=(-1056)) (m:=617) (j:=1235)
      (span3p8j1 X v)
      (span3p8j2 X v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-439)) (n:=1234) (r₀:=795) (m:=2361) (j:=3595)
      (stitch (l:=(-439)) (n:=617) (r₀:=178) (m:=617) (j:=1234)
      (span3p8j3 X v)
      (span3p8j4 X v) (by decide) (by decide))
      (stitch (l:=795) (n:=617) (r₀:=1412) (m:=1744) (j:=2361)
      (span3p8j5 X v)
      (span3p8j6 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Briar
#print axioms A366724.Briar.rowset3p8
