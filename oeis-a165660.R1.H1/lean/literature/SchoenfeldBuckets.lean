import Mathlib.NumberTheory.Chebyshev
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic

namespace A165660Buckets
open Real Chebyshev

abbrev PsiSchoenfeld := ∀ x : ℝ, 73.2 ≤ x → |psi x - x| < √x * log x ^ 2 / (8 * π)

def upperNumerator : ℕ → ℕ
  | 1 => 259 | 2 => 299 | 3 => 335 | 4 => 363 | 5 => 385
  | 6 => 416 | 7 => 430 | 8 => 456 | 9 => 466 | 10 => 489 | _ => 0

def lowerNumerator : ℕ → ℕ
  | 1 => 326 | 2 => 381 | 3 => 429 | 4 => 469 | 5 => 501
  | 6 => 541 | 7 => 564 | 8 => 599 | 9 => 616 | 10 => 646 | _ => 0

private theorem denomLog (d e : ℕ) (hd : 0 < d)
    (h : (d:ℝ)^8 ≤ ((2718:ℝ)/1000)^e) : log ((d:ℝ)^2) ≤ (e:ℝ)/4 := by
  have H : (d:ℝ)^8 ≤ exp (e:ℝ) := by
    calc
      _ ≤ _ := h
      _ ≤ (exp 1)^e := by gcongr; linarith [Real.exp_one_gt_d9]
      _ = _ := by simp [←Real.exp_nat_mul]
  have H' := Real.log_le_log (by positivity : 0 < (d:ℝ)^8) H
  rw [Real.log_pow, Real.log_exp] at H'
  rw [Real.log_pow]
  norm_num only [Nat.cast_ofNat] at H' ⊢
  linarith

private theorem logBound {x d L : ℝ} (hd : 0 < d) (hL : 4 ≤ L) (h1 : 1 ≤ x)
    (ht : d^2 ≤ x) (hlog : log (d^2) ≤ L) : √x * (log x)^2 ≤ x * (L^2/d) := by
  have hx : 0 < x := by linarith
  have ds : d ≤ √x := (Real.le_sqrt hd.le hx.le).2 ht
  let w := √(√x/d)
  have W : w^2 = √x/d := Real.sq_sqrt (by positivity)
  have wp : 0 < w := Real.sqrt_pos.mpr (by positivity)
  have w1 : 1 ≤ w := by
    apply (Real.le_sqrt (by norm_num) (by positivity)).2
    simpa using (one_le_div hd).mpr ds
  have dx : d * w^2 = √x := by rw [W]; field_simp
  have sqx := Real.sq_sqrt hx.le
  have eq : x = d^2*w^4 := by rw [←sqx, ←dx]; ring
  have l : log x ≤ L*w := by
    rw [eq, Real.log_mul (by positivity) (by positivity)]
    simp only [Real.log_pow, Nat.cast_ofNat] at hlog ⊢
    nlinarith [Real.log_le_sub_one_of_pos wp, mul_nonneg (sub_nonneg.mpr hL) (sub_nonneg.mpr w1)]
  have ps := sq_le_sq' (show -(L*w) ≤ log x by nlinarith [Real.log_nonneg h1, mul_nonneg (by linarith : 0 ≤ L) wp.le]) l
  have m := mul_le_mul_of_nonneg_left ps (Real.sqrt_nonneg x)
  calc
    _ ≤ √x*(L*w)^2 := m
    _ = x*(L^2/d) := by
      conv_rhs => rw [eq]
      rw [←dx]
      field_simp

private theorem psiError (hs : PsiSchoenfeld) {x d L : ℝ} (hd : 0 < d) (hL : 4 ≤ L)
    (h1 : 73.2 ≤ x) (ht : d^2 ≤ x) (hlog : log (d^2) ≤ L) :
    |psi x-x| ≤ x*(L^2/(25*d)) := by
  have lb := logBound hd hL (by linarith : 1 ≤ x) ht hlog
  have pc : 25 ≤ 8 * π := by linarith [Real.pi_gt_d2]
  calc
    _ ≤ √x * log x^2/(8*π) := (hs x h1).le
    _ ≤ (√x * log x^2)/25 := div_le_div_of_nonneg_left (by positivity) (by norm_num) pc
    _ ≤ (x*(L^2/d))/25 := by gcongr
    _ = _ := by ring

