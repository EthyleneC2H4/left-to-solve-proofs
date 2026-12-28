import ArkDescent

/-! The tangent projection is nondegenerate at every rational affine point of the plane cubic. -/
namespace A366724.Ark
namespace Plane

variable {R : Type} [CommRing R]
def pol (x y z : R) := x^3-23*x*y^2-72*y^3-29*x*z^2+192*z^3
def b (x y : R) := 46*x*y+216*y^2
def a (x y z : R) := 3*x^2-23*y^2-29*z^2
def tangent (x y z : R) := 3*x*(b x y)^2-46*y*b x y*a x y z-(23*x+216*y)*(a x y z)^2
def side (t : Bool) (x y z : R) := if t then tangent x y z else b x y

def scan (t : Bool) (p : ℕ) := ∀ x y z : Fin p,
  side t (x.val:ZMod p) y.val z.val=0 → pol (x.val:ZMod p) y.val z.val=0 →
  x.val=0 ∧ y.val=0 ∧ z.val=0
instance (t : Bool) (p : ℕ) : Decidable (scan t p) := by unfold scan;infer_instance

set_option maxHeartbeats 12000000 in
theorem clear7 : scan true 7 := by decide +kernel
set_option maxHeartbeats 12000000 in
theorem clear31 : scan false 31 := by decide +kernel

variable {t : Bool} {p : ℕ} {x y z : ℤ}

theorem common (e : scan t p) (h : 1 < p) (s : side t x y z=0) (f : pol x y z=0) :
    (p:ℤ) ∣ x ∧ (p:ℤ) ∣ y ∧ (p:ℤ) ∣ z := by
  have : NeZero p := ⟨by omega⟩
  have ck := e ⟨(x:ZMod p).val,ZMod.val_lt _⟩ ⟨(y:ZMod p).val,ZMod.val_lt _⟩
    ⟨(z:ZMod p).val,ZMod.val_lt _⟩
  simp only [ZMod.natCast_zmod_val,ZMod.val_eq_zero,ZMod.intCast_zmod_eq_zero_iff_dvd] at ck
  apply ck
  · have u := congrArg (Int.castRingHom (ZMod p)) s
    cases t <;> simp only [side,Bool.false_eq_true,if_false,if_true,tangent,a,b,map_add,map_mul,
      map_sub,map_pow,map_ofNat,Int.coe_castRingHom,map_zero] at u ⊢ <;> exact u
  have u := congrArg (Int.castRingHom (ZMod p)) f
  simp only [pol,map_add,map_mul,map_sub,map_pow,map_ofNat,Int.coe_castRingHom,map_zero] at u
  exact u

theorem side_scale (t : Bool) (x y z w : R) :
    side t (w*x) (w*y) (w*z)=w^(if t then 5 else 2)*side t x y z := by
  cases t <;> simp [side,tangent,a,b] <;> ring

theorem pol_scale (x y z w : R) : pol (w*x) (w*y) (w*z)=w^3*pol x y z := by
  unfold pol
  ring

theorem no_int {x y z : ℤ} (e : scan t p) (h : 1 < p) (s : side t x y z=0) (f : pol x y z=0) (g : 0 < z) :
    False := by
  obtain ⟨⟨X,q⟩,⟨Y,r⟩,Z,w⟩ := common e h s f
  have m : 1 < (p:ℤ) := by omega
  have v : (p:ℤ) ≠ 0 := by omega
  have u : 0 < (p:ℤ)*Z := w ▸ g
  have k := pos_of_mul_pos_right u (by omega)
  rw [q,r,w,side_scale] at s
  rw [q,r,w,pol_scale] at f
  exact no_int (x:=X) (y:=Y) (z:=Z) e h ((mul_eq_zero.mp s).resolve_left (pow_ne_zero _ v))
    ((mul_eq_zero.mp f).resolve_left (pow_ne_zero _ v)) k
termination_by z.toNat
decreasing_by
  have := (lt_mul_of_one_lt_left k m)
  omega

end Plane
end A366724.Ark
#print axioms A366724.Ark.Plane.no_int
