import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page191 : ℕ := 0x1a92045992222adea6b204e887d4a120922a093cc113036a6c9721111e8f4104d1cb8ec5c84c6264402306232c91d07c6a4811664888ab7a9ac813a21f52848248a824f3044c0da9b25c84447a3d0413472e3b1721318991008c188cb24741f1a92045992222adea6b204e887d4a120922a093cc113036a6c9721111e8f4104d1cb8ec5c84c6264402306232c91d07c6a4811664888ab7a9ac813a21f52848248a824f3044c0da9b25c84447a3d0413472e3b1721318991008c188cb24741f
def roots191 : Roots := [(177, 94)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone191p0 : sweep 191 page191 roots191 0 63=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone191p1 : sweep 191 page191 roots191 63 64=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone191p2 : sweep 191 page191 roots191 127 64=true := by decide +kernel

theorem book191 : Book 191 page191 :=
  success (combine (k:=191) (check_zone zone191p0) (combine (k:=128) (check_zone zone191p1) (check_zone zone191p2) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=177) (t:=94) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 191))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book191
