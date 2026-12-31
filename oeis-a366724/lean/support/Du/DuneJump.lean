import DuneCurve
import PlumbFinal

namespace A366724.Dune
open Finset 
noncomputable section

open Plumb

set_option maxHeartbeats 3500000 in
set_option maxRecDepth 16000 in
theorem code : ∀ x y : ZMod 23,
    Plumb.poly (-1727) (-63504) (-725) 24000 x y=0 →
    dx (-1727) (-725) x y≠0 ∧ hess (-1727) (-63504) (-725) x y≠0 := by
  decide +kernel

theorem regular {x y : ℤ} (h : Plumb.poly (-1727) (-63504) (-725) 24000 x y=0) :
    dx (-1727) (-725) x y≠0 ∧ hess (-1727) (-63504) (-725) x y≠0 := by
  have f := congrArg (Int.castRingHom (ZMod 23)) h
  simp only [Plumb.poly,map_add,map_mul,map_neg,map_pow,map_ofNat,map_zero,Int.coe_castRingHom] at f
  have t := code _ _ f
  constructor
  · intro k
    apply t.1
    have u := congrArg (Int.castRingHom (ZMod 23)) k
    simp only [dx,map_add,map_neg,map_mul,map_pow,map_ofNat,map_zero,Int.coe_castRingHom] at u
    exact u
  intro k
  apply t.2
  have u := congrArg (Int.castRingHom (ZMod 23)) k
  simp only [hess,dx,dy,map_add,map_neg,map_mul,map_pow,map_ofNat,map_zero,map_sub,Int.coe_castRingHom] at u
  exact u

theorem transform {z t : ℚ} (p : affine (I:=invI (-1727) (-725))
    (J:=invJ (-1727) (-63504) (-725) 24000) z t) :
    (t/27000)^2=cubic ((z+300)/900) := by
  unfold affine invI invJ at p
  unfold cubic
  linear_combination p/729000000

theorem impossible (f : Checked) (x y : ℤ) :
    Plumb.poly (-1727) (-63504) (-725) 24000 x y≠0 := by
  intro h
  obtain ⟨l,m⟩ := regular h
  have k : Plumb.poly (-1727:ℚ) (-63504) (-725) 24000 x y=0 := by
    unfold Plumb.poly at *
    exact_mod_cast h
  have p : dx (-1727:ℚ) (-725) x y ≠ 0 := by
    unfold dx at *
    exact_mod_cast l
  have r : hess (-1727:ℚ) (-63504) (-725) x y ≠ 0 := by
    simp only [hess,dx,dy] at m ⊢
    exact_mod_cast m
  obtain ⟨s,t⟩ := mapped k p r
  exact no_affine f _ _ (transform t)

theorem seven_two (f : Checked) (a g : ℤ) (p : g ≠ 0) : ¬Fork.AP a 2 5 g := by
  intro k
  have q := Fork.translate a 2 5 g
  unfold Fork.AP at k
  rw [k,sub_self,mul_zero] at q
  have u := (mul_eq_zero.mp q.symm).resolve_left (neg_ne_zero.mpr p)
  have v := Plumb.linked.trans u
  norm_num [Plumb.A,Plumb.B,Plumb.C,Plumb.D,Fork.M] at v
  exact impossible f _ _ v

theorem jump (f : Checked) (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+9*g) ≠ 2*Stone.P (a+7*g) := by
  intro q
  apply seven_two f a g p
  unfold Fork.AP
  rw [show a+g*(2+5)+g*2=a+9*g by ring,show a+g*(2+5)=a+7*g by ring]
  exact q

end
end A366724.Dune
#print axioms A366724.Dune.code
#print axioms A366724.Dune.regular
#print axioms A366724.Dune.transform
#print axioms A366724.Dune.impossible
#print axioms A366724.Dune.seven_two
#print axioms A366724.Dune.jump
