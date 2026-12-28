import NineMother
import JadeWitness
import MirrorWindow

namespace A366724.Jade
open OMA.R_oeis_a366724_R2

def remains := ∀ b c w : ℕ, Mirror.window b c → tests b c w → ¬hit b c w

theorem h1 : H1 ↔ remains := by
  rw [Mirror.exact_h1]
  constructor
  · intro f b c w g _ t
    apply f b c g
    apply (Mirror.exact_hit (Mirror.window_iff.mp g)).mpr
    change 24+P c=2*P b
    rw [relation,relation,t.2.2.2,t.2.2.1]
    ring
  intro f b c g t
  have x := g
  unfold Mirror.window at x
  obtain ⟨w,z⟩ := obtain_count (b:=b) (c:=c) (by omega) (by omega)
    ((Mirror.exact_hit (Mirror.window_iff.mp g)).mp t)
  exact f b c w g (new_tests z) z

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ remains ∧ (Nine.short ∧ Nine.long) ∧ H3 :=
  Nine.mother.trans (and_congr h1 Iff.rfl)

end A366724.Jade
#check @A366724.Jade.h1
#check @A366724.Jade.mother
#print axioms A366724.Jade.h1
#print axioms A366724.Jade.mother

