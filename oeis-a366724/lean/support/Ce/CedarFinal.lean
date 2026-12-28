import CedarBarred
import ThornCore

/- CedarProject -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Plumb
open MW (marked Window)
variable {a g x y : ℤ}

local instance fact23 : Fact (Nat.Prime 23) := ⟨by decide⟩
local instance fact7 : Fact (Nat.Prime 7) := ⟨by decide⟩

section
variable {R : Type} [CommRing R] (x y : R)

def numX := Thorn.out (-1727) (-28224) (-29) x y+
  12*Thorn.J (-1727) (-28224) (-29) x y^2
def denX := 36*Thorn.J (-1727) (-28224) (-29) x y^2
end

def paint (s t : ZMod 23) : Prop := t≠0 ∧ marked (s/t)
instance (s t : ZMod 23) : Decidable (paint s t) := by unfold paint;infer_instance

theorem code7 : ∀ i j : Fin 7, let x : ZMod 7 := i.val;let y : ZMod 7 := j.val;
    poly (-1727) (-28224) (-29) 192 x y=0 → dx (-1727) (-29) x y ≠ 0 := by decide +kernel

set_option maxRecDepth 16000 in
set_option maxHeartbeats 6400000 in
theorem code23 : ∀ i j : Fin 23, let x : ZMod 23 := i.val;let y : ZMod 23 := j.val;
    poly (-1727) (-28224) (-29) 192 x y=0 → paint (numX x y) (denX x y) := by decide +kernel

theorem use7 (h : poly (-1727) (-28224) (-29) 192 x y=0) : dx (-1727) (-29) x y ≠ 0 := by
  have f := congrArg (Int.castRingHom (ZMod 7)) h
  simp only [poly,map_add,map_mul,map_neg,map_pow,map_ofNat,map_zero,Int.coe_castRingHom] at f
  have t := code7 ⟨_,(x:ZMod 7).val_lt⟩ ⟨_,(y:ZMod 7).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at t
  intro k
  apply t f
  have u := congrArg (Int.castRingHom (ZMod 7)) k
  simp only [dx,map_add,map_neg,map_mul,map_pow,map_ofNat,map_zero,Int.coe_castRingHom] at u
  exact u

theorem use23 (h : poly (-1727) (-28224) (-29) 192 x y=0) :
    paint (↑(numX x y):ZMod 23) (↑(denX x y):ZMod 23) := by
  have f := congrArg (Int.castRingHom (ZMod 23)) h
  simp only [poly,map_add,map_mul,map_neg,map_pow,map_ofNat,map_zero,Int.coe_castRingHom] at f
  have t := code23 ⟨_,(x:ZMod 23).val_lt⟩ ⟨_,(y:ZMod 23).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at t
  have q := t f
  simp only [numX,denX,Thorn.out,Thorn.J,Thorn.W,Thorn.G,Rafter.L,Rafter.F,Rafter.N,
    Rafter.U,dx,dy,Int.cast_add,Int.cast_mul,Int.cast_pow,Int.cast_neg,Int.cast_ofNat,Int.cast_sub] at q ⊢
  exact q

theorem regular (h : poly (-1727) (-28224) (-29) 192 x y=0) :
    hess (-1727) (-28224) (-29) x y≠0 := by
  have u := (use23 h).1
  intro w
  apply u
  have e : denX x y=0 := by
    change 36*hess (-1727) (-28224) (-29) x y^2=0
    rw [w];ring
  rw [e,Int.cast_zero]

end
end A366724.Cedar
#print axioms A366724.Cedar.code7
#print axioms A366724.Cedar.code23
#print axioms A366724.Cedar.use7
#print axioms A366724.Cedar.use23
#print axioms A366724.Cedar.regular
end

/- CedarPlane -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Plumb
open MW (marked Window)
variable {a g x y : ℤ}

local instance fact23Plane : Fact (Nat.Prime 23) := ⟨by decide⟩

theorem tinted (h : poly (-1727) (-28224) (-29) 192 x y=0) :
    Window ((smallX (-1727) (-28224) (-29) x y+12)/36) := by
  obtain ⟨p,q⟩ := use23 h
  refine ⟨numX x y,denX x y,?_,p,_,q,?_⟩
  · have w := Thorn.exact_output (use7 h) (regular h)
    simp only [Int.cast_ofNat,Int.cast_neg] at w
    unfold numX denX
    rw [Int.cast_mul,Int.cast_add,Int.cast_mul]
    simp only [Int.cast_ofNat]
    linear_combination w
  exact (div_mul_cancel₀ (↑(numX x y):ZMod 23) p).symm

theorem link_curve {z t : ℚ} (p : affine (I:=invI (-1727) (-29))
    (J:=invJ (-1727) (-28224) (-29) 192) z t) :
    (t/216)^2=cubic ((z+12)/36) := by
  unfold affine invI invJ at p
  unfold cubic
  linear_combination p/46656

theorem impossible (x y : ℤ) : poly (-1727) (-28224) (-29) 192 x y≠0 := by
  intro h
  have k : poly (-1727:ℚ) (-28224) (-29) 192 x y=0 := by
    unfold poly at *
    exact_mod_cast h
  have p : dx (-1727:ℚ) (-29) x y ≠ 0 := by
    have l := use7 h
    unfold dx at *
    exact_mod_cast l
  have r : hess (-1727:ℚ) (-28224) (-29) x y ≠ 0 := by
    have l := regular h
    simp only [hess,dx,dy] at l ⊢
    exact_mod_cast l
  obtain ⟨s,t⟩ := mapped k p r
  exact MW.barrier (link_curve t) (tinted h)

theorem four_three (a g : ℤ) (p : g ≠ 0) : ¬ Fork.AP a 3 1 g := by
  intro k
  have q := Fork.translate a 3 1 g
  unfold Fork.AP at k
  rw [k,sub_self,mul_zero] at q
  have u := (mul_eq_zero.mp q.symm).resolve_left (neg_ne_zero.mpr p)
  have v := Plumb.linked.trans u
  norm_num [Plumb.A,Plumb.B,Plumb.C,Plumb.D,Fork.M] at v
  exact impossible _ _ v

theorem jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+7*g) ≠ 2*Stone.P (a+4*g) := by
  intro q
  apply four_three a g p
  unfold Fork.AP
  rw [show a+g*(3+1)+g*3=a+7*g by ring,show a+g*(3+1)=a+4*g by ring]
  exact q

end
end A366724.Cedar
#print axioms A366724.Cedar.tinted
#print axioms A366724.Cedar.link_curve
#print axioms A366724.Cedar.impossible
#print axioms A366724.Cedar.four_three
#print axioms A366724.Cedar.jump
end
