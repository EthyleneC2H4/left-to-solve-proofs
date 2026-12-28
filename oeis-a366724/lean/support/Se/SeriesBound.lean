import SeriesBase
namespace A366724.Series
variable {x : ℝ} {p : Poly} {n h : ℕ}

/-- Coefficient test including the requested vanishing order. -/
def zeroTo : ℕ → Poly → Bool
  | 0,_ => true
  | _+1,[] => true
  | m+1,a::q => a==0 && zeroTo m q

def bound (n h : ℕ) (p : Poly) : Bool := zeroTo n p && decide (weight p ≤ h)
def mon (n : ℕ) (c : ℤ) : Poly := List.replicate n 0 ++ [c]

theorem power (x : ℝ) (n : ℕ) (c : ℤ) : val x (mon n c)=c*x^n := by
  induction n with
  | zero => simp [mon,val]
  | succ n ih =>
    rw [show mon (n+1) c=0::mon n c by simp [mon,List.replicate_succ],val,Int.cast_zero,ih]
    ring

theorem evaluates (hx : 0 ≤ x) (hy : x ≤ 1) (p : Poly) : |val x p| ≤ weight p := by
  induction p with
  | nil => simp [val,weight]
  | cons a p ih =>
    have h : (a.natAbs:ℝ)=|(a:ℝ)| := by
      rw [← Int.cast_natCast (R:=ℝ),Int.natCast_natAbs,Int.cast_abs]
    rw [val,weight,Nat.cast_add,h]
    refine (abs_add_le _ _).trans (add_le_add le_rfl ?_)
    rw [abs_mul,abs_of_nonneg hx]
    exact (mul_le_mul_of_nonneg_right hy (abs_nonneg _)).trans (by simpa using ih)

theorem estimate (hx : 0 ≤ x) (hy : x ≤ 1) (e : zeroTo n p=true) :
    |val x p| ≤ weight p*x^n := by
  induction n generalizing p with
  | zero => simpa using evaluates hx hy p
  | succ n ih =>
    cases p with
    | nil => simp [val,weight]
    | cons a p =>
      rw [zeroTo,Bool.and_eq_true,beq_iff_eq] at e
      rw [val,weight,e.1]
      simp only [Int.cast_zero,Int.natAbs_zero,zero_add,abs_mul,abs_of_nonneg hx,pow_succ']
      rw [mul_left_comm (weight p:ℝ) x]
      exact mul_le_mul_of_nonneg_left (ih e.2) hx

theorem useBound (hx : 0 ≤ x) (hy : x ≤ 1) (e : bound n h p=true) :
    |val x p| ≤ h*x^n := by
  rw [bound,Bool.and_eq_true,decide_eq_true_eq] at e
  exact (estimate hx hy e.1).trans
    (mul_le_mul_of_nonneg_right (by exact_mod_cast e.2) (pow_nonneg hx _))

end A366724.Series
#print axioms A366724.Series.useBound
