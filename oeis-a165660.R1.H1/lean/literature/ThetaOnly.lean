import OMAReductions.R_oeis_a165660_R1

/-! Removal of the separate prime-sum estimate from the A165660 window reduction. -/

namespace A165660ThetaOnly

open Finset Real MeasureTheory intervalIntegral
open private sumPrimes primes window ratio_of_window_bounds buckets_sum_window primeSumReal
  from OMAReductions.R_oeis_a165660_R1
open private bucketWeight from OMAReductions.R_oeis_a165660_R1
open OMA.R_oeis_a165660_R1 PrimeRemainderTheta

private noncomputable def P (x : ℝ) : ℝ :=
  ∑ q ∈ Icc 0 ⌊x⌋₊, if q.Prime then (q : ℝ) else 0

private theorem P_eq (x : ℝ) : P x = (sumPrimes ⌊x⌋₊ : ℝ) := by
  simp only [P, sumPrimes, primes, Int.cast_sum, sum_filter, apply_ite, Int.cast_natCast, Int.cast_zero]
  congr 1
  ext q
  simp

private theorem P_nonneg (x : ℝ) : 0 ≤ P x :=
  sum_nonneg (fun _ _ ↦ by split <;> positivity)

private theorem P_le_theta {a : ℝ} (ha : 4 ≤ a) : P a ≤ a / log a * Chebyshev.theta a := by
  rw [P, Chebyshev.theta_eq_sum_Icc, sum_filter, mul_sum]
  apply sum_le_sum
  intro q hq
  split_ifs with hp
  · have hqa : (q : ℝ) ≤ a := (Nat.le_floor_iff (by linarith)).mp (mem_Icc.mp hq).2
    have hqp : (0 : ℝ) < q := by exact_mod_cast hp.pos
    have h2 := hp.two_le
    have hratio : log a / a ≤ log q / q := by
      by_cases h3 : 3 ≤ q
      · have hx : exp 1 ≤ (q : ℝ) := exp_one_lt_three.le.trans (by exact_mod_cast h3)
        exact log_div_self_antitoneOn hx (hx.trans hqa) hqa
      · have hq2 : q = 2 := by omega
        subst q
        have h := log_div_self_antitoneOn (show exp 1 ≤ (4:ℝ) by linarith [exp_one_lt_three])
          (show exp 1 ≤ a by linarith [exp_one_lt_three]) ha
        have hf : log (4:ℝ) = 2 * log 2 := by
          rw [show (4:ℝ) = 2^2 by norm_num, log_pow]; norm_num
        dsimp at h
        norm_num
        linarith
    have h := (div_le_div_iff₀ (by linarith : 0 < a) hqp).mp hratio
    rw [div_mul_eq_mul_div, le_div_iff₀ (log_pos (by linarith))]
    linarith
  · simp

private noncomputable def f (x : ℝ) : ℝ := x / log x
private noncomputable def F (x : ℝ) : ℝ := x^2 / (2 * log x) * (1 + (27/50) / log x)
private noncomputable def df (x : ℝ) : ℝ := (log x - 1) / (log x)^2
private noncomputable def dF (x : ℝ) : ℝ :=
  f x * (1 + (1/25) / log x - (27/50) / (log x)^2)

private theorem f_deriv {t : ℝ} (ht : 1 < t) : HasDerivAt f (df t) t := by
  have ht0 : t ≠ 0 := by linarith
  have hl := (log_pos ht).ne'
  apply ((hasDerivAt_id t).div (hasDerivAt_log ht0) hl).congr_deriv
  unfold df
  simp only [id_eq]
  field_simp

private theorem F_deriv {t : ℝ} (ht : 1 < t) : HasDerivAt F (dF t) t := by
  have ht0 : t ≠ 0 := by linarith
  have hl := (log_pos ht).ne'
  have he := ((((hasDerivAt_id t).pow 2).div
    ((hasDerivAt_log ht0).const_mul 2) (mul_ne_zero (by norm_num) hl))).mul
      ((hasDerivAt_const t (1 : ℝ)).add ((hasDerivAt_const t (27/50 : ℝ)).div
        (hasDerivAt_log ht0) hl))
  apply he.congr_deriv
  unfold dF f
  simp only [id_eq, Pi.pow_apply, Pi.add_apply, Pi.div_apply]
  field_simp
  ring

