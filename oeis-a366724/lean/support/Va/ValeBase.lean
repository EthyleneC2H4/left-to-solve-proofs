import ValeTrace
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Field.ZMod

/-! An integral presentation of a rational point on the translated cubic. -/
namespace A366724.Vale
open Elm

structure Base where
  u : ℤ
  v : ℤ
  w : ℤ
  vp : 0 < v
  wp : 0 < w
  cop : IsCoprime u v
  square : ∃ t : ℤ, v=t^2
  eqn : F u v=w^2

def Base.g (P : Base) := Int.gcd 768 (P.u+432*P.v)
def Base.A (P : Base) := alpha P.u P.v
def Base.alt (P : Base) := P.A+adj P.A+emb (2*P.w)

theorem Base.pos (P : Base) : 0 < P.g := Int.gcd_pos_of_ne_zero_left _ (by norm_num)
theorem Base.left (P : Base) : (P.g:ℤ) ∣ 768 := Int.gcd_dvd_left _ _
theorem Base.right (P : Base) : (P.g:ℤ) ∣ P.u+432*P.v := Int.gcd_dvd_right _ _
theorem Base.norm_A (P : Base) : Nm P.A=P.w^2 := (Nm_alpha _ _).trans P.eqn

theorem Base.nonvanish (P : Base) {p : ℕ} [Nontrivial (ZMod p)] (e : (P.v:ZMod p)=0) :
    (P.u:ZMod p) ≠ 0 := by
  intro t
  obtain ⟨a,b,h⟩ := P.cop
  have y := congrArg (Int.castRingHom (ZMod p)) h
  simp only [map_add,map_mul,map_one,Int.coe_castRingHom,t,e,mul_zero,zero_add] at y
  exact zero_ne_one y

def Block (P : Base) (a : Elm ℤ) :=
  ∃ U V : Elm ℤ, a=P.A*U^2+emb (2*P.w)*U*V+adj P.A*V^2

structure Linked (P : Base) (a : Elm ℤ) : Prop where
  fst : ∃ b, P.A*a=b^2
  snd : ∃ b, adj P.A*a=b^2
  thr : ∃ b, P.alt*a=b^2

variable {P : Base} {a : Elm ℤ}
theorem link (h : Block P a) : Linked P a := by
  obtain ⟨U,V,rfl⟩ := h
  have y : P.A*adj P.A=(emb P.w)^2 := by rw [mul_adj,P.norm_A,map_pow]
  have w : emb (2*P.w)=2*emb P.w := by rw [map_mul,map_ofNat]
  rw [w]
  refine ⟨⟨P.A*U+emb P.w*V,?_⟩,⟨emb P.w*U+adj P.A*V,?_⟩,
    ⟨P.A*U+emb P.w*V+(emb P.w*U+adj P.A*V),?_⟩⟩
  · linear_combination V^2*y
  · linear_combination U^2*y
  rw [Base.alt,w]
  linear_combination (U-V)^2*y

end A366724.Vale
#print axioms A366724.Vale.link
