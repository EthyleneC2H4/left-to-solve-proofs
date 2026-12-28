import TubeStage
import TubeGate

namespace A366724.Tube
open Fork OMA.R_oeis_a366724_R2 Contact

theorem threshold_hit {a m d : ℕ} (h : Hit a m d) (l : U m d ≤ 5) :
    threshold (U m d) (Contact.V m d) (common m d) :=
  jump complete h l

theorem lower_hit {a m d : ℕ} (h : Hit a m d)
    (p : 2 ≤ U m d) (l : U m d ≤ 5) : 2^4096 ≤ common m d :=
  (threshold_hit h l).2 p

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ H1 ∧ (tiny ∧ continued) ∧ H3 :=
  equivalent complete

end A366724.Tube
#check @A366724.Tube.lower_hit
#check @A366724.Tube.mother
#print axioms A366724.Tube.threshold_hit
#print axioms A366724.Tube.lower_hit
#print axioms A366724.Tube.mother
