import ProofLanesLink
import NoTwo

namespace A366724.March
open Local OMA.R_oeis_a366724_R2

def Middle : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 2 ≤ v → 1 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → 1026581 ≤ x+(v+1)*m → x+(v+1)*m < start (10^141) →
    70 ≤ u (v+1) → u (v+1) < 10^141 → u (v+1) ≤ 16*v →
    (u (v+1)-v)^5 ≤ 2^96*v^4 → m^5 ≤ 2^166*v^14 →
    u 0+3 ≤ u (v+1) → (501 ≤ u (v+1) → 11*(u (v+1)-1)^2 < 20*m) → False

theorem refine_middle : Merged.Near (10^141) ↔ Middle := by
  constructor
  · intro h v x m u hv hm a p b c d e f g i _ _
    exact h v x m u hv hm a p b c d e f g i
  intro h v x m u hv hm a p b c d e f g i
  exact h v x m u hv hm a p b c d e f g i (RowTest.three hv hm p) (RowTest.wide_jump hv hm p)

theorem third : H3 ↔ Middle ∧ Four.NoFour ∧ Four.FarThree :=
  Lanes.third.trans (and_congr refine_middle Iff.rfl)

theorem finish (one : ∀ a, Reflected.failure a=false) (two : December.Guarded (10^2320))
    (near : Middle) (four : Four.NoFour) (rest : Four.FarThree) :
    type_of% @OMA.S_oeis_a366724.main :=
  Lanes.finish one two (refine_middle.mpr near) four rest

theorem exact_scope :
    ((type_of% @OMA.S_oeis_a366724.main) ∧ RemainingPrefix (10^141)) ↔
    (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
    Middle ∧ Four.NoFour ∧ Four.FarThree :=
  Lanes.exact_scope.trans (and_congr Iff.rfl (and_congr Iff.rfl (and_congr refine_middle Iff.rfl)))
end A366724.March

#check @A366724.March.third
#check @A366724.March.finish
#check @A366724.March.exact_scope
#print axioms A366724.March.third
#print axioms A366724.March.finish
#print axioms A366724.March.exact_scope
