import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page233 : ℕ := 0x84a1084840000c2c00a003020178206008000600404a0402817801a4140a428c4020c0402210004600c4170414604210b8a112600480020300010a0889e11100b020044700a28240d1c087404008001220200020002005200130200800404a000e00008472208218000202161684882040451801a84a1084840000c2c00a003020178206008000600404a0402817801a4140a428c4020c0402210004600c4170414604210b8a112600480020300010a0889e11100b020044700a28240d1c087404008001220200020002005200130200800404a000e00008472208218000202161684882040451801a
def roots233 : Roots := [(110, 72), (138, 33), (219, 127)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone233p0 : sweep 233 page233 roots233 0 58=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone233p1 : sweep 233 page233 roots233 58 58=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone233p2 : sweep 233 page233 roots233 116 58=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone233p3 : sweep 233 page233 roots233 174 59=true := by decide +kernel

theorem book233 : Book 233 page233 :=
  success (combine (k:=233) (combine (k:=116) (check_zone zone233p0) (check_zone zone233p1) (by decide) (by decide)) (combine (k:=117) (check_zone zone233p2) (check_zone zone233p3) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=110) (t:=72) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=138) (t:=33) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=219) (t:=127) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 233))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book233
