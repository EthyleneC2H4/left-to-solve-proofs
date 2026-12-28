import OMAStatements.S_oeis_a165660

/-!
Reduction of the A165660 prime-remainder ratio to a finite ten-window check and two
explicit bounds for Chebyshev's theta function. For primes above 40,000,000, nineteen
quotient intervals suffice. On interval k the signed weight changes sign at 3p/(3k+1).

Credit: @BulletproofXXII for the prime-window identities, general Abel estimate and
upper quotient-bucket bound in the original A165660 R1 reduction.
-/

namespace OMA.R_oeis_a165660_R2

open Finset OMA.S_oeis_a165660

private def primes (x : ℕ) : Finset ℕ :=
  (range (x + 1)).filter Nat.Prime

private def countPrimes (x : ℕ) : ℤ := (primes x).card

private def sumPrimes (x : ℕ) : ℤ := ∑ q ∈ primes x, (q : ℤ)

private def window (p K : ℕ) : ℤ :=
  let c := p / (K + 1)
  (p : ℤ) * (countPrimes p - countPrimes c) -
    ∑ k ∈ Icc 1 K, (sumPrimes (p / k) - sumPrimes c)

private theorem mem_primes {q x : ℕ} : q ∈ primes x ↔ q ≤ x ∧ q.Prime := by
  simp only [primes, mem_filter, mem_range, Nat.lt_succ_iff]

private theorem primes_mono : Monotone primes := by
  intro x y h q hq
  exact mem_primes.mpr ⟨(mem_primes.mp hq).1.trans h, (mem_primes.mp hq).2⟩

private theorem quotient_weight (p q K : ℕ) (hq : 0 < q) (hcut : p / (K + 1) < q) :
    ((p % q : ℕ) : ℤ) = (p : ℤ) - ∑ k ∈ Icc 1 K, if q ≤ p / k then (q : ℤ) else 0 := by
  have hK : p / q ≤ K := by
    by_contra! h
    have hmul := (Nat.le_div_iff_mul_le hq).mp (show K + 1 ≤ p / q by omega)
    have hle : q ≤ p / (K + 1) :=
      (Nat.le_div_iff_mul_le (by omega : 0 < K + 1)).mpr (by simpa [Nat.mul_comm] using hmul)
    exact (not_le_of_gt hcut) hle
  have hfilter : (Icc 1 K).filter (fun k => q ≤ p / k) = Icc 1 (p / q) := by
    ext k
    simp only [mem_filter, mem_Icc]
    constructor
    · rintro ⟨⟨hk, _⟩, h⟩
      exact ⟨hk, (Nat.le_div_iff_mul_le hq).mpr (by
        simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le (by omega : 0 < k)).mp h)⟩
    · rintro ⟨hk, h⟩
      exact ⟨⟨hk, h.trans hK⟩, (Nat.le_div_iff_mul_le (by omega : 0 < k)).mpr (by
        simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hq).mp h)⟩
  rw [← sum_filter, hfilter, sum_const, nsmul_eq_mul, Nat.card_Icc]
  simp only [Nat.add_sub_cancel_right]
  have h := (show ((p % q : ℕ) : ℤ) + (q : ℤ) * ((p / q : ℕ) : ℤ) = p by
    exact_mod_cast Nat.mod_add_div p q)
  rw [mul_comm (↑(p / q) : ℤ) (q : ℤ)]
  omega

private theorem prime_window_identity (p K : ℕ) :
    let c := p / (K + 1)
    (∑ q ∈ primes p \ primes c, ((p % q : ℕ) : ℤ)) = window p K := by
  classical
  let c := p / (K + 1)
  let Q := primes p \ primes c
  change (∑ q ∈ Q, ((p % q : ℕ) : ℤ)) = window p K
  have hc : c ≤ p := Nat.div_le_self _ _
  have hcard : (Q.card : ℤ) = countPrimes p - countPrimes c := by
    have h := card_sdiff_add_card_eq_card (primes_mono hc)
    change Q.card + (primes c).card = (primes p).card at h
    have hi : (Q.card : ℤ) + (primes c).card = (primes p).card := by exact_mod_cast h
    change (Q.card : ℤ) = ((primes p).card : ℤ) - (primes c).card
    omega
  have hpart (k : ℕ) (hk : k ∈ Icc 1 K) :
      (∑ q ∈ Q, if q ≤ p / k then (q : ℤ) else 0) =
        sumPrimes (p / k) - sumPrimes c := by
    have hle : c ≤ p / k := Nat.div_le_div_left (by
      have := (mem_Icc.mp hk).2
      omega) (by have := (mem_Icc.mp hk).1; omega)
    have hx : p / k ≤ p := Nat.div_le_self _ _
    have he : Q.filter (fun q => q ≤ p / k) = primes (p / k) \ primes c := by
      ext q
      simp only [Q, mem_filter, mem_sdiff, mem_primes]
      constructor
      · exact fun ⟨⟨⟨_, hp⟩, hn⟩, hq⟩ => ⟨⟨hq, hp⟩, hn⟩
      · exact fun ⟨⟨hq, hp⟩, hn⟩ => ⟨⟨⟨hq.trans hx, hp⟩, hn⟩, hq⟩
    rw [← sum_filter, he]
    have h := sum_sdiff (s₁ := primes c) (s₂ := primes (p / k)) (f := fun q => (q : ℤ)) (primes_mono hle)
    change (∑ x ∈ primes (p / k) \ primes c, (x : ℤ)) + sumPrimes c = sumPrimes (p / k) at h
    omega
  calc
    (∑ q ∈ Q, ((p % q : ℕ) : ℤ)) = ∑ q ∈ Q,
        ((p : ℤ) - ∑ k ∈ Icc 1 K, if q ≤ p / k then (q : ℤ) else 0) := by
      apply sum_congr rfl
      intro q hq
      obtain ⟨hqp, hn⟩ := mem_sdiff.mp hq
      have hp := (mem_primes.mp hqp).2
      exact quotient_weight p q K hp.pos
        (lt_of_not_ge fun h => hn (mem_primes.mpr ⟨h, hp⟩))
    _ = window p K := by
      rw [sum_sub_distrib, sum_const, nsmul_eq_mul, hcard, mul_comm _ (p : ℤ), sum_comm]
      unfold window
      dsimp only
      congr 1
      exact sum_congr rfl hpart

