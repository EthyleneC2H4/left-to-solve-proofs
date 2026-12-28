import OMAReductions.R_OeisA135508_conjecture_R3

/-! Follow-up to review #181059. All references to H2 and H3 use the imported definitions. -/

namespace A135508Review

open OeisA135508 OMA.R_OeisA135508_conjecture_R3

/-- The common conclusion in R3.H2 and R3.H3. -/
def Witness (m : ℕ) : Prop :=
  ∃ q s : ℕ, q.Prime ∧ q ∣ m ∧ s.Prime ∧ s < m ∧ ¬ (s - 2).Prime ∧ q ∣ s + 2

private theorem noWitnessAt {m : ℕ} (hm : m = 9 ∨ m = 21 ∨ m = 27) : ¬ Witness m := by
  rintro ⟨q, s, hq, hd, hs, hlt, hgap, hsum⟩
  have hpos : 0 < m := by omega
  have hle := Nat.le_of_dvd hpos hd
  have exclude : ∀ q < 28, ∀ s < m,
      ¬ (Nat.Prime q ∧ q ∣ m ∧ Nat.Prime s ∧ ¬ (s - 2).Prime ∧ q ∣ s + 2) := by
    rcases hm with rfl | rfl | rfl <;> decide
  exact exclude q (by omega) s hlt ⟨hq, hd, hs, hgap, hsum⟩

/-- An exact classification for the small least factors, with no upper bound on m. -/
theorem smallMinFacFailures {m : ℕ} (h5 : 5 ≤ m) (hp : (m + 2).Prime) (hmin : m.minFac < 5) :
    ¬ Witness m ↔ m = 9 ∨ m = 21 ∨ m = 27 := by
  refine ⟨?_, noWitnessAt⟩
  intro hno
  have hq := Nat.minFac_prime (by omega : m ≠ 1)
  have hd := Nat.minFac_dvd m
  have h23 : m.minFac = 2 ∨ m.minFac = 3 := by
    have := hq.two_le
    have h4 : m.minFac ≠ 4 := fun e ↦ (by decide : ¬ Nat.Prime 4) (e ▸ hq)
    omega
  rcases h23 with h | h <;> rw [h] at hd
  · exact (hno ⟨2, 2, by decide, hd, by decide, by omega, by decide, by decide⟩).elim
  by_cases h37 : 37 < m
  · exact (hno ⟨3, 37, by decide, hd, by decide, h37, by decide, by decide⟩).elim
  have short : ∀ n < 38, ¬ (5 ≤ n ∧ 3 ∣ n ∧ (n + 2).Prime ∧
      n ≠ 9 ∧ n ≠ 15 ∧ n ≠ 21 ∧ n ≠ 27) := by decide
  have h15 : m ≠ 15 := by
    rintro rfl
    exact hno ⟨5, 3, by decide, by decide, by decide, by decide, by decide, by decide⟩
  by_contra! he
  exact short m (by omega) ⟨h5, hd, hp, he.1, h15, he.2.1, he.2.2⟩

/-- An independent second input refuting the exact two-factor hypothesis. -/
theorem h2At21 : ¬ H2 := by
  intro h
  have hf := (Nat.perm_primeFactorsList_mul (by decide : 3 ≠ 0) (by decide : 7 ≠ 0)).length_eq
  have hlen : (21 : ℕ).primeFactorsList.length ≤ 2 := by
    change (3 * 7 : ℕ).primeFactorsList.length ≤ 2
    rw [hf, Nat.primeFactorsList_prime (by decide : Nat.Prime 3),
      Nat.primeFactorsList_prime (by decide : Nat.Prime 7)]
    decide
  exact noWitnessAt (m := 21) (by decide) (h 21 (by decide) (by decide) (by decide) hlen
    (by norm_num))

/-- The adjacent three-factor hypothesis also fails on its original signature. -/
theorem h3At27 : ¬ H3 := by
  intro h
  have hf : (27 : ℕ).primeFactorsList = [3, 3, 3] :=
    (by decide : Nat.Prime 3).primeFactorsList_pow 3
  exact noWitnessAt (m := 27) (by decide) (h 27 (by decide) (by decide) (by simp [hf])
    (by norm_num))

