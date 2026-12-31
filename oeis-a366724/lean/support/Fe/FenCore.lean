import ArkMinkowski
import Mathlib.Data.Int.GCD
import Mathlib.Data.Rat.Lemmas
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Abel
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Continuity
import Mathlib.Tactic.LinearCombination

/- FenIntegral -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}

def cubic {R : Type} [CommRing R] (c A B u v : R) :=
  u^3+c*u^2*v+A*u*v^2+B*v^3

structure Origin (c A B u v w : ℤ) : Prop where
  pos : 0 < v
  co : IsCoprime v u
  eqn : w^2=cubic c A B u v

theorem first (o : Origin c A B u v w) : ∃ b t : ℤ, u*b-w=v*t := by
  obtain ⟨r,s,g⟩ := o.co
  refine ⟨s*w,-r*w,?_⟩
  linear_combination w*g

theorem quadratic (o : Origin c A B u v w) (e : u*x-w=v*t) : v ∣ x^2-u := by
  apply o.co.pow_right.dvd_of_dvd_mul_left (y:=u^2)
  refine ⟨t*(u*x+w)+c*u^2+A*u*v+B*v^2,?_⟩
  have g := o.eqn
  unfold cubic at g
  linear_combination (u*x+w)*e+g

theorem correction (o : Origin c A B u v w) (e : u*x-w=v*t) (a : x^2-u=v*p) :
    ∃ r : ℤ, u*(p-c)-2*x*t=v*r ∧ u*r=A*u+B*v-t^2 := by
  have h : u*(u*(p-c)-2*x*t)=v*(A*u+B*v-t^2) := by
    apply mul_left_cancel₀ o.pos.ne'
    have g := o.eqn
    unfold cubic at g
    linear_combination g+(u*x-v*t+w)*e-u^2*a
  obtain ⟨r,f⟩ := o.co.dvd_of_dvd_mul_left (show v∣u*(u*(p-c)-2*x*t) from ⟨_,h⟩)
  rw [f] at h
  exact ⟨r,f,mul_left_cancel₀ o.pos.ne' (by linear_combination h)⟩

theorem linear (o : Origin c A B u v w) (a : x^2-u=v*p)
    (g : u*(p-c)-2*x*t=v*r) : v ∣ x*(p-c)-2*t := by
  apply o.co.dvd_of_dvd_mul_left
  refine ⟨x*r+2*t*p,?_⟩
  linear_combination x*g+2*t*a

theorem constant (o : Origin c A B u v w)
    (g : u*(p-c)-2*x*t=v*r) (h : u*r=A*u+B*v-t^2)
    (l : x*(p-c)-2*t=v*n) : v ∣ (p-c)^2+4*r-4*A := by
  apply o.co.dvd_of_dvd_mul_left
  refine ⟨(p-c)*r+2*t*n+4*B,?_⟩
  linear_combination (p-c)*g+2*t*l+4*h

end
end A366724.Fen
#print axioms A366724.Fen.first
#print axioms A366724.Fen.quadratic
#print axioms A366724.Fen.correction
#print axioms A366724.Fen.linear
#print axioms A366724.Fen.constant
end

/- FenFrame -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

structure Shape (c A B a b p d e : ℤ) : Prop where
  left : a*e+3*p^2-2*c*p-c^2-4*b*d+4*A=0
  right : (b^2-a*p)*e+p*(p-c)^2-2*b*(p-c)*d+a*d^2-4*B=0

structure Frame (c A B u v w b p d e : ℤ) : Prop extends Shape c A B v b p d e where
  base : u=b^2-v*p
  val : 2*w=2*b^3-(3*p-c)*v*b+v^2*d

theorem frame (o : Origin c A B u v w) :
    ∃ b p d e : ℤ, Frame c A B u v w b p d e := by
  obtain ⟨b,t,f⟩ := first o
  obtain ⟨p,s⟩ := quadratic o f
  obtain ⟨r,g,h⟩ := correction o f s
  obtain ⟨d,l⟩ := linear o s g
  obtain ⟨e,z⟩ := constant o g h l
  have j : r=b*d-p*(p-c) := by
    apply mul_left_cancel₀ o.pos.ne'
    linear_combination -(p-c)*s-g+b*l
  refine ⟨b,p,d,e,⟨?_,?_⟩,?_,?_⟩
  · linear_combination -z+4*j
  · rw [show b^2-v*p=u by linear_combination s]
    apply mul_left_cancel₀ o.pos.ne'
    linear_combination -u*z+4*h-(p-c)^2*s+(b*(p-c)-v*d+2*t)*l
  · linear_combination -s
  linear_combination -2*f-2*b*s+v*l