private theorem prime_remainders_bounded (p K : ℕ) :
    let total := ∑ q ∈ primes p, ((p % q : ℕ) : ℤ)
    window p K ≤ total ∧ total ≤ window p K + sumPrimes (p / (K + 1)) := by
  let c := p / (K + 1)
  let tail := ∑ q ∈ primes c, ((p % q : ℕ) : ℤ)
  have tail_nonneg : 0 ≤ tail := sum_nonneg fun _ _ => Int.natCast_nonneg _
  have tail_le : tail ≤ sumPrimes c := by
    apply sum_le_sum
    intro q hq
    exact_mod_cast (Nat.mod_lt p (mem_primes.mp hq).2.pos).le
  have heq := sum_sdiff (s₁ := primes c) (s₂ := primes p) (f := fun q => ((p % q : ℕ) : ℤ))
    (primes_mono (Nat.div_le_self p (K + 1)))
  have hi := prime_window_identity p K
  dsimp only at hi
  rw [hi] at heq
  change window p K ≤ (∑ q ∈ primes p, ((p % q : ℕ) : ℤ)) ∧
    (∑ q ∈ primes p, ((p % q : ℕ) : ℤ)) ≤ window p K + sumPrimes c
  change window p K + tail = (∑ q ∈ primes p, ((p % q : ℕ) : ℤ)) at heq
  omega

private theorem nth_primes_image (n : ℕ) :
    (range (n + 1)).image (Nat.nth Nat.Prime) = primes (Nat.nth Nat.Prime n) := by
  ext q
  simp only [mem_image, mem_range, Nat.lt_succ_iff, mem_primes]
  constructor
  · rintro ⟨i, hi, rfl⟩
    exact ⟨Nat.nth_monotone Nat.infinite_setOfPred_prime hi,
      Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime i⟩
  · rintro ⟨hle, hq⟩
    have he := Nat.nth_count hq
    refine ⟨Nat.count Nat.Prime q, ?_, he⟩
    exact (Nat.nth_le_nth Nat.infinite_setOfPred_prime).mp (he.symm ▸ hle)

