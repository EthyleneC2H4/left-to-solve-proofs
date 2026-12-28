import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page173 : ℕ := 0xe8a04511c37c05e4c0a725017b0522a8d3c659702c32854dbe7af206032577208f579921437b510cb002187a28114470df01793029c9405ec148aa34f1965c0b0ca1536f9ebc8180c95dc823d5e64850ded4432c0086121f1145a9885a30d118bd80161a5a9982a4ac05fc490ae8181d89d1058498f9529842098ad124220079277887c4516a62168c34462f60058696a660a92b017f1242ba060762744161263e54a6108262b44908801e49de
def roots173 : Roots := [(151, 159)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone173p0 : sweep 173 page173 roots173 0 57=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone173p1 : sweep 173 page173 roots173 57 58=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone173p2 : sweep 173 page173 roots173 115 58=true := by decide +kernel

theorem book173 : Book 173 page173 :=
  success (combine (k:=173) (check_zone zone173p0) (combine (k:=116) (check_zone zone173p1) (check_zone zone173p2) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=151) (t:=159) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 173))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book173
