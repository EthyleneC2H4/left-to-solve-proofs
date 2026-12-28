import HazelLane8n1J0
import HazelLane8n1J1
import HazelLane8n1J2
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset8n1 (X : Verdict) (v : ∀ y ∈ hit8n1, X y.1 y.2.1 y.2.2) : Strip 19920000 8 (-1) 1 X :=
  of_pane (stitch (l:=(-1661)) (n:=1436) (r₀:=(-225)) (m:=1887) (j:=3323)
      (span8n1j0 X v)
      (stitch (l:=(-225)) (n:=1232) (r₀:=1007) (m:=655) (j:=1887)
      (span8n1j1 X v)
      (span8n1j2 X v) (by decide) (by decide)) (by decide) (by decide))

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset8n1
