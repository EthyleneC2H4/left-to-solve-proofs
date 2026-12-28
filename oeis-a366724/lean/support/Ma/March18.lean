import Exclusions
import Terminal18

namespace A366724.March18
open Local OMA.R_oeis_a366724_R2

def Middle : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 2 ≤ v → 1 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → 1026581 ≤ x+(v+1)*m → x+(v+1)*m < start (10^18) →
    70 ≤ u (v+1) → u (v+1) < 10^18 → u (v+1) ≤ 16*v →
    (u (v+1)-v)^3 ≤ 400*u (v+1)^2 → (u (v+1)-7)^2 < 3*v^2 →
    u 0+3 ≤ u (v+1) → (501 ≤ u (v+1) → 11*(u (v+1)-1)^2 < 20*m) → False

theorem refine_middle : Merged.Near (10^141) ↔ Middle := by
  constructor
  · intro h v x m u hv hm a p b c d e f _ _ _ _
    have z : (10:ℕ)^18 ≤ 10^141 := by decide +kernel
    exact h v x m u hv hm a p b (c.trans_le (start_mono z)) d (e.trans_le z) f
      (Cross.early_cut hv hm p f) (Edge.bound_speed hv hm p f)
  intro h v x m u hv hm a p b _ d _ f _ _
  have e := Seven.terminal hv hm p f
  have c := (as_pos (p _ le_rfl)).2.2.2.trans_le (start_mono e)
  exact h v x m u hv hm a p b c d e f (Steep.cubic hv hm p rfl f)
    ((Rigid.dichotomy hv hm p).resolve_right f.not_gt) (RowTest.three hv hm p)
    (RowTest.wide_jump hv hm p)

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
end A366724.March18

#check @A366724.March18.third
#check @A366724.March18.finish
#check @A366724.March18.exact_scope
#print axioms A366724.March18.third
#print axioms A366724.March18.finish
#print axioms A366724.March18.exact_scope