private theorem integral_f_bounds {a x : ℝ} (ha : 1 < a) (hl : 15 ≤ log a) (hax : a ≤ x) :
    (x^2-a^2)/(2*log x) ≤ (∫ t in a..x, f t) ∧
      (∫ t in a..x, f t) ≤ F x - F a := by
  have logT (t : ℝ) (ht : t ∈ Set.Icc a x) : 15 ≤ log t :=
    hl.trans (log_le_log (by linarith) ht.1)
  have hcont : IntervalIntegrable f volume a x := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hax]
    exact (show ContinuousOn f (Set.Icc a x) from fun t ht ↦
      (f_deriv (ha.trans_le ht.1)).continuousAt.continuousWithinAt).integrableOn_Icc
  have hint : IntervalIntegrable dF volume a x := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hax]
    apply ContinuousOn.integrableOn_Icc
    intro t ht
    have ht0 : t ≠ 0 := by linarith [ht.1]
    have hlog : log t ≠ 0 := by linarith [logT t ht]
    have hsq : log t ^ 2 ≠ 0 := pow_ne_zero 2 hlog
    apply ContinuousAt.continuousWithinAt
    unfold dF f
    fun_prop
  have hu := integral_mono_on hax hcont hint fun t ht ↦ by
    unfold dF
    have lt' : 0 < log t := by linarith [logT t ht]
    apply le_mul_of_one_le_right (div_nonneg (by linarith [ht.1]) lt'.le)
    field_simp [lt']
    nlinarith [logT t ht]
  rw [integral_eq_sub_of_hasDerivAt (fun t ht ↦ F_deriv (ha.trans_le
    ((Set.uIcc_of_le hax ▸ ht : t ∈ Set.Icc a x).1))) hint] at hu
  refine ⟨?_, hu⟩
  have hid : IntervalIntegrable (fun t : ℝ ↦ t / log x) volume a x :=
    (continuous_id.div_const _).intervalIntegrable _ _
  have hd := integral_mono_on hax hid hcont fun t ht ↦
    div_le_div_of_nonneg_left (by linarith [ht.1]) (by linarith [logT t ht])
      (log_le_log (by linarith [ht.1]) ht.2)
  rw [intervalIntegral.integral_div, integral_id] at hd
  convert hd using 1
  ring

private theorem abel_P {a x : ℝ} (ha : 4 ≤ a) (hl : 15 ≤ log a) (hax : a ≤ x)
    (hθ : ∀ t ∈ Set.Icc a x, 0.999*t ≤ Chebyshev.theta t ∧ Chebyshev.theta t ≤ 1.001*t) :
    1.001*(∫ t in a..x, f t) - 0.002*(x*f x) ≤ P x ∧
      P x ≤ 0.999*(a*f a + ∫ t in a..x, f t) + 0.002*(x*f x) := by
  let c (q : ℕ) : ℝ := if q.Prime then log q else 0
  have hd (t : ℝ) (ht : t ∈ Set.Icc a x) := f_deriv (show 1 < t by linarith [ht.1])
  have hde (t : ℝ) (ht : t ∈ Set.Icc a x) : deriv f t = df t := (hd t ht).deriv
  have hc : ContinuousOn (deriv f) (Set.Icc a x) := by
    apply ContinuousOn.congr (f := df) _ hde
    intro t ht
    have ht0 : t ≠ 0 := by linarith [ht.1]
    have hlog : log t ≠ 0 := (log_pos (by linarith [ht.1])).ne'
    have hsq : log t ^ 2 ≠ 0 := pow_ne_zero 2 hlog
    apply ContinuousAt.continuousWithinAt
    unfold df
    fun_prop
  have hg (t : ℝ) (ht : t ∈ Set.Icc a x) : 0 ≤ deriv f t := by
    rw [hde t ht, df]
    exact div_nonneg (by linarith [log_le_log (by linarith : 0 < a) ht.1]) (sq_nonneg _)
  have hf (t : ℝ) (ht : t ∈ Set.Icc a x) : 0 ≤ f t :=
    div_nonneg (by linarith [ht.1]) (log_nonneg (by linarith [ht.1]))
  have hsum (t : ℝ) : (∑ n ∈ Icc 0 ⌊t⌋₊, c n) = Chebyshev.theta t := by
    simp only [Chebyshev.theta_eq_sum_Icc, c, sum_filter]
  have ha0 : 0 ≤ a := by linarith
  have hD : IntervalIntegrable (deriv f) volume a x :=
    (intervalIntegrable_iff_integrableOn_Icc_of_le hax).mpr hc.integrableOn_Icc
  have hT : IntervalIntegrable (fun t ↦ deriv f t * Chebyshev.theta t) volume a x := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hax]
    simpa only [hsum] using integrableOn_mul_sum_Icc c ha0 hc.integrableOn_Icc (m := 0)
  have hM : IntervalIntegrable (fun t ↦ deriv f t * t) volume a x :=
    (intervalIntegrable_iff_integrableOn_Icc_of_le hax).mpr
      (hc.mul continuous_id.continuousOn).integrableOn_Icc
  have hI : IntervalIntegrable f volume a x :=
    (intervalIntegrable_iff_integrableOn_Icc_of_le hax).mpr
      (show ContinuousOn f (Set.Icc a x) from fun t ht ↦
        (hd t ht).continuousAt.continuousWithinAt).integrableOn_Icc
  have hA := sum_mul_eq_sub_sub_integral_mul c ha0 hax (fun t ht ↦ (hd t ht).differentiableAt)
    hc.integrableOn_Icc
  rw [hsum, hsum, ← integral_of_le hax] at hA
  simp_rw [hsum] at hA
  have hW : (∑ k ∈ Ioc ⌊a⌋₊ ⌊x⌋₊, f k * c k) + P a = P x := by
    have hE (k : ℕ) : f k * c k = if k.Prime then (k:ℝ) else 0 := by
      by_cases hk : k.Prime
      · simp [f, c, hk, (log_pos (show (1:ℝ)<k by exact_mod_cast hk.one_lt)).ne']
      · simp [c, hk]
    simp_rw [hE]
    unfold P
    rw [← sum_union (show Disjoint (Ioc ⌊a⌋₊ ⌊x⌋₊) (Icc 0 ⌊a⌋₊) by
      exact disjoint_left.mpr (fun k hk hk' ↦ (not_lt_of_ge (mem_Icc.mp hk').2) (mem_Ioc.mp hk).1))]
    congr 1
    ext k
    have := Nat.floor_mono hax
    simp only [mem_union, mem_Icc, mem_Ioc, zero_le, true_and]
    omega
  rw [hA] at hW
  have hparts := integral_deriv_mul_eq_sub (u := f) (v := fun t : ℝ ↦ t)
    (u' := deriv f) (v' := fun _ : ℝ ↦ 1)
    (fun t ht ↦ by
      rw [Set.uIcc_of_le hax] at ht
      simpa only [hde t ht] using hd t ht)
    (fun t _ ↦ hasDerivAt_id t) hD intervalIntegrable_const
  simp only [mul_one] at hparts
  rw [integral_add hM hI] at hparts
  have low := integral_mono_on hax (hM.const_mul 0.999) hT (fun t ht ↦ by
    have h := mul_le_mul_of_nonneg_left (hθ t ht).1 (hg t ht)
    simpa only [mul_left_comm] using h)
  have high := integral_mono_on hax hT (hM.const_mul 1.001) (fun t ht ↦ by
    have h := mul_le_mul_of_nonneg_left (hθ t ht).2 (hg t ht)
    simpa only [mul_left_comm] using h)
  rw [intervalIntegral.integral_const_mul] at low high
  have hxx : x ∈ Set.Icc a x := ⟨hax, le_rfl⟩
  have haa : a ∈ Set.Icc a x := ⟨le_rfl, hax⟩
  have hxLo := mul_le_mul_of_nonneg_left (hθ x hxx).1 (hf x hxx)
  have hxHi := mul_le_mul_of_nonneg_left (hθ x hxx).2 (hf x hxx)
  have haHi := mul_le_mul_of_nonneg_left (hθ a haa).2 (hf a haa)
  have haSum : P a ≤ f a * Chebyshev.theta a := P_le_theta ha
  constructor
  · linarith only [hW, hparts, high, hxLo, haHi, P_nonneg a]
  · linarith only [hW, hparts, low, hxHi, haSum]

