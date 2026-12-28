import SpanTape
namespace A366724.Beam
open Finset

variable {n i k s : ℕ} {f g : ℕ → ℕ}
theorem base_pos : 0 < B := by decide +kernel
theorem parts (n m : ℕ) (f : ℕ → ℕ) :
    stack (n+m) f=stack n f+B^n*stack m (fun i ↦ f (n+i)) := by
  simp only [stack,sum_range_add,pow_add,mul_sum,mul_assoc]

theorem extend (n : ℕ) (f : ℕ → ℕ) : stack (n+1) f=stack n f+B^n*f n := by
  rw [stack,sum_range_succ];rfl

theorem below_base (h : ∀ i < n, f i < B) : stack n f < B^n := by
  induction n with
  | zero => simp [stack]
  | succ n ih =>
    have a := ih (fun i y ↦ h _ (by omega))
    have u := Nat.mul_le_mul_left (B^n) (h n (by omega))
    rw [extend,pow_succ]
    apply lt_of_lt_of_le _ u
    rw [Nat.mul_succ]
    omega

theorem lower (h : ∀ i < n, f i < B) {m : ℕ} (r : n ≤ m) :
    stack m f % B^n=stack n f := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le r
  rw [parts,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (below_base h)]

theorem obtain_digit (h : ∀ i < n, f i < B) (v : i < n) : digit (stack n f) i=f i := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ n by omega)
  have p := pow_pos base_pos i
  have r := below_base (n:=i) (f:=f) (fun j s ↦ h _ (by omega))
  rw [digit, Nat.shiftRight_eq_div_pow,bits,Nat.shiftLeft_eq,one_mul,
    Nat.and_two_pow_sub_one_eq_mod,← b_pow]
  change stack (i+1+t) f / B^i%B=f i
  rw [parts,extend,pow_succ,mul_assoc,add_assoc,← mul_add,Nat.add_mul_div_left _ _ p,
    Nat.div_eq_of_lt r,zero_add,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (h i v)]

theorem band_eq (v : n ≤ 32768) (a : s ≤ 1) (y : k ≤ 7) :
    band n s k=stack n (fun i ↦ (2*i+s)^k) := by
  rw [band,fixed_eq,tape_spec,bits,Nat.shiftLeft_eq,one_mul,
    Nat.and_two_pow_sub_one_eq_mod,← b_pow]
  refine lower ?_ v
  intro i h
  have b : 2*i+s ≤ 65536 := by omega
  exact lt_of_le_of_lt ((Nat.pow_le_pow_left b k).trans
    (Nat.pow_le_pow_right (by decide) y)) (by decide +kernel)

theorem and_digit (z w i : ℕ) : digit (z &&& w) i=digit z i &&& digit w i := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [digit,Nat.testBit_and,Nat.testBit_shiftRight]
  cases z.testBit (lane*i+j) <;> cases w.testBit (lane*i+j) <;> cases (bits lane).testBit j <;> rfl

theorem stack_and (a : ∀ i < n, f i < B) (b : ∀ i < n, g i < B) :
    stack n f &&& stack n g=stack n (fun i ↦ f i &&& g i) := by
  have c : ∀ i < n, f i &&& g i < B := fun i h ↦ lt_of_le_of_lt Nat.and_le_left (a i h)
  apply Nat.eq_of_testBit_eq
  intro k
  have w : 0 < lane := by decide
  by_cases p : k/lane < n
  · have y (t : ℕ → ℕ) (h : ∀ i < n, t i < B) :
        (stack n t).testBit k=(t (k/lane)).testBit (k%lane) := by
      have r := congrArg (fun u : ℕ ↦ u.testBit (k%lane)) (obtain_digit h p)
      simp only [digit,bits,Nat.testBit_and,Nat.testBit_shiftRight,Nat.div_add_mod,
        Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow_sub_one,decide_eq_true (Nat.mod_lt _ w),
        Bool.and_true] at r
      exact r
    rw [Nat.testBit_and,y f a,y g b,y _ c,Nat.testBit_and]
  have u : lane*n ≤ k := by rw [mul_comm];exact Nat.le_of_not_gt (fun z ↦ p ((Nat.div_lt_iff_lt_mul w).mpr z))
  have y (t : ℕ → ℕ) (h : ∀ i < n, t i < B) : (stack n t).testBit k=false := by
    have s := below_base h
    rw [b_pow] at s
    exact Nat.testBit_lt_two_pow (s.trans_le (Nat.pow_le_pow_right (by decide) u))
  rw [Nat.testBit_and,y f a,y g b,y _ c];rfl

end A366724.Beam
#print axioms A366724.Beam.band_eq
#print axioms A366724.Beam.stack_and
