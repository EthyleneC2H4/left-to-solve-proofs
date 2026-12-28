import OMAStatements.S_oeis_a276069

/-! Removing any fixed finite set of prime divisors leaves representations of all
large even numbers, with the same reflected partners as in OEIS A276069. -/
namespace A276069Sieve

private def bad (r n t u : ℕ) : Finset (ZMod r) :=
  {0, 2*(t:ZMod r), 2*(n:ZMod r), 2*(n:ZMod r)-2*(u:ZMod r)}

/-- A residue outside the four forbidden classes exists at every prime. -/
private theorem local_class {r : ℕ} (hr : r.Prime) (n t u : ℕ)
    (ht : 3 ∣ t) (hu : 3 ∣ u) : ∃ a : ZMod r, a ∉ bad r n t u := by
  have : NeZero r := ⟨hr.ne_zero⟩
  suffices hc : (bad r n t u).card < r by
    obtain ⟨a,_,ha⟩ := Finset.exists_mem_notMem_of_card_lt_card
      (t := (Finset.univ : Finset (ZMod r))) (by simpa using hc)
    exact ⟨a,ha⟩
  by_cases h2 : r = 2
  · subst r
    have hh : (2 : ZMod 2) = 0 := by decide
    simp [bad, hh]
  by_cases h3 : r = 3
  · subst r
    have ht0 := (ZMod.natCast_eq_zero_iff t 3).2 ht
    have hu0 := (ZMod.natCast_eq_zero_iff u 3).2 hu
    have eq : bad 3 n t u = {0, 2*(n:ZMod 3)} := by ext a; simp [bad,ht0,hu0]
    rw [eq]
    exact lt_of_le_of_lt Finset.card_le_two (by decide)
  have h4 : r ≠ 4 := by rintro rfl; norm_num at hr
  exact lt_of_le_of_lt Finset.card_le_four (by have := hr.two_le; omega)

/-- On any full period of the product, combine the independent residue choices. -/
private theorem in_interval (S : Finset ℕ) (pr : ∀ r ∈ S, Nat.Prime r)
    (L n t u : ℕ) (ht : 3 ∣ t) (hu : 3 ∣ u) :
    ∃ x : ℕ, L ≤ x ∧ x < L + ∏ r ∈ S, r ∧ ∀ r ∈ S, (x:ZMod r) ∉ bad r n t u := by
  classical
  let a (r : ℕ) : ZMod r :=
    if h : r ∈ S then Classical.choose (local_class (pr r h) n t u ht hu) else 0
  let adj (r : ℕ) := (a r - (L : ZMod r)).val
  have hnz : ∀ r ∈ S, id r ≠ 0 := fun r hr => (pr r hr).ne_zero
  have hco : Set.Pairwise (↑S : Set ℕ) (fun i j => (id i).Coprime (id j)) := by
    intro i hi j hj hij
    exact (Nat.coprime_primes (pr i hi) (pr j hj)).mpr hij
  let c := Nat.chineseRemainderOfFinset adj id S hnz hco
  have hlt : c.val < ∏ r ∈ S, r := Nat.chineseRemainderOfFinset_lt_prod adj id hnz hco
  refine ⟨L+c.val, by omega, by omega, ?_⟩
  intro r hr
  have : NeZero r := ⟨(pr r hr).ne_zero⟩
  have he : (c.val : ZMod r) = (adj r : ZMod r) :=
    (ZMod.natCast_eq_natCast_iff _ _ _).2 (c.property r hr)
  have hg : ((L+c.val : ℕ) : ZMod r) = a r := by
    rw [Nat.cast_add, he]
    change (L : ZMod r) + (((a r - (L : ZMod r)).val : ℕ) : ZMod r) = a r
    rw [ZMod.natCast_zmod_val]
    abel
  rw [hg]
  simpa [a,hr] using Classical.choose_spec (local_class (pr r hr) n t u ht hu)

/-- An interval of length 2m sufficiently far out contains m consecutive
integers which use the same positive ternary exponent. -/
private theorem stable_band (a m : ℕ) (hm : 0 < m) (ha : 2*m+3 ≤ a) :
    ∃ l k : ℕ, a ≤ l ∧ l+m ≤ a+2*m ∧ 0 < k ∧
      ∀ z : ℕ, l ≤ z → z < l+m → Nat.log 3 (2*z-1) = k := by
  let k := Nat.log 3 (2*a-1)
  let t := 3^k
  have tl : t ≤ 2*a-1 := Nat.pow_log_le_self _ (by omega)
  have tu : 2*a-1 < t*3 := by
    simpa [t,k,pow_succ] using Nat.lt_pow_succ_log_self (by decide : 1 < 3) (2*a-1)
  have hk : 0 < k := by
    by_contra! hh
    have hk0 : k = 0 := by omega
    have : t = 1 := by simp [t,hk0]
    omega
  by_cases inside : 2*(a+m-1)-1 < t*3
  · refine ⟨a,k,by omega,by omega,hk,?_⟩
    intro z hz hu
    apply Nat.log_eq_of_pow_le_of_lt_pow
    · change t ≤ _; omega
    · rw [pow_succ]; change _ < t*3; omega
  · refine ⟨a+m,k+1,by omega,by omega,by omega,?_⟩
    intro z hz hu
    apply Nat.log_eq_of_pow_le_of_lt_pow
    · rw [pow_succ]; change t*3 ≤ _; omega
    · rw [pow_succ, pow_succ]; change _ < t*3*3; omega

