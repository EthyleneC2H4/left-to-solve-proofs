import DawnSeed
namespace A366724.Dawn
open Polynomial Finset
noncomputable section

variable {p q : P} {n m : ℕ}

theorem plusD (a : p.natDegree ≤ n) (b : q.natDegree ≤ n) :
    (p+q).natDegree ≤ n :=
  (natDegree_add_le ..).trans (max_le a b)

theorem subD (a : p.natDegree ≤ n) (b : q.natDegree ≤ n) :
    (p-q).natDegree ≤ n :=
  (natDegree_sub_le ..).trans (max_le a b)

theorem deferD (h : p.natDegree ≤ n) (k : ℕ) : (constant p k).natDegree ≤ n := by
  cases k with
  | zero => exact h
  | succ k => simp [constant]

theorem leftD (a : ℤ) (f : P) (h : f.natDegree < n) : (C a*X*f).natDegree ≤ n := by
  have r : (C a*X).natDegree ≤ 1 :=
    (natDegree_C_mul_le _ _).trans (natDegree_X_le)
  exact natDegree_mul_le.trans (by omega)

theorem squareD (l : ∀ i ≤ m, (seed i).natDegree ≤ i+1) :
    (conv seed seed m).natDegree ≤ m+2 := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro n hn
  unfold conv
  rw [finsetSum_coeff]
  apply sum_eq_zero
  intro i hi
  have b : i ≤ m := by simpa using hi
  have k := natDegree_mul_le_of_le (l i b) (l _ (Nat.sub_le m i))
  exact coeff_eq_zero_of_natDegree_lt (k.trans_lt (by omega))

theorem firstD : p1.natDegree ≤ 2 := by
  unfold p1
  apply (natDegree_C_mul_le _ _).trans
  exact plusD (by simp) ((natDegree_C_mul_le _ _).trans (by simp))

theorem secondD : p2.natDegree ≤ 1 := by
  unfold p2
  apply (natDegree_C_mul_le _ _).trans
  exact plusD (by simp) ((natDegree_C_mul_le _ _).trans natDegree_X_le)

theorem seed_deg (n : ℕ) : (seed n).natDegree ≤ n+1 := by
  induction n using Nat.strong_induction_on with
  | h k ih =>
    conv => lhs;arg 1;rw [seed_fix]
    rcases k with _|t
    · simp only [step,constant,defer,add_zero,p0]
      exact (natDegree_C_mul_le _ _).trans natDegree_X_le
    have a := ih t (by omega)
    simp only [step,constant,defer,zero_add]
    apply plusD (plusD (leftD _ _ (by omega)) ((deferD firstD t).trans (by omega)))
    rcases t with _|m
    · simp
    apply subD _ ((deferD secondD m).trans (by omega))
    apply plusD
    · have c := squareD (m:=m) (fun i hi ↦ ih i (by omega))
      exact natDegree_mul_le.trans (by have := natDegree_X (R:=ℤ);omega)
    exact (natDegree_C_mul_le _ _).trans ((ih m (by omega)).trans (by omega))

theorem seed_left : seed 0=C 19041*X := by
  conv => lhs;rw [seed_fix]
  simp only [step,constant,defer,add_zero,p0]

end
end A366724.Dawn
#print axioms A366724.Dawn.seed_deg