theorem Frame.move (f : Frame c A B u v w b p d e) (l : ℤ) :
    Frame c A B u v w (b+v*l) (p+2*b*l+v*l^2)
      (d+(3*p-c)*l+3*b*l^2+v*l^3)
      (e+4*d*l+2*(3*p-c)*l^2+4*b*l^3+v*l^4) := by
  refine ⟨⟨?_,?_⟩,?_,?_⟩
  · linear_combination f.left
  · linear_combination f.right
  · linear_combination f.base
  linear_combination f.val

end
end A366724.Fen
#print axioms A366724.Fen.frame
#print axioms A366724.Fen.Frame.move
end

/- FenParity -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

abbrev Z4 := ZMod 4
abbrev Z16 := ZMod 16
def X7 : ℤ := -836102296
def Y7 : ℤ := -724549367621780

theorem parity (o : Origin (-1) X7 Y7 u v w) (y : ∃ q : ℤ, v=q^2) :
    ((v:Z4)=0 ∧ 2*(u:Z4)≠0) ∨ ((v:Z4)=1 ∧ ((u:Z4)=1 ∨ (u:Z4)=2)) := by
  obtain ⟨k,t⟩ := y
  have s : (v:Z4)=0 ∨ (v:Z4)=1 := by
    rw [t,Int.cast_pow];exact (show ∀ x : Z4, x^2=0 ∨ x^2=1 by decide) _
  rcases s with s|s
  · left
    refine ⟨s,?_⟩
    obtain ⟨a,b,i⟩ := o.co
    intro p
    have z := congrArg (Int.cast (R:=Z4)) i
    push_cast at z
    apply (show (2:Z4)≠0 by decide)
    rw [s,mul_zero,zero_add] at z
    linear_combination (b:Z4)*p-2*z
  right
  refine ⟨s,?_⟩
  have m : 4∣v-1 := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd (v-1) 4).mp
    rw [Int.cast_sub,Int.cast_one,s,sub_self]
  have e := congrArg (Int.cast (R:=Z16)) o.eqn
  unfold cubic X7 Y7 at e
  push_cast at e
  have b : 4*(v:Z16)=4 := by
    have g := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*v-4) 16).mpr
      (by change (16:ℤ)∣4*v-4;omega)
    push_cast at g;exact sub_eq_zero.mp g
  have z : ∀ x y z : Z16, 4*y=4 →
      z^2=x^3+ -1*x^2*y+ -836102296*x*y^2+ -724549367621780*y^3 →
      4*x=4 ∨ 4*x=8 := by decide +kernel
  rcases z _ _ _ b e with l|l
  · left
    have i := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*u-4) 16).mp (by push_cast;rw [l,sub_self])
    change (16:ℤ) ∣ 4*u-4 at i
    apply sub_eq_zero.mp
    have j := (ZMod.intCast_zmod_eq_zero_iff_dvd (u-1) 4).mpr (by change (4:ℤ)∣u-1;omega)
    push_cast at j;exact j
  right
  have i := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*u-8) 16).mp (by push_cast;rw [l,sub_self])
  change (16:ℤ) ∣ 4*u-8 at i
  apply sub_eq_zero.mp
  have j := (ZMod.intCast_zmod_eq_zero_iff_dvd (u-2) 4).mpr (by change (4:ℤ)∣u-2;omega)
  push_cast at j;exact j

theorem swing (o : Origin (-1) X7 Y7 u v w) (y : ∃ q : ℤ, v=q^2) :
    ∃ b p d e : ℤ, Frame (-1) X7 Y7 u v w b p d e ∧ (p:Z4)=3 := by
  obtain ⟨a,p,d,e,f⟩ := frame o
  have h := parity o y
  have b := f.base
  rw [b] at h
  push_cast at h
  have t := congrArg (Int.cast (R:=Z4)) f.left
  unfold X7 at t
  push_cast at t
  have z : ∀ x y p d e : Z4,
      ((x=0 ∧ 2*(y^2-x*p)≠0) ∨ (x=1 ∧ ((y^2-x*p)=1 ∨ (y^2-x*p)=2))) →
      x*e+3*p^2-2*(-1)*p-(-1)^2-4*y*d+4*(-836102296)=0 →
      p=3 ∨ p+2*y+x=3 := by decide +kernel
  rcases z _ _ _ _ _ h t with k|k
  · exact ⟨a,p,d,e,f,k⟩
  refine ⟨_,_,_,_,f.move 1,?_⟩
  push_cast
  simpa using k

end
end A366724.Fen
#print axioms A366724.Fen.parity
#print axioms A366724.Fen.swing
end

/- FenLocal -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

theorem four (t : ℤ) {k : ℕ} (h : (t:Z4)=k) :
    4*(t:Z16)=4*k := by
  have y : 4∣t-k := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 4).mp
    (by push_cast;rw [h,sub_self])
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*t-4*k) 16).mpr
    (by change (16:ℤ)∣4*t-4*k;omega)
  push_cast at z
  exact sub_eq_zero.mp z