private theorem psiGap (hs : PsiSchoenfeld) {x : ℝ} (hx : 40000000/11 ≤ x) :
    psi x-theta x ≤ 3*√x := by
  have hx1 : 1 ≤ x := by linarith
  have xp : 0 < x := by linarith
  have sy : (40:ℝ)^2 ≤ √x := (Real.le_sqrt (by norm_num) xp.le).2 (by linarith)
  have log40 := denomLog 40 32 (by decide) (by norm_num)
  norm_num only [Nat.cast_ofNat] at log40
  have p := (abs_le.mp (psiError hs (d := 40) (L := 32/4) (by norm_num) (by norm_num)
    (by linarith : 73.2 ≤ √x) sy (by norm_num at log40 ⊢; exact log40))).2
  have u : x ^ (3:ℝ)⁻¹ ≤ √x / 8 := by
    have rt : (8:ℝ)^6 ≤ x := by linarith
    have hh : 8 ≤ x ^ ((6:ℝ)⁻¹) := (Real.le_rpow_inv_iff_of_pos (by norm_num) xp.le (by norm_num)).mpr (by norm_num at rt ⊢; exact rt)
    have h := mul_le_mul_of_nonneg_left hh (Real.rpow_nonneg xp.le ((3:ℝ)⁻¹))
    rw [←Real.rpow_add xp] at h
    rw [Real.sqrt_eq_rpow]
    norm_num at h ⊢; linarith
  have v : x ^ (5:ℝ)⁻¹ ≤ x ^ (3:ℝ)⁻¹ := by gcongr; norm_num
  have h (k : ℝ) : psi (x^k) ≤ 11/2*x^k :=
    (psi_le_const_mul_self (by positivity)).trans (mul_le_mul_of_nonneg_right (by rw [Real.log_four_eq]; linarith [Real.log_two_lt_d9]) (by positivity))
  have g := psi_sub_theta_le_psi_add_psi_add_psi x
  rw [←one_div (2:ℝ), ←Real.sqrt_eq_rpow] at g
  linarith [h (3:ℝ)⁻¹,h (5:ℝ)⁻¹]

private theorem row (hs : PsiSchoenfeld) {k d e : ℕ} {t : ℝ}
    (ht : 40000000/((k:ℝ)+1) ≤ t) (hd : 0 < d)
    (hmin : 40000000 / 11 ≤ (40000000:ℝ)/((k:ℝ)+1))
    (hsq : (d:ℝ)^2 ≤ (40000000:ℝ)/((k:ℝ)+1)) (he : 4 ≤ (e:ℝ)/4)
    (hlog : (d:ℝ)^8 ≤ ((2718:ℝ)/1000)^e)
    (hu : ((e:ℝ)/4)^2/(25*d) ≤ (upperNumerator k:ℝ)/100000)
    (hl : ((e:ℝ)/4)^2/(25*d)+3/d ≤ (lowerNumerator k:ℝ)/100000) :
    (1 - (lowerNumerator k : ℝ) / 100000) * t ≤ theta t ∧
    theta t ≤ (1 + (upperNumerator k : ℝ) / 100000) * t := by
  have tt := hmin.trans ht
  have tp : 0 < t := by linarith
  have dp : (0:ℝ) < d := by exact_mod_cast hd
  have dt := hsq.trans ht
  have b := abs_le.mp (psiError hs dp he (by linarith) dt (denomLog d e hd hlog))
  have dg := psiGap hs tt
  have ds := (Real.le_sqrt dp.le tp.le).mpr dt
  have sc : √t ≤ t/d := (le_div_iff₀ dp).mpr (by nlinarith [mul_nonneg (sub_nonneg.mpr ds) (Real.sqrt_nonneg t),Real.sq_sqrt tp.le])
  have m := mul_le_mul_of_nonneg_left hu tp.le
  have n := mul_le_mul_of_nonneg_left hl tp.le
  have q : 3*(t/d)=t*(3/d) := by ring
  constructor <;> linarith [theta_le_psi t,b.1,b.2]

theorem theta_bounds (hs : PsiSchoenfeld) {k : ℕ} (hk1 : 1 ≤ k) (hk10 : k ≤ 10) {t : ℝ}
    (ht : 40000000 / ((k : ℝ) + 1) ≤ t) :
    (1 - (lowerNumerator k : ℝ) / 100000) * t ≤ theta t ∧
    theta t ≤ (1 + (upperNumerator k : ℝ) / 100000) * t := by
  interval_cases k
  · apply row (d := 4472) (e := 68) hs ht <;> norm_num [upperNumerator, lowerNumerator]
  · apply row (d := 3651) (e := 66) hs ht <;> norm_num [upperNumerator, lowerNumerator]
  · apply row (d := 3162) (e := 65) hs ht <;> norm_num [upperNumerator, lowerNumerator]
  · apply row (d := 2828) (e := 64) hs ht <;> norm_num [upperNumerator, lowerNumerator]
  · apply row (d := 2581) (e := 63) hs ht <;> norm_num [upperNumerator, lowerNumerator]
  · apply row (d := 2390) (e := 63) hs ht <;> norm_num [upperNumerator, lowerNumerator]
  · apply row (d := 2236) (e := 62) hs ht <;> norm_num [upperNumerator, lowerNumerator]
  · apply row (d := 2108) (e := 62) hs ht <;> norm_num [upperNumerator, lowerNumerator]
  · apply row (d := 2000) (e := 61) hs ht <;> norm_num [upperNumerator, lowerNumerator]
  · apply row (d := 1906) (e := 61) hs ht <;> norm_num [upperNumerator, lowerNumerator]

end A165660Buckets
#print axioms A165660Buckets.theta_bounds