set_option maxHeartbeats 500000 in
/-- The ten quotient windows satisfy the required comparison throughout the analytic range. -/
theorem large_window_bounds_theta (p : ℕ) (hp : 40_000_000 ≤ p) (thetaBounds : H2) :
    sumPrimes p - p < 3 * window p 10 ∧
      2 * (window p 10 + sumPrimes (p / 11)) ≤ sumPrimes p - p := by
  let x : ℝ := p
  let a := x / 11
  let L := log x
  let Lₐ := log a
  let M := x ^ 2 / (2 * L)
  let scaleFactor := L / Lₐ
  let c (k : ℕ) : ℝ := 1 / ((k : ℝ) * ((k : ℝ) + 1)^2)
  let d (k : ℕ) : ℝ := 1 / (((k : ℝ) + 1)^2)
  have hx : (40_000_000 : ℝ) ≤ x := by
    change (40_000_000 : ℝ) ≤ (p : ℝ)
    exact_mod_cast hp
  have hx0 : 0 < x := by linarith
  have a_min : (40_000_000 : ℝ) / 11 ≤ a := div_le_div_of_nonneg_right hx (by norm_num)
  have a_pos : 1 < a := by linarith
  have ex15 : exp 15 < (40_000_000 : ℝ) / 11 := by
    calc
      exp 15 = exp 1 ^ 15 := by rw [← exp_nat_mul]; norm_num
      _ < (68/25 : ℝ) ^ 15 := by
        gcongr
        exact exp_one_lt_d9.trans (by norm_num)
      _ < _ := by norm_num
  have hl_a : 15 < Lₐ := (lt_log_iff_exp_lt (by linarith : 0 < a)).mpr (ex15.trans_le a_min)
  have log11_lo : (9/4 : ℝ) < log 11 := by
    apply (lt_log_iff_exp_lt (by norm_num : (0:ℝ) < 11)).mpr
    have hpow : exp (9/4 : ℝ) ^ 4 < (11:ℝ)^4 := by
      rw [← exp_nat_mul]
      norm_num
      calc
        exp 9 = exp 1 ^ 9 := by rw [← exp_nat_mul]; norm_num
        _ < (68 / 25 : ℝ) ^ 9 := by gcongr; linarith [exp_one_lt_d9]
        _ < _ := by norm_num
    exact lt_of_not_ge fun h ↦ (not_le_of_gt hpow) (pow_le_pow_left₀ (by norm_num) h 4)
  have log11_hi : log 11 < (5 : ℝ) / 2 := by
    apply (log_lt_iff_lt_exp (by norm_num : (0:ℝ) < 11)).mpr
    exact lt_of_lt_of_le (show (11:ℝ) < ∑ j ∈ range 6, (5/2:ℝ)^j / j.factorial by
        norm_num [sum_range_succ, Nat.factorial])
      (sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 5/2) 6)
  have log_add : L = Lₐ + log 11 := by
    dsimp [L, Lₐ, a]
    rw [log_div hx0.ne' (by norm_num)]
    ring
  have L0 : 17 < L := by linarith
  have aL0 : 0 < Lₐ := by linarith
  have M0 : 0 < M := div_pos (sq_pos_of_pos hx0) (by linarith)
  have ratioBound : scaleFactor < (7:ℝ)/6 := (div_lt_iff₀ aL0).mpr (by linarith)
  have ratioNonneg : 0 ≤ scaleFactor := div_nonneg (by linarith) aL0.le
  have bound (k : ℕ) (hk : k ∈ Icc 1 10) :
      M * ((1 - 1/1000) * c k - 4/1000 * scaleFactor * d k) ≤ bucketWeight p k ∧
        bucketWeight p k ≤ M * scaleFactor * ((1 + 1/1000) * c k + 4/1000 * d k) := by
    have k1 : (1 : ℝ) ≤ k := by exact_mod_cast (mem_Icc.mp hk).1
    have k_bound : (k : ℝ) + 1 ≤ 11 := by
      have h : (k : ℝ) ≤ 10 := by exact_mod_cast (mem_Icc.mp hk).2
      linarith
    have ak : a ≤ x / ((k : ℝ) + 1) := div_le_div_of_nonneg_left hx0.le (by positivity) k_bound
    have bw := bucket_bounds x (k : ℝ) a (1/1000) a_pos k1 ak (by norm_num) (by norm_num)
      (fun t ht => thetaBounds t (a_min.trans ht))
    dsimp only at bw
    have e₁ : M * c k = x ^ 2 / (2 * (k : ℝ) * ((k : ℝ) + 1) ^ 2) / L := by
      dsimp [M, c]
      field_simp [ne_of_gt (show 0 < L by linarith)]
    have e₂ : M * scaleFactor * c k = x ^ 2 / (2 * (k : ℝ) * ((k : ℝ) + 1) ^ 2) / Lₐ := by
      dsimp [M, scaleFactor, c]
      field_simp [ne_of_gt (show 0 < L by linarith)]
    have e₃ : M * scaleFactor * (4 / 1000 * d k) = 2 * (1/1000) * (x / ((k : ℝ) + 1))^2 / Lₐ := by
      dsimp [M, scaleFactor, d]
      field_simp [ne_of_gt (show 0 < L by linarith)]
      ring
    change _ ≤ bucketWeight x (k : ℝ) ∧ bucketWeight x (k : ℝ) ≤ _
    rw [mul_sub, mul_add]
    rw [show M * ((1 - 1/1000) * c k) = (1 - 1/1000) * (M * c k) by ring]
    rw [show M * (4/1000 * scaleFactor * d k) = M * scaleFactor * (4/1000 * d k) by ring]
    rw [show M * scaleFactor * ((1 + 1/1000) * c k) = (1 + 1/1000) * (M * scaleFactor * c k) by ring]
    rw [e₁, e₂, e₃]
    exact bw
  let C := ∑ k ∈ Icc 1 10, c k
  let B := ∑ k ∈ Icc 1 10, d k
  have hset : Icc (1:ℕ) 10 = {1,2,3,4,5,6,7,8,9,10} := by decide
  have sumC : C = 53950591 / 153679680 := by
    norm_num [C, c, hset, sum_insert]
  have sumB : B = 85758209 / 153679680 := by
    norm_num [B, d, hset, sum_insert]
  have sumUpper := sum_le_sum (fun k hk => (bound k hk).2)
  have sumLower := sum_le_sum (fun k hk => (bound k hk).1)
  rw [buckets_sum_window] at sumUpper sumLower
  have eUpper :
      (∑ k ∈ Icc 1 10, M * scaleFactor * ((1 + 1/1000) * c k + 4/1000 * d k)) =
        M * scaleFactor * ((1 + 1/1000) * C + 4/1000 * B) := by
    dsimp only [C, B]
    rw [← mul_sum, sum_add_distrib, ← mul_sum, ← mul_sum]
  have eLower :
      (∑ k ∈ Icc 1 10, M * ((1 - 1/1000) * c k - 4/1000 * scaleFactor * d k)) =
        M * ((1 - 1/1000) * C - 4/1000 * scaleFactor * B) := by
    dsimp only [C, B]
    rw [← mul_sum, sum_sub_distrib, ← mul_sum, ← mul_sum]
  rw [eUpper, sumC, sumB] at sumUpper
  rw [eLower, sumC, sumB] at sumLower
  have wLow : M * (87/250) < (window p 10 : ℝ) :=
    (mul_lt_mul_of_pos_left (by nlinarith only [ratioBound]) M0).trans_le sumLower
  have wHi : (window p 10 : ℝ) ≤ M * ((7/6) * ((1 + 1/1000)*53950591/153679680 +
      4/1000*85758209/153679680)) := by
    apply sumUpper.trans
    rw [mul_assoc M scaleFactor]
    apply mul_le_mul_of_nonneg_left _ M0.le
    nlinarith only [ratioBound]
  have hax : a ≤ x := div_le_self hx0.le (by norm_num)
  have hs := abel_P (show 4 ≤ a by linarith) hl_a.le hax
    (fun t ht ↦ by simpa only [show (1-1/1000:ℝ) = 0.999 by norm_num,
      show (1+1/1000:ℝ) = 1.001 by norm_num] using thetaBounds t (a_min.trans ht.1))
  have hint := integral_f_bounds a_pos hl_a.le hax
  have hxF : x * f x = 2 * M := by dsimp [f, M, L]; ring
  have haM : a^2 / (2 * Lₐ) = M * scaleFactor / 121 := by
    dsimp [a, M, scaleFactor]
    field_simp [ne_of_gt (show 0 < L by linarith)]
    ring
  have haF : a * f a = 2 * (M * scaleFactor / 121) := by
    rw [← haM]
    dsimp [f]
    ring
  have hFa : M * scaleFactor / 121 ≤ F a := by
    rw [← haM, F]
    apply le_mul_of_one_le_right (by positivity)
    have : 0 < log a := aL0
    linarith [div_nonneg (by norm_num : (0:ℝ) ≤ 27/50) this.le]
  have hFx : F x ≤ M * (1 + (27/50)/(69/4)) := by
    unfold F
    change M * (1 + 27 / 50 / L) ≤ _
    apply mul_le_mul_of_nonneg_left _ M0.le
    gcongr
    linarith
  have hscaled := mul_le_mul_of_nonneg_left ratioBound.le M0.le
  have hxP : P x = (sumPrimes p : ℝ) := by simp [P_eq, x]
  have haP : P a = (sumPrimes (p / 11) : ℝ) := by
    rw [P_eq]
    simp only [a, x, show (11 : ℝ) = ↑(11:ℕ) by norm_num, Nat.floor_div_eq_div]
  rw [hxF, haF, hxP] at hs
  have hsUpper : (sumPrimes p : ℝ) ≤ M * (261/250) := by
    linarith only [hs.2, hint.2, hFx, hFa, hscaled, M0]
  have lowInt : (x^2 - a^2) / (2 * log x) = M * (120/121) := by
    dsimp [M, a, L]
    ring
  rw [lowInt] at hint
  have hSumLow : M * (98/100) ≤ (sumPrimes p : ℝ) := by
    linarith only [hs.1, hint.1, M0]
  have hθa := (thetaBounds a a_min).2
  have ht := (P_le_theta (show 4 ≤ a by linarith)).trans
    (mul_le_mul_of_nonneg_left hθa (by dsimp [Lₐ] at aL0; positivity))
  change P a ≤ f a * ((1 + 1/1000) * a) at ht
  rw [show f a * ((1 + 1/1000)*a) = (1+1/1000) * (a*f a) by ring, haF, haP] at ht
  have tail : (sumPrimes (p / 11) : ℝ) ≤ M / 50 := by linarith only [ht, hscaled, M0]
  have logp : L ≤ 2 * (√x - 1) := by
    have h := log_le_sub_one_of_pos (sqrt_pos.2 hx0)
    rw [log_sqrt hx0.le] at h
    simpa [L] using (show log x ≤ 2 * (√x - 1) by linarith)
  have sqrt_big : (400 : ℝ) < √x := by
    have h := sq_sqrt hx0.le
    by_contra! h'
    nlinarith [mul_nonneg (by linarith : 0 ≤ (400:ℝ) + √x) (sub_nonneg.mpr h')]
  have psmall : x < M / 100 := by
    have ratio : 2 * L < x / 100 := by
      have h := mul_lt_mul_of_pos_right sqrt_big (sqrt_pos.2 hx0)
      rw [← pow_two, sq_sqrt hx0.le] at h
      linarith
    dsimp [M]
    rw [lt_div_iff₀ (by norm_num : 0 < (100:ℝ)), lt_div_iff₀ (by linarith : 0 < 2 * L)]
    nlinarith only [mul_lt_mul_of_pos_right ratio (show 0 < 100*x by positivity)]
  constructor
  · exact_mod_cast (show (sumPrimes p : ℝ) - p < 3 * (window p 10 : ℝ) by
      change (sumPrimes p : ℝ) - x < _
      linarith only [hsUpper, wLow, hx0])
  · exact_mod_cast (show 2 * ((window p 10 : ℝ) + (sumPrimes (p / 11) : ℝ)) ≤ (sumPrimes p : ℝ) - p by
      change _ ≤ (sumPrimes p : ℝ) - x
      linarith only [wHi, tail, hSumLow, psmall, M0])

/-- The finite window computation and the relative Chebyshev estimate imply A165660. -/
theorem main (finite : H1) (theta : H2) : type_of% @OMA.S_oeis_a165660.main := by
  have h (p : ℕ) (hp : p.Prime) (h7 : 7 ≤ p) :
      sumPrimes p - p < 3 * window p 10 ∧
        2 * (window p 10 + sumPrimes (p / 11)) ≤ sumPrimes p - p := by
    by_cases hcut : p ≤ 40_000_000
    · exact finite p hp h7 hcut
    · exact large_window_bounds_theta p (by omega) theta
  exact ratio_of_window_bounds (fun p hp h7 ↦ (h p hp h7).1)
    (fun p hp h7 ↦ (h p hp h7).2)

end A165660ThetaOnly

#print axioms A165660ThetaOnly.main