set_option maxHeartbeats 4200000 in
set_option maxRecDepth 12000 in
theorem test16 : ∀ a : Z16, ∀ b : Z16,
    (4*a=4 ∨ (4*a=0 ∧ 8*b≠0)) →
    ∀ d e : Z16, a*e=4*b*d → 2*(b^2+a)*e+2*a*d^2=0 → 4*d=0 := by
  decide +kernel

theorem model16 {v b p d e : Z16}
    (a : 4*v=4 ∨ (4*v=0 ∧ 8*b≠0)) (x : 4*p=12)
    (q : v*e+3*p^2-2*(-1)*p-(-1)^2-4*b*d+4*(-836102296)=0)
    (r : (b^2-v*p)*e+p*(p- -1)^2-2*b*(p- -1)*d+v*d^2-4*(-724549367621780)=0) :
    4*d=0 ∧ v*e=0 ∧ (b^2-v*p)*e=0 := by
  obtain ⟨i,j,k⟩ := (show ∀ p : Z16, 4*p=12 →
      3*p^2+2*p-1+4*(-836102296)=0 ∧ p*(p- -1)^2-4*(-724549367621780)=0 ∧
      4*(p+1)=0 by decide +kernel) _ x
  have l : v*e=4*b*d := by linear_combination q-i
  have m : 4*d=0 := by
    apply test16 v b a d e l
    linear_combination 2*r-2*j+2*(p+1)*l+3*(b*d)*k
  have n : v*e=0 := by linear_combination l+b*m
  have z := (show ∀ p d : Z16, 4*p=12 → 4*d=0 → (p+1)*d=0 ∧ d^2=0 by decide +kernel)
    _ _ x m
  exact ⟨m,n,by linear_combination r-j+2*b*z.1-v*z.2⟩

end
end A366724.Fen
#print axioms A366724.Fen.four
#print axioms A366724.Fen.test16
#print axioms A366724.Fen.model16
end

/- FenNormalize -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

theorem normalized (o : Origin (-1) X7 Y7 u v w) (y : ∃ q : ℤ, v=q^2) :
    ∃ b k l m : ℤ, Frame (-1) X7 Y7 u v w b (4*k-1) (4*l) (16*m) := by
  obtain ⟨b,p,d,e,f,j⟩ := swing o y
  have a : 4*(v:Z16)=4 ∨ (4*(v:Z16)=0 ∧ 8*(b:Z16)≠0) := by
    rcases parity o y with ⟨s,t⟩ | ⟨s,_⟩
    · have i : (4:Z16)*v=4*↑(0:ℕ) := four v (k:=0) (by simpa using s)
      right
      refine ⟨by simpa using i,?_⟩
      rw [f.base] at t
      push_cast at t
      rw [s,zero_mul,sub_zero] at t
      have h : ∀ r : Z4, 2*r^2≠0 → 2*r≠0 := by decide
      have m := h _ t
      intro g
      have r := (ZMod.intCast_zmod_eq_zero_iff_dvd (8*b) 16).mp (by push_cast;exact g)
      change (16:ℤ)∣8*b at r
      have z := (ZMod.intCast_zmod_eq_zero_iff_dvd (2*b) 4).mpr (by change (4:ℤ) ∣ 2*b;omega)
      push_cast at z;exact m z
    left;simpa using four v (k:=1) (by simpa using s)
  have x : 4*(p:Z16)=12 := by
    rw [four p (k:=3) (by simpa using j)]
    decide
  have g := congrArg (Int.cast (R:=Z16)) f.left
  have h := congrArg (Int.cast (R:=Z16)) f.right
  unfold X7 at g
  unfold Y7 at h
  push_cast at g h
  obtain ⟨d₁,e₁,e₂⟩ := model16 a x g h
  have z := congrArg (Int.cast (R:=Z16)) f.base
  push_cast at z;rw [← z] at e₂
  obtain ⟨i,t,k⟩ := o.co
  have r := congrArg (Int.cast (R:=Z16)) k
  push_cast at r
  have e₀ : (e:Z16)=0 := by linear_combination (i:Z16)*e₁+(t:Z16)*e₂-(e:Z16)*r
  have u₀ := (ZMod.intCast_zmod_eq_zero_iff_dvd (p-3) 4).mp (by push_cast;rw [j,sub_self])
  have v₀ := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*d) 16).mp (by push_cast;exact d₁)
  change (4:ℤ) ∣ p-3 at u₀
  change (16:ℤ) ∣ 4*d at v₀
  obtain ⟨l,h₁⟩ := (show (4:ℤ)∣d by omega)
  obtain ⟨k,h₂⟩ := (show (4:ℤ)∣p+1 by omega)
  obtain ⟨m,h₃⟩ := (show (16:ℤ)∣e from (ZMod.intCast_zmod_eq_zero_iff_dvd e 16).mp e₀)
  rw [h₁,show p=4*k-1 by omega,h₃] at f
  exact ⟨b,k,l,m,f⟩

end
end A366724.Fen
#print axioms A366724.Fen.normalized
end
