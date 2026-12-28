import DawnFast
namespace A366724.Dawn
noncomputable section
variable {n k : ℕ}

theorem stable (nk : k ≤ n+1) : tower n k=high k := by
  induction n with
  | zero =>
    rcases (show k=0 ∨ k=1 by omega) with rfl|rfl <;> rfl
  | succ n ih =>
    by_cases h : k=n+2
    · subst k;rfl
    simp only [tower,if_neg h]
    exact ih (by omega)

theorem clean_congr {a b : ℕ → Row} (p : Row) (h : ∀ i < n, a i=b i) :
    clean a p n=clean b p n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [clean,ih (fun i j ↦ h i (by omega)),h n (by omega)]

theorem high_succ (n : ℕ) :
    high (n+2)=clean high (next n (high (n+1)) (high n)) (n+2) := by
  change tower (n+1) (n+2)=_
  simp only [tower,if_true]
  rw [stable (by omega : n+1 ≤ n+1),stable (by omega : n ≤ n+1)]
  exact clean_congr _ (fun i h ↦ stable (by omega))

open Polynomial
namespace Code
variable {p : ℕ}

def exactData (p : ℕ) : Data p := fun i ↦ read p (high i)

theorem above (n i j : ℕ) (h : n+i < j) : exactData p n i j=0 := by
  have r := coeff_eq_zero_of_natDegree_lt (((high_ready n).size i).trans_lt h)
  simp only [exactData,read,r,Int.cast_zero]

theorem read_combine (a b : ℤ) (x y : Row) (i j : ℕ) :
    read p (combine a b x y) i j=a*read p x i j-b*read p y i j := by
  simp only [read,combine,coeff_sub,coeff_C_mul,Int.cast_sub,Int.cast_mul]

theorem read_next (n : ℕ) (x y : Row) :
    read p (next n x y)=rise n (read p x) (read p y) := by
  funext i j
  unfold rise
  rw [← Xshift y]
  simp only [read,next,lead,mul_assoc,coeff_sub,coeff_C_mul,Int.cast_sub,Int.cast_mul]

theorem read_lead (x : Row) (n : ℕ) : (lead n x:ZMod p)=read p x 0 n := rfl

theorem reserve (r : Row) (n j : ℕ) (h : n ≤ j) :
    read p (Dawn.clean high r n) 0 j=multiplier (exactData p) n*read p r 0 j := by
  induction n with
  | zero => rw [multiplier,one_mul];rfl
  | succ n ih =>
    rw [Dawn.clean,read_combine,read_lead,ih (by omega),multiplier,
        show read p (high n) 0 j=0 from above n 0 j (by omega),mul_zero,sub_zero]
    exact (mul_assoc _ _ _).symm

theorem cleaned (x : Row) (n i j : ℕ) :
    read p (Dawn.clean high x n) i j=horner (exactData p) (read p x) i j n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Dawn.clean,horner,read_combine,read_lead,read_lead,reserve _ _ _ le_rfl,ih]
    rfl

end Code
end
end A366724.Dawn
#print axioms A366724.Dawn.Code.reserve
#print axioms A366724.Dawn.Code.cleaned
