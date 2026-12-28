import DawnCode

namespace A366724.Dawn.Code
open Polynomial Finset
noncomputable section

variable {p : ℕ}

def read (p : ℕ) (q : Row) : Word p := fun i j ↦ (q i).coeff j

theorem scan_eq (f : ℕ → ZMod p) (n : ℕ) : plus f n = ∑ k ∈ range n, f k := by
  induction n with
  | zero => simp [plus]
  | succ n ih => rw [plus,sum_range_succ,ih]

theorem cast_prod (x : Row) (i j : ℕ) :
    read p (conv x x) i j=prod (read p x) i j := by
  have h (a b : P) : (a*b).coeff j =
      ∑ k ∈ range (j+1), a.coeff k*b.coeff (j-k) := by
    rw [coeff_mul]
    exact Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun l m ↦ a.coeff l*b.coeff m) j
  simp only [prod,scan_eq,read,conv,finsetSum_coeff,h]
  push_cast
  rfl

theorem Xshift (r : Row) (i j : ℕ) :
    (((X*r i).coeff j:ℤ):ZMod p)=lower (read p r) i j := by
  cases j with
  | zero => simp [lower]
  | succ j => simp [lower,coeff_X_mul,read]

theorem seed_next (i j : ℕ) : read p seed i j = start (read p seed) i j := by
  change (((seed i).coeff j:ℤ):ZMod p)=_
  conv => lhs;rw [seed_fix]
  rcases i with _|_|k
  · simp [step,defer,constant,start,p0,coeff_X,eq_comm]
  · simp only [step,defer,constant,zero_add,add_zero,start,p1,coeff_add,coeff_C_mul,
      coeff_C,coeff_X_pow,Int.cast_mul,Int.cast_add,Int.cast_ofNat]
    rw [mul_assoc,coeff_C_mul,Int.cast_mul,Xshift]
    rcases j with _|_|j <;> simp [eq_comm]
  simp only [step,defer,constant,zero_add,add_zero,start,coeff_add,coeff_sub]
  rw [mul_assoc,coeff_C_mul,coeff_C_mul]
  push_cast
  have f : read p (conv seed seed)=prod (read p seed) := by
    funext a b
    exact cast_prod _ _ _
  rw [Xshift,Xshift,f]
  rcases k with _|k
  · rcases j with _|_|j <;>
      norm_num [read,constant,p2,coeff_C_mul,coeff_C,coeff_X,coeff_add,eq_comm]
  norm_num [read,constant]

end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.seed_next
