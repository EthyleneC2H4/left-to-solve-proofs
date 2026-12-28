import MirrorNext
import Census
namespace A366724.Mirror

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Left ∧ Dec19.OrdinaryRest ∧ Census.FourLeft ∧ Census.FarLeft := by
  rw [Census.result,Census.Rest,← iff_left,Fiber.equivalent]

theorem counterexample {m : ℕ} (l : 10^9989 < m) (z : fast m=false) :
    ¬ (type_of% @OMA.S_oeis_a366724.main) := by
  intro e
  exact Bool.false_ne_true (z.symm.trans ((mother.mp e).1 m (survives l z)))

end A366724.Mirror
#check @A366724.Mirror.mother
#check @A366724.Mirror.counterexample
#print axioms A366724.Mirror.mother
#print axioms A366724.Mirror.counterexample
