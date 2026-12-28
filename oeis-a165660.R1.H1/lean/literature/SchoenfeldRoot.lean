import ThetaOnly
import SchoenfeldBuckets

/-!
A signed linear weight transfers the Schoenfeld estimate for ψ to A165660.
The upper bound on the remainder windows uses the quotient-bucket estimate of @BulletproofXXII
from the original reduction. For the lower bound, the weight changes sign at
`3 * x / (3 * k + 1)`, so evaluating the logarithm at this point gives a linear minorant.
-/

namespace A165660Schoenfeld

open Finset Real MeasureTheory intervalIntegral A165660Buckets
open OMA.R_oeis_a165660_R1 PrimeRemainderTheta
open private sumPrimes window ratio_of_window_bounds buckets_sum_window bucketWeight
  from OMAReductions.R_oeis_a165660_R1
open private P P_eq P_nonneg P_le_theta from ThetaOnly

private noncomputable abbrev primesI (l u : ℝ) := (Ioc ⌊l⌋₊ ⌊u⌋₊).filter Nat.Prime

private theorem interval_sum (l u : ℝ) (hlu : l ≤ u) :
    ∑ q ∈ primesI l u, (q:ℝ) = P u - P l := by
  rw [eq_sub_iff_add_eq, sum_filter]
  unfold P
  rw [← sum_union (show Disjoint (Ioc ⌊l⌋₊ ⌊u⌋₊) (Icc 0 ⌊l⌋₊) by
    exact disjoint_left.mpr (fun k hk hk' ↦ (not_lt_of_ge (mem_Icc.mp hk').2) (mem_Ioc.mp hk).1))]
  congr 1
  ext k
  have := Nat.floor_mono hlu
  simp only [mem_union, mem_Icc, mem_Ioc, zero_le, true_and]
  omega

private theorem affine_abel (l u b d : ℝ) (hl : 0 ≤ l) (hlu : l ≤ u) :
    (∑ q ∈ primesI l u, (b - d*q) * log q) =
      (b - d*u)*Chebyshev.theta u - (b - d*l)*Chebyshev.theta l +
      d * ∫ t in l..u, Chebyshev.theta t := by
  let c (q : ℕ) : ℝ := if q.Prime then log q else 0
  let f (t : ℝ) := b-d*t
  have hd (t : ℝ) : HasDerivAt f (-d) t := by
    have he : f = (fun _ : ℝ ↦ b) - (fun y : ℝ ↦ d*y) := rfl
    rw [he]
    simpa only [id_eq, mul_one, zero_sub] using
      (hasDerivAt_const t b).sub ((hasDerivAt_id t).const_mul d)
  have hD : deriv f = fun _ ↦ -d := funext fun t ↦ (hd t).deriv
  have hsum (t : ℝ) : (∑ k ∈ Icc 0 ⌊t⌋₊, c k) = Chebyshev.theta t := by
    simp only [Chebyshev.theta_eq_sum_Icc, c, sum_filter]
  have hder : IntegrableOn (deriv f) (Set.Icc l u) := by
    rw [hD]
    exact continuousOn_const.integrableOn_Icc
  have h := sum_mul_eq_sub_sub_integral_mul c hl hlu (fun t _ ↦ (hd t).differentiableAt) hder
  simp_rw [hsum, hD, ← integral_of_le hlu] at h
  rw [intervalIntegral.integral_const_mul] at h
  rw [sum_filter]
  calc
    _ = ∑ k ∈ Ioc ⌊l⌋₊ ⌊u⌋₊, f k * c k := sum_congr rfl fun q _ ↦ by
      by_cases hq : q.Prime <;> simp [f, c, hq]
    _ = _ := by rw [h]; dsimp [f]; ring

private theorem theta_integrable {l u : ℝ} (hl : 0 ≤ l) (hlu : l ≤ u) :
    IntervalIntegrable Chebyshev.theta volume l u := by
  let c (q : ℕ) : ℝ := if q.Prime then log q else 0
  have hsum (t : ℝ) : (∑ k ∈ Icc 0 ⌊t⌋₊, c k) = Chebyshev.theta t := by
    simp only [Chebyshev.theta_eq_sum_Icc, c, sum_filter]
  rw [intervalIntegrable_iff_integrableOn_Icc_of_le hlu]
  simpa only [one_mul, hsum] using integrableOn_mul_sum_Icc c hl
    (g := fun _ : ℝ ↦ (1:ℝ)) continuousOn_const.integrableOn_Icc (m := 0)

