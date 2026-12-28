import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page211 : ℕ := 0x61e433d41f158a1ee8248d04584c66332242a020095e4b61e7e512d4b683a9bc089000702a90f6c29a6082e5a82f8c426994bf5ca404e082411e96814d2b1e14873c3a625c64505c07568bf80d513856bc25457cfcda026610509152100449c52b515b6a0225a0000060138209047a5a0534ac78521cf0e989719141701d5a2fe03544e15af09515f3f36809984142454840112714ad456da8089680000198790cf507c56287ba0923411613198cc890a808025792d879f944b52da0ea6f0224001c0aa43db0a69820b96a0be3109a652fd729
def roots211 : Roots := [(161, 134)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone211p0 : sweep 211 page211 roots211 0 52=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone211p1 : sweep 211 page211 roots211 52 53=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone211p2 : sweep 211 page211 roots211 105 53=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone211p3 : sweep 211 page211 roots211 158 53=true := by decide +kernel

theorem book211 : Book 211 page211 :=
  success (combine (k:=211) (combine (k:=105) (check_zone zone211p0) (check_zone zone211p1) (by decide) (by decide)) (combine (k:=106) (check_zone zone211p2) (check_zone zone211p3) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=161) (t:=134) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 211))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book211
