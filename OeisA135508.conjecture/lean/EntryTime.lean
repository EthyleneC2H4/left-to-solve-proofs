import OMAReductions.R_OeisA135508_conjecture_R3
import OMAReductions.R_OeisA135508_conjecture_R1_H2_R1_H2_R1

/-! Fixed linear deadlines in McEachen's conjecture. The observation that entry times divided
by the modulus are unbounded was recorded by perturbedmuffin on the parent problem.
Here a factorial progression and one previously introduced large divisor per multiplier
give the obstruction. We also realize each delayed modulus as the least factor of actual
inputs to the parent conjecture. -/

namespace A135508EntryTime

open OeisA135508
open OMA.R_OeisA135508_conjecture_R3

private theorem enters {q : ℕ} (hq : q.Prime) (hq5 : 5 ≤ q) :
    ∃ n : ℕ, 1 ≤ n ∧ q ∣ x n := by
  obtain ⟨s, hs, h5, hres, hd⟩ :=
    OMA.R_OeisA135508_conjecture_R1_H2_R1_H2_R1.exists_prime_witness hq hq5
  exact ⟨s, hs.one_le,
    OMA.R_OeisA135508_conjecture_R1_H2_R1.witness_divides_later hs h5 hres hd (le_refl s)⟩

/-- A prime divisor of k·B!−1 exceeds B and is coprime to B!. -/
private theorem factorialDivisor {B k : ℕ} (hB : 3 ≤ B) (hk : 0 < k) :
    ∃ d : ℕ, d.Prime ∧ B < d ∧ ¬ d ∣ B.factorial ∧ k * B.factorial ≡ 1 [MOD d] := by
  let L := B.factorial
  have hL : 3 ≤ L := hB.trans (Nat.self_le_factorial B)
  have hkl : 3 ≤ k * L := by nlinarith
  let d := (k * L - 1).minFac
  have hp : d.Prime := Nat.minFac_prime (by omega)
  have hm : k * L ≡ 1 [MOD d] :=
    ((Nat.modEq_iff_dvd' (by omega : 1 ≤ k * L)).2 (Nat.minFac_dvd _)).symm
  have hnd : ¬ d ∣ L := by
    intro h
    exact hp.not_dvd_one ((hm.dvd_iff (dvd_refl d)).mp (dvd_mul_of_dvd_right h k))
  have hbig : B < d := by
    by_contra! h
    exact hnd (Nat.dvd_factorial hp.pos h)
  exact ⟨d, hp, hbig, hnd, hm⟩

/-- On this progression each of the first K positive multiples of q minus two has a
large prime divisor which is already present before q−3. -/
private theorem blockedMultipliers (K B T : ℕ) (hB : 5 ≤ B) :
    ∃ q N : ℕ, q.Prime ∧ T < q ∧ N + 5 < q ∧ 1 ≤ N ∧
      ∀ k : ℕ, 0 < k → k ≤ K → ∃ d : ℕ, B < d ∧ d ∣ x N ∧ d ∣ q * k - 2 := by
  classical
  have chooseD (i : Fin K) := factorialDivisor (B := B) (k := i.val + 1) (by omega) (by omega)
  choose d hprime hbig hnot hres using chooseD
  have chooseT (i : Fin K) := enters (hprime i) (by have := hbig i; omega)
  choose t ht hstock using chooseT
  let N := 1 + ∑ i : Fin K, t i
  let D := ∏ i : Fin K, d i
  let A := 2 * B.factorial
  have hD : D ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i _ ↦ (hprime i).ne_zero
  have hcop : A.Coprime D := by
    apply Nat.Coprime.prod_right
    intro i _
    apply Nat.Coprime.symm
    apply (hprime i).coprime_iff_not_dvd.mpr
    intro hd
    rcases (hprime i).dvd_mul.mp hd with h | h
    · have := Nat.le_of_dvd (by decide : 0 < 2) h
      have := hbig i
      omega
    · exact hnot i h
  obtain ⟨q, hlarge, hq, hrow⟩ :=
    Nat.forall_exists_prime_gt_and_modEq (max T (N + 5)) hD hcop
  refine ⟨q, N, hq, by omega, by omega, by dsimp [N]; omega, ?_⟩
  intro k hk hkK
  let i : Fin K := ⟨k - 1, by omega⟩
  have hei : i.val + 1 = k := by dsimp [i]; omega
  have htime : t i ≤ N := by
    have hs : t i ≤ ∑ j : Fin K, t j := Finset.single_le_sum
      (f := t) (fun j _ ↦ Nat.zero_le (t j)) (Finset.mem_univ i)
    dsimp [N]; omega
  refine ⟨d i, hbig i, divides_later (ht i) htime (hstock i), ?_⟩
  have hmod := Nat.ModEq.of_dvd (Finset.dvd_prod_of_mem d (Finset.mem_univ i)) hrow
  have hb := (hres i).mul_left 2
  rw [hei] at hb
  have hAk : A * k ≡ 2 [MOD d i] := by
    simpa [A, Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm] using hb
  exact ((hmod.mul_right k).trans hAk).symm.dvd'

/-- A divisor left in the quotient forces every available power of it into the gcd. -/
private theorem powerInGCD {d u v f : ℕ} (hd : d ∣ f) (hv : f * Nat.gcd u v = v) :
    ∀ e : ℕ, d ^ e ∣ u → d ^ e ∣ Nat.gcd u v := by
  intro e
  induction e with
  | zero => simp
  | succ e ih =>
    intro hu
    have hprev := ih ((pow_dvd_pow d (Nat.le_succ e)).trans hu)
    apply Nat.dvd_gcd hu
    have hprod := mul_dvd_mul hd hprev
    rw [hv, ← pow_succ'] at hprod
    exact hprod

/-- If each possible multiplier is blocked by a sufficiently large earlier divisor,
q cannot enter through any step up to Cq, including steps at composite indices. -/
theorem absentOfCover {q N C : ℕ} (hq : q.Prime) (hN : 1 ≤ N) (hlarge : N + 5 < q)
    (block : ∀ k : ℕ, 0 < k → k ≤ C + 1 →
      ∃ d e : ℕ, 2 * C + 5 < d ^ e ∧ d ^ e ∣ x N ∧ d ∣ q * k - 2) :
    ∀ n : ℕ, 1 ≤ n → n ≤ C * q → ¬ q ∣ x n := by
  intro n
  induction n with
  | zero => omega
  | succ n ih =>
    intro _ hbound
    by_cases hn : n = 0
    · subst n
      simpa [x] using hq.not_dvd_one
    have hn1 : 1 ≤ n := by omega
    rw [x_succ_mul_a n hn1, hq.dvd_mul]
    rintro (hold | hnew)
    · exact ih hn1 (by omega) hold
    obtain ⟨k, he⟩ := hnew
    have hk : 0 < k := by by_contra! h; simp [Nat.eq_zero_of_le_zero h] at he
    have ha := a_le n hn1
    have hqa : q ≤ a n + 2 := by
      rw [he]
      exact Nat.le_mul_of_pos_right _ hk
    have hk' : k ≤ C + 1 := by
      by_contra! h
      have := Nat.mul_le_mul_left q (show C + 2 ≤ k by omega)
      nlinarith
    obtain ⟨d, e, hd, hx, hda⟩ := block k hk hk'
    rw [← he, Nat.add_sub_cancel] at hda
    have hnx := divides_later hN (show N ≤ n by omega) hx
    let g := Nat.gcd (x n) (n + 1)
    have hg : 0 < g := Nat.gcd_pos_of_pos_right _ (by omega)
    have hprod : a n * g = n + 1 := by
      rw [a_eq_div_gcd n hn1]
      exact Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
    have hdg : d ^ e ∣ g := powerInGCD hda hprod e hnx
    have hgd := Nat.le_of_dvd hg hdg
    have h1 := Nat.mul_le_mul_left C (show q ≤ 2 * a n by omega)
    have h2 := Nat.mul_lt_mul_of_pos_right (show 2 * C < g by omega) (show 0 < a n by omega)
    nlinarith only [hprod, hbound, h1, h2]

/-- For every proposed constant and every lower bound there is a prime absent throughout
the whole positive prefix up to Cq, although it ultimately divides the sequence. -/
theorem arbitrarilyLateEntry (C T : ℕ) :
    ∃ q : ℕ, q.Prime ∧ T < q ∧ 5 ≤ q ∧
      (∀ n : ℕ, 1 ≤ n → n ≤ C * q → ¬ q ∣ x n) ∧ (∃ n : ℕ, 1 ≤ n ∧ q ∣ x n) := by
  obtain ⟨q, N, hq, hT, hl, hN, hb⟩ := blockedMultipliers (C + 1) (2 * C + 5) T (by omega)
  refine ⟨q, hq, hT, by omega, absentOfCover hq hN hl ?_, enters hq (by omega)⟩
  intro k hk hkK
  obtain ⟨d, hd, hx, hda⟩ := hb k hk hkK
  exact ⟨d, 1, by simpa using hd, by simpa using hx, hda⟩

/-- Every odd prime q ≥ 5 occurs exactly once as the least factor of p−2 for
arbitrarily large admissible primes p at which the registered conclusion holds. -/
theorem parentAtLeastFactor {q : ℕ} (hq : q.Prime) (h5 : 5 ≤ q) (T : ℕ) :
    ∃ p > T, p.Prime ∧ ¬ (p - 2).Prime ∧ (p - 2).minFac = q ∧
      ¬ q ^ 2 ∣ p - 2 ∧ a (p - 1) = p := by
  let F := (q - 1).factorial
  have hc : q.Coprime F := hq.coprime_iff_not_dvd.mpr (by
    change ¬ q ∣ (q - 1).factorial
    rw [hq.dvd_factorial]
    omega)
  let b := Nat.chineseRemainder (hc.pow_left 2) (q + 2) 1
  have bq : (b : ℕ) ≡ q + 2 [MOD q ^ 2] := b.property.1
  have bF : (b : ℕ) ≡ 1 [MOD F] := b.property.2
  have hplus : (q + 2).Coprime q := (hq.coprime_iff_not_dvd.mpr (by
    intro h
    have := (Nat.dvd_add_iff_right (dvd_refl q)).mpr h
    have := Nat.le_of_dvd (by decide : 0 < 2) this
    omega)).symm
  have cbq : (b : ℕ).Coprime (q ^ 2) := bq.gcd_eq.trans (hplus.pow_right 2).gcd_eq_one
  have cbF : (b : ℕ).Coprime F := bF.gcd_eq.trans (Nat.gcd_one_left _)
  obtain ⟨E, hE⟩ :=
    OMA.R_OeisA135508_conjecture_R1_H2_R1_H2_R1.eventually_in_progression hq h5
  have hpos : 0 < F := Nat.factorial_pos _
  obtain ⟨p, hP, hp, hrow⟩ := Nat.forall_exists_prime_gt_and_modEq (max T (max E (q + 2)))
    (q := q ^ 2 * F) (a := (b : ℕ)) (by positivity) (Nat.coprime_mul_iff_right.mpr ⟨cbq, cbF⟩)
  have rowq := (hrow.of_mul_right F).trans bq
  have rowF := (hrow.of_mul_left (q ^ 2)).trans bF
  have he : p - 2 + 2 = p := by omega
  have hm : p - 2 ≡ q [MOD q ^ 2] := Nat.ModEq.add_right_cancel' 2 (by simpa [he] using rowq)
  have hqq : q ∣ q ^ 2 := by simp [pow_two]
  have hd := (hm.dvd_iff hqq).mpr (dvd_refl q)
  have hleast := Nat.minFac_le_of_dvd hq.two_le hd
  have hge : q ≤ (p - 2).minFac := by
    by_contra! hlt
    let d := (p - 2).minFac
    have hdprime : d.Prime := Nat.minFac_prime (by omega)
    have hdF : d ∣ F := Nat.dvd_factorial hdprime.pos (by dsimp [d]; omega)
    have hd1 : d ∣ p - 1 := (rowF.of_dvd hdF).symm.dvd'
    have hd2 : d ∣ p - 2 := Nat.minFac_dvd _
    have hdiff := Nat.dvd_sub hd1 hd2
    rw [show p - 1 - (p - 2) = 1 by omega] at hdiff
    exact hdprime.not_dvd_one hdiff
  have hcomp : ¬ (p - 2).Prime := by
    intro ht
    have := (Nat.prime_dvd_prime_iff_eq hq ht).mp hd
    omega
  have hsimple : ¬ q ^ 2 ∣ p - 2 := by
    intro h
    have hh := Nat.le_of_dvd hq.pos ((hm.dvd_iff (dvd_refl _)).mp h)
    nlinarith
  have hrow2 : p ≡ 2 [MOD q] := by
    rw [← he]
    simpa using hd.modEq_zero_nat.add_right 2
  exact ⟨p, by omega, hp, hcomp, by omega, hsimple, hE p hp (by omega) hrow2⟩

/-- The obstruction to a linear entry bound persists among least factors of genuine inputs,
each occurring to exponent one. Every p supplied here satisfies McEachen's conclusion. -/
theorem lateLeastFactorsOfInputs (C T : ℕ) :
    ∃ q > T, q.Prime ∧ (∀ n : ℕ, 1 ≤ n → n ≤ C * q → ¬ q ∣ x n) ∧
      ∀ U : ℕ, ∃ p > U, p.Prime ∧ ¬ (p - 2).Prime ∧ (p - 2).minFac = q ∧
        ¬ q ^ 2 ∣ p - 2 ∧ a (p - 1) = p := by
  obtain ⟨q, hq, hT, h5, hlate, _⟩ := arbitrarilyLateEntry C T
  exact ⟨q, hT, hq, hlate, parentAtLeastFactor hq h5⟩

/-- A prime witness below q^(5/3) covers the row up to the indicated factor ratio. -/
theorem parentOfPowerWitness {p q s : ℕ} (hp : p.Prime) (hq : q.Prime) (hd : q ∣ p - 2)
    (hs : s.Prime) (h5 : 5 < s) (hr : s % 3 = 2) (hqs : q ∣ s + 2)
    (hpow : s ^ 3 < q ^ 5) (hsize : q ^ 5 ≤ (p - 2) ^ 3) : a (p - 1) = p := by
  have hlt : s < p - 2 := by
    by_contra! hh
    exact (hpow.trans_le hsize).not_ge (Nat.pow_le_pow_left hh 3)
  exact OMA.R_OeisA135508_conjecture_R1_H2_R1_H2_R1.value_after_witness
    hq.one_lt hs h5 hr hqs hp hd (by omega)

/-- In particular every admissible input with this least factor is covered. -/
theorem parentOfLeastPowerWitness {p q s : ℕ} (hp : p.Prime) (hn : ¬ (p - 2).Prime)
    (hq : q.Prime) (he : (p - 2).minFac = q) (hs : s.Prime) (h5 : 5 < s) (hr : s % 3 = 2)
    (hqs : q ∣ s + 2) (hpow : s ^ 3 < q ^ 5) : a (p - 1) = p := by
  by_cases h2 : p = 2
  · subst p
    decide
  have hp2 := hp.two_le
  have hsq := Nat.minFac_sq_le_self (by omega : 0 < p - 2) hn
  rw [he] at hsq
  apply parentOfPowerWitness hp hq (he ▸ Nat.minFac_dvd (p - 2)) hs h5 hr hqs hpow
  calc
    q ^ 5 ≤ q ^ 6 := pow_le_pow_right₀ hq.one_le (by decide)
    _ = (q ^ 2) ^ 3 := by ring
    _ ≤ (p - 2) ^ 3 := Nat.pow_le_pow_left hsq 3

end A135508EntryTime
