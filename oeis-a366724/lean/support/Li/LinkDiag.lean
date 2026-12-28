import DiaGuard
import Link100

/-! Keep both the previous sign and valuation filters and the new moving-point
    and diagonal restrictions. All outstanding exclusions remain explicit. -/
namespace A366724.Dec19
open Local Quartic OMA.R_oeis_a366724_R2

def OrdinaryRest : Prop :=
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
    Ordinary.allowed a (l+d) → Ranges.Guard a d l →
    (a ≤ 2 ∨ inc (a-1) (l+d) < inc (a-1+(l+d)) l) →
    inc (a+(l+d)) l ≤ inc a (l+d) →
    inc (a+(l+d)) l < inc a (l+d)


theorem second : H2 ↔ OrdinaryRest := by
  rw [December.second_iff]
  constructor
  · intro h d l a hd hl low pow peri pp cr v w z ha hb far vt ot exc ov _
    exact h d l a hd hl low pow peri pp cr v w z ha hb far vt ot exc ov
  intro h d l a hd hl low pow peri pp cr v w z ha hb far vt ot exc ov prev now
  rcases lt_or_eq_of_le now with lt|eq
  · exact lt
  have g := Ranges.necessary ha (by omega) hl eq.symm
  rw [Nat.add_sub_cancel_left] at g
  exact h d l a hd hl low pow peri pp cr v w z ha hb far vt ot exc ov g prev now

def Left : Prop :=
  (∀ b, Fiber.fires b=false) ∧ OrdinaryRest ∧
  Link100.Early ∧ Link100.QuadPath ∧ Link100.Sparse

theorem tree : (H1 ∧ H2 ∧ H3) ↔ Left :=
  and_congr Fiber.equivalent (and_congr second Link100.third)

theorem scope : ((type_of% @OMA.S_oeis_a366724.main) ∧ Link100.Rest) ↔ Left :=
  Link100.scope.trans (Link100.tree.symm.trans tree)

theorem finish (a : ∀ b, Fiber.fires b=false) (b : OrdinaryRest)
    (c : Link100.Early) (d : Link100.QuadPath) (e : Link100.Sparse) :
    type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨one,two,three⟩ := tree.mpr ⟨a,b,c,d,e⟩
  exact OMA.R_oeis_a366724_R2.main one two three

end A366724.Dec19

#check @A366724.Dec19.second
#check @A366724.Dec19.scope
#check @A366724.Dec19.finish
#print axioms A366724.Dec19.second
#print axioms A366724.Dec19.tree
#print axioms A366724.Dec19.scope
#print axioms A366724.Dec19.finish
