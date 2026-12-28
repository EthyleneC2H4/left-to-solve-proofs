import RowanLane3p0J0
import RowanLane3p0J1
import RowanLane3p0J2
import RowanLane3p0J3
namespace A366724.Rowan

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p0 (X : Verdict) (v : ∀ y ∈ hit3p0, X y.1 y.2.1 y.2.2) : Strip 10360000 3 0 1 X :=
  of_pane (stitch (l:=(-864)) (n:=1061) (r₀:=197) (m:=668) (j:=1729)
      (stitch (l:=(-864)) (n:=591) (r₀:=(-273)) (m:=470) (j:=1061)
      (span3p0j0 X v)
      (span3p0j1 X v) (by decide) (by decide))
      (stitch (l:=197) (n:=470) (r₀:=667) (m:=198) (j:=668)
      (span3p0j2 X v)
      (span3p0j3 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan
#print axioms A366724.Rowan.rowset3p0
