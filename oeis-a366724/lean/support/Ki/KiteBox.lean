import SprigWindow

namespace A366724.Kite
open Finset
noncomputable section

variable {ι : Type} [Fintype ι]
abbrev digit (H : ℕ) (ι : Type) := ι → Fin (H+1)

def dot {K H : ℕ} (f : Fin K → ι → ℤ) (x : digit H ι) (j : Fin K) :=
  ∑ i, f j i*(x i).val

theorem small_dot {K H S : ℕ} {f : Fin K → ι → ℤ} (b : ∀ j i, |f j i| ≤ S)
    (x : digit H ι) (j : Fin K) : |dot f x j| ≤ (Fintype.card ι:ℤ)*S*H := by
  unfold dot
  apply (abs_sum_le_sum_abs _ _).trans
  rw [mul_assoc]
  have h (i : ι) : |f j i * (x i).val| ≤ (S:ℤ)*H := by
    rw [abs_mul,abs_of_nonneg (by positivity : 0 ≤ ((x i).val:ℤ))]
    exact mul_le_mul (b j i) (by omega) (by positivity) (by positivity)
  simpa only [card_univ,nsmul_eq_mul] using sum_le_card_nsmul univ _ _ (fun i _ ↦ h i)

theorem choose {K H S : ℕ} {f : Fin K → ι → ℤ} (b : ∀ j i, |f j i| ≤ S)
    (l : (2*(Fintype.card ι*S*H)+1)^K < (H+1)^Fintype.card ι) :
    ∃ x : ι → ℤ, x ≠ 0 ∧ (∀ i, |x i| ≤ H) ∧ (∀ j, (∑ i, f j i*x i)=0) := by
  classical
  let D := Fintype.card ι*S*H
  let g := fun (x : digit H ι) (j : Fin K) ↦
    (⟨(dot f x j+D).toNat,by
        have h := (abs_le.mp (small_dot b x j)).2
        have k : dot f x j ≤ D := by unfold D;push_cast;exact h
        omega⟩ : Fin (2*D+1))
  have count : Fintype.card (Fin K → Fin (2*D+1)) < Fintype.card (digit H ι) := by
    unfold digit
    simpa only [Fintype.card_fun,Fintype.card_fin] using l
  obtain ⟨y,z,n,e⟩ := Fintype.exists_ne_map_eq_of_card_lt g count
  refine ⟨fun i ↦ ((y i).val:ℤ)-(z i).val,?_,?_,?_⟩
  · intro m
    exact n (funext fun i ↦ Fin.ext (by
      have u := congrFun m i
      dsimp only [Pi.zero_apply] at u
      omega))
  · intro i
    change |((y i).val:ℤ)-(z i).val| ≤ H
    rw [abs_le]
    omega
  intro j
  have t := congrArg Fin.val (congrFun e j)
  change (dot f y j+D).toNat=(dot f z j+D).toNat at t
  have p (x : digit H ι) : -(D:ℤ) ≤ dot f x j := by
    unfold D
    push_cast
    exact (abs_le.mp (small_dot b x j)).1
  have eq : dot f y j=dot f z j := by have := p y;have := p z;omega
  simp only [mul_sub,sum_sub_distrib,sub_eq_zero]
  exact eq

end
end A366724.Kite
#print axioms A366724.Kite.small_dot
#print axioms A366724.Kite.choose