private theorem theta_integral_bounds {l u e h : ℝ} (hl : 0 ≤ l) (hlu : l ≤ u)
    (hθ : ∀ t ∈ Set.Icc l u, (1-e)*t ≤ Chebyshev.theta t ∧ Chebyshev.theta t ≤ (1+h)*t) :
    (1-e)*((u^2-l^2)/2) ≤ (∫ t in l..u, Chebyshev.theta t) ∧
      (∫ t in l..u, Chebyshev.theta t) ≤ (1+h)*((u^2-l^2)/2) := by
  have hI : IntervalIntegrable (fun t : ℝ ↦ t) volume l u := continuous_id.intervalIntegrable ..
  have ht := theta_integrable hl hlu
  have lo := integral_mono_on hlu (hI.const_mul (1-e)) ht (fun t h' ↦ (hθ t h').1)
  have hi := integral_mono_on hlu ht (hI.const_mul (1+h)) (fun t h' ↦ (hθ t h').2)
  rw [intervalIntegral.integral_const_mul, integral_id] at lo hi
  exact ⟨lo,hi⟩

private noncomputable def coeff (k : ℕ) : ℝ :=
  let r := (k:ℝ)
  let l := 1/(r+1)
  let u := 1/r
  let hi := (upperNumerator k:ℝ)/100000
  let lo := (lowerNumerator k:ℝ)/100000
  (u-l)*(2*l-u) - 2*(hi*(u^2+2*l^2) + lo*(3*r+1)*(u^2-l^2)/2)

