import OMAReductions.R_OeisA135508_conjecture_R1_H2_R1_H2_R1
import Mathlib

/-! A balanced pair with first multiplier 263. The list version of the Lucas test
is from the imported reduction. Each listed composite has a checked proper divisor.
Candidate generation used SymPy. Lean verifies the certificates independently. -/

namespace A135508Balanced

open OeisA135508

private theorem lucas_of_list {n : ℕ} (g : ZMod n) (fs : List ℕ)
    (product : n-1 = fs.prod) (primes : ∀ f ∈ fs, f.Prime)
    (full : g^(n-1) = 1) (parts : ∀ f ∈ fs, g^((n-1)/f) ≠ 1) : n.Prime := by
  apply lucas_primality n g full
  intro q hq hd
  rw [product] at hd
  obtain ⟨f, mem, factor⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
  obtain rfl := (Nat.prime_dvd_prime_iff_eq hq (primes f mem)).mp factor
  exact parts _ mem

private theorem prime57923 : Nat.Prime 57923 := by
  apply lucas_of_list (2 : ZMod 57923)
    [2, 28961] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl <;> norm_num1
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime340355549 : Nat.Prime 340355549 := by
  apply lucas_of_list (3 : ZMod 340355549)
    [2, 2, 13, 113, 57923] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime57923
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime10210666471 : Nat.Prime 10210666471 := by
  apply lucas_of_list (19 : ZMod 10210666471)
    [2, 3, 5, 340355549] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime340355549
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime128205128209877 : Nat.Prime 128205128209877 := by
  apply lucas_of_list (2 : ZMod 128205128209877)
    [2, 2, 43, 73, 10210666471] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime10210666471
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime10000000000370407 : Nat.Prime 10000000000370407 := by
  apply lucas_of_list (5 : ZMod 10000000000370407)
    [2, 3, 13, 128205128209877] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime128205128209877
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime819724943 : Nat.Prime 819724943 := by
  apply lucas_of_list (5 : ZMod 819724943)
    [2, 19, 151, 373, 383] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl <;> norm_num1
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime10000000000794803 : Nat.Prime 10000000000794803 := by
  apply lucas_of_list (2 : ZMod 10000000000794803)
    [2, 157, 38851, 819724943] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime819724943
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime328726253 : Nat.Prime 328726253 := by
  apply lucas_of_list (2 : ZMod 328726253)
    [2, 2, 29, 271, 10457] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl <;> norm_num1
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime79999 : Nat.Prime 79999 := by
  apply lucas_of_list (3 : ZMod 79999)
    [2, 3, 67, 199] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;> norm_num1
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime6235519 : Nat.Prime 6235519 := by
  apply lucas_of_list (3 : ZMod 6235519)
    [2, 3, 89, 11677] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;> norm_num1
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime2993011706887 : Nat.Prime 2993011706887 := by
  apply lucas_of_list (3 : ZMod 2993011706887)
    [2, 3, 79999, 6235519] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · exact prime79999
    · exact prime6235519
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime3900057480960207789433 : Nat.Prime 3900057480960207789433 := by
  apply lucas_of_list (15 : ZMod 3900057480960207789433)
    [2, 2, 2, 3, 7, 277, 28001, 2993011706887] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime2993011706887
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime100000000011652100000294400594823 : Nat.Prime 100000000011652100000294400594823 := by
  apply lucas_of_list (3 : ZMod 100000000011652100000294400594823)
    [2, 3, 13, 328726253, 3900057480960207789433] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime328726253
    · exact prime3900057480960207789433
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime63823 : Nat.Prime 63823 := by
  apply lucas_of_list (3 : ZMod 63823)
    [2, 3, 11, 967] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;> norm_num1
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime2037485453 : Nat.Prime 2037485453 := by
  apply lucas_of_list (2 : ZMod 2037485453)
    [2, 2, 23, 347, 63823] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime63823
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime2630000000209033187 : Nat.Prime 2630000000209033187 := by
  apply lucas_of_list (2 : ZMod 2630000000209033187)
    [2, 7, 19, 19, 29, 8807, 2037485453] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime2037485453
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime194167 : Nat.Prime 194167 := by
  apply lucas_of_list (6 : ZMod 194167)
    [2, 3, 3, 7, 23, 67] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num1
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime157813 : Nat.Prime 157813 := by
  apply lucas_of_list (2 : ZMod 157813)
    [2, 2, 3, 13151] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;> norm_num1
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime4079781677 : Nat.Prime 4079781677 := by
  apply lucas_of_list (2 : ZMod 4079781677)
    [2, 2, 23, 281, 157813] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime157813
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime399818604347 : Nat.Prime 399818604347 := by
  apply lucas_of_list (2 : ZMod 399818604347)
    [2, 7, 7, 4079781677] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · norm_num1
    · exact prime4079781677
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