/-- The two numbers tested for primality by A274987 have no divisor in S. -/
def survives (S : Finset ℕ) (x : ℕ) : Prop :=
  ∀ r ∈ S, ¬ r ∣ x ∧ ¬ r ∣ 2*3^(Nat.log 3 (2*x-1))-x

private theorem mirror_ge (x : ℕ) : x ≤ 2*3^(Nat.log 3 (2*x-1)) := by
  have h := Nat.lt_pow_succ_log_self (by decide : 1 < 3) (2*x-1)
  rw [pow_succ] at h
  omega

/-- Uniform in n and in the finite set of sieving primes. -/
theorem survives_every_fixed_sieve (S : Finset ℕ) (pr : ∀ r ∈ S, Nat.Prime r)
    (n : ℕ) (hn : 10*(∏ r ∈ S, r)+10 ≤ n) :
    ∃ x y : ℕ, x+y = 2*n ∧ 1 < x ∧ 1 < y ∧ survives S x ∧ survives S y := by
  let m := ∏ r ∈ S, r
  change 10*m+10 ≤ n at hn
  have hm : 0 < m := Finset.prod_pos fun r hr => (pr r hr).pos
  obtain ⟨l,k,hl,hu,hk,hs⟩ := stable_band n (2*m) (by omega) (by omega)
  let b := 2*n-(l+2*m-1)
  have hb : b+(l+2*m-1) = 2*n := by dsimp [b]; omega
  obtain ⟨v,j,hv,hw,hj,ht⟩ := stable_band b m hm (by omega)
  have div3 (i : ℕ) (hi : 0 < i) : 3 ∣ 3^i := dvd_pow_self _ (by omega)
  obtain ⟨x,hx0,hx1,hx⟩ := in_interval S pr v n (3^j) (3^k) (div3 j hj) (div3 k hk)
  change x < v+m at hx1
  let y := 2*n-x
  have hy : x+y = 2*n := by dsimp [y]; omega
  have jx := ht x hx0 hx1
  have ky := hs y (by omega) (by omega)
  have gx := mirror_ge x
  have gy := mirror_ge y
  rw [jx] at gx
  rw [ky] at gy
  have good (r : ℕ) (hr : r ∈ S) :
      (¬ r ∣ x ∧ ¬ r ∣ 2*3^j-x) ∧ (¬ r ∣ y ∧ ¬ r ∣ 2*3^k-y) := by
    have ex := hx r hr
    simp only [bad,Finset.mem_insert,Finset.mem_singleton,not_or] at ex
    have hxy : (x:ZMod r)+(y:ZMod r) = 2*(n:ZMod r) := by
      simpa only [Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat] using
        congrArg (fun a : ℕ => (a : ZMod r)) hy
    refine ⟨⟨fun h => ex.1 ((ZMod.natCast_eq_zero_iff _ _).2 h), ?_⟩, ⟨?_, ?_⟩⟩
    · intro h
      have e := (ZMod.natCast_eq_zero_iff _ r).2 h
      rw [Nat.cast_sub gx,Nat.cast_mul,Nat.cast_ofNat] at e
      exact ex.2.1 ((sub_eq_zero.mp e).symm)
    · intro h
      have e := (ZMod.natCast_eq_zero_iff _ r).2 h
      exact ex.2.2.1 (by simpa [e] using hxy)
    · intro h
      have e := (ZMod.natCast_eq_zero_iff _ r).2 h
      rw [Nat.cast_sub gy,Nat.cast_mul,Nat.cast_ofNat] at e
      apply ex.2.2.2
      linear_combination hxy + e
  refine ⟨x,y,hy,by omega,by omega,?_,?_⟩
  · intro r hr; rw [jx]; exact (good r hr).1
  · intro r hr; rw [ky]; exact (good r hr).2

/-- The sieving limit itself can grow with the index. For each n ≥ 20,
    all four entries can avoid every prime through floor(log₄((n-10)/10)). -/
theorem survives_growing_sieve (n : ℕ) (hn : 20 ≤ n) :
    let s := Nat.primesLE (Nat.log 4 ((n-10)/10))
    ∃ x y : ℕ, x+y = 2*n ∧ 1 < x ∧ 1 < y ∧ survives s x ∧ survives s y := by
  let b := Nat.log 4 ((n-10)/10)
  apply survives_every_fixed_sieve (Nat.primesLE b) (fun _ h => Nat.prime_of_mem_primesLE h)
  rw [← primorial_eq_prod_primesLE]
  have hp := primorial_le_four_pow b
  have hl : 4^b ≤ (n-10)/10 := Nat.pow_log_le_self _ (by omega)
  omega

end A276069Sieve
#print axioms A276069Sieve.survives_every_fixed_sieve
#print axioms A276069Sieve.survives_growing_sieve
