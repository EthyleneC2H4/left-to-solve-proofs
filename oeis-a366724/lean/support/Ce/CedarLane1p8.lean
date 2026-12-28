import CedarLane1p8J0
import CedarLane1p8J1
namespace A366724.Cedar

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p8 (X : Verdict) (v : ∀ y ∈ hit1p8, X y.1 y.2.1 y.2.2) : Strip 15630000 1 8 1 X :=
  of_pane (stitch (l:=(-652)) (n:=572) (r₀:=(-80)) (m:=733) (j:=1305)
      (span1p8j0 X v)
      (span1p8j1 X v) (by decide) (by decide))

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p8