private theorem targetOfDivisor {p d k : ℕ} (hp : p.Prime) (hp5 : 5 ≤ p) (hd : d.Prime)
    (hk : 1 ≤ k) (hle : k ≤ p - 3) (hx : d ∣ x k) (hm : d ∣ p - 2) : a (p - 1) = p := by
  apply target_of_noncoprime hp hp5
  intro hc
  have h := Nat.dvd_gcd (divides_later hk hle hx) hm
  rw [hc.gcd_eq_one] at h
  exact hd.not_dvd_one h

theorem parentOfThree {p : ℕ} (hp : p.Prime) (h7 : 7 ≤ p) (hd : 3 ∣ p - 2) :
    a (p - 1) = p :=
  targetOfDivisor hp (by omega) Nat.prime_three (k := 4) (by decide) (by omega) (by decide) hd

theorem parentAtExceptions : a (11 - 1) = 11 ∧ a (23 - 1) = 23 ∧ a (29 - 1) = 29 := by
  exact ⟨parentOfThree (by decide) (by decide) (by decide),
    parentOfThree (by decide) (by decide) (by decide),
    parentOfThree (by decide) (by decide) (by decide)⟩

/-- For a twin pair ending at q ≥ 11, the lower prime has a predecessor divisible by 3. -/
private theorem threeDvdTwinPredecessor {q : ℕ} (h11 : 11 ≤ q) (hq : q.Prime)
    (hs : (q - 2).Prime) : 3 ∣ q - 2 - 2 := by
  have avoid {t : ℕ} (ht : t.Prime) (h : 3 < t) : ¬ 3 ∣ t := by
    intro hd
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three ht).mp hd
    omega
  have h1 := avoid hq (by omega)
  have h2 := avoid hs (by omega)
  omega

/-- A witness for any m divisible by the upper prime of such a pair. -/
theorem witnessOfTwinDivisor {q m : ℕ} (hm : 0 < m) (hd : q ∣ m) (h11 : 11 ≤ q)
    (hq : q.Prime) (hs : (q - 2).Prime) : Witness m := by
  have hle := Nat.le_of_dvd hm hd
  refine ⟨q, q - 2, hq, hd, hs, by omega, ?_, by simp [Nat.sub_add_cancel (by omega : 2 ≤ q)]⟩
  intro ht
  have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three ht).mp (threeDvdTwinPredecessor h11 hq hs)
  omega

/-- A pointwise family of the parent conjecture, with no search bound or conjectural inputs. -/
theorem parentOfTwinDivisor {p q : ℕ} (hp : p.Prime) (hp5 : 5 ≤ p) (hd : q ∣ p - 2)
    (h11 : 11 ≤ q) (hq : q.Prime) (hs : (q - 2).Prime) : a (p - 1) = p := by
  have hle := Nat.le_of_dvd (by omega : 0 < p - 2) hd
  have ha := parentOfThree hs (by omega) (threeDvdTwinPredecessor h11 hq hs)
  have hstep := x_succ_mul_a (q - 2 - 1) (by omega)
  rw [Nat.sub_add_cancel (by omega : 1 ≤ q - 2), ha, Nat.sub_add_cancel (by omega : 2 ≤ q)] at hstep
  apply targetOfDivisor hp hp5 hq (k := q - 2) (by omega) (by omega) _ hd
  rw [hstep]
  exact dvd_mul_left _ _

/-- Proposed two-factor step, restricted to the branch actually taken by the caller. -/
def H2WithMinFac : Prop :=
  ∀ m : ℕ, 5 ≤ m → ¬ m.Prime → (m + 2).Prime → m.primeFactorsList.length ≤ 2 →
    m < m.minFac ^ 4 → 5 ≤ m.minFac → Witness m

/-- The analogous repair to the three-factor step. -/
def H3WithMinFac : Prop :=
  ∀ m : ℕ, 5 ≤ m → (m + 2).Prime → m.primeFactorsList.length = 3 →
    m < m.minFac ^ 4 → 5 ≤ m.minFac → Witness m

