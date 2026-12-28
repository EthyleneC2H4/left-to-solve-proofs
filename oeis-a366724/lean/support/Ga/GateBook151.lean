import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page151 : ℕ := 0x5ef028aa247e82c1f7530281008c10800848048e8953a28d15a2811e16c910882011081256b41029c22918d3a4856c0087a11120b11a8b13d2914921a1020578c83004d0018153817b116b95ef028aa247e82c1f7530281008c10800848048e8953a28d15a2811e16c910882011081256b41029c22918d3a4856c0087a11120b11a8b13d2914921a1020578c83004d0018153817b116b9
def roots151 : Roots := [(72, 76)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone151p0 : sweep 151 page151 roots151 0 75=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone151p1 : sweep 151 page151 roots151 75 76=true := by decide +kernel

theorem book151 : Book 151 page151 :=
  success (combine (k:=151) (check_zone zone151p0) (check_zone zone151p1) (by decide) (by decide)) (by norm_num)
    (more (r:=72) (t:=76) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 151))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book151
