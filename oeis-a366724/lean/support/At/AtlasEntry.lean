import AtlasAttach
import AtlasSmall
import JointEntry
namespace A366724.Atlas
open Contact Secant Dec26 Quartic

variable {a m d p q r t i j k l w : ℕ}

theorem dense (e : Hit a m d) (ha : a ≤ 645) :
    (2*a+1)^2 ≤ 2*(a+(m+d))+1 := by
  have r := Through1000001.spread e
  have s := e.right
  have b := e.left (by omega)
  have f := Nat.pow_le_pow_left ha 2
  rw [add_sq,mul_pow]
  norm_num at f ⊢
  omega

theorem long (e : Hit a m d) (hs : (2*a+1)^2 ≤ 2*(a+(m+d))+1) :
    10^2318 < common m d*(V m d+2*U m d) := by
  rw [mul_add,(decomp m d).2.1,mul_left_comm _ 2,(decomp m d).1]
  have u := e.huge hs
  exact lt_of_lt_of_le u (by omega)

theorem five_primes (e : Hit a m d) (ha : a ≤ 645) :
    5 ≤ (total a m d).primeFactors.card :=
  (bridge e).many (long e (dense e ha)) ha (Solution.date_pos e).ne'

theorem remote (e : Hit a m d) (ha : a ≤ 10^58)
    (hs : (2*a+1)^2 ≤ 2*(a+(m+d))+1) : 5 ≤ (total a m d).primeFactors.card :=
  (bridge e).many_general (long e hs) ha (Solution.date_pos e).ne'

theorem leftover3 (e : Hit a m d) (ha : a ≤ 645) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (wp : 0 < w) (s : total a m d ∣ p^i*q^j*r^k*w) : 10^1140 < w :=
  (bridge e).beyond3 (long e (dense e ha)) ha hp hq hr wp s

theorem leftover4 (e : Hit a m d) (ha : a ≤ 645) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (ht : t.Prime) (wp : 0 < w) (s : total a m d ∣ p^i*q^j*r^k*t^l*w) : 10^304 < w :=
  (bridge e).beyond4 (long e (dense e ha)) ha hp hq hr ht wp s

def factors (a m d : ℕ) : Prop :=
  let W := total a m d
  (a ≤ 645 → 5 ≤ W.primeFactors.card) ∧
  (a ≤ 10^58 → (2*a+1)^2 ≤ 2*(a+(m+d))+1 → 5 ≤ W.primeFactors.card) ∧
  (∀ p q r i j k w : ℕ, p.Prime → q.Prime → r.Prime → 0 < w → W ∣ p^i*q^j*r^k*w →
    m+d+m ≤ 10^12*a^9*w^2 ∧ (a ≤ 645 → 10^1140 < w)) ∧
  (∀ p q r t i j k l w : ℕ, p.Prime → q.Prime → r.Prime → t.Prime → 0 < w →
    W ∣ p^i*q^j*r^k*t^l*w → m+d+m ≤ 10^82*a^38*w^7 ∧ (a ≤ 645 → 10^304 < w))

theorem present (e : Hit a m d) : factors a m d :=
  ⟨five_primes e,remote e,
    fun _ _ _ _ _ _ _ hp hq hr wp z ↦
      ⟨three e hp hq hr wp z,fun ha ↦ leftover3 e ha hp hq hr wp z⟩,
    fun _ _ _ _ _ _ _ _ _ hp hq hr ht wp z ↦
      ⟨four_power e hp hq hr ht wp z,fun ha ↦ leftover4 e ha hp hq hr ht wp z⟩⟩

def residual (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  1000000 < m+d+m → factors a m d →
  d ≠ 2*m → PowerRestrictions a m d → LargeRatio a m d →
  PowerData a m d → Supports a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem keep (C : ℕ → ℕ) : FarOrdinary 1000000 C ↔ residual C := by
  constructor
  · intro h a m d ha hm hd r _
    exact h a m d ha hm hd r
  intro h a m d ha hm hd r z p f b e x i o Y L k u y
  have v := to_ray ha hm (by omega) y
  exact h a m d ha hm hd r (present v) z p f b e x i o k u y

theorem mother :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Joint.Beyond ∧ residual C ∧ FarPath 1000000) := by
  obtain ⟨C,p,e⟩ := Joint.mother
  exact ⟨C,p,e.trans (and_congr_right fun _ ↦ and_congr (keep C) Iff.rfl)⟩

end A366724.Atlas
#check @A366724.Atlas.mother
#print axioms A366724.Atlas.five_primes
#print axioms A366724.Atlas.remote
#print axioms A366724.Atlas.leftover3
#print axioms A366724.Atlas.leftover4
#print axioms A366724.Atlas.mother