/-- The least prime factor of a product of two ordered primes. -/
private theorem minFacPair {q r : ℕ} (hq : q.Prime) (hr : r.Prime) (hle : q ≤ r) :
    (q * r).minFac = q := by
  have h := Nat.minFac_le_of_dvd hq.two_le (dvd_mul_right q r)
  have hp := Nat.minFac_prime (by nlinarith [hq.two_le, hr.two_le] : q * r ≠ 1)
  rcases hp.dvd_mul.mp (Nat.minFac_dvd (q * r)) with hd | hd
  · exact (Nat.prime_dvd_prime_iff_eq hp hq).mp hd
  · have := (Nat.prime_dvd_prime_iff_eq hp hr).mp hd
    omega

/-- A composite with at most two prime factors is an ordered product of two primes. -/
private theorem shortFactorization {m : ℕ} (h5 : 5 ≤ m) (hn : ¬ m.Prime)
    (hlen : m.primeFactorsList.length ≤ 2) :
    ∃ q r, q.Prime ∧ r.Prime ∧ q ≤ r ∧ m = q * r := by
  have prod := Nat.prod_primeFactorsList (by omega : m ≠ 0)
  have primeMem := fun {t : ℕ} (ht : t ∈ m.primeFactorsList) ↦ Nat.prime_of_mem_primeFactorsList ht
  have sorted := Nat.isChain_primeFactorsList m
  cases e : m.primeFactorsList with
  | nil => simp [e] at prod; omega
  | cons q tail =>
    have hq : q.Prime := primeMem (by simp [e])
    cases tail with
    | nil => simp [e] at prod; exact (hn (prod ▸ hq)).elim
    | cons r tail =>
      have hempty : tail = [] := by simpa [e] using hlen
      subst tail
      have hr : r.Prime := primeMem (by simp [e])
      refine ⟨q, r, hq, hr, ?_, ?_⟩
      · simpa [e] using sorted
      · simpa [e] using prod.symm

/-- The two equal factors cannot occur once m has least prime factor at least five. -/
private theorem squarePlusTwo {q : ℕ} (h5 : 5 ≤ q) (hq : q.Prime) : ¬ (q * q + 2).Prime := by
  have h3 : ¬ 3 ∣ q := fun hd ↦ by
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three hq).mp hd
    omega
  have hm : (q * q + 2) % 3 = 0 := by
    rw [Nat.add_mod, Nat.mul_mod]
    rcases (by omega : q % 3 = 1 ∨ q % 3 = 2) with h | h <;> simp [h]
  intro hp
  have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp (Nat.dvd_of_mod_eq_zero hm)
  nlinarith

/-- Remaining pairs after removing small divisors, squares and upper members of twin pairs. -/
def RemainingPairs : Prop :=
  ∀ q r : ℕ, q.Prime → r.Prime → 11 ≤ q → q < r → r < q ^ 3 → (q * r + 2).Prime →
    ¬ (q - 2).Prime → ¬ (r - 2).Prime → Witness (q * r)

/-- An equivalence, including the original fourth-power cutoff in both directions. -/
theorem h2RepairIffRemainingPairs : H2WithMinFac ↔ RemainingPairs := by
  constructor
  · intro h q r hq hr h11 hqr hcut hp _ _
    have hm := minFacPair hq hr hqr.le
    have hf := (Nat.perm_primeFactorsList_mul hq.ne_zero hr.ne_zero).length_eq
    apply h (q * r) (by nlinarith) (Nat.not_prime_mul hq.ne_one hr.ne_one) hp
    · simp [hf, Nat.primeFactorsList_prime hq, Nat.primeFactorsList_prime hr]
    · rw [hm, pow_succ, Nat.mul_comm (q ^ 3)]
      exact Nat.mul_lt_mul_of_pos_left hcut hq.pos
    · omega
  · intro h m h5 hn hp hlen hcut hmin
    obtain ⟨q, r, hq, hr, hle, rfl⟩ := shortFactorization h5 hn hlen
    rw [minFacPair hq hr hle] at hmin hcut
    by_cases hq5 : q = 5
    · subst q
      exact ⟨5, 3, by decide, dvd_mul_right _ _, by decide, by omega, by decide, by decide⟩
    by_cases hq7 : q = 7
    · subst q
      exact ⟨7, 47, by decide, dvd_mul_right _ _, by decide, by omega, by decide, by decide⟩
    have h11 : 11 ≤ q := by
      have good : ∀ n < 11, ¬ (Nat.Prime n ∧ 5 ≤ n ∧ n ≠ 5 ∧ n ≠ 7) := by decide
      by_contra! hlt
      exact good q hlt ⟨hq, hmin, hq5, hq7⟩
    by_cases htq : (q - 2).Prime
    · exact witnessOfTwinDivisor (by omega) (dvd_mul_right q r) h11 hq htq
    by_cases htr : (r - 2).Prime
    · exact witnessOfTwinDivisor (by omega) (dvd_mul_left r q) (by omega) hr htr
    have hne : q ≠ r := by
      rintro rfl
      exact squarePlusTwo hmin hq hp
    rw [pow_succ, Nat.mul_comm (q ^ 3)] at hcut
    exact h q r hq hr h11 (by omega) (Nat.lt_of_mul_lt_mul_left hcut) hp htq htr

