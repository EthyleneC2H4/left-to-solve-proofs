import RindRows

namespace A366724.Rind
open Finset
noncomputable section
variable {z : Basis} {x y K H : ℝ}

theorem free_zero (z : Basis) : Cost z 0 0 := by simpa using integer z 0
theorem free_one (z : Basis) : Cost z 1 1 := by simpa using integer z 1

theorem Cost.pow (h : Cost z x H) (n : ℕ) : Cost z (x^n) (H^n) := by
  induction n with
  | zero => rw [pow_zero,pow_zero];exact free_one _
  | succ n ih => rw [pow_succ,pow_succ];exact ih.times h

theorem Cost.size (h : Cost z x H) (e : z 0=1) : |x| ≤ H := by
  obtain ⟨i,_,m⟩ := exists_max_image univ (fun i ↦ |z i|) ⟨0,mem_univ _⟩
  have p : 0 < |z i| := by
    have u := m 0 (mem_univ _)
    rw [e,abs_one] at u
    exact zero_lt_one.trans_le u
  obtain ⟨r,f,g⟩ := h.act i
  apply le_of_mul_le_mul_right _ p
  rw [← abs_mul,f]
  unfold value
  apply (abs_sum_le_sum_abs _ _).trans
  apply le_trans _ (mul_le_mul_of_nonneg_right g p.le)
  rw [amount,sum_mul]
  apply sum_le_sum
  intro j _
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (m j (mem_univ _)) (abs_nonneg _)

def ground (i : Fin 6) : ℝ := if i=0 then 1 else 0

theorem Cost.whole (h : Cost ground x H) : ∃ t : ℤ, x=t := by
  obtain ⟨r,e,_⟩ := h.act 0
  exact ⟨r 0,by simpa [ground,value,mul_ite] using e⟩

theorem Cost.times_nat (h : Cost z x H) (m : ℕ) : Cost z (m*x) (m*H) := by
  have p : Cost z (m:ℝ) m := by simpa using integer z m
  exact p.times h

theorem Cost.sum {ι : Type} [DecidableEq ι] (s : Finset ι)
    (f g : ι → ℝ) (h : ∀ i ∈ s, Cost z (f i) (g i)) : Cost z (∑ i ∈ s, f i) (∑ i ∈ s, g i) := by
  induction s using Finset.induction_on with
  | empty => simp [free_zero]
  | @insert a s e ih =>
    rw [sum_insert e,sum_insert e]
    exact (h a (mem_insert_self a s)).plus (ih (fun i r ↦ h i (mem_insert_of_mem r)))

end
end A366724.Rind
#print axioms A366724.Rind.Cost.size
#print axioms A366724.Rind.Cost.whole
#print axioms A366724.Rind.Cost.sum
