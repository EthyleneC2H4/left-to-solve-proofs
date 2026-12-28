import PencilLink
import DawnHigh

namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Quartic

def Narrow (C : ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 → L^128 ≤ C*d^193 → Y^64 ≤ C*d^129 → Y^193 ≤ C*L^258 →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem narrow : ∃ C : ℕ, 0 < C ∧ (H2 ↔ Narrow C) := by
  obtain ⟨A,ap,f⟩ := Dawn.reach64
  obtain ⟨B,_,g⟩ := Dawn.rate64
  refine ⟨A+B,by omega,?_,?_⟩
  · intro s a m d ha hm hd e r i _ _ _ _ _ _
    exact second.mp s a m d ha hm (by omega) e r i
  intro test
  change FixedImbalance
  apply fixed_after_six
  intro d m a hd hm _ ha _ _ w
  apply lt_of_le_of_ne w
  intro eq
  have t : Hit a m d := by
    refine ⟨ha,by omega,hm,?_⟩
    change P a+P (a+(m+d)+m)=2*P (a+(m+d))
    unfold inc at eq
    linarith only [eq]
  have u : Incidence a m d := fun _ _ _ _ ↦
    Planes.no_split (j:=a+(m+d)) (k:=a+(m+d)+m) ha (by omega) t.eq
  have z : 7 ≤ d := hd
  obtain ⟨j,k⟩ := f a d m z eq.symm
  exact test a m d ha hm z (Triple.collects t) (Cover.forced t) u
    (Dawn.center z eq.symm)
    ((g a d m z eq.symm).trans (Nat.mul_le_mul_right _ (Nat.le_add_left _ _)))
    (j.trans (Nat.mul_le_mul_right _ (Nat.le_add_right _ _)))
    (k.trans (Nat.mul_le_mul_right _ (Nat.le_add_right _ _)))
    (Pencil.positive hm (by omega) t.eq)

theorem mother64 : ∃ C : ℕ, 0 < C ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ Narrow C ∧ Late) := by
  obtain ⟨C,h,e⟩ := narrow
  exact ⟨C,h,mother.trans (and_congr_right fun _ ↦
    and_congr (second.symm.trans e) Iff.rfl)⟩

end A366724.Dec26
#check @A366724.Dec26.mother64
#print axioms A366724.Dec26.narrow
#print axioms A366724.Dec26.mother64