/-- Adapted from upstream R3.main. Both short branches now pass the established least-factor bound. -/
theorem repairedReduction (quartic : H1) (twoFactors : H2WithMinFac) (threeFactors : H3WithMinFac) :
    type_of% @OeisA135508.conjecture := by
  intro p
  induction p using Nat.strong_induction_on with
  | h p earlier =>
    intro hp hnot
    by_cases hp5 : 5 ≤ p
    · have hpne5 : p ≠ 5 := fun h => by subst p; exact hnot (by decide)
      have hpne6 : p ≠ 6 := fun h => by subst p; exact (by decide : ¬ Nat.Prime 6) hp
      have hp7 : 7 ≤ p := by omega
      let m := p - 2
      have hm5 : 5 ≤ m := by dsimp [m]; omega
      have hmplus : m + 2 = p := by dsimp [m]; omega
      have hmPrev : m - 1 = p - 3 := by dsimp [m]; omega
      have hmprime : (m + 2).Prime := hmplus.symm ▸ hp
      apply target_of_noncoprime hp hp5
      change ¬ Nat.Coprime (x (p - 3)) m
      rw [← hmPrev]
      intro coprime
      have exclude {q : ℕ} (hq : q.Prime) (hqm : q ∣ m) (hqx : q ∣ x (m - 1)) : False := by
        have hd := Nat.dvd_gcd hqx hqm
        rw [coprime.gcd_eq_one] at hd
        exact hq.not_dvd_one hd
      have exclude_witness {q s : ℕ} (hq : q.Prime) (hqm : q ∣ m)
          (hs : s.Prime) (hsm : s < m) (hsnot : ¬ (s - 2).Prime) (hqs : q ∣ s + 2) : False := by
        have hs2 := hs.two_le
        have ha := earlier s (by omega) hs hsnot
        have hsFactor := x_succ_mul_a (s - 1) (by omega)
        rw [Nat.sub_add_cancel hs.one_le, ha] at hsFactor
        have hsEntry : q ∣ x s := by
          rw [hsFactor]
          exact dvd_mul_of_dvd_right hqs _
        exact exclude hq hqm (divides_later (by omega) (by omega) hsEntry)
      let q := m.minFac
      have hq : q.Prime := Nat.minFac_prime (by omega : m ≠ 1)
      have hqm : q ∣ m := Nat.minFac_dvd m
      have hq5 : 5 ≤ q := by
        by_contra! hsmall
        have hq2 := hq.two_le
        have hq4 : q ≠ 4 := fun he => by rw [he] at hq; exact (by decide : ¬ Nat.Prime 4) hq
        have h23 : q = 2 ∨ q = 3 := by omega
        apply exclude hq hqm
        apply divides_later (m := 4) (by decide) (by omega)
        rcases h23 with he | he <;> rw [he] <;> decide
      by_cases hlarge : q^4 ≤ m
      · obtain ⟨s, hs, hs5, hsmod, hsmall, hqs⟩ := quartic q hq hq5
        have hsnot : ¬ (s - 2).Prime := by
          intro ht
          have hd : 3 ∣ s - 2 := Nat.dvd_of_mod_eq_zero (by omega)
          have he := (Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 3) ht).mp hd
          omega
        exact exclude_witness hq hqm hs (hsmall.trans_le hlarge) hsnot hqs
      · have hsmall : m < q^4 := Nat.lt_of_not_ge hlarge
        have hpow : q ^ m.primeFactorsList.length ≤ m := by
          calc
            q ^ m.primeFactorsList.length ≤ m.primeFactorsList.prod :=
              List.pow_card_le_prod _ _ fun t ht =>
                Nat.minFac_le_of_dvd (Nat.prime_of_mem_primeFactorsList ht).two_le
                  (Nat.dvd_of_mem_primeFactorsList ht)
            _ = m := Nat.prod_primeFactorsList (by omega)
        have hlen : m.primeFactorsList.length < 4 := by
          by_contra! ht
          exact hlarge ((pow_le_pow_right₀ hq.one_le ht).trans hpow)
        by_cases htwo : m.primeFactorsList.length ≤ 2
        · obtain ⟨d, s, hd, hdm, hs, hsm, hsnot, hds⟩ :=
            twoFactors m hm5 hnot hmprime htwo hsmall hq5
          exact exclude_witness hd hdm hs hsm hsnot hds
        · obtain ⟨d, s, hd, hdm, hs, hsm, hsnot, hds⟩ :=
            threeFactors m hm5 hmprime (by omega) hsmall hq5
          exact exclude_witness hd hdm hs hsm hsnot hds
    · have hpne4 : p ≠ 4 := fun h => by subst p; exact (by decide : ¬ Nat.Prime 4) hp
      have h : p = 2 ∨ p = 3 := by have := hp.two_le; omega
      rcases h with rfl | rfl <;> decide

