import SieveBits
namespace A366724.Filters
variable {a b p i m N h n : ℕ}

theorem tiles_spec (ha : 0 < a) (n : ℕ) :
    2^(a*n)=(2^a-1)*tiles a n+1 := by
  have h : 1 < (2:ℕ)^a := Nat.one_lt_two_pow (by omega)
  have r (m y : ℕ) (e : 2^(a*m)=(2^a-1)*y+1) : tiles a m=y := by
    unfold tiles box
    simp only [Nat.shiftLeft_eq,one_mul,e,Nat.add_sub_cancel]
    exact Nat.mul_div_cancel_left _ (by omega)
  induction n with
  | zero => simp [tiles,box]
  | succ n ih =>
    have e : 2^(a*(n+1))=(2^a-1)*(2^a*tiles a n+1)+1 := by
      rw [Nat.mul_succ,pow_add,ih]
      set z := (2:ℕ)^a-1
      have t : 2^a=z+1 := by omega
      rw [t]
      ring
    rw [r _ _ e]
    exact e

theorem tiles_more (ha : 0 < a) (n : ℕ) : tiles a (n+1)=2^a*tiles a n+1 := by
  have u := tiles_spec ha (n+1)
  rw [Nat.mul_succ,pow_add,tiles_spec ha n] at u
  have z := Nat.one_lt_two_pow (show a ≠ 0 by omega)
  apply Nat.eq_of_mul_eq_mul_left (show 0 < 2^a-1 by omega)
  set w := (2:ℕ)^a-1
  have t : 2^a=w+1 := by omega
  rw [t] at u ⊢
  linarith only [u]


theorem many (hp : 0 < p) {w : ℕ} (u : w < 2^p) (hm : m < p)
    (q : w.testBit m=true) (hi : i < n) :
    (w*tiles p n).testBit (p*i+m)=true := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    rw [tiles_more hp, mul_add, mul_one,mul_left_comm,
      Nat.testBit_two_pow_mul_add _ u]
    cases i with
    | zero =>
      rw [mul_zero,zero_add,if_pos hm]
      exact q
    | succ i =>
      rw [Nat.mul_succ,if_neg (by omega),show p*i+p+m-p=p*i+m by omega]
      exact ih (by omega)

theorem tile_hit (hp : 0 < p) (hm : m ≤ N)
    (f : (read p h).testBit (m%p)=true) : (periodic p h N).testBit m=true := by
  have e := many hp (bounded p h) (Nat.mod_lt m hp) f
    (Nat.lt_succ_of_le (show m/p ≤ N/p from Nat.div_le_div_right hm))
  rwa [Nat.div_add_mod] at e

theorem retained (l : List ℕ) (e : 0 < m) (g : m+7 ≤ h)
    (q : ∀ p ∈ l, (periodic p h N).testBit m=true) : 1 < scan h N l := by
  have v : (scan h N l).testBit m=true := by
    induction l with
    | nil =>
      rw [scan,box,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
      omega
    | cons p l ih =>
      rw [scan,Nat.testBit_and,Bool.and_eq_true]
      exact ⟨q p (by simp),ih fun a ha ↦ q a (by simp [ha])⟩
  by_contra! bad
  have f := Nat.testBit_eq_false_of_lt (bad.trans_lt (Nat.one_lt_two_pow e.ne'))
  rw [f] at v
  contradiction

theorem swept {l : List ℕ} (check : sweep N l i n=true) (lo : i ≤ h) (hi : h < i+n) :
    scan h N l ≤ 1 := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    rw [sweep,Bool.and_eq_true,decide_eq_true_eq] at check
    rcases lo.eq_or_lt with q|q
    · rw [← q];exact check.1
    exact ih check.2 q (by omega)

end A366724.Filters
#print axioms A366724.Filters.tile_hit
#print axioms A366724.Filters.swept

