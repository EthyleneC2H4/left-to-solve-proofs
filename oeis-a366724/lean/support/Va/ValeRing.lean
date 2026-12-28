import ValeMask
import Mathlib.Algebra.Ring.MinimalAxioms

/-! Coordinate arithmetic for Z[τ,ω], τ³-3τ²-3453984 τ-526625028864 = 0 and
    768 ω = τ²-435 τ-2302224. -/
namespace A366724.Vale

@[ext] structure Elm (R : Type) where
  x : R
  y : R
  z : R
deriving DecidableEq

namespace Elm

variable {R S : Type} [CommRing R] [CommRing S]

def sum (a b : Elm R) : Elm R := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def prod (a b : Elm R) : Elm R :=
  ⟨a.x*b.x+2302224*a.y*b.y+684414672*(a.y*b.z+a.z*b.y)-768877903*a.z*b.z,
   a.x*b.y+a.y*b.x+435*a.y*b.y+1255*(a.y*b.z+a.z*b.y)+890459*a.z*b.z,
   a.x*b.z+a.z*b.x+768*a.y*b.y-432*(a.y*b.z+a.z*b.y)-1255*a.z*b.z⟩

set_option maxHeartbeats 1400000 in
instance : CommRing (Elm R) := by
  letI : Add (Elm R) := ⟨sum⟩
  letI : Mul (Elm R) := ⟨prod⟩
  letI : Neg (Elm R) := ⟨fun a ↦ ⟨-a.x,-a.y,-a.z⟩⟩
  letI : Zero (Elm R) := ⟨⟨0,0,0⟩⟩
  letI : One (Elm R) := ⟨⟨1,0,0⟩⟩
  apply CommRing.ofMinimalAxioms
  · intro a b c;ext <;> exact add_assoc _ _ _
  · intro a;ext <;> exact zero_add _
  · intro a;ext <;> exact neg_add_cancel _
  · intro a b c
    change prod (prod a b) c=prod a (prod b c)
    ext <;> simp only [prod] <;> ring
  · intro a b
    change prod a b=prod b a
    ext <;> simp only [prod] <;> ring
  · intro a
    change prod ⟨1,0,0⟩ a=a
    ext <;> simp [prod]
  intro a b c
  change prod a (sum b c)=sum (prod a b) (prod a c)
  ext <;> simp only [prod,sum] <;> ring

theorem mul_def (a b : Elm R) : a*b=prod a b := rfl
theorem add_def (a b : Elm R) : a+b=sum a b := rfl
theorem neg_def (a : Elm R) : -a=⟨-a.x,-a.y,-a.z⟩ := rfl
theorem zero_def : (0:Elm R)=⟨0,0,0⟩ := rfl
theorem one_def : (1:Elm R)=⟨1,0,0⟩ := rfl
theorem sub_def (a b : Elm R) : a-b=⟨a.x-b.x,a.y-b.y,a.z-b.z⟩ := by
  simp only [sub_eq_add_neg,add_def,neg_def,sum]

def emb : R →+* Elm R where
  toFun t := ⟨t,0,0⟩
  map_zero' := rfl
  map_one' := rfl
  map_add' := by intro x y;ext <;> simp [add_def,sum]
  map_mul' := by intro x y;ext <;> simp [mul_def,prod]

theorem emb_def (t : R) : emb t=⟨t,0,0⟩ := rfl
theorem emul (t : R) (a : Elm R) : emb t*a=⟨t*a.x,t*a.y,t*a.z⟩ := by
  simp [mul_def,prod,emb_def]

theorem emb_inj : Function.Injective (emb : R →+* Elm R) :=
  fun _ _ v ↦ congrArg Elm.x v

def lift (f : R →+* S) : Elm R →+* Elm S where
  toFun a := ⟨f a.x,f a.y,f a.z⟩
  map_zero' := by simp [zero_def]
  map_one' := by simp [one_def]
  map_add' := by intro a b;simp [add_def,sum]
  map_mul' := by intro a b;simp only [mul_def,prod,map_sub,map_add,map_mul,map_ofNat]

theorem lift_def (f : R →+* S) (a : Elm R) : lift f a=⟨f a.x,f a.y,f a.z⟩ := rfl
@[simp] theorem lift_emb (f : R →+* S) (a : R) : lift f (emb a)=emb (f a) := by
  simp [lift_def,emb_def]

def tau : Elm R := ⟨0,1,0⟩
def omegaE : Elm R := ⟨0,0,1⟩
def alpha (u v : R) : Elm R := ⟨u,-v,0⟩
def F (u v : R) := u^3-3*u^2*v-3453984*u*v^2-526625028864*v^3

theorem split (a : Elm R) :
    a=emb a.x+emb a.y*tau+emb a.z*omegaE := by
  rw [emul,emul]
  simp [tau,omegaE,emb_def,add_def,sum]

theorem alpha_eq (u v : R) : alpha u v=emb u-emb v*tau := by
  rw [emul]
  simp [sub_def,tau,emb_def,alpha]

end Elm
end A366724.Vale
#print axioms A366724.Vale.Elm.alpha_eq
