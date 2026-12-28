import Pin
namespace A366724.Pin
variable {a b i j k d n y : ℕ}

theorem row_spec (ha : 0 < a) (n : ℕ) :
    2^(a*n)=(2^a-1)*row a n+1 := by
  have h : 1 < (2:ℕ)^a := Nat.one_lt_two_pow (by omega)
  have r (m y : ℕ) (e : 2^(a*m)=(2^a-1)*y+1) : row a m=y := by
    unfold row
    simp only [Nat.shiftLeft_eq,one_mul,e,Nat.add_sub_cancel]
    exact Nat.mul_div_cancel_left _ (by omega)
  induction n with
  | zero => simp [row]
  | succ n ih =>
    have e : 2^(a*(n+1))=(2^a-1)*(2^a*row a n+1)+1 := by
      rw [Nat.mul_succ,pow_add,ih]
      set z := (2:ℕ)^a-1
      have t : 2^a=z+1 := by omega
      rw [t]
      ring
    rw [r _ _ e]
    exact e

theorem row_more (ha : 0 < a) (n : ℕ) : row a (n+1)=2^a*row a n+1 := by
  have u := row_spec ha (n+1)
  rw [Nat.mul_succ,pow_add,row_spec ha n] at u
  have z := Nat.one_lt_two_pow (show a ≠ 0 by omega)
  apply Nat.eq_of_mul_eq_mul_left (show 0 < 2^a-1 by omega)
  set w := (2:ℕ)^a-1
  have t : 2^a=w+1 := by omega
  rw [t] at u ⊢
  linarith only [u]

theorem row_ok (ha : 0 < a) (hj : j < n) :
    (row a n).testBit (a*j) = true := by
  induction n generalizing j with
  | zero => omega
  | succ n ih =>
    rw [row_more ha, Nat.testBit_two_pow_mul_add _ (Nat.one_lt_two_pow (by omega : a ≠ 0))]
    cases j with
    | zero => rw [mul_zero,if_pos ha];rfl
    | succ j =>
      rw [Nat.mul_succ,if_neg (by omega),Nat.add_sub_cancel]
      exact ih (by omega)

theorem arc_num (h : d ≤ k) : 6*arc k d+2*d^3=(3*k+2)*d+3*k*d^2 := by
  induction d with
  | zero => simp [arc]
  | succ d ih =>
    specialize ih (by omega)
    have e : (3*k+2)*(d+1)+3*k*(d+1)^2 =
        6*(arc k d + (d+1)*(k-d)) + 2*(d+1)^3 := by
      have p := congrArg (fun t : ℕ ↦ (d+1)*t) (Nat.sub_add_cancel (by omega : d ≤ k))
      linarith only [ih,p]
    have m : arc k (d+1)=arc k d+(d+1)*(k-d) := by
      unfold arc at *
      rw [e,Nat.add_sub_cancel,Nat.mul_div_cancel_left _ (by decide : 0 < 6)]
    rw [m,e]

theorem arc_step (h : d < k) : arc k (d+1)=arc k d+(d+1)*(k-d) := by
  have p := congrArg (fun t : ℕ ↦ (d+1)*t) (Nat.sub_add_cancel h.le)
  linarith only [p,arc_num h.le,arc_num h]

theorem arc_mono (hd : i ≤ j) (hj : j ≤ k) : arc k i ≤ arc k j := by
  induction j, hd using Nat.le_induction with
  | base => exact le_rfl
  | succ j ij ih =>
    rw [arc_step (by omega : j < k)]
    exact (ih (by omega)).trans (Nat.le_add_right _ _)

theorem arc_pred (hd : 1 ≤ d) (hk : d ≤ k) :
    arc k d = arc k (d-1)+d*(k+1-d) := by
  have z := arc_step (show d-1 < k by omega)
  rwa [show d-1+1=d by omega,show k-(d-1)=k+1-d by omega] at z

end A366724.Pin
#print axioms A366724.Pin.row_ok
#print axioms A366724.Pin.arc_step
