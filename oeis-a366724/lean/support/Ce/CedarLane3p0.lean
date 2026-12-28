import CedarLane3p0J0
import CedarLane3p0J1
import CedarLane3p0J2
import CedarLane3p0J3
import CedarLane3p0J4
import CedarLane3p0J5
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p0 (X : Verdict) (v : ∀ y ∈ hit3p0, X y.1 y.2.1 y.2.2) : Strip 32511000 3 0 1 X :=
  of_pane (stitch (l:=(-1355)) (n:=1184) (r₀:=(-171)) (m:=1527) (j:=2711)
      (stitch (l:=(-1355)) (n:=676) (r₀:=(-679)) (m:=508) (j:=1184)
      (span3p0j0 X v)
      (stitch (l:=(-679)) (n:=284) (r₀:=(-395)) (m:=224) (j:=508)
      (span3p0j1 X v)
      (span3p0j2 X v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-171)) (n:=278) (r₀:=107) (m:=1249) (j:=1527)
      (span3p0j3 X v)
      (stitch (l:=107) (n:=448) (r₀:=555) (m:=801) (j:=1249)
      (span3p0j4 X v)
      (span3p0j5 X v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p0
