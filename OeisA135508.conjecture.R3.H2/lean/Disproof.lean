import OMAReductions.R_OeisA135508_conjecture_R3

/-! A counterexample to step H2. For `m = 9` the only prime divisor is 3.
Among the primes below 9, only 7 becomes divisible by 3 after adding 2,
and subtracting 2 from 7 gives the prime 5. -/

theorem OMA.disproof : ¬ (OMA.R_OeisA135508_conjecture_R3.H2) := by
  intro h
  have factors : (9 : ℕ).primeFactorsList = [3, 3] :=
    (by decide : Nat.Prime 3).primeFactorsList_pow 2
  obtain ⟨q, s, hq, hdiv, hs, hlt, hgap, hsum⟩ :=
    h 9 (by decide) (by decide) (by decide) (by simp [factors]) (by norm_num)
  have hqmem := (Nat.mem_primeFactorsList (by decide : 9 ≠ 0)).2 ⟨hq, hdiv⟩
  have hq3 : q = 3 := by simpa [factors] using hqmem
  subst q
  have smallPrimes : ∀ t < 9, Nat.Prime t → t = 2 ∨ t = 3 ∨ t = 5 ∨ t = 7 := by decide
  have hs7 : s = 7 := by
    rcases smallPrimes s hlt hs with h | h | h | h <;> omega
  subst s
  exact hgap (by decide)
