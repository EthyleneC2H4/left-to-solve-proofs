import CairnMother
import OpalAll

namespace A366724.Opal
open OMA.R_oeis_a366724_R2

def condition (b c : ℤ) : Prop :=
  product (offset b c)=want (Q b) (Q c) ∧
  let d := index b c
  b ≡ beta [ZMOD (d:ℤ)] ∧ c ≡ gamma [ZMOD (d:ℤ)] ∧
  line b c ≡ alpha*disc [ZMOD (d:ℤ)^2] ∧ offset b c ≡ sigma*disc [ZMOD (d:ℤ)^2]

theorem restrict {b c : ℤ} (v : Hit b c) : condition b c := by
  obtain ⟨e,n,m,j,l,r,_⟩ := all v
  obtain ⟨g,h⟩ := classes v rfl
  obtain ⟨p,q⟩ := rigid v rfl j r l
  change product (offset b c)=want (Q b) (Q c) ∧
    b ≡ beta [ZMOD (index b c:ℤ)] ∧ c ≡ gamma [ZMOD (index b c:ℤ)] ∧
    line b c ≡ alpha*disc [ZMOD (index b c:ℤ)^2] ∧
    mark (Q b) (Q c) ≡ sigma*disc [ZMOD (index b c:ℤ)^2]
  refine ⟨local_rule v,g,h,?_⟩
  rw [r,l,j,mul_left_comm alpha,mul_left_comm sigma,pow_two]
  exact ⟨p.mul_left',q.mul_left'⟩

theorem convertHit {b c w : ℕ} (a : Mirror.window b c) (h : Jade.hit b c w) :
    Hit b c := by
  have t : 10 ≤ b := (show 10 ≤ 10^40 by decide).trans a.1
  refine ⟨by omega,by exact_mod_cast h.2.1,?_⟩
  have i := h.2.2.1
  have j := h.2.2.2
  unfold Ample.R at i j
  unfold W Q
  linear_combination j-2*i

def remains := ∀ b c w z n : ℕ, Mirror.window b c → Jade.tests b c w →
    w=z^2*n → Squarefree n → 11962 < n → Haven.branches b c n →
    (∀ i : ℕ, Fjord.arc b c ≠ (i:ℤ)^2) → condition b c → ¬Jade.hit b c w

theorem next_step : Maple.remains ↔ remains := by
  constructor
  · intro g b c w z n f h a k e j t _
    exact g b c w z n f h a k e j t
  intro g b c w z n f h a k e j t v
  exact g b c w z n f h a k e j t (restrict (convertHit f v)) v

theorem h1 : H1 ↔ remains := Maple.h1.trans next_step

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      remains ∧ (Cairn.short ∧ Cairn.long) ∧ Marlow.late :=
  Cairn.mother.trans (and_congr next_step Iff.rfl)

end A366724.Opal
#check @A366724.Opal.mother
#print axioms A366724.Opal.restrict
#print axioms A366724.Opal.convertHit
#print axioms A366724.Opal.h1
#print axioms A366724.Opal.mother
