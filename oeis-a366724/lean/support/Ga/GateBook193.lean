import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page193 : ℕ := 0xe85f9aefee9fefdb869ebfb9a6e734736b8e632afca2d9ff67b6effffcd39d9de4ded45d32ef86ff5fdc66feb267d4673a17e6bbfba7fbf6e1a7afee69b9cd1cdae398cabf28b67fd9edbbffff34e7677937b5174cbbe1bfd7f719bfac99f519ce85f9aefee9fefdb869ebfb9a6e734736b8e632afca2d9ff67b6effffcd39d9de4ded45d32ef86ff5fdc66feb267d4673a17e6bbfba7fbf6e1a7afee69b9cd1cdae398cabf28b67fd9edbbffff34e7677937b5174cbbe1bfd7f719bfac99f519c
def roots193 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone193p0 : sweep 193 page193 roots193 0 64=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone193p1 : sweep 193 page193 roots193 64 64=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone193p2 : sweep 193 page193 roots193 128 65=true := by decide +kernel

theorem book193 : Book 193 page193 :=
  success (combine (k:=193) (check_zone zone193p0) (combine (k:=129) (check_zone zone193p1) (check_zone zone193p2) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (none 193)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book193