/-- Search one residue class via its multipliers. The endpoint is excluded. -/
def EarlierMultiple (d bound : ℕ) : Prop :=
  ∃ k : ℕ, 0 < k ∧ k < bound ∧ (d * k - 2).Prime ∧ ¬ (d * k - 2 - 2).Prime

private theorem predecessorComposite {m : ℕ} (h : 7 ≤ m) (hp : (m + 2).Prime) (hd : ¬ 3 ∣ m) :
    ¬ (m - 2).Prime := by
  have avoid {t : ℕ} (ht : t.Prime) (hlt : 3 < t) : ¬ 3 ∣ t := by
    intro h3
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three ht).mp h3
    omega
  have hplus := avoid hp (by omega)
  intro ht
  have hminus := avoid ht (by omega)
  omega

/-- A precise arithmetic test for a semiprime input. The coefficient of the other prime
is a strict upper bound because m − 2 is composite whenever m + 2 is prime in this branch. -/
theorem witnessIffEarlierMultiple {q r : ℕ} (hq : q.Prime) (hr : r.Prime)
    (hq5 : 5 ≤ q) (hr5 : 5 ≤ r) (hp : (q * r + 2).Prime) :
    Witness (q * r) ↔ EarlierMultiple q r ∨ EarlierMultiple r q := by
  have h7 : 7 ≤ q * r := by nlinarith
  have h3 : ¬ 3 ∣ q * r := by
    intro hd
    rcases Nat.prime_three.dvd_mul.mp hd with h | h
    · have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three hq).mp h
      omega
    · have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three hr).mp h
      omega
  have forward {d b s : ℕ} (hd : 5 ≤ d) (he : d * b = q * r) (hs : s.Prime) (hlt : s < q * r)
      (hn : ¬ (s - 2).Prime) (hdiv : d ∣ s + 2) : EarlierMultiple d b := by
    obtain ⟨k, hk⟩ := hdiv
    have hkpos : 0 < k := by by_contra! hz; simp [Nat.eq_zero_of_le_zero hz] at hk
    have hkb : k < b := by
      by_contra! hle
      rcases Nat.eq_or_lt_of_le hle with eq | gt
      · subst k
        exact predecessorComposite h7 hp h3 (by simpa [← he, ← hk] using hs)
      · have hbig := Nat.mul_le_mul_left d (show b + 1 ≤ k by omega)
        rw [Nat.mul_add, Nat.mul_one, he] at hbig
        omega
    exact ⟨k, hkpos, hkb, by simpa [← hk] using hs, by simpa [← hk] using hn⟩
  have backward {d b : ℕ} (hprime : d.Prime) (hd : 5 ≤ d) (he : d * b = q * r)
      (hw : EarlierMultiple d b) : Witness (q * r) := by
    obtain ⟨k, hk, hb, hs, hn⟩ := hw
    have hlt := Nat.mul_lt_mul_of_pos_left hb hprime.pos
    have hpos : 2 ≤ d * k := by nlinarith
    refine ⟨d, d * k - 2, hprime, he ▸ dvd_mul_right d b, hs, by omega, hn, ?_⟩
    rw [Nat.sub_add_cancel hpos]
    exact dvd_mul_right _ _
  constructor
  · rintro ⟨d, s, hd, hdiv, hs, hlt, hn, hds⟩
    rcases hd.dvd_mul.mp hdiv with h | h
    · have e := (Nat.prime_dvd_prime_iff_eq hd hq).mp h
      subst d
      exact Or.inl (forward hq5 rfl hs hlt hn hds)
    · have e := (Nat.prime_dvd_prime_iff_eq hd hr).mp h
      subst d
      exact Or.inr (forward hr5 (Nat.mul_comm r q) hs hlt hn hds)
  · rintro (h | h)
    · exact backward hq hq5 rfl h
    · exact backward hr hr5 (Nat.mul_comm r q) h

