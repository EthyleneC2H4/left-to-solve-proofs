import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page127 : ℕ := 0xf7f91dbe7c9da3bc762dfdd3ca5b3b9fdff47a3e21f97fbc48b9efbd1cf43b7fdfe476f9f2768ef1d8b7f74f296cee7f7fd1e8f887e5fef122e7bef473d0edff7f91dbe7c9da3bc762dfdd3ca5b3b9fdff47a3e21f97fbc48b9efbd1cf43b7fdfe476f9f2768ef1d8b7f74f296cee7f7fd1e8f887e5fef122e7bef473d0edf
def roots127 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone127p0 : sweep 127 page127 roots127 0 63=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone127p1 : sweep 127 page127 roots127 63 64=true := by decide +kernel

theorem book127 : Book 127 page127 :=
  success (combine (k:=127) (check_zone zone127p0) (check_zone zone127p1) (by decide) (by decide)) (by norm_num)
    (none 127)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book127
