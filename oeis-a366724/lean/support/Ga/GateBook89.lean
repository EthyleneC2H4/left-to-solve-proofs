import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page89 : ℕ := 0xf58644f3fba93feeefffef8efd32ac87cffff73bdf3ffd61913cfeea4ffbbbfffbe3bf4cab21f3fffdcef7cfff58644f3fba93feeefffef8efd32ac87cffff73bdf3ffd61913cfeea4ffbbbfffbe3bf4cab21f3fffdcef7cff
def roots89 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone89p0 : sweep 89 page89 roots89 0 89=true := by decide +kernel

theorem book89 : Book 89 page89 :=
  success (check_zone zone89p0) (by norm_num)
    (none 89)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book89