private theorem prime2950000000109270063 : Nat.Prime 2950000000109270063 := by
  apply lucas_of_list (5 : ZMod 2950000000109270063)
    [2, 19, 194167, 399818604347] (by decide)
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · exact prime194167
    · exact prime399818604347
  · reduce_mod_char
  · intro f mem
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at mem
    rcases mem with rfl | rfl | rfl | rfl <;>
      reduce_mod_char <;> decide

def q : ℕ := 10000000000370407
def r : ℕ := 10000000000794803
def p : ℕ := 100000000011652100000294400594823
def s : ℕ := 2630000000209033187

theorem input : q.Prime ∧ r.Prime ∧ p.Prime ∧ 11 ≤ q ∧ q < r ∧ r < q ^ 3 ∧
    p = q * r + 2 ∧ ¬ (p - 2).Prime := by
  refine ⟨prime10000000000370407, prime10000000000794803, prime100000000011652100000294400594823,
    by decide, by decide, by decide, by decide, ?_⟩
  rw [show p - 2 = q * r by decide]
  exact Nat.not_prime_mul (by decide) (by decide)

private theorem nonprimeOfTable (d : ℕ) (table : List ℕ)
    (cert : ∀ i < 262, let f := table.getD i 0
      1 < f ∧ f < d * (i + 1) - 2 ∧ f ∣ d * (i + 1) - 2)
    {k : ℕ} (hk : 0 < k) (hsmall : k < 263) : ¬ (d * k - 2).Prime := by
  obtain ⟨hlo, hhi, hd⟩ := cert (k - 1) (by omega)
  rw [Nat.sub_add_cancel hk] at hhi hd
  intro hp
  rcases (Nat.dvd_prime hp).mp hd with h | h <;> omega

private def qDivisors : List ℕ :=
  [5, 2, 17, 2, 3, 2, 11, 2, 41, 2, 3, 2, 19, 2, 13, 2, 3, 2, 7, 2, 5, 2, 3, 2, 1009, 2,
   1205947, 2, 3, 2, 5, 2, 7, 2, 3, 2, 17, 2, 29, 2, 3, 2, 61, 2, 1307, 2, 3, 2, 73, 2, 5,
   2, 3, 2, 43, 2, 23, 2, 3, 2, 5, 2, 1394453, 2, 3, 2, 13, 2, 647, 2, 3, 2, 11, 2, 7, 2, 3,
   2, 383267, 2, 5, 2, 3, 2, 13513, 2, 131, 2, 3, 2, 5, 2, 13, 2, 3, 2, 29, 2, 19753, 2, 3,
   2, 7, 2, 17, 2, 3, 2, 53, 2, 5, 2, 3, 2, 617, 2, 7, 2, 3, 2, 5, 2, 31, 2, 3, 2, 19, 2,
   113, 2, 3, 2, 499, 2, 3217, 2, 3, 2, 11, 2, 5, 2, 3, 2, 7, 2, 641203, 2, 3, 2, 5, 2,
   121607, 2, 3, 2, 59, 2, 7, 2, 3, 2, 37, 2, 19, 2, 3, 2, 12491, 2, 5, 2, 3, 2, 79, 2,
   1613, 2, 3, 2, 5, 2, 11, 2, 3, 2, 7, 2, 109, 2, 3, 2, 181, 2, 23, 2, 3, 2, 1291, 2, 5, 2,
   3, 2, 11, 2, 17, 2, 3, 2, 5, 2, 29, 2, 3, 2, 353, 2, 683, 2, 3, 2, 13, 2, 127, 2, 3, 2,
   7, 2, 5, 2, 3, 2, 4287809, 2, 37, 2, 3, 2, 5, 2, 7, 2, 3, 2, 31, 2, 11, 2, 3, 2, 163, 2,
   41, 2, 3, 2, 223, 2, 5, 2]

