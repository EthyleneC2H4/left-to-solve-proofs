import March18
import NoDrift18
namespace A366724.Tight
open Local OMA.R_oeis_a366724_R2

def Sparse : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 3 ≤ v → 1 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → 70 ≤ u (v+1) → 16*v < u (v+1) →
    (1500 ≤ v → v^3 < 81*u (v+1)) →
    (100000 ≤ v → 2^(v/76) ≤ u (v+1)) →
    (15 ≤ v → u (v+1)^3 ≤ 2^39*u 0^4) →
    (255 ≤ v → u (v+1)^7 ≤ 2^89*u 0^8) →
    (100000 ≤ v → 2^(v/88) ≤ u 0) →
    (∀ i j, i < j → j ≤ v+1 → u i < u j) → Cross.separated v u →
    (2^56 ≤ u (v+1) → 2^(v/8+11) ≤ u (v+1)) → False

theorem distant : Four.FarThree ↔ Sparse := by
  constructor
  · exact fun h v x m u a b c d e f g i j k l s t _ ↦ h v x m u a b c d e f g i j k l s t
  intro h v x m u a b c d e f g i j k l s t
  exact h v x m u a b c d e f g i j k l s t (Fast.far (by omega) b d f.le)

theorem third : H3 ↔ March18.Middle ∧ Four.NoFour ∧ Sparse :=
  March18.third.trans (and_congr Iff.rfl (and_congr Iff.rfl distant))

def OpenCases : Prop :=
  (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
    March18.Middle ∧ Four.NoFour ∧ Sparse

theorem tree : (H1 ∧ H2 ∧ H3) ↔ OpenCases :=
  and_congr Reflected.original (and_congr December.second_iff third)

theorem exact_scope :
    ((type_of% @OMA.S_oeis_a366724.main) ∧ RemainingPrefix (10^18)) ↔ OpenCases :=
  (Merged.exact_scope Restore.safe_cut).symm.trans tree

theorem finish (one : ∀ a, Reflected.failure a=false) (two : December.Guarded (10^2320))
    (near : March18.Middle) (four : Four.NoFour) (rest : Sparse) :
    type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨a,b,c⟩ := tree.mpr ⟨one,two,near,four,rest⟩
  exact OMA.R_oeis_a366724_R2.main a b c

end A366724.Tight
#check @A366724.Tight.finish
#check @A366724.Tight.exact_scope
#print axioms A366724.Tight.third
#print axioms A366724.Tight.exact_scope
#print axioms A366724.Tight.finish
