import OMAStatements.S_oeis_a276069

/-! Partial results for A276069. The conjecture in the imported statement is never invoked. -/
namespace A276069

open OMA.S_oeis_a276069

def listed : List ℕ := [1,2,16,26,64,97,107,122,146,167,194,391,451,496,707,856,958]

/-- Trial divisors run only through the integer square root. -/
private def isPrime (p : ℕ) : Bool :=
  decide (2 ≤ p) && (List.range' 2 (p.sqrt-1)).all (fun d => decide (¬ d ∣ p))

private theorem isPrime_iff (p : ℕ) : isPrime p = true ↔ p.Prime := by
  simp only [isPrime, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true]
  constructor
  · rintro ⟨h, hc⟩
    by_contra hn
    have hs : p.minFac ≤ p.sqrt := Nat.le_sqrt.mpr (by
      simpa [pow_two] using Nat.minFac_sq_le_self (by omega) hn)
    have hd := (Nat.minFac_prime (show p ≠ 1 by omega)).two_le
    exact hc _ (List.mem_range'.2 ⟨p.minFac-2, by omega, by omega⟩) (Nat.minFac_dvd p)
  · intro hp
    refine ⟨hp.two_le, ?_⟩
    intro d hd hdvd
    obtain ⟨j,hj,rfl⟩ := List.mem_range'.1 hd
    have hs : p.sqrt < p := Nat.sqrt_lt_self hp.one_lt
    rcases (Nat.dvd_prime hp).1 hdvd with hh | hh <;> omega

private def eligible (p : ℕ) : Bool :=
  isPrime p && isPrime (2 * 3 ^ Nat.log 3 (2 * p - 1) - p)

private theorem eligible_iff (p : ℕ) : eligible p = true ↔ inA274987 p := by
  simp [eligible, inA274987, isPrime_iff]

private theorem exclusionsChecked : listed.all (fun n =>
    (List.range (2*n+1)).all (fun p => !(eligible p && eligible (2*n-p)))) = true := by
  decide +kernel

theorem listed_are_exceptions {n : ℕ} (hn : n ∈ listed) : n ∈ ZeroIndices := by
  refine ⟨?_, ?_⟩
  · have h : listed.all (fun v => decide (0 < v)) = true := by decide
    exact of_decide_eq_true (List.all_eq_true.mp h _ hn)
  · rintro ⟨p,q,hp,hq,hs⟩
    have h := List.all_eq_true.mp (List.all_eq_true.mp exclusionsChecked _ hn) p
      (List.mem_range.mpr (by omega))
    have eq : 2*n-p = q := by omega
    simp [eq, (eligible_iff _).2 hp, (eligible_iff _).2 hq] at h

/-- The largest power of three used in the definition is unchanged by reflection. -/
theorem reflection {p : ℕ} (hp : 0 < p) :
    let k := Nat.log 3 (2*p-1)
    let q := 2*3^k-p
    Nat.log 3 (2*q-1) = k ∧ 2*3^k-q = p := by
  dsimp only
  let k := Nat.log 3 (2*p-1)
  change Nat.log 3 (2*(2*3^k-p)-1) = k ∧ 2*3^k-(2*3^k-p) = p
  have hl := Nat.pow_log_le_self 3 (show 2*p-1 ≠ 0 by omega)
  have hu := Nat.lt_pow_succ_log_self (by decide : 1 < 3) (2*p-1)
  change 3^k ≤ 2*p-1 at hl
  change 2*p-1 < 3^(k+1) at hu
  rw [pow_succ] at hu
  have hodd : Odd (3^k) := (by decide : Odd (3:ℕ)).pow
  obtain ⟨t, ht⟩ := hodd
  constructor
  · apply Nat.log_eq_of_pow_le_of_lt_pow <;> try rw [pow_succ]
    all_goals omega
  · omega

theorem partner_eligible {p : ℕ} (hp : inA274987 p) :
    inA274987 (2*3^(Nat.log 3 (2*p-1))-p) := by
  obtain ⟨h₁,h₂⟩ := reflection hp.1.pos
  exact ⟨hp.2, by rw [h₁, h₂]; exact hp.1⟩

/-- The unrestricted two-prime Goldbach statement follows from the exact conjecture. -/
theorem implies_goldbach (h : type_of% @OMA.S_oeis_a276069.main) (n : ℕ) (hn : 2 ≤ n) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2*n := by
  by_cases hx : n ∈ listed
  · have cert : listed.all (fun v => decide (v < 2) ||
        (List.range (2*v+1)).any (fun p => isPrime p && isPrime (2*v-p))) = true := by
      decide +kernel
    have hc := List.all_eq_true.mp cert _ hx
    simp [show ¬ n < 2 by omega, List.any_eq_true, Bool.and_eq_true, isPrime_iff] at hc
    obtain ⟨p,hp,ha,hb⟩ := hc
    exact ⟨p,2*n-p,ha,hb,by omega⟩
  · have hz : n ∉ ZeroIndices := by
      rw [h]
      simpa [listed] using hx
    have hd : HasDecomposition n := by
      by_contra hh
      exact hz ⟨by omega,hh⟩
    obtain ⟨p,q,hp,hq,he⟩ := hd
    exact ⟨p,q,hp.1,hq.1,he⟩

/-- In particular, every sufficiently large center 3^k must have distinct
    primes on opposite sides, at distance less than half the center. -/
theorem implies_prime_pairs_at_powers (h : type_of% @OMA.S_oeis_a276069.main)
    (k : ℕ) (hk : 7 ≤ k) : ∃ p q : ℕ,
    p.Prime ∧ q.Prime ∧ 3^k < q ∧ p < 3^k ∧ 3^k < 2*p ∧ p+q = 2*3^k := by
  let t := 3^k
  let n := (t+1)/2
  have hlo : 2187 ≤ t := Nat.pow_le_pow_right (by decide : 0 < 3) hk
  have ho : Odd t := (by decide : Odd (3:ℕ)).pow
  obtain ⟨j,hj⟩ := ho
  have hsum : 2*n = t+1 := by dsimp [n]; omega
  have hd : HasDecomposition n := by
    by_contra hx
    have hz : n ∈ ZeroIndices := ⟨by omega,hx⟩
    rw [h] at hz
    simp at hz
    omega
  obtain ⟨a,b,ha,hb,hab⟩ := hd
  have aux (u v : ℕ) (hu : inA274987 u) (hv : inA274987 v) (he : u+v = t+1)
      (hle : v ≤ u) : ∃ p q : ℕ,
      p.Prime ∧ q.Prime ∧ t < q ∧ p < t ∧ t < 2*p ∧ p+q = 2*t := by
    have hv2 := hv.1.two_le
    have hband : Nat.log 3 (2*u-1) = k := by
      apply Nat.log_eq_of_pow_le_of_lt_pow
      · change t ≤ _; omega
      · rw [pow_succ]; change _ < t*3; omega
    have hq := hu.2
    rw [hband] at hq
    exact ⟨u,2*t-u,hu.1,hq,by omega,by omega,by omega,by omega⟩
  rcases le_total b a with hl | hl
  · exact aux a b ha hb (by omega) hl
  · exact aux b a hb ha (by omega) hl

/-- Bitwise union, with a witness for every set bit. -/
private def unionBits (xs : List ℕ) (f : ℕ → ℕ) : ℕ :=
  xs.foldr (fun x rest ↦ f x ||| rest) 0

private theorem union_spec (xs : List ℕ) (f : ℕ → ℕ) (i : ℕ) :
    (unionBits xs f).testBit i = true ↔ ∃ x ∈ xs, (f x).testBit i = true := by
  induction xs with
  | nil => simp [unionBits]
  | cons x xs ih =>
    change ((f x ||| unionBits xs f).testBit i = true) ↔ _
    simp [ih]

/-- Bits at 0, d, ..., (2^t - 1)d, obtained by doubling the progression. -/
private def multiples (d : ℕ) : ℕ → ℕ
  | 0 => 1
  | t + 1 => let a := multiples d t; a ||| (a <<< (d * 2 ^ t))

private theorem multiple_bit (d t j : ℕ) (hj : j < 2 ^ t) :
    (multiples d t).testBit (d * j) = true := by
  induction t generalizing j with
  | zero =>
    have : j = 0 := by simpa using hj
    simp [this, multiples]
  | succ t ih =>
    rw [multiples, Nat.testBit_or, Bool.or_eq_true]
    by_cases h : j < 2 ^ t
    · exact Or.inl (ih j h)
    · right
      have hle : 2 ^ t ≤ j := by omega
      have hsub : j - 2 ^ t < 2 ^ t := by rw [pow_succ] at hj; omega
      simpa [Nat.testBit_shiftLeft, Nat.mul_le_mul_left d hle, ← Nat.mul_sub] using
        (show (multiples d t).testBit (d * (j - 2 ^ t)) = true from ih _ hsub)

private def strike (d : ℕ) : ℕ :=
  multiples d ((524287 / d).log2 + 1) <<< (d * d)

private def fullMask : ℕ := 2 ^ 524288 - 1
private def badBits : ℕ := 3 ||| unionBits (List.range' 2 723) strike
private def primeBits : ℕ := fullMask ^^^ (fullMask &&& badBits)

private theorem prime_of_bit {n : ℕ} (hn : n ≤ 524287) (h : primeBits.testBit n = true) :
    n.Prime := by
  have topBit : fullMask.testBit n = true := by
    rw [fullMask, Nat.testBit_two_pow_sub_one, decide_eq_true_eq]
    omega
  have clean : badBits.testBit n = false := by
    simpa [primeBits, Nat.testBit_xor, topBit] using h
  have hn2 : 2 ≤ n := by
    by_contra! hl
    have lowBit : (3 : ℕ).testBit n = true := by interval_cases n <;> decide
    simp [badBits, lowBit] at clean
  by_contra hnp
  let d := n.minFac
  have hd : 2 ≤ d := (Nat.minFac_prime (by omega : n ≠ 1)).two_le
  have hsq : d ^ 2 ≤ n := Nat.minFac_sq_le_self (by omega) hnp
  have hdmax : d < 725 := by
    by_contra! hh
    have := Nat.mul_self_le_mul_self hh
    nlinarith
  obtain ⟨v, hv⟩ := Nat.minFac_dvd n
  change n = d * v at hv
  have hdv : d ≤ v := by
    rw [pow_two, hv] at hsq
    exact Nat.le_of_mul_le_mul_left hsq (by omega)
  have hv' : v ≤ 524287 / d := (Nat.le_div_iff_mul_le (by omega)).2 (by nlinarith)
  have hj : v - d < 2 ^ ((524287 / d).log2 + 1) :=
    (Nat.sub_le _ _).trans_lt (hv'.trans_lt Nat.lt_log2_self)
  have hs : (strike d).testBit n = true := by
    rw [strike, Nat.testBit_shiftLeft]
    have hdd : d*d ≤ n := by simpa [pow_two] using hsq
    simpa [hdd, hv, ← Nat.mul_sub, Nat.mul_le_mul_left d hdv] using multiple_bit d _ _ hj
  have member : d ∈ List.range' 2 723 :=
    List.mem_range'.2 ⟨d - 2, by omega, by omega⟩
  have hit := (union_spec (List.range' 2 723) strike n).2 ⟨d, member, hs⟩
  simp [badBits, hit] at clean

/-- Reverse a block of 2^k bits. Each recursive call works on only half the data. -/
private def rev : ℕ → ℕ → ℕ
  | 0, x => x % 2
  | k+1, x =>
    let w := 2^k
    (rev k (x % (2^w)) <<< w) ||| rev k (x >>> w)

private theorem rev_spec (k x i : ℕ) :
    (rev k x).testBit i = (decide (i < 2^k) && x.testBit (2^k-1-i)) := by
  induction k generalizing x i with
  | zero =>
    by_cases h : i = 0
    · subst i; change (x % 2^1).testBit 0 = _; simp
    · change (x % 2^1).testBit i = _
      rw [Nat.testBit_mod_two_pow]
      simp [show ¬ i < 1 by omega]
  | succ k ih =>
    have hpos : 0 < 2^k := by positivity
    rw [rev, Nat.testBit_or, Nat.testBit_shiftLeft, ih, ih, Nat.testBit_mod_two_pow,
      Nat.testBit_shiftRight, pow_succ]
    by_cases hl : i < 2^k
    · have h0 : ¬ 2^k ≤ i := by omega
      have hi : i < 2^k*2 := by omega
      have he : 2^k + (2^k-1-i) = 2^k*2-1-i := by omega
      simp [hl,h0,hi,he]
    · by_cases hr : i < 2^k*2
      · have ha : i-2^k < 2^k := by omega
        have hb : 2^k-1-(i-2^k) < 2^k := by omega
        have he : 2^k-1-(i-2^k) = 2^k*2-1-i := by omega
        simp [hl,hr,ha,he ▸ hb,le_of_not_gt hl,he]
      · have ha : ¬ i-2^k < 2^k := by omega
        simp [hl,hr,ha]


private def band (k : ℕ) : ℕ :=
  let t := 3^k
  let lo := (t+1)/2
  let hi := (3*t)/2
  (2^(hi+1)-1) &&& (fullMask ^^^ (2^lo-1)) &&&
    ((rev 19 primeBits) >>> (524287-2*t))

private def goodBits := primeBits &&& unionBits (List.range 12) band

private theorem good_of_bit {p : ℕ} (hp : p ≤ 524287) (h : goodBits.testBit p = true) :
    inA274987 p := by
  simp only [goodBits, Nat.testBit_and, Bool.and_eq_true] at h
  obtain ⟨hprime,hbands⟩ := h
  obtain ⟨k,hk,hb⟩ := (union_spec _ _ _).1 hbands
  have hfull : fullMask.testBit p = true := by
    rw [fullMask, Nat.testBit_two_pow_sub_one, decide_eq_true_eq]
    omega
  simp only [band, Nat.testBit_and, Nat.testBit_xor, hfull, Bool.true_xor,
    Nat.testBit_two_pow_sub_one, Nat.testBit_shiftRight, Bool.and_eq_true,
    Bool.not_eq_true', decide_eq_false_iff_not, decide_eq_true_eq] at hb
  obtain ⟨⟨hu,hl⟩,hr⟩ := hb
  rw [rev_spec, Bool.and_eq_true] at hr
  obtain ⟨_,hr⟩ := hr
  have hmax : ∀ j : Fin 12, 2*3^(j:ℕ) ≤ 524287 := by decide
  have ht := hmax ⟨k,List.mem_range.mp hk⟩
  change 2*3^k ≤ 524287 at ht
  have hp' : p.Prime := prime_of_bit hp hprime
  have hodd : Odd (3^k) := (by decide : Odd (3:ℕ)).pow
  obtain ⟨s,hs⟩ := hodd
  have he : Nat.log 3 (2*p-1) = k := by
    apply Nat.log_eq_of_pow_le_of_lt_pow
    · omega
    · rw [pow_succ]; omega
  refine ⟨hp', ?_⟩
  rw [he]
  apply prime_of_bit (by omega)
  have hj : 2^19-1-(524287-2*3^k+p) = 2*3^k-p := by norm_num; omega
  simpa only [hj] using hr

/-- Translations with at least one new covered sum, selected by an external search.
    Every listed prime and every bit of the union are checked below. -/
private def bases : List ℕ := [3,5,7,11,13,17,23,31,37,53,59,61,73,79,83,89,101,103,109,127,137,139,149,173,179,193,223,229,257,263,293,307,313,337,347,349,359,367,389,397,409,419,439,449,461,467,487,491,521,547,571,577,599,601,619,631,647,661,701,719,739,757,797,811,827,839,857,859,881,887,911,937,967,971,991,997,1009,1019,1039,1049,1061,1069,1091,1103,1117,1123,1153,1171,1187,1193,1237,1291,1307,1373,1447,1471,1487,1523,1531,1571,1583,1597,1607,1621,1663,1667,1697,1741,1753,1783,1823,1831,1871,1901,1907,1933,1951,1993,1997,2003,2017,2027,2063,2081,2087,2131,2137,2153,2161,2213,2221,2237,2243,2287,2293,2311,2347,2357,2371,2377,2381,2423,2441,2467,2473,2503,2543,2551,2591,2621,2633,2677,2707,2711,2753,2767,2777,2791,2803,2843,2851,2887,2903,2927,3001,3067,3083,3137,3181,3187,3203,3221,3251,3257,3271,3319,3331,3373,3389,3433,3461,3491,3499,3571,3583,3631,3643,3659,3691,3701,3709,3719,3779,3803,3881,3919,3923,3989,4013,4019,4073,4079,4093,4111,4153,4159,4229,4259,4261,4273,4283,4339,4391,4409,4423,4441,4481,4493,4513,4523,4549,4621,4679,4691,4703,4759,4793,4831,4889,4903,4931,4943,4951,4999,5011,5021,5113,5171,5189,5281,5381,5419,5431,5441,5449,5479,5483,5501,5519,5563,5581,5623,5641,5689,5711,5801,5839,5869,5879,6043,6053,6079,6121,6131,6163,6211,6299,6329,6343,6421,6449,6551,6553,6569,6701,6733,6761,6763,6823,6911,6971,6991,7001,7079,7219,7243,7331,7541,7559,7591,7933,7951,8171,8329,8389,8431,9011,9421,9463,9479,9883,13999,17207]

private theorem bases_good : bases.all eligible = true := by decide +kernel

private def sums := unionBits bases (fun p => goodBits <<< p)
private def gaps := unionBits (0 :: listed) (fun n => 2^(2*n))

private theorem coverage : ((sums ||| gaps) &&& multiples 2 17) = multiples 2 17 := by
  decide +kernel

/-- The exact exception list on all positive indices strictly below 2^17. -/
theorem classification {n : ℕ} (hn : 0 < n) (hbound : n < 131072) :
    n ∈ ZeroIndices ↔ n ∈ listed := by
  refine ⟨?_, listed_are_exceptions⟩
  intro hz
  have hb := congrArg (fun x : ℕ => x.testBit (2*n)) coverage
  have hpos := multiple_bit 2 17 n (show n < 2^17 from hbound)
  simp only [Nat.testBit_and,Nat.testBit_or,hpos,Bool.and_true,Bool.or_eq_true] at hb
  rcases hb with hs | hg
  · obtain ⟨p,hp,hit⟩ := (union_spec _ _ _).1 hs
    change (goodBits <<< p).testBit (2*n) = true at hit
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hit
    exact False.elim (hz.2 ⟨p,2*n-p,(eligible_iff _).1 (List.all_eq_true.mp bases_good p hp),
      good_of_bit (by omega) hit.2,by omega⟩)
  · obtain ⟨v,hv,b⟩ := (union_spec _ _ _).1 hg
    change (2^(2*v) : ℕ).testBit (2*n) = true at b
    have he : 2*v = 2*n := by simpa [Nat.testBit_two_pow, eq_comm] using b
    have hvn : v = n := by omega
    simpa [hvn,hn.ne'] using hv

/-- Equivalence with the remaining unbounded tail. -/
theorem iff_tail : (type_of% @OMA.S_oeis_a276069.main) ↔
    ∀ n : ℕ, 131072 ≤ n → HasDecomposition n := by
  have small : ∀ n ∈ listed, n < 131072 := by
    have hc : listed.all (fun v => decide (v < 131072)) = true := by decide
    simpa only [List.all_eq_true,decide_eq_true_eq] using hc
  constructor
  · intro h n hn
    by_contra hr
    have hz : n ∈ ZeroIndices := ⟨by omega,hr⟩
    rw [h] at hz
    have hm : n ∈ listed := by simpa [listed] using hz
    exact (Nat.not_lt_of_ge hn) (small n hm)
  · intro tail
    ext n
    have he : n ∈ listed ↔ n ∈ ({1,2,16,26,64,97,107,122,146,167,194,391,451,496,707,856,958} : Set ℕ) := by
      simp [listed]
    rw [← he]
    by_cases hpos : 0 < n
    · by_cases hb : n < 131072
      · exact classification hpos hb
      · exact ⟨fun hx => False.elim (hx.2 (tail n (by omega))),listed_are_exceptions⟩
    · have h0 : n = 0 := by omega
      subst n
      simp [ZeroIndices, listed]

end A276069

#print axioms A276069.iff_tail
#print axioms A276069.listed_are_exceptions
#print axioms A276069.implies_prime_pairs_at_powers
#print axioms A276069.reflection
#print axioms A276069.partner_eligible
#print axioms A276069.implies_goldbach
#print axioms A276069.classification
