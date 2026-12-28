import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page131 : ℕ := 0x28000020011119a5cc26010c00040d40040e0a6410685445300264000090202140a00000800444669730980430001035001038299041a15114c0099000024080850810002312094224092b4100c8a02b440082086001cd408000823402504220a0742040008c4825089024ad04032280ad1002082180073502000208d00941088281d
def roots131 : Roots := [(9, 106), (11, 16), (112, 8)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone131p0 : sweep 131 page131 roots131 0 65=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone131p1 : sweep 131 page131 roots131 65 66=true := by decide +kernel

theorem book131 : Book 131 page131 :=
  success (combine (k:=131) (check_zone zone131p0) (check_zone zone131p1) (by decide) (by decide)) (by norm_num)
    (more (r:=9) (t:=106) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=11) (t:=16) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=112) (t:=8) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 131))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book131