private def rDivisors : List ℕ :=
  [3, 2, 41, 2, 7, 2, 3, 2, 5, 2, 13, 2, 3, 2, 57887537, 2, 19, 2, 3, 2, 2501911, 2, 1871,
   2, 3, 2, 3779, 2, 5, 2, 3, 2, 7, 2, 118967837, 2, 3, 2, 5, 2, 1708103, 2, 3, 2, 701, 2,
   7, 2, 3, 2, 37, 2, 11, 2, 3, 2, 23, 2, 5, 2, 3, 2, 13, 2, 239, 2, 3, 2, 5, 2, 181, 2, 3,
   2, 7, 2, 1283, 2, 3, 2, 461, 2, 61253, 2, 3, 2, 37199557, 2, 5, 2, 3, 2, 19, 2, 12613, 2,
   3, 2, 5, 2, 79, 2, 3, 2, 3187, 2, 2186231, 2, 3, 2, 6263, 2, 47, 2, 3, 2, 7, 2, 5, 2, 3,
   2, 1039, 2, 37, 2, 3, 2, 5, 2, 7, 2, 3, 2, 127, 2, 379, 2, 3, 2, 11, 2, 17189, 2, 3, 2,
   7856269, 2, 5, 2, 3, 2, 101, 2, 151, 2, 3, 2, 5, 2, 1063, 2, 3, 2, 17, 2, 13, 2, 3, 2,
   31, 2, 7, 2, 3, 2, 439, 2, 5, 2, 3, 2, 3361, 2, 11, 2, 3, 2, 5, 2, 61, 2, 3, 2, 23, 2,
   73, 2, 3, 2, 7, 2, 650598659, 2, 3, 2, 11, 2, 5, 2, 3, 2, 223, 2, 7, 2, 3, 2, 5, 2, 4597,
   2, 3, 2, 97, 2, 137, 2, 3, 2, 171251, 2, 17, 2, 3, 2, 449, 2, 5, 2, 3, 2, 7, 2, 13, 2, 3,
   2, 5, 2, 11, 2, 3, 2, 71, 2, 7, 2, 3, 2, 116381, 2]

set_option maxRecDepth 8192 in
/-- Neither progression contains a prime at coefficients 1 through 262. -/
theorem noShortPrime {k : ℕ} (hk : 1 ≤ k) (hsmall : k < 263) :
    ¬ (q * k - 2).Prime ∧ ¬ (r * k - 2).Prime := by
  constructor
  · exact nonprimeOfTable q qDivisors (by decide +kernel) hk hsmall
  · exact nonprimeOfTable r rDivisors (by decide +kernel) hk hsmall

