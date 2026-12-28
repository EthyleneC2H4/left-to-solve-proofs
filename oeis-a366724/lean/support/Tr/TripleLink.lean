import RayFirst
import SecantCriterion
import ContactCount
import EnergyLink

namespace A366724.Triple
open Local Quartic Contact Secant OMA.R_oeis_a366724_R2

structure Extra (a m d : ℕ) : Prop extends Hard a m d where
  slope : common m d * cap m d^2 ≤ 10^8*a^8*m^2
  contact : common m d^5 ≤ 10^12*a^14*m^2
  firstHundred : a ≤ 100 → 5 ≤ (d*m*(m+d)*(2*m+d)).primeFactors.card ∧
    721 ≤ (mass 718 m d).primeFactors.card
  ray : ∀ p q : ℕ, p.Prime → q.Prime → total a m d ∣ p^2*q →
    (d=m ∧ Ray.other (2*a+1-(m:ℤ)) m=0) ∨
    (d=2*m ∧ ∃ x y : ℚ, Ray.Curve x y)

theorem collects {a m d : ℕ} (h : Hit a m d) : Extra a m d :=
  ⟨hard h,h.height,h.top,fun l ↦ ⟨h.four l,h.seven_hundred l⟩,
    fun _ _ p q w ↦ (Ray.alternative p q h w).1⟩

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
    Ordinary.allowed a (l+d) → Ranges.Guard a d l → Extra a l d →
    (a ≤ 2 ∨ inc (a-1) (l+d) < inc (a-1+(l+d)) l) →
    inc (a+(l+d)) l ≤ inc a (l+d) →
    inc (a+(l+d)) l < inc a (l+d)

theorem second : H2 ↔ Rest := by
  rw [Dec19.second]
  constructor
  · intro h d m a hd hm lo po len per cr v w z ha hb far vt ot exc ov g _
    exact h d m a hd hm lo po len per cr v w z ha hb far vt ot exc ov g
  intro h d m a hd hm lo po len per cr v w z ha hb far vt ot exc ov g prev now
  apply lt_of_le_of_ne now
  intro eq
  have e : Hit a m d := by
    refine ⟨ha,by omega,hm,?_⟩
    change P a + P (a+(m+d)+m) = 2*P (a+(m+d))
    unfold inc at eq
    linarith only [eq]
  exact (h d m a hd hm lo po len per cr v w z ha hb far vt ot exc ov g
    (collects e) prev now).ne eq

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Mirror.Left ∧ Rest ∧ Energy.Quad ∧ Energy.Many := by
  rw [Energy.mother,← Dec19.second,second]

end A366724.Triple
#check @A366724.Triple.mother
#print axioms A366724.Triple.collects
#print axioms A366724.Triple.second
#print axioms A366724.Triple.mother
