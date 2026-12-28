import MoveTable
import MoveSign
namespace A366724.Moving

set_option maxRecDepth 6000 in
set_option maxHeartbeats 1200000 in
theorem sign_F : F.sign := by decide +kernel

theorem ne_F {a h u : ℤ} (ha : 1 ≤ a) (hh : 1 ≤ h) (hu : 1 ≤ u) :
    F.atPt a h u ≠ 0 := Form.ne sign_F ha hh hu

end A366724.Moving
#print axioms A366724.Moving.ne_F
