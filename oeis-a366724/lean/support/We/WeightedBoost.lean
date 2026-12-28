import R2Now
/-! A short initial interval of positive finite differences can be propagated
using four indices at each induction step. -/
namespace A366724.Differences
variable {f x : ℕ → ℝ} {K : ℝ} {L b n j i : ℕ}

def StrictRow (x : ℕ → ℝ) (b L n : ℕ) :=
  ∀ i, b ≤ i → i+n+1 ≤ L → 1 ≤ drop x n i

theorem Approx.first14 (a : Approx x f K L)
    (tall : ∀ i, b ≤ i → i+1 ≤ L → (2:ℝ)^27 ≤ drop x 0 i)
    (le : n ≤ 14) : StrictRow x b L n := by
  induction n with
  | zero =>
    intro i hi li
    exact le_trans (by norm_num : (1:ℝ) ≤ 2^27) (tall i hi (by omega))
  | succ n ih =>
    intro i hi li
    apply a.lift (by omega)
    · have h := pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) (by omega : n ≤ 13)
      linarith only [h,tall i hi (by omega)]
    exact ih (by omega) _ (by omega) (by omega)

theorem seed (good : ∀ n ≤ 14, StrictRow x b L n)
    (jn : j+n ≤ 14) (lo : b+4*n ≤ i) (hi : i+j+1 ≤ L) :
    (4:ℝ)^n ≤ drop x j i := by
  induction n generalizing j i with
  | zero =>
    rw [pow_zero]
    exact good j (by omega) _ (by omega) hi
  | succ n ih =>
    have z := sum_gain (i-4) j 4 (w:=(4:ℝ)^n) (x:=x)
      (fun p hp ↦ ih (by omega) (by omega) (by omega))
    rw [Nat.sub_add_cancel (show 4 ≤ i by omega)] at z
    norm_num only [Nat.cast_ofNat] at z
    have r := good j (by omega) (i-4) (by omega) (by omega)
    rw [pow_succ]
    linarith only [z,r]

def Gain (x : ℕ → ℝ) (b L n : ℕ) :=
  ∀ j ≤ n, ∀ i, b+4*n ≤ i → i+j+1 ≤ L → (2:ℝ)^(n-j+(14-j)) ≤ drop x j i

theorem Approx.jump (a : Approx x f K L)
    (gain : Gain x b L n) (large : 14 ≤ n) : Gain x b L (n+1) := by
  have next (i : ℕ) (lo : b+4*n ≤ i) (hi : i+n+2 ≤ L) : 1 ≤ drop x (n+1) i := by
    apply a.lift hi
    · have p := gain 0 (by omega) i lo (by omega)
      rw [Nat.sub_zero,Nat.sub_zero,pow_add] at p
      linarith only [p]
    simpa [Nat.sub_eq_zero_of_le large] using gain n le_rfl (i+1) (by omega) (by omega)
  intro j hj i lo hi
  rcases eq_or_lt_of_le hj with eq|lt
  · subst j
    rw [Nat.sub_self, Nat.sub_eq_zero_of_le (by omega : 14 ≤ n+1)]
    simpa using next i (by omega) (by omega)
  have p := gain j (by omega) (i-4) (by omega) (by omega)
  have v (q : ℕ) (hq : q < 4) :
      (2:ℝ)^(n-(j+1)+(14-(j+1))) ≤ drop x (j+1) (i-4+q) := by
    by_cases h : j=n
    · subst j
      rw [Nat.sub_eq_zero_of_le (by omega : n ≤ n+1),
        Nat.sub_eq_zero_of_le (by omega : 14 ≤ n+1)]
      simpa using next (i-4+q) (by omega) (by omega)
    exact gain (j+1) (by omega) _ (by omega) (by omega)
  have z := sum_gain (i-4) j 4 v
  rw [Nat.sub_add_cancel (show 4 ≤ i by omega)] at z
  norm_num only [Nat.cast_ofNat] at z
  have use := pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2)
    (show n-j+(14-j) ≤ n-(j+1)+(14-(j+1))+2 by omega)
  rw [pow_add (2:ℝ) _ 2] at use
  rw [show n+1-j+(14-j)=n-j+(14-j)+1 by omega,pow_succ]
  linarith only [p,z,use]

theorem Approx.growth (a : Approx x f K L)
    (tall : ∀ i, b ≤ i → i+1 ≤ L → (2:ℝ)^27 ≤ drop x 0 i)
    (large : 14 ≤ n) (room : b+4*n+1 ≤ L) :
    (2:ℝ)^(n+14) ≤ 3*K := by
  have base : Gain x b L 14 := by
    intro j h i lo hi
    rw [← two_mul,pow_mul]
    norm_num only [show (2:ℝ)^2=4 by norm_num]
    exact seed (fun t ht ↦ a.first14 tall ht) (by omega) (by omega) hi
  have h : Gain x b L n := by
    clear room
    induction n,large using Nat.le_induction with
    | base => exact base
    | succ k hk ih => exact a.jump ih hk
  exact (h 0 (by omega) _ le_rfl room).trans (a.cap room)

end A366724.Differences
#print axioms A366724.Differences.Approx.growth
