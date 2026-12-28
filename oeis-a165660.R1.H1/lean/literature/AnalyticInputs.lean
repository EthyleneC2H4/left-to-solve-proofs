import OMAReductions.R_oeis_a165660_R1

/-!
The two published inequalities used in the analytic part of A165660.
The statements below keep the literature inputs as explicit hypotheses.
-/

namespace A165660Literature

open Real Finset

/-- Sum of the primes at most a real argument, as in Massias and Robin.
The strict upper endpoint of the finite range is one greater than the floor. -/
noncomputable def primeSum (x : ℝ) : ℝ :=
  ∑ p ∈ (range (⌊x⌋₊ + 1)).filter Nat.Prime, (p : ℝ)

/-- Transfer of Dusart (2010), Theorem 5.2, with k = 2 and η = 0.2. -/
theorem theta_input
    (dusart : ∀ x : ℝ, 3_594_641 ≤ x →
      |Chebyshev.theta x - x| ≤ (1/5 : ℝ) * x / (log x)^2) :
    OMA.R_oeis_a165660_R1.H2 := by
  intro x hx
  have hx0 : 0 < x := by linarith
  have he : exp (15 : ℝ) < 40_000_000 / 11 := by
    calc
      exp (15 : ℝ) = (exp 1)^15 := by
        simp [← Real.exp_nat_mul]
      _ ≤ ((68 : ℝ)/25)^15 := by
        gcongr
        linarith [Real.exp_one_lt_d9]
      _ < _ := by norm_num
  have hl : 15 < log x := (Real.lt_log_iff_exp_lt hx0).mpr (he.trans_le hx)
  have hs : (225 : ℝ) ≤ (log x)^2 := by nlinarith [sq_nonneg (log x - 15)]
  have hcoef : (1 / 5 : ℝ) / (log x)^2 ≤ 1 / 1000 := by
    apply (div_le_iff₀ (by linarith : 0 < (log x)^2)).mpr
    linarith
  have h := dusart x (by linarith)
  have herr : |Chebyshev.theta x - x| ≤ x*(1/1000) :=
    h.trans ((show (1/5 : ℝ)*x/(log x)^2 = x*((1/5)/(log x)^2) by ring).le.trans
      (mul_le_mul_of_nonneg_left hcoef hx0.le))
  obtain ⟨hlo,hhi⟩ := abs_le.mp herr
  constructor <;> linarith

/-- Transfer of Massias and Robin (1996), Theorem D, parts (i) and (v). -/
theorem sum_input
    (lower : ∀ x : ℝ, 347 ≤ x → x^2 / (2*log x) ≤ primeSum x)
    (upper : ∀ x : ℝ, 24_281 ≤ x →
      primeSum x ≤ (1 + 3/(5*log x)) * (x^2/(2*log x))) :
    OMA.R_oeis_a165660_R1.H3 := by
  intro x hx
  let z : ℤ := ∑ p ∈ (range (⌊x⌋₊+1)).filter Nat.Prime, (p : ℤ)
  have e : (z : ℝ) = primeSum x := by simp [z, primeSum]
  change x^2 / (2*log x) ≤ (z : ℝ) ∧
    (z : ℝ) ≤ (1 + 3/(5*log x)) * (x^2/(2*log x))
  rw [e]
  exact ⟨lower x (by linarith),upper x (by linarith)⟩

end A165660Literature

#print axioms A165660Literature.theta_input
#print axioms A165660Literature.sum_input
