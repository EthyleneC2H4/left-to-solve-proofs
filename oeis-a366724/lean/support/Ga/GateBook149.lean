import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page149 : ℕ := 0xf5d516174d8bf9162faefeddd1ea7f3debe5cfc2dcf9fbd07b768f3f7dee39aebc9e49b277bd754585d362fe458bebbfb7747a9fcf7af973f0b73e7ef41edda3cfdf7b8e6baf27926c9def5d516174d8bf9162faefeddd1ea7f3debe5cfc2dcf9fbd07b768f3f7dee39aebc9e49b277bd754585d362fe458bebbfb7747a9fcf7af973f0b73e7ef41edda3cfdf7b8e6baf27926c9de
def roots149 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone149p0 : sweep 149 page149 roots149 0 74=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone149p1 : sweep 149 page149 roots149 74 75=true := by decide +kernel

theorem book149 : Book 149 page149 :=
  success (combine (k:=149) (check_zone zone149p0) (check_zone zone149p1) (by decide) (by decide)) (by norm_num)
    (none 149)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book149