private theorem signed_bucket (x : ℝ) (k : ℕ) (hx : 40000000 ≤ x) (hk : k ∈ Icc 1 10)
    (hs : PsiSchoenfeld) (ratio : log x / log (x/11) ≤ 7/6) :
    x^2 / (2*log x) * min (coeff k) (7/6 * coeff k) ≤
      3*bucketWeight x k - (P (x/k)-P (x/((k:ℝ)+1))) := by
  let r : ℝ := k
  let l := x/(r+1)
  let u := x/r
  let z := 3*x/(3*r+1)
  let hi := (upperNumerator k:ℝ)/100000
  let lo := (lowerNumerator k:ℝ)/100000
  have hr : 1 ≤ r := by dsimp [r]; exact_mod_cast (mem_Icc.mp hk).1
  have hr' : r ≤ 10 := by dsimp [r]; exact_mod_cast (mem_Icc.mp hk).2
  have hp : 0 < x := by linarith
  have hr0 : 0 < r := by linarith
  have hrd : 0 < 3*r+1 := by positivity
  have hrl : 0 < r+1 := by positivity
  have hxl : x/11 ≤ l := div_le_div_of_nonneg_left hp.le hrl (by linarith)
  have hlz : l ≤ z := by
    dsimp [l,z]; rw [div_le_div_iff₀ hrl hrd]; nlinarith
  have hzu : z ≤ u := by
    dsimp [u,z]; rw [div_le_div_iff₀ hrd hr0]; nlinarith
  have hlu := hlz.trans hzu
  have hux : u ≤ x := div_le_self hp.le hr
  have hl1 : 1 < l := by linarith
  have hlogz : 0 < log z := log_pos (hl1.trans_le hlz)
  have hlogx : 0 < log x := log_pos (by linarith)
  have hloga : 0 < log (x/11) := log_pos (by linarith)
  have leq : (r+1)*l = x := by simp [l, mul_div_cancel₀ _ hrl.ne']
  have ueq : r*u = x := by simp [u, mul_div_cancel₀ _ hr0.ne']
  have zeq : (3*r+1)*z = 3*x := by simp [z, mul_div_cancel₀ _ hrd.ne']
  have lval : 3*x-(3*r+1)*l = 2*l := by linarith only [leq]
  have uval : 3*x-(3*r+1)*u = -u := by linarith only [ueq]
  have hθ (t : ℝ) (ht : t ∈ Set.Icc l u) :
      (1-lo)*t ≤ Chebyshev.theta t ∧ Chebyshev.theta t ≤ (1+hi)*t :=
    theta_bounds hs (mem_Icc.mp hk).1 (mem_Icc.mp hk).2
      ((div_le_div_of_nonneg_right hx hrl.le).trans ht.1)
  have hA := affine_abel l u (3*x) (3*r+1) (by linarith) hlu
  rw [lval,uval] at hA
  have hInt := (theta_integral_bounds (by linarith : 0 ≤ l) hlu hθ).1
  have hIL := mul_le_mul_of_nonneg_left hInt hrd.le
  have hL := mul_le_mul_of_nonneg_left (hθ l ⟨le_rfl,hlu⟩).2 (show 0 ≤ 2*l by linarith)
  have hU := mul_le_mul_of_nonneg_left (hθ u ⟨hlu,le_rfl⟩).2 (show 0 ≤ u by linarith)
  have hCalc :
      x^2/2 * coeff k =
        -(1+hi)*u^2 - 2*(1+hi)*l^2 + (3*r+1)*(1-lo)*((u^2-l^2)/2) := by
    dsimp [coeff,l,u,lo,hi,r]
    field_simp [show (k:ℝ) ≠ 0 from hr0.ne']
    ring
  have hw : x^2/2 * coeff k ≤ ∑ q ∈ primesI l u, (3*x-(3*r+1)*q)*log q := by
    rw [hA, hCalc]
    linarith only [hIL, hL, hU]
  have hSign (q : ℕ) (hq : q ∈ primesI l u) :
      (3*x-(3*r+1)*q)*log q ≤ (3*x-(3*r+1)*q)*log z := by
    have hpos : (0:ℝ) < q := by exact_mod_cast (mem_filter.mp hq).2.pos
    by_cases hqz : (q:ℝ) ≤ z
    · exact mul_le_mul_of_nonneg_left (log_le_log hpos hqz)
        (by linarith only [zeq, mul_le_mul_of_nonneg_left hqz hrd.le])
    · exact mul_le_mul_of_nonpos_left (log_le_log (by linarith : 0 < z) (le_of_not_ge hqz))
        (by linarith only [zeq, mul_le_mul_of_nonneg_left (le_of_not_ge hqz) hrd.le])
  have hv := hw.trans (sum_le_sum hSign)
  rw [← sum_mul] at hv
  have hwSum : (∑ q ∈ primesI l u, (3*x-(3*r+1)*q)) =
      3*bucketWeight x k - (P u-P l) := by
    rw [← interval_sum l u hlu]
    unfold bucketWeight
    change _ = 3*(∑ q ∈ primesI l u, (x-r*q)) - _
    rw [mul_sum, ← sum_sub_distrib]
    apply sum_congr rfl
    intros
    ring
  rw [hwSum] at hv
  have hxratio : 1 ≤ log x / log z :=
    (one_le_div hlogz).mpr (log_le_log (by linarith) (hzu.trans hux))
  have hzratio : log x / log z ≤ 7/6 := (div_le_div_of_nonneg_left hlogx.le hloga
    (log_le_log (by linarith) (hxl.trans hlz))).trans ratio
  have hscale : min (coeff k) (7/6*coeff k) ≤ (log x/log z)*coeff k := by
    by_cases hn : 0 ≤ coeff k
    · exact (min_le_left ..).trans (le_mul_of_one_le_left hn hxratio)
    · exact (min_le_right ..).trans (mul_le_mul_of_nonpos_right hzratio (le_of_not_ge hn))
  calc
    _ ≤ x^2/(2*log x)*((log x/log z)*coeff k) :=
      mul_le_mul_of_nonneg_left hscale (by positivity)
    _ = (x^2/2*coeff k)/log z := by field_simp
    _ ≤ _ := (div_le_iff₀ hlogz).mpr hv

private theorem coarse_theta (hs : PsiSchoenfeld) (t : ℝ) (ht : 40000000/11 ≤ t) :
    (1-0.007)*t ≤ Chebyshev.theta t ∧ Chebyshev.theta t ≤ (1+0.007)*t := by
  have h := theta_bounds hs (k := 10) (by decide) (by decide) (t := t) (by norm_num; exact ht)
  norm_num [lowerNumerator, upperNumerator] at h
  constructor <;> linarith

private theorem prime_mass_lower {a x : ℝ} (ha : 1 < a) (hax : a ≤ x)
    (hθ : ∀ t ∈ Set.Icc a x, (1-0.007)*t ≤ Chebyshev.theta t ∧
      Chebyshev.theta t ≤ (1+0.007)*t) :
    (0.993*x^2 - 1.007*a^2 - 1.007*((x^2-a^2)/2))/log x ≤ P x := by
  have h := affine_abel a x 0 (-1) (by linarith) hax
  simp only [neg_one_mul, zero_sub, neg_neg] at h
  have hI := (theta_integral_bounds (by linarith : 0 ≤ a) hax hθ).2
  have hx := mul_le_mul_of_nonneg_left (hθ x ⟨hax, le_rfl⟩).1 (by linarith : 0 ≤ x)
  have hL := mul_le_mul_of_nonneg_left (hθ a ⟨le_rfl, hax⟩).2 (by linarith : 0 ≤ a)
  have hw := sum_le_sum (s := primesI a x) (fun q hq ↦ by
    have hq0 : (0 : ℝ) < q := by exact_mod_cast (mem_filter.mp hq).2.pos
    have hqx := (Nat.le_floor_iff (by linarith : 0 ≤ x)).mp
      (mem_Ioc.mp (mem_filter.mp hq).1).2
    exact mul_le_mul_of_nonneg_left (log_le_log hq0 hqx) hq0.le)
  rw [← sum_mul, interval_sum a x hax] at hw
  have hlog := log_pos (ha.trans_le hax)
  apply (div_le_iff₀ hlog).mpr
  have hPa := mul_nonneg (P_nonneg a) hlog.le
  linarith only [h, hI, hx, hL, hw, hPa]

set_option maxHeartbeats 800000 in
private theorem windows (p : ℕ) (hp : 40_000_000 ≤ p) (hs : PsiSchoenfeld) :
    sumPrimes p - p < 3*window p 10 ∧ 2*(window p 10 + sumPrimes (p/11)) ≤ sumPrimes p-p := by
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
  have log11_lo : (2 : ℝ) < log 11 := by
    apply (lt_log_iff_exp_lt (by norm_num : (0:ℝ) < 11)).mpr
    calc
      exp 2 = exp 1 ^ 2 := by rw [← exp_nat_mul]; norm_num
      _ < (3 : ℝ)^2 := by gcongr; exact exp_one_lt_three
      _ < _ := by norm_num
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
  have hset : Icc (1:ℕ) 10 = {1,2,3,4,5,6,7,8,9,10} := by decide
  have hax : a ≤ x := div_le_self hx0.le (by norm_num)
  have hxP : P x = (sumPrimes p : ℝ) := by simp [P_eq, x]
  have haP : P a = (sumPrimes (p / 11) : ℝ) := by
    rw [P_eq]
    simp only [a, x, show (11 : ℝ) = ↑(11:ℕ) by norm_num, Nat.floor_div_eq_div]
  have hθ (t : ℝ) (ht : a ≤ t) := coarse_theta hs t (a_min.trans ht)
  have haM : a^2 / (2 * Lₐ) = M * scaleFactor / 121 := by
    dsimp [a, M, scaleFactor]
    field_simp [ne_of_gt (show 0 < L by linarith)]
    ring
  have haF : a * (a / log a) = 2*(M * scaleFactor / 121) := by
    rw [← haM]; change _ = 2*(a^2/(2*log a)); ring
  have ht := (P_le_theta (show 4 ≤ a by linarith)).trans
    (mul_le_mul_of_nonneg_left (hθ a le_rfl).2 (by dsimp [Lₐ] at aL0; positivity))
  rw [show a / log a * ((1+0.007)*a) = (1+0.007)*(a*(a/log a)) by ring, haF, haP] at ht
  have hScaled := mul_le_mul_of_nonneg_left ratioBound.le M0.le
  have tail : (sumPrimes (p/11):ℝ) ≤ M/50 := by linarith only [ht,hScaled,M0]
  have hw := sum_le_sum (s := Icc 1 10) (fun k hk ↦ signed_bucket x k hx hk hs ratioBound.le)
  rw [← mul_sum, sum_sub_distrib, ← mul_sum] at hw
  have hWin : (∑ k ∈ Icc (1:ℕ) 10, bucketWeight x k) = (window p 10:ℝ) :=
    buckets_sum_window p 10
  rw [hWin] at hw
  have hc : (∑ k ∈ Icc 1 10, min (coeff k) (7/6*coeff k)) ≥ (21/1000:ℝ) := by
    norm_num [hset, coeff, upperNumerator, lowerNumerator, sum_insert, min_def]
  have htelescope : (∑ k ∈ Icc (1:ℕ) 10, (P (x/k) - P (x/((k:ℝ)+1)))) = P x - P a := by
    norm_num [hset, sum_insert, a]
    ring
  rw [htelescope, hxP, haP] at hw
  have hcl := mul_le_mul_of_nonneg_left hc M0.le
  change M * _ ≤ _ at hw
  have first : (sumPrimes p : ℝ) - x < 3 * (window p 10 : ℝ) := by
    linarith only [hw, hcl, tail, M0, hx0]
  have hsumLow := prime_mass_lower a_pos hax (fun t ht ↦ hθ t ht.1)
  have pm : (0.993*x^2-1.007*a^2-1.007*((x^2-a^2)/2))/log x = M*(29363/30250) := by
    dsimp [M,L,a]
    ring
  rw [pm, hxP] at hsumLow
  have bound (k : ℕ) (hk : k ∈ Icc 1 10) :
      bucketWeight p k ≤ M * scaleFactor * ((1 + 0.007) * c k + 0.028 * d k) := by
    have k1 : (1 : ℝ) ≤ k := by exact_mod_cast (mem_Icc.mp hk).1
    have k_bound : (k : ℝ) + 1 ≤ 11 := by
      have h : (k : ℝ) ≤ 10 := by exact_mod_cast (mem_Icc.mp hk).2
      linarith
    have ak : a ≤ x / ((k : ℝ) + 1) := div_le_div_of_nonneg_left hx0.le (by positivity) k_bound
    have bw := bucket_bounds x (k : ℝ) a (0.007) a_pos k1 ak (by norm_num) (by norm_num)
      (fun t ht => hθ t ht)
    dsimp only at bw
    have e₂ : M * scaleFactor * c k = x ^ 2 / (2 * (k : ℝ) * ((k : ℝ) + 1) ^ 2) / Lₐ := by
      dsimp [M, scaleFactor, c]
      field_simp [ne_of_gt (show 0 < L by linarith)]
    have e₃ : M * scaleFactor * (0.028 * d k) = 2 * (0.007) * (x / ((k : ℝ) + 1))^2 / Lₐ := by
      dsimp [M, scaleFactor, d]
      field_simp [ne_of_gt (show 0 < L by linarith)]
      ring
    change bucketWeight x (k : ℝ) ≤ _
    rw [mul_add, show M * scaleFactor * ((1 + 0.007) * c k) =
      (1 + 0.007) * (M * scaleFactor * c k) by ring, e₂, e₃]
    exact bw.2
  have wu := sum_le_sum (fun k hk ↦ bound k hk)
  rw [hWin, ← mul_sum] at wu
  have cWin : (∑ k ∈ Icc (1:ℕ) 10, ((1+0.007)*c k+0.028*d k)) ≤ (37/100:ℝ) := by
    norm_num [hset,c,d,sum_insert]
  have wUpper : (window p 10 : ℝ) ≤ M*(7/6)*(37/100) := wu.trans
    (mul_le_mul hScaled cWin (sum_nonneg (fun k _ ↦ by dsimp [c,d]; positivity))
      (by positivity))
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
  · change (sumPrimes p:ℝ) - (p:ℝ) < 3 * (window p 10 : ℝ) at first
    exact_mod_cast first
  · exact_mod_cast (show 2*((window p 10:ℝ)+(sumPrimes (p/11):ℝ)) ≤ (sumPrimes p:ℝ)-p by
      change _ ≤ (sumPrimes p:ℝ)-x
      linarith only [wUpper,tail,hsumLow,psmall,M0])

/-- The finite window certificate and Schoenfeld's ψ estimate imply the original prime ratio. -/
theorem main (finite : H1) (hs : PsiSchoenfeld) : type_of% @OMA.S_oeis_a165660.main := by
  have h (p : ℕ) (hp : p.Prime) (h7 : 7 ≤ p) :
      sumPrimes p - p < 3 * window p 10 ∧
        2 * (window p 10 + sumPrimes (p / 11)) ≤ sumPrimes p - p := by
    by_cases hcut : p ≤ 40_000_000
    · exact finite p hp h7 hcut
    · exact windows p (by omega) hs
  exact ratio_of_window_bounds (fun p hp h7 ↦ (h p hp h7).1)
    (fun p hp h7 ↦ (h p hp h7).2)

end A165660Schoenfeld

#print axioms A165660Schoenfeld.main