/-- Even if both prime factors have composite predecessors, 5q−2 provides a whole family
of verified witnesses. Any composite m with least factor q ≥ 5 is at least q². -/
theorem witnessOfFiveMultiple {m : ℕ} (hm : 5 ≤ m) (hn : ¬ m.Prime) (hq : 5 ≤ m.minFac)
    (hres : m.minFac % 3 = 2) (hs : (5 * m.minFac - 2).Prime) : Witness m := by
  let q := m.minFac
  have hqprime : q.Prime := Nat.minFac_prime (by omega : m ≠ 1)
  have hsq := Nat.minFac_sq_le_self (by omega : 0 < m) hn
  have hmul : 5 * q ≤ q ^ 2 := by change 5 * m.minFac ≤ m.minFac ^ 2; nlinarith
  have hnot : ¬ (5 * q - 2 - 2).Prime := by
    intro ht
    have hd : 3 ∣ 5 * q - 2 - 2 := by dsimp [q]; omega
    have he := (Nat.prime_dvd_prime_iff_eq Nat.prime_three ht).mp hd
    dsimp [q] at he
    omega
  refine ⟨q, 5 * q - 2, hqprime, Nat.minFac_dvd m, hs, ?_, hnot, ?_⟩
  · change 5 * m.minFac - 2 < m
    dsimp [q] at hmul
    omega
  · have hbig : 2 ≤ 5 * q := by dsimp [q]; omega
    rw [Nat.sub_add_cancel hbig]
    exact dvd_mul_left _ _

/-- At every prime p with p−2 divisible by q and greater than 5q−2, the same witness
enters the recurrence unconditionally. -/
theorem parentOfFiveMultiple {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (h5 : 5 ≤ q)
    (hres : q % 3 = 2) (hs : (5 * q - 2).Prime) (hd : q ∣ p - 2) (hlt : 5 * q - 2 < p - 2) :
    a (p - 1) = p := by
  have hs7 : 7 ≤ 5 * q - 2 := by omega
  have h3 : 3 ∣ 5 * q - 2 - 2 := by omega
  have ha := parentOfThree hs hs7 h3
  have hstep := x_succ_mul_a (5 * q - 2 - 1) (by omega)
  rw [Nat.sub_add_cancel (by omega : 1 ≤ 5 * q - 2), ha,
    Nat.sub_add_cancel (by omega : 2 ≤ 5 * q)] at hstep
  apply targetOfDivisor hp (by omega) hq (k := 5 * q - 2) (by omega) (by omega) _ hd
  rw [hstep]
  exact dvd_mul_of_dvd_right (dvd_mul_left q 5) _

/-- The residual pair 11·37 has both lower neighbours composite. The witness is 53. -/
theorem parentAt409 : a (409 - 1) = 409 :=
  parentOfFiveMultiple (p := 409) (q := 11) (by norm_num) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide)

end A135508Review