private theorem sequence_as_prime_sum (n : ℕ) :
    (S n : ℤ) = sumPrimes (Nat.nth Nat.Prime n) - (Nat.nth Nat.Prime n : ℤ) := by
  unfold sumPrimes
  rw [← nth_primes_image, sum_image (Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective.injOn]
  rw [sum_range_succ, add_sub_cancel_right]
  unfold S
  push_cast
  rfl

private theorem sequence_as_remainders (n : ℕ) :
    (R n : ℤ) = ∑ q ∈ primes (Nat.nth Nat.Prime n), ((Nat.nth Nat.Prime n % q : ℕ) : ℤ) := by
  rw [← nth_primes_image, sum_image (Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective.injOn]
  rw [sum_range_succ]
  simp only [Nat.mod_self, Nat.cast_zero, add_zero]
  unfold R
  push_cast
  rfl

private theorem remainder_pos (n : ℕ) (hn : 1 ≤ n) : 0 < R n := by
  let p := Nat.nth Nat.Prime n
  have hp : p.Prime := Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime n
  have h2 : 2 < p := by
    rw [← Nat.nth_prime_zero_eq_two]
    exact (Nat.nth_lt_nth Nat.infinite_setOfPred_prime).mpr (by omega)
  have hmod : p % 2 = 1 := hp.eq_two_or_odd.resolve_left h2.ne'
  have hl : ((p % 2 : ℕ) : ℤ) ≤ ∑ q ∈ primes p, ((p % q : ℕ) : ℤ) := by
    apply single_le_sum (f := fun q => ((p % q : ℕ) : ℤ)) (fun q _ => Int.natCast_nonneg _)
    exact mem_primes.mpr ⟨h2.le, Nat.prime_two⟩
  have hr := sequence_as_remainders n
  change (R n : ℤ) = ∑ q ∈ primes p, ((p % q : ℕ) : ℤ) at hr
  omega

end OMA.R_oeis_a165660_R2

namespace A165660R2ThetaWeights

open Finset MeasureTheory intervalIntegral Real

/-- Transfer relative Chebyshev bounds to a decreasing differentiable weight on an interval. -/
theorem abel_weight_bounds (f : ℝ → ℝ) {a b ε : ℝ}
    (ha : 0 ≤ a) (hab : a ≤ b) (hfa : 0 ≤ f a) (hfb : f b = 0)
    (hd : ∀ t ∈ Set.Icc a b, HasDerivAt f (deriv f t) t)
    (hcont : ContinuousOn (deriv f) (Set.Icc a b))
    (hdec : ∀ t ∈ Set.Icc a b, deriv f t ≤ 0)
    (ht : ∀ t ∈ Set.Icc a b, (1 - ε) * t ≤ Chebyshev.theta t ∧
      Chebyshev.theta t ≤ (1 + ε) * t) :
    let W := ∑ q ∈ (Ioc ⌊a⌋₊ ⌊b⌋₊).filter Nat.Prime, f q * log q
    let I := ∫ t in a..b, f t
    (1 - ε) * I - 2 * ε * (a * f a) ≤ W ∧
      W ≤ (1 + ε) * I + 2 * ε * (a * f a) := by
  let c : ℕ → ℝ := fun q => if q.Prime then log q else 0
  have hsum (x : ℝ) : (∑ k ∈ Icc 0 ⌊x⌋₊, c k) = Chebyshev.theta x := by
    simp only [Chebyshev.theta_eq_sum_Icc, sum_filter, c]
  have hderiv : IntegrableOn (deriv f) (Set.Icc a b) := hcont.integrableOn_Icc
  have hTheta : IntervalIntegrable (fun t => deriv f t * Chebyshev.theta t) volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    simpa only [hsum] using integrableOn_mul_sum_Icc c ha hderiv (m := 0)
  have hMain : IntervalIntegrable (fun t => deriv f t * t) volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    exact (hcont.mul continuous_id.continuousOn).integrableOn_Icc
  have hI : IntervalIntegrable f volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    exact (show ContinuousOn f (Set.Icc a b) from fun t ht =>
      (hd t ht).continuousAt.continuousWithinAt).integrableOn_Icc
  have hD : IntervalIntegrable (deriv f) volume a b :=
    (intervalIntegrable_iff_integrableOn_Icc_of_le hab).mpr hderiv
  have hAbel := sum_mul_eq_sub_sub_integral_mul c ha hab (fun t ht => (hd t ht).differentiableAt) hderiv
  simp only [hsum, hfb, zero_mul, zero_sub, ← integral_of_le hab] at hAbel
  have hc : (∑ q ∈ (Ioc ⌊a⌋₊ ⌊b⌋₊).filter Nat.Prime, f q * log q) =
      ∑ q ∈ Ioc ⌊a⌋₊ ⌊b⌋₊, f q * c q := by
    rw [sum_filter]
    exact sum_congr rfl fun q _ => by by_cases h : q.Prime <;> simp [c, h]
  rw [← hc] at hAbel
  have hparts := integral_deriv_mul_eq_sub
    (u := f) (v := fun t : ℝ => t) (u' := deriv f) (v' := fun _ : ℝ => 1)
    (fun t ht => hd t (by simpa only [Set.uIcc_of_le hab] using ht))
    (fun t _ => hasDerivAt_id t) hD intervalIntegrable_const
  simp only [hfb, zero_mul, zero_sub, mul_one] at hparts
  rw [integral_add hMain hI] at hparts
  have left := integral_mono_on hab hTheta (hMain.const_mul (1 - ε))
    (fun t ht' => by
      have hi := mul_le_mul_of_nonpos_left (ht t ht').1 (hdec t ht')
      simpa only [mul_left_comm] using hi)
  have right := integral_mono_on hab (hMain.const_mul (1 + ε)) hTheta
    (fun t ht' => by
      have hi := mul_le_mul_of_nonpos_left (ht t ht').2 (hdec t ht')
      simpa only [mul_left_comm] using hi)
  rw [intervalIntegral.integral_const_mul] at left right
  have lower := mul_le_mul_of_nonneg_left (ht a ⟨le_rfl, hab⟩).1 hfa
  have upper := mul_le_mul_of_nonneg_left (ht a ⟨le_rfl, hab⟩).2 hfa
  have hLeft := congrArg ((1 - ε) * ·) hparts
  have hRight := congrArg ((1 + ε) * ·) hparts
  dsimp only
  rw [hAbel]
  constructor <;> nlinarith only [left, right, lower, upper, hLeft, hRight]

end A165660R2ThetaWeights

namespace A165660R2ThetaWeights

open Finset MeasureTheory intervalIntegral Real

private noncomputable def bucketWeight (p k : ℝ) : ℝ :=
  ∑ q ∈ (Ioc ⌊p / (k + 1)⌋₊ ⌊p / k⌋₊).filter Nat.Prime, (p - k * q)

/-- Bound a single quotient interval by its continuous weight and the Chebyshev error. -/
theorem bucket_bounds (p k a ε : ℝ) (ha : 1 < a) (hk : 1 ≤ k)
    (hal : a ≤ p / (k + 1)) (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (hθ : ∀ t ≥ a, (1 - ε) * t ≤ Chebyshev.theta t ∧ Chebyshev.theta t ≤ (1 + ε) * t) :
    let J := p ^ 2 / (2 * k * (k + 1) ^ 2)
    let E := 2 * ε * (p / (k + 1)) ^ 2 / log a
    (1 - ε) * (J / log p) - E ≤ bucketWeight p k ∧
      bucketWeight p k ≤ (1 + ε) * (J / log a) + E := by
  let l := p / (k + 1)
  let u := p / k
  let g := fun t : ℝ => p - k * t
  let f := fun t : ℝ => g t / log t
  let D := fun t : ℝ => ((-k) * log t - g t * t⁻¹) / (log t)^2
  let J := p ^ 2 / (2 * k * (k + 1) ^ 2)
  let E := 2 * ε * l ^ 2 / log a
  have k0 : 0 < k := by linarith
  have p0 : 0 < p := by
    have h := (le_div_iff₀ (show 0 < k + 1 by positivity)).mp hal
    exact (mul_pos (by linarith : 0 < a) (by positivity : 0 < k + 1)).trans_le h
  have hlu : l ≤ u := div_le_div_of_nonneg_left p0.le k0 (by linarith)
  have hup : u ≤ p := div_le_self p0.le hk
  have hl0 : 0 ≤ l := by dsimp [l]; positivity
  have haPos : 0 < log a := log_pos ha
  have huEq : k * u = p := by simp [u, mul_div_cancel₀ _ k0.ne']
  have hlEq : g l = l := by
    dsimp [g, l]
    field_simp
    ring
  have gp (t : ℝ) (ht : t ∈ Set.Icc l u) : 0 ≤ g t := by
    have h := mul_le_mul_of_nonneg_left ht.2 k0.le
    change 0 ≤ p - k*t
    linarith
  have tp (t : ℝ) (ht : t ∈ Set.Icc l u) : 1 < t := ha.trans_le (hal.trans ht.1)
  have logP (t : ℝ) (ht : t ∈ Set.Icc l u) : 0 < log t := log_pos (tp t ht)
  have hd (t : ℝ) (ht : t ∈ Set.Icc l u) : HasDerivAt f (D t) t := by
    have hnum : HasDerivAt g (-k) t := by
      have hg : g = (fun _ : ℝ => p) - (fun y : ℝ => k * y) := by rfl
      rw [hg]
      simpa only [id_eq, mul_one, zero_sub] using
        (hasDerivAt_const t p).sub ((hasDerivAt_id t).const_mul k)
    exact hnum.div (hasDerivAt_log (by linarith [tp t ht])) (logP t ht).ne'
  have hcont : ContinuousOn (deriv f) (Set.Icc l u) := by
    apply ContinuousOn.congr (f := D)
    · intro t ht
      apply ContinuousAt.continuousWithinAt
      have ht0 : t ≠ 0 := by linarith [tp t ht]
      have hlog : log t ≠ 0 := (logP t ht).ne'
      have hlogSq : log t ^ 2 ≠ 0 := pow_ne_zero _ hlog
      have hlogC := continuousAt_log ht0
      dsimp [D, g]
      fun_prop
    · exact fun t ht => (hd t ht).deriv
  have hdec (t : ℝ) (ht : t ∈ Set.Icc l u) : deriv f t ≤ 0 := by
    rw [(hd t ht).deriv]
    dsimp [D]
    apply div_nonpos_of_nonpos_of_nonneg _ (sq_nonneg _)
    have h₁ := mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr k0.le) (logP t ht).le
    have ht0 : 0 ≤ t := by linarith [tp t ht]
    have h₂ := mul_nonneg (gp t ht) (inv_nonneg.mpr ht0)
    linarith
  have hfl : 0 ≤ f l := div_nonneg (gp l ⟨le_rfl, hlu⟩) (logP l ⟨le_rfl, hlu⟩).le
  have hfu : f u = 0 := by simp [f, g, huEq]
  have hAbel := abel_weight_bounds f hl0 hlu hfl hfu
    (fun t ht => by rw [(hd t ht).deriv]; exact hd t ht) hcont hdec
    (fun t ht => hθ t (hal.trans ht.1))
  dsimp only at hAbel
  have hW :
      (∑ q ∈ (Ioc ⌊l⌋₊ ⌊u⌋₊).filter Nat.Prime, f q * log q) = bucketWeight p k := by
    unfold bucketWeight
    apply sum_congr rfl
    intro q hq
    have qp := (mem_filter.mp hq).2
    have hqlog : log (q : ℝ) ≠ 0 := (log_pos (by exact_mod_cast qp.one_lt)).ne'
    exact div_mul_cancel₀ _ hqlog
  rw [hW] at hAbel
  have hG : IntervalIntegrable g volume l u :=
    (show Continuous g from by dsimp [g]; fun_prop).intervalIntegrable _ _
  have hF : IntervalIntegrable f volume l u := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hlu]
    exact (show ContinuousOn f (Set.Icc l u) from fun t ht =>
      (hd t ht).continuousAt.continuousWithinAt).integrableOn_Icc
  have hIntegral : (∫ t in l..u, g t) = J := by
    unfold g
    have hlin : IntervalIntegrable (fun t : ℝ => k * t) volume l u :=
      (continuous_const.mul continuous_id).intervalIntegrable _ _
    rw [intervalIntegral.integral_sub intervalIntegrable_const hlin,
      intervalIntegral.integral_const, intervalIntegral.integral_const_mul, integral_id]
    dsimp [l, u, J]
    field_simp
    ring
  have low := integral_mono_on hlu (hG.div_const (log p)) hF
    (fun t ht => div_le_div_of_nonneg_left (gp t ht) (logP t ht)
      (log_le_log (by linarith [tp t ht]) (ht.2.trans hup)))
  have high := integral_mono_on hlu hF (hG.div_const (log a))
    (fun t ht => div_le_div_of_nonneg_left (gp t ht) haPos
      (log_le_log (by linarith) (hal.trans ht.1)))
  rw [intervalIntegral.integral_div, hIntegral] at low high
  have hErr : l * f l ≤ l^2 / log a := by
    have hlog := log_le_log (by linarith : 0 < a) hal
    have he : l * f l = l^2 / log l := by dsimp [f]; rw [hlEq, pow_two]; ring
    rw [he]
    exact div_le_div_of_nonneg_left (sq_nonneg _) haPos hlog
  change (1 - ε) * (J / log p) - E ≤ bucketWeight p k ∧
    bucketWeight p k ≤ (1 + ε) * (J / log a) + E
  have h1 := mul_le_mul_of_nonneg_left low (sub_nonneg.mpr hε')
  have h2 := mul_le_mul_of_nonneg_left high (by linarith : 0 ≤ 1 + ε)
  have h3 := mul_le_mul_of_nonneg_left hErr (by positivity : 0 ≤ 2 * ε)
  have he : 2 * ε * (l ^ 2 / log a) = E := by dsimp [E]; ring
  rw [he] at h3
  exact ⟨by linarith only [hAbel.1, h1, h3], by linarith only [hAbel.2, h2, h3]⟩

end A165660R2ThetaWeights

namespace OMA.R_oeis_a165660_R2

open Finset A165660R2ThetaWeights Real

private theorem buckets_sum_window (p K : ℕ) :
    (∑ k ∈ Icc 1 K, bucketWeight p k) = (window p K : ℝ) := by
  let c := p / (K + 1)
  let Q := primes p \ primes c
  have hq {q : ℕ} : q ∈ Q ↔ c < q ∧ q ≤ p ∧ q.Prime := by
    simp only [Q, mem_sdiff, mem_primes]
    constructor
    · rintro ⟨⟨hle, hp⟩, hn⟩
      exact ⟨lt_of_not_ge fun h => hn ⟨h, hp⟩, hle, hp⟩
    · exact fun ⟨hgt, hle, hp⟩ => ⟨⟨hle, hp⟩, fun h => (not_le_of_gt hgt) h.1⟩
  have maps (q : ℕ) (hqQ : q ∈ Q) : p / q ∈ Icc 1 K := by
    obtain ⟨hc, hle, hqp⟩ := hq.mp hqQ
    refine mem_Icc.mpr ⟨(Nat.le_div_iff_mul_le hqp.pos).mpr (by simpa using hle), ?_⟩
    have hlt := (Nat.div_lt_iff_lt_mul (by omega : 0 < K+1)).mp hc
    have := (Nat.div_lt_iff_lt_mul hqp.pos).mpr (by simpa [Nat.mul_comm] using hlt)
    omega
  have fiber (k : ℕ) (hk : k ∈ Icc 1 K) :
      Q.filter (fun q => p / q = k) = (Ioc (p / (k+1)) (p / k)).filter Nat.Prime := by
    have hk0 : 0 < k := (mem_Icc.mp hk).1
    have hc : c ≤ p / (k+1) := Nat.div_le_div_left (by have := (mem_Icc.mp hk).2; omega) (by omega)
    ext q
    simp only [mem_filter, mem_Ioc, hq]
    have ih (hqp : q.Prime) :
        p / q = k ↔ p / (k + 1) < q ∧ q ≤ p / k := by
      have low : k ≤ p / q ↔ q ≤ p / k := by
        rw [Nat.le_div_iff_mul_le hqp.pos, Nat.le_div_iff_mul_le hk0, Nat.mul_comm k q]
      have high : p / q < k + 1 ↔ p / (k + 1) < q := by
        rw [Nat.div_lt_iff_lt_mul hqp.pos, Nat.div_lt_iff_lt_mul (by omega : 0 < k + 1), Nat.mul_comm k.succ q]
      omega
    constructor
    · rintro ⟨⟨_, _, hp⟩, he⟩
      exact ⟨(ih hp).mp he, hp⟩
    · rintro ⟨⟨hlo, hhi⟩, hp⟩
      exact ⟨⟨hc.trans_lt hlo, hhi.trans (Nat.div_le_self _ _), hp⟩, (ih hp).mpr ⟨hlo, hhi⟩⟩
  have hCast : ((window p K : ℤ) : ℝ) = ∑ q ∈ Q, ((p % q : ℕ) : ℝ) := by
    have h := prime_window_identity p K
    change (∑ q ∈ Q, ((p % q : ℕ) : ℤ)) = window p K at h
    simpa only [Int.cast_sum, Int.cast_natCast] using
      congrArg (fun z : ℤ => (z : ℝ)) h.symm
  rw [hCast, ← sum_fiberwise_of_maps_to maps (fun q => ((p % q : ℕ) : ℝ))]
  apply sum_congr rfl
  intro k hk
  unfold bucketWeight
  simp only [← Nat.cast_add_one, Nat.floor_div_eq_div]
  rw [← fiber k hk]
  apply sum_congr rfl
  intro q hqQ
  have he := (mem_filter.mp hqQ).2
  have hh := (show ((p % q : ℕ) : ℝ) + q * ((p / q : ℕ) : ℝ) = p by
    exact_mod_cast Nat.mod_add_div p q)
  rw [he] at hh
  linarith

end OMA.R_oeis_a165660_R2

namespace A165660R2Signed

open Finset Real MeasureTheory intervalIntegral OMA.R_oeis_a165660_R2 A165660R2ThetaWeights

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

/-- The estimate required for the elementary route to A165660. -/
private abbrev ThetaBand := ∀ t : ℝ, 2000000 ≤ t → |Chebyshev.theta t-t| ≤ t/200

private noncomputable def logRatio (k : ℕ) : ℝ := if k = 1 then 41/40 else 5/4

private noncomputable def coeff (k : ℕ) : ℝ :=
  let r := (k:ℝ)
  let l := 1/(r+1)
  let u := 1/r
  let hi := (1/200:ℝ)
  let lo := (1/200:ℝ)
  (u-l)*(2*l-u) - 2*(hi*(u^2+2*l^2) + lo*(3*r+1)*(u^2-l^2)/2)

private theorem signed_bucket (x : ℝ) (k : ℕ) (hx : 40000000 ≤ x) (hk : k ∈ Icc 1 19)
    (hs : ThetaBand) (ratio : log x / log (x/20) ≤ 5/4)
    (ratioOne : log x / log (3*x/4) ≤ 41/40) :
    x^2 / (2*log x) * min (coeff k) (logRatio k * coeff k) ≤
      3*bucketWeight x k - (P (x/k)-P (x/((k:ℝ)+1))) := by
  let r : ℝ := k
  let l := x/(r+1)
  let u := x/r
  let z := 3*x/(3*r+1)
  let hi := (1/200:ℝ)
  let lo := (1/200:ℝ)
  have hr : 1 ≤ r := by dsimp [r]; exact_mod_cast (mem_Icc.mp hk).1
  have hr' : r ≤ 19 := by dsimp [r]; exact_mod_cast (mem_Icc.mp hk).2
  have hp : 0 < x := by linarith
  have hr0 : 0 < r := by linarith
  have hrd : 0 < 3*r+1 := by positivity
  have hrl : 0 < r+1 := by positivity
  have hxl : x/20 ≤ l := div_le_div_of_nonneg_left hp.le hrl (by linarith)
  have hlz : l ≤ z := by
    dsimp [l,z]; rw [div_le_div_iff₀ hrl hrd]; nlinarith
  have hzu : z ≤ u := by
    dsimp [u,z]; rw [div_le_div_iff₀ hrd hr0]; nlinarith
  have hlu := hlz.trans hzu
  have hux : u ≤ x := div_le_self hp.le hr
  have hl1 : 1 < l := by linarith
  have hlogz : 0 < log z := log_pos (hl1.trans_le hlz)
  have hlogx : 0 < log x := log_pos (by linarith)
  have hloga : 0 < log (x/20) := log_pos (by linarith)
  have leq : (r+1)*l = x := by simp [l, mul_div_cancel₀ _ hrl.ne']
  have ueq : r*u = x := by simp [u, mul_div_cancel₀ _ hr0.ne']
  have zeq : (3*r+1)*z = 3*x := by simp [z, mul_div_cancel₀ _ hrd.ne']
  have lval : 3*x-(3*r+1)*l = 2*l := by linarith only [leq]
  have uval : 3*x-(3*r+1)*u = -u := by linarith only [ueq]
  have hθ (t : ℝ) (ht : t ∈ Set.Icc l u) :
      (1-lo)*t ≤ Chebyshev.theta t ∧ Chebyshev.theta t ≤ (1+hi)*t := by
    have h := abs_le.mp (hs t (by linarith [ht.1]))
    dsimp [lo,hi]
    constructor <;> linarith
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
    calc
      _ = -(u*((1+hi)*u)) - 2*l*((1+hi)*l) +
        (3*r+1)*((1-lo)*((u^2-l^2)/2)) := by ring
      _ ≤ -(u*Chebyshev.theta u) - 2*l*Chebyshev.theta l +
        (3*r+1)*(∫ t in l..u, Chebyshev.theta t) :=
          add_le_add (sub_le_sub (neg_le_neg hU) hL) hIL
      _ = _ := by ring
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
  have hzratio : log x / log z ≤ logRatio k := by
    by_cases hk1 : k = 1
    · subst k
      rw [logRatio, if_pos (show (1:ℕ) = 1 from rfl)]
      simpa only [z,r,Nat.cast_one,mul_one,show (3:ℝ)+1=4 by norm_num] using ratioOne
    · rw [logRatio,if_neg hk1]
      exact (div_le_div_of_nonneg_left hlogx.le hloga
        (log_le_log (by linarith) (hxl.trans hlz))).trans ratio
  have hscale : min (coeff k) (logRatio k * coeff k) ≤ (log x/log z)*coeff k := by
    by_cases hn : 0 ≤ coeff k
    · exact (min_le_left ..).trans (le_mul_of_one_le_left hn hxratio)
    · exact (min_le_right ..).trans (mul_le_mul_of_nonpos_right hzratio (le_of_not_ge hn))
  calc
    _ ≤ x^2/(2*log x)*((log x/log z)*coeff k) :=
      mul_le_mul_of_nonneg_left hscale (by positivity)
    _ = (x^2/2*coeff k)/log z := by field_simp
    _ ≤ _ := (div_le_iff₀ hlogz).mpr hv
set_option maxHeartbeats 1500000 in
private theorem windows (p : ℕ) (hp : 40_000_000 ≤ p) (hs : ThetaBand) :
    sumPrimes p - p < 3*window p 19 ∧ 2*(window p 19 + sumPrimes (p/20)) ≤ sumPrimes p-p := by
  let x : ℝ := p
  let a := x / 20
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
  have a_min : (40_000_000 : ℝ) / 20 ≤ a := div_le_div_of_nonneg_right hx (by norm_num)
  have a_pos : 1 < a := by linarith
  have ex14 : exp 14 < (40_000_000 : ℝ) / 20 := by
    calc
      exp 14 = exp 1 ^ 14 := by rw [← exp_nat_mul]; norm_num
      _ < (68/25 : ℝ) ^ 14 := by
        gcongr
        exact exp_one_lt_d9.trans (by norm_num)
      _ < _ := by norm_num
  have hl_a : 14 < Lₐ := (lt_log_iff_exp_lt (by linarith : 0 < a)).mpr (ex14.trans_le a_min)
  have log20_lo : (2 : ℝ) < log 20 := by
    apply (lt_log_iff_exp_lt (by norm_num : (0:ℝ) < 20)).mpr
    calc
      exp 2 = exp 1 ^ 2 := by rw [← exp_nat_mul]; norm_num
      _ < (3 : ℝ)^2 := by gcongr; exact exp_one_lt_three
      _ < _ := by norm_num
  have log20_hi : log 20 < (7 : ℝ) / 2 := by
    apply (log_lt_iff_lt_exp (by norm_num : (0:ℝ) < 20)).mpr
    exact lt_of_lt_of_le (show (20:ℝ) < ∑ j ∈ range 6, (7/2:ℝ)^j / j.factorial by
        norm_num [sum_range_succ, Nat.factorial])
      (sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 7/2) 6)
  have log_add : L = Lₐ + log 20 := by
    dsimp [L, Lₐ, a]
    rw [log_div hx0.ne' (by norm_num)]
    ring
  have L0 : 16 < L := by linarith
  have aL0 : 0 < Lₐ := by linarith
  have M0 : 0 < M := div_pos (sq_pos_of_pos hx0) (by linarith)
  have ratioBound : scaleFactor < (5:ℝ)/4 := (div_lt_iff₀ aL0).mpr (by linarith)
  have ratioNonneg : 0 ≤ scaleFactor := div_nonneg (by linarith) aL0.le
  have hset : Icc (1:ℕ) 19 = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19} := by decide
  have hax : a ≤ x := div_le_self hx0.le (by norm_num)
  have hxP : P x = (sumPrimes p : ℝ) := by simp [P_eq, x]
  have haP : P a = (sumPrimes (p / 20) : ℝ) := by
    rw [P_eq]
    simp only [a, x, show (20 : ℝ) = ↑(20:ℕ) by norm_num, Nat.floor_div_eq_div]
  have hθ (t : ℝ) (ht : a ≤ t) :
      (1-0.007)*t ≤ Chebyshev.theta t ∧ Chebyshev.theta t ≤ (1+0.007)*t := by
    have h := abs_le.mp (hs t (by linarith))
    constructor <;> linarith
  have haM : a^2 / (2 * Lₐ) = M * scaleFactor / 400 := by
    dsimp [a, M, scaleFactor]
    field_simp [ne_of_gt (show 0 < L by linarith)]
    ring
  have haF : a * (a / log a) = 2*(M * scaleFactor / 400) := by
    rw [← haM]; change _ = 2*(a^2/(2*log a)); ring
  have ht := (P_le_theta (show 4 ≤ a by linarith)).trans
    (mul_le_mul_of_nonneg_left (hθ a le_rfl).2 (by dsimp [Lₐ] at aL0; positivity))
  rw [show a / log a * ((1+0.007)*a) = (1+0.007)*(a*(a/log a)) by ring, haF, haP] at ht
  have hScaled := mul_le_mul_of_nonneg_left ratioBound.le M0.le
  have tail : (sumPrimes (p/20):ℝ) ≤ M*(13/2000) := by linarith only [ht,hScaled,M0]
  have ratioOne : log x / log (3*x/4) ≤ 41/40 := by
    have hg : 14 < log (3*x/4) := hl_a.trans_le
      (log_le_log (by linarith : 0 < a) (by dsimp [a]; linarith))
    have gap : log x = log (3*x/4) + log (4/3) := by
      rw [← log_mul (by positivity) (by norm_num), show 3*x/4*(4/3) = x by ring]
    have hi := log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 4/3)
    exact (div_le_iff₀ (by linarith)).mpr (by linarith)
  have hw := sum_le_sum (s := Icc 1 19) (fun k hk ↦ signed_bucket x k hx hk hs ratioBound.le ratioOne)
  rw [← mul_sum, sum_sub_distrib, ← mul_sum] at hw
  have hWin : (∑ k ∈ Icc (1:ℕ) 19, bucketWeight x k) = (window p 19:ℝ) :=
    buckets_sum_window p 19
  rw [hWin] at hw
  have hc : (∑ k ∈ Icc 1 19, min (coeff k) (logRatio k * coeff k)) ≥ (7/1000:ℝ) := by
    norm_num [hset, coeff, logRatio, sum_insert, min_def]
  have htelescope : (∑ k ∈ Icc (1:ℕ) 19, (P (x/k) - P (x/((k:ℝ)+1)))) = P x - P a := by
    norm_num [hset, sum_insert, a]
    ring
  rw [htelescope, hxP, haP] at hw
  have hcl := mul_le_mul_of_nonneg_left hc M0.le
  change M * _ ≤ _ at hw
  have first : (sumPrimes p : ℝ) - x < 3 * (window p 19 : ℝ) := by
    linarith only [hw, hcl, tail, M0, hx0]
  have hsumLow := prime_mass_lower a_pos hax (fun t ht ↦ hθ t ht.1)
  have pm : (0.993*x^2-1.007*a^2-1.007*((x^2-a^2)/2))/log x = M*(390593/400000) := by
    dsimp [M,L,a]
    ring
  rw [pm, hxP] at hsumLow
  have bound (k : ℕ) (hk : k ∈ Icc 1 19) :
      bucketWeight p k ≤ M * scaleFactor * ((1 + 0.007) * c k + 0.028 * d k) := by
    have k1 : (1 : ℝ) ≤ k := by exact_mod_cast (mem_Icc.mp hk).1
    have k_bound : (k : ℝ) + 1 ≤ 20 := by
      have h : (k : ℝ) ≤ 19 := by exact_mod_cast (mem_Icc.mp hk).2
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
  have cWin : (∑ k ∈ Icc (1:ℕ) 19, ((1+0.007)*c k+0.028*d k)) ≤ (3/8:ℝ) := by
    norm_num [hset,c,d,sum_insert]
  have wUpper : (window p 19 : ℝ) ≤ M*(5/4)*(3/8) := wu.trans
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
  · change (sumPrimes p:ℝ) - (p:ℝ) < 3 * (window p 19 : ℝ) at first
    exact_mod_cast first
  · exact_mod_cast (show 2*((window p 19:ℝ)+(sumPrimes (p/20):ℝ)) ≤ (sumPrimes p:ℝ)-p by
      change _ ≤ (sumPrimes p:ℝ)-x
      linarith only [wUpper,tail,hsumLow,psmall,M0])

end A165660R2Signed

namespace OMA.R_oeis_a165660_R2

open Finset OMA.S_oeis_a165660 A165660R2Signed

/-- Check the first ten quotient layers through the explicit cutoff. -/
def H1 : Prop :=
  ∀ p : ℕ, p.Prime → 7 ≤ p → p ≤ 40_000_000 →
    sumPrimes p - p < 3 * window p 10 ∧
      2 * (window p 10 + sumPrimes (p / 11)) ≤ sumPrimes p - p

/-- The half-percent theta bound on the closed intermediate interval. -/
def H2 : Prop :=
  ∀ x : ℝ, 2_000_000 ≤ x → x ≤ 450_000_000 → |Chebyshev.theta x - x| ≤ x / 200

/-- The half-percent theta bound on the unbounded interval. -/
def H3 : Prop :=
  ∀ x : ℝ, 450_000_000 ≤ x → |Chebyshev.theta x - x| ≤ x / 200

theorem main : H1 → H2 → H3 → type_of% @OMA.S_oeis_a165660.main := by
  intro finite mid tail
  have band : ThetaBand := by
    intro x hx
    rcases le_total x 450_000_000 with below | above
    · exact mid x hx below
    · exact tail x above
  intro n hn hn2
  have hPos : (0 : ℚ) < R n := by exact_mod_cast remainder_pos n hn
  by_cases h1 : n = 1
  · subst n
    norm_num [S,R]
  have hn3 : 3 ≤ n := by omega
  let p := Nat.nth Nat.Prime n
  have hp : p.Prime := Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime n
  have hp7 : 7 ≤ p := by
    rw [← Nat.nth_prime_three_eq_seven]
    exact Nat.nth_monotone Nat.infinite_setOfPred_prime hn3
  have hs := sequence_as_prime_sum n
  have hr := sequence_as_remainders n
  change (R n : ℤ) = ∑ q ∈ primes p, ((p % q : ℕ) : ℤ) at hr
  change (S n : ℤ) = sumPrimes p - p at hs
  have combine (k : ℕ) (h : sumPrimes p-p < 3*window p k ∧
      2*(window p k+sumPrimes (p/(k+1))) ≤ sumPrimes p-p) :
      2*(R n:ℤ) ≤ S n ∧ (S n:ℤ) < 3*R n := by
    have H := prime_remainders_bounded p k
    change window p k ≤ (∑ q ∈ primes p, ((p % q : ℕ) : ℤ)) ∧
      (∑ q ∈ primes p, ((p % q : ℕ) : ℤ)) ≤ window p k + sumPrimes (p/(k+1)) at H
    omega
  have H : 2*(R n:ℤ) ≤ S n ∧ (S n:ℤ) < 3*R n := by
    by_cases hc : p ≤ 40000000
    · exact combine 10 (finite p hp hp7 hc)
    · exact combine 19 (windows p (by omega) band)
  exact ⟨(le_div_iff₀ hPos).mpr (by exact_mod_cast H.1),
    (div_lt_iff₀ hPos).mpr (by exact_mod_cast H.2)⟩

end OMA.R_oeis_a165660_R2