theorem firstWitness : s = r * 263 - 2 ∧ s.Prime ∧ s < p - 2 ∧ ¬ (s - 2).Prime ∧ r ∣ s + 2 := by
  refine ⟨by decide, prime2630000000209033187, by decide, ?_, by decide⟩
  intro hp
  have hd : 3 ∣ s - 2 := by decide
  have h := (Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp hd
  exact (by decide : 3 ≠ s - 2) h

/-- The same prime certifies the parent on an unbounded arithmetic progression. -/
theorem parentOnProgression {t : ℕ} (ht : t.Prime) (hdiv : r ∣ t - 2) (hlate : s + 3 ≤ t) :
    a (t - 1) = t :=
  OMA.R_OeisA135508_conjecture_R1_H2_R1_H2_R1.value_after_witness
    (by decide : 1 < r) firstWitness.2.1 (by decide) (by decide) firstWitness.2.2.2.2 ht hdiv hlate

theorem parentAtPair : a (p - 1) = p :=
  parentOnProgression input.2.2.1 (by decide) (by decide)

-- A factorial sieve for primes smaller than 100². Using the gcd avoids kernel
-- trial division over every possible factor of every candidate.
private abbrev screened (t : ℕ) : Prop :=
  (t ≤ 100 ∧ t.Prime) ∨ (100 < t ∧ t < 10000 ∧ t.Coprime (Nat.factorial 100))

private theorem screenedPrime {t : ℕ} (h : screened t) : t.Prime := by
  rcases h with ⟨_, ht⟩ | ⟨hlo, hhi, hc⟩
  · exact ht
  by_contra! hn
  have hsq := Nat.minFac_sq_le_self (by omega : 0 < t) hn
  have hp := Nat.minFac_prime (by omega : t ≠ 1)
  have hle : t.minFac ≤ 100 := by nlinarith
  have hd := Nat.dvd_gcd (Nat.minFac_dvd t) (Nat.dvd_factorial hp.pos hle)
  rw [hc.gcd_eq_one] at hd
  exact hp.not_dvd_one hd

-- Adapted from the small-modulus test of R1.H2.R1.H1.R1.
set_option maxRecDepth 8192 in
private theorem smallWitness : ∀ b : Fin 296, screened b.val → 5 ≤ b.val →
    ∃ j : Fin 36, let t := j.val * b.val - 2
      5 < t ∧ t < b.val ^ 2 ∧ t % 3 = 2 ∧ b.val ∣ t + 2 ∧ screened t := by
  decide +kernel

/-- A witness below 295d suffices for every composite containing d, even when the
witness is too late for a particular input. In that case the least factor is small. -/
theorem timelyOfShortMultiple {m d u : ℕ} (hm : 5 ≤ m) (hn : ¬ m.Prime) (hmin : 5 ≤ m.minFac)
    (hd : d.Prime) (hdm : d ∣ m) (hu : u.Prime) (hu5 : 5 < u) (hres : u % 3 = 2)
    (hdiv : d ∣ u + 2) (hbound : u < 295 * d) :
    ∃ b t : ℕ, b.Prime ∧ b ∣ m ∧ t.Prime ∧ 5 < t ∧ t % 3 = 2 ∧ b ∣ t + 2 ∧ t < m := by
  by_cases hsmall : m.minFac ≤ 295
  · have hb := Nat.minFac_prime (by omega : m ≠ 1)
    have hbtest : screened m.minFac := by
      by_cases hle : m.minFac ≤ 100
      · exact Or.inl ⟨hle, hb⟩
      · exact Or.inr ⟨by omega, by omega, hb.coprime_iff_not_dvd.mpr (by
          rw [hb.dvd_factorial]; omega)⟩
    obtain ⟨j, h5, hlt, hr, hfactor, htest⟩ := smallWitness ⟨m.minFac, by omega⟩ hbtest hmin
    have ht := screenedPrime htest
    exact ⟨m.minFac, _, hb, Nat.minFac_dvd m, ht, h5, hr, hfactor,
      hlt.trans_le (Nat.minFac_sq_le_self (by omega) hn)⟩
  obtain ⟨k, he⟩ := hdm
  have hk2 : 2 ≤ k := by
    by_contra! h
    interval_cases k
    · simp at he; omega
    · simp at he; exact hn (he.symm ▸ hd)
  have hkm : k ∣ m := by rw [he]; exact dvd_mul_left _ _
  have hle := Nat.minFac_le_of_dvd hk2 hkm
  have hlate : u < m := by
    calc
      u < 295 * d := hbound
      _ ≤ k * d := Nat.mul_le_mul_right _ (by omega)
      _ = m := (Nat.mul_comm _ _).trans he.symm
  exact ⟨d, u, hd, ⟨k, he⟩, hu, hu5, hres, hdiv, hlate⟩

/-- Unconditional transfer to every admissible prime in the residue class of 2 mod d. -/
theorem parentOfShortMultiple {t d u : ℕ} (hp : t.Prime) (hn : ¬ (t - 2).Prime)
    (hd : d.Prime) (hdm : d ∣ t - 2) (hu : u.Prime) (hu5 : 5 < u) (hres : u % 3 = 2)
    (hdiv : d ∣ u + 2) (hbound : u < 295 * d) : a (t - 1) = t := by
  by_cases h7 : 7 ≤ t
  swap
  · have small : ∀ z < 7, ¬ (z.Prime ∧ ¬ (z - 2).Prime ∧ z ≠ 2 ∧ z ≠ 3) := by decide
    have ht : t = 2 ∨ t = 3 := by
      by_contra! he
      exact small t (by omega) ⟨hp, hn, he⟩
    rcases ht with rfl | rfl <;> decide
  let m := t - 2
  have hm : 5 ≤ m := by dsimp [m]; omega
  by_cases hmin : 5 ≤ m.minFac
  · obtain ⟨b, v, hb, hbm, hv, h5, hr, hfactor, hlt⟩ :=
      timelyOfShortMultiple hm hn hmin hd hdm hu hu5 hres hdiv hbound
    exact OMA.R_OeisA135508_conjecture_R1_H2_R1_H2_R1.value_after_witness
      hb.one_lt hv h5 hr hfactor hp hbm (by dsimp [m] at hlt; omega)
  have hb := Nat.minFac_prime (by omega : m ≠ 1)
  have hb2 := hb.two_le
  have hb4 : m.minFac ≠ 4 := fun he ↦ (by decide : ¬ Nat.Prime 4) (he ▸ hb)
  have he : m.minFac = 2 ∨ m.minFac = 3 := by omega
  have hx : m.minFac ∣ x 4 := by rcases he with h | h <;> rw [h] <;> decide
  exact OMA.R_OeisA135508_conjecture_R1_H2_R1_H2_R1.value_of_sieve_factor
    (by decide) hx hp (by omega) (by omega)
    (Nat.not_coprime_of_dvd_of_dvd hb.one_lt (Nat.minFac_dvd m) (dvd_refl _))

/-- Both prime divisors now certify entire rows, including the early inputs. -/
theorem parentOnBothRows {t : ℕ} (hp : t.Prime) (hn : ¬ (t - 2).Prime)
    (hd : q ∣ t - 2 ∨ r ∣ t - 2) : a (t - 1) = t := by
  rcases hd with h | h
  · exact parentOfShortMultiple hp hn input.1 h prime2950000000109270063
      (by decide) (by decide) (by decide) (by decide)
  · exact parentOfShortMultiple hp hn input.2.1 h firstWitness.2.1
      (by decide) (by decide) firstWitness.2.2.2.2 (by decide)

end A135508Balanced
