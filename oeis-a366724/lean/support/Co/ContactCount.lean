import ContactMany
import MoveHundred
namespace A366724.Contact
open A366724.Moving Finset
variable {a m d n M : ℕ}

theorem lcm_span (n : ℕ) : Interval n (Nat.lcmUpto n) := by
  refine ⟨Nat.lcmUpto_pos _,fun i a b ↦ ?_⟩
  exact Finset.dvd_lcm (f:=id) (mem_Icc.mpr ⟨a,b⟩ : i ∈ Icc 1 n)

def full : ℕ := 1862344340038231433419154206884856750322595511106242372409183272207132647115269815351282211008793680621519243591652614707540497484182279045665392209782230355606863599675143384509383523037907275503907076953928273887495214478878783762802951164018565369580647687529766052127270845960221049276492208771295501120000

set_option maxRecDepth 16000 in
set_option maxHeartbeats 5000000 in
theorem all718 : Interval 718 full ∧ full ≤ (10^155)^2 := by
  have v : ∀ i : Fin 719, 0 < i.val → full % i.val=0 := by decide +kernel
  exact ⟨⟨by decide,fun i f hi ↦ Nat.dvd_of_mod_eq_zero (v ⟨i,by omega⟩ f)⟩,by decide +kernel⟩

namespace Hit
variable (h : Hit a m d)
include h

theorem factors (grid : Interval n M) (big : 10^41*a^52*M^7 < m) :
    n+3 ≤ (mass n m d).primeFactors.card := by
  have v : 10^41*a^52*(M*1)^7 < m := by rwa [mul_one]
  obtain ⟨p,e,inj,f⟩ := h.distinct grid (by decide : 0 < 1) v
  have t : 0 < mass n m d := by
    have dp := h.positive
    have mp := h.hl
    unfold mass
    exact mul_pos (by positivity) (Finset.prod_pos fun i _ ↦ by positivity)
  have l : univ.image p ⊆ (mass n m d).primeFactors := by
    intro k h
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp h
    obtain ⟨g,y,q,_⟩ := f i
    exact Nat.mem_primeFactors.mpr
      ⟨g,((dvd_pow_self _ y.ne').trans q).trans (sub i.isLt),t.ne'⟩
  have k := Finset.card_le_card l
  rwa [Finset.card_image_of_injective _ inj,Finset.card_univ,Fintype.card_fin] at k

theorem huge (s : (2*a+1)^2 ≤ 2*(a+(m+d))+1) : 10^2318 < m := by
  obtain ⟨u,v⟩ := h.tall s
  have e : 10^2320 < 2*(a+(m+d))+1 := by exact_mod_cast v
  have mp := h.hl
  have dp := h.right
  have l : 2*(a+(m+d))+1 ≤ 25*m := by omega
  by_contra! z
  exact e.not_ge (l.trans ((Nat.mul_le_mul_left 25 z).trans (by decide +kernel)))

theorem seven_hundred (l : a ≤ 100) : 721 ≤ (mass 718 m d).primeFactors.card := by
  have t := h.huge (h.first100 l)
  apply h.factors all718.1
  have k := Nat.mul_le_mul (Nat.mul_le_mul_left (10^41) (Nat.pow_le_pow_left l 52))
    (Nat.pow_le_pow_left all718.2 7)
  exact k.trans_lt ((by decide +kernel : (10:ℕ)^41*100^52*((10^155)^2)^7 < 10^2318).trans t)

theorem four (l : a ≤ 100) : 5 ≤ (d*m*(m+d)*(2*m+d)).primeFactors.card := by
  have t := h.huge (h.first100 l)
  have q : Interval 2 2 := by
    refine ⟨by decide,fun i f p ↦ ?_⟩
    interval_cases i <;> decide
  have s : 10^41*a^52*2^7 < m :=
    (Nat.mul_le_mul_right (2^7) (Nat.mul_le_mul_left (10^41) (Nat.pow_le_pow_left l 52))).trans_lt
      ((by decide +kernel : (10:ℕ)^41*100^52*2^7 < 10^2318).trans t)
  have g := h.factors q s
  rw [show mass 2 m d=d*m*(m+d)*(2*m+d) by
    unfold mass;rw [Finset.prod_range_succ,Finset.prod_range_succ,Finset.prod_range_zero];ring] at g
  exact g

end Hit
end A366724.Contact
#check @A366724.Contact.Hit.four
#check @A366724.Contact.Hit.seven_hundred
#print axioms A366724.Contact.Hit.factors
#print axioms A366724.Contact.Hit.four
#print axioms A366724.Contact.Hit.seven_hundred
