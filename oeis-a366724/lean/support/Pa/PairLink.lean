import PairPattern
import TripleLink

namespace A366724.Cover
open Local Quartic Contact Secant OMA.R_oeis_a366724_R2

def Rule (a m d : ℕ) : Prop :=
  ∀ p q i j : ℕ, p.Prime → q.Prime → total a m d ∣ p^i*q^j →
    (Pair.Distribution a m d p q ∨ Pair.Distribution a m d q p) ∧
    ((d=m ∧ Ray.other (2*a+1-(m:ℤ)) m=0) ∨ (d=2*m ∧ ∃ x y : ℚ, Ray.Curve x y))

theorem forced {a m d : ℕ} (e : Hit a m d) : Rule a m d := by
  intro p q i j hp hq w
  refine ⟨Pair.detailed e hp hq w,?_⟩
  rcases Pair.two_primes e hp hq w with h|h
  · have l := e.eq
    rw [h,show m+m=2*m by omega] at l
    have k := Ray.face2 a m
    rw [l,sub_self,mul_zero] at k
    have mp := e.hl
    exact .inl ⟨h,(mul_eq_zero.mp k.symm).resolve_left (by omega)⟩
  exact .inr ⟨h,Ray.image e h⟩

def Rest : Prop :=
  ∀ d l a : ℕ, 7 ≤ d → 0 < l → d < 5*l → 2*(l+d)^4 < (l+d+l)^4 →
    (l+d)+l ≤ 3*d^2 → (1800 ≤ d → (l+d+l)^4 ≤ 2304*d^7) →
    (l+d+l)^3 ≤ 15000000*d^5 →
    ((l+d+l)^2 ≤ 6*10^67*d^3 ∨ (l+d+l)^5 ≤ 89*d^8) →
    ((l+d+l)^2 ≤ 6*10^220*d^3 ∨ (l+d+l)^20 ≤ 2000000*6^10*d^31) →
    ((l+d+l)^2 ≤ 6*10^550*d^3 ∨ (l+d+l)^28 ≤ 1000000000*6^14*d^43) →
    1 ≤ a → a < 4*l*(l+d+l+1) →
    ((10:ℤ)^2320 < 2*((a+(l+d):ℕ):ℤ)+1 ∨ 2*(a+(l+d))+1 < (2*a+1)^2) →
    valuationTest a d l → oddTest a d l →
    (d ∣ l → ¬(4 ∣ d ∨ 17 ∣ d ∨ 19 ∣ d ∨ 31 ∣ d)) →
    Ordinary.allowed a (l+d) → Ranges.Guard a d l → Triple.Extra a l d → Rule a l d →
    (a ≤ 2 ∨ inc (a-1) (l+d) < inc (a-1+(l+d)) l) →
    inc (a+(l+d)) l ≤ inc a (l+d) →
    inc (a+(l+d)) l < inc a (l+d)

theorem second : H2 ↔ Rest := by
  rw [Triple.second]
  constructor
  · intro h d m a hd hm lo po len per cr v w z ha hb far vt ot exc ov g f _
    exact h d m a hd hm lo po len per cr v w z ha hb far vt ot exc ov g f
  intro h d m a hd hm lo po len per cr v w z ha hb far vt ot exc ov g f prev now
  apply lt_of_le_of_ne now
  intro eq
  have e : Hit a m d := by
    refine ⟨ha,by omega,hm,?_⟩
    change P a + P (a+(m+d)+m) = 2*P (a+(m+d))
    unfold inc at eq
    linarith only [eq]
  exact (h d m a hd hm lo po len per cr v w z ha hb far vt ot exc ov g f
    (forced e) prev now).ne eq

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Mirror.Left ∧ Rest ∧ Energy.Quad ∧ Energy.Many := by
  rw [Triple.mother,← Triple.second,second]

end A366724.Cover
#check @A366724.Cover.mother
#print axioms A366724.Cover.forced
#print axioms A366724.Cover.second
#print axioms A366724.Cover.mother
