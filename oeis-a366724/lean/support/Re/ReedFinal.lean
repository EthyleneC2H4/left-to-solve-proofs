import HelixObstruction

/- ReedResidue -/
section
namespace A366724.Reed
open Finset 
noncomputable section

open Fork Plumb Helix
variable {a g x k : ℤ}

def expression {R : Type} [CommRing R] (a g : R) :=
  -4*a^3+138*a^2*g+2084*a*g^2+7967*g^3-6*a^2+138*a*g+1042*g^2+26*a-299*g-82

theorem first (p : g ≠ 0) (h : AP a 5 2 g) : expression a g=0 := by
  apply mul_left_cancel₀ (mul_ne_zero (by decide : (2:ℤ) ≠ 0) p)
  unfold expression
  unfold AP Stone.P at h
  linear_combination h

set_option maxHeartbeats 600000 in
theorem test : ∀ a g : ZMod 16, expression a g=0 →
    (g=2 ∨ g=6 ∨ g=10 ∨ g=14) ∧ (2*a+1-23*g=5 ∨ 2*a+1-23*g=11) := by
  decide +kernel

theorem data (p : g ≠ 0) (h : AP a 5 2 g) :
    (∃ k, g=4*k+2) ∧ ((∃ i, Z a 5 2 g=32*i+10) ∨ ∃ i, Z a 5 2 g=32*i-10) := by
  have z := congrArg (Int.cast : ℤ → ZMod 16) (first p h)
  unfold expression at z
  push_cast at z
  obtain ⟨e,f⟩ := test a g z
  have d (x y : ℤ) (w : (x:ZMod 16)=y) : 16 ∣ y-x :=
    ((ZMod.intCast_eq_intCast_iff x y 16).mp w).dvd
  have l : Z a 5 2 g=2*(2*a+1-23*g) := by unfold Z;ring
  constructor
  · refine ⟨g/4,?_⟩
    rcases e with t|t|t|t
    · have := d g 2 (by simpa using t);omega
    · have := d g 6 (by simpa using t);omega
    · have := d g 10 (by simpa using t);omega
    have := d g 14 (by simpa using t);omega
  rcases f with t|t
  · have v := d (2*a+1-23*g) 5 (by push_cast;exact t)
    exact Or.inl ⟨(Z a 5 2 g)/32,by omega⟩
  have v := d (2*a+1-23*g) 11 (by push_cast;exact t)
  exact Or.inr ⟨(Z a 5 2 g+10)/32,by omega⟩

end
end A366724.Reed
#print axioms A366724.Reed.first
#print axioms A366724.Reed.test
#print axioms A366724.Reed.data
end

/- ReedForm -/
section
namespace A366724.Reed
open Finset 
noncomputable section

open Fork Plumb Helix
variable {a g x k : ℤ}

variable {R : Type} [CommRing R]
def one (f : Bin R) (d e : R) := 4*f.a*e^3+3*f.b*e^2*d+2*f.c*e*d^2+f.d*d^3
def two (f : Bin R) (d e : R) := 6*f.a*e^2+3*f.b*e*d+f.c*d^2

theorem match_first (f : Bin ℚ) (d e : ℚ) (p : d ≠ 0) :
    (f.shift (e/d)).d = one f d e/d^3 := by
  simp only [one,Bin.shift]
  field_simp

theorem match_second (f : Bin ℚ) (d e : ℚ) (p : d ≠ 0) :
    (f.shift (e/d)).c = two f d e/d^2 := by
  simp only [two,Bin.shift]
  field_simp

theorem centered (f : Bin ℚ) (d e h : ℚ) (p : d ≠ 0) (q : h ≠ 0)
    (g : (f.shift (e/d)).e=(h/d^2)^2) :
    let X := 3*(f.shift (e/d)).N/(4*(h/d^2)^2)
    (X-960)/576 * (2304*d^2*h^2)=
       9*(one f d e)^2-24*(two f d e+160*d^2)*h^2 := by
  dsimp only [Bin.N]
  rw [match_first _ _ _ p,match_second _ _ _ p,g]
  field_simp
  ring

def deriv (x g : R) := dx (-14684) (-116) x g
def trans (x g : R) := -(dy (-14684) (-705600) x g)
def H (x g : R) := hess (-14684) (-705600) (-116) x g
def quad (x g : R) := cover (-14684) (-705600) (-116) x g
def J (x g : R) := one (quad x g) (deriv x g) (trans x g)
def T (x g : R) := two (quad x g) (deriv x g) (trans x g)+160*deriv x g^2
def actual (x g : ℚ) := (smallX (-14684) (-705600) (-116) x g-960)/576

end
end A366724.Reed
#print axioms A366724.Reed.match_first
#print axioms A366724.Reed.match_second
#print axioms A366724.Reed.centered
end

/- ReedExplicit -/
section
namespace A366724.Reed
open Finset 
noncomputable section

open Fork Plumb Helix
variable {a g x k : ℤ}

theorem formula {x g : ℚ} (p : deriv x g ≠ 0) (q : H x g ≠ 0) :
    actual x g*(2304*deriv x g^2*H x g^2)=9*J x g^2-24*T x g*H x g^2 := by
  let t := trans x g/deriv x g
  have v : term (-14684) (-705600) x g t=H x g/deriv x g^2 := by
    unfold term H hess t trans
    dsimp only
    unfold deriv at p ⊢
    field_simp
    ring
  have w : ((quad x g).shift t).e=(H x g/deriv x g^2)^2 := by
    unfold quad
    rw [value_at,v,show dx (-14684) (-116) x g*t+dy (-14684) (-705600) x g=0 by
      change deriv x g*(trans x g/deriv x g)+_=0
      rw [mul_div_cancel₀ _ p,trans,neg_add_cancel],mul_zero,zero_mul,sub_zero]
  have f := centered (quad x g) (deriv x g) (trans x g) (H x g) p q w
  rw [← v] at f
  exact f

theorem integers (p : deriv x g ≠ 0) (q : H x g ≠ 0) :
    actual x g*(2304*((deriv x g:ℤ):ℚ)^2*((H x g:ℤ):ℚ)^2)=9*((J x g:ℤ):ℚ)^2-24*((T x g:ℤ):ℚ)*((H x g:ℤ):ℚ)^2 := by
  have a : deriv (x:ℚ) g ≠ 0 := by unfold deriv dx at *;exact_mod_cast p
  have b : H (x:ℚ) g ≠ 0 := by unfold H hess dx dy at *;dsimp only at q ⊢;exact_mod_cast q
  have r := formula a b
  simp only [J,T,one,two,quad,cover,deriv,trans,H,hess,dx,dy] at r ⊢
  simp only [Int.cast_mul,Int.cast_add,Int.cast_sub,Int.cast_neg,Int.cast_pow,Int.cast_ofNat]
  exact r

end
end A366724.Reed
#print axioms A366724.Reed.formula
#print axioms A366724.Reed.integers
end

/- ReedMod -/
section
namespace A366724.Reed
open Finset 
noncomputable section

open Fork Plumb Helix
variable {a g x k : ℤ}

theorem residueA (x i j : ZMod 16) (h : x=32*i+10 ∨ x=32*i-10) : deriv x (4*j+2)=8 := by
  unfold deriv dx
  rcases h with rfl|rfl <;> grind

theorem residueH (x i j : ZMod 1024) (h : x=32*i+10 ∨ x=32*i-10) : H x (4*j+2)=512 := by
  simp only [H,hess,dx,dy]
  rcases h with rfl|rfl <;> grind

set_option maxHeartbeats 800000 in
theorem residueJ (x i j : ZMod 524288) (h : x=32*i+10 ∨ x=32*i-10) : J x (4*j+2)=0 := by
  simp only [J,quad,cover,one,trans,deriv,dx,dy]
  rcases h with rfl|rfl <;> grind

set_option maxHeartbeats 800000 in
theorem residueT (x i j : ZMod 65536) (h : x=32*i+10 ∨ x=32*i-10) :
    T x (4*j+2)=32768*(j^2+j+1) := by
  simp only [T,quad,cover,two,trans,deriv,dx,dy]
  rcases h with rfl|rfl <;> grind

end
end A366724.Reed
#print axioms A366724.Reed.residueA
#print axioms A366724.Reed.residueH
#print axioms A366724.Reed.residueJ
#print axioms A366724.Reed.residueT
end

/- ReedPattern -/
section
namespace A366724.Reed
open Finset 
noncomputable section

open Fork Plumb Helix
variable {a g x k : ℤ}

def Exact (d x : ℤ) := ∃ r, Odd r ∧ x=d*r

theorem exact_mod {b : ℕ} (e : (x:ZMod (2*b))=b) : Exact b x := by
  have t := ((ZMod.intCast_eq_intCast_iff x (b:ℤ) (2*b)).mp (by simpa using e)).symm.dvd
  obtain ⟨n,h⟩ := t
  push_cast at h
  exact ⟨2*n+1,⟨n,rfl⟩,by linear_combination h⟩

theorem cond {i : ℤ} (h : x=32*i+10 ∨ x=32*i-10) (p : ℕ) :
    (x:ZMod p)=32*i+10 ∨ (x:ZMod p)=32*i-10 := by
  rcases h with rfl|rfl <;> push_cast <;> simp

theorem scaleT (k : ℤ) : (32768:ZMod 65536)*((k:ZMod 65536)^2+k+1)=32768 := by
  rcases Int.even_or_odd k with ⟨r,rfl⟩|⟨r,rfl⟩ <;> push_cast <;> grind

set_option maxRecDepth 6000 in
set_option maxHeartbeats 500000 in
theorem pattern {x i : ℤ} (h : x=32*i+10 ∨ x=32*i-10) (k : ℤ) :
    let g := 4*k+2
    Exact 8 (deriv x g) ∧ Exact 512 (H x g) ∧ 524288 ∣ J x g ∧ Exact 32768 (T x g) := by
  dsimp only
  refine ⟨?_,?_,?_,?_⟩
  · apply exact_mod (b:=8)
    change ((deriv x (4*k+2):ℤ):ZMod 16)=((8:ℕ):ZMod 16)
    unfold deriv dx
    push_cast
    exact residueA _ _ k (cond h _)
  · apply exact_mod (b:=512)
    change ((H x (4*k+2):ℤ):ZMod 1024)=((512:ℕ):ZMod 1024)
    simp only [H,hess,dx,dy]
    push_cast
    exact residueH _ _ k (cond h _)
  · apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 524288).mp
    simp only [J,one,quad,cover,trans,deriv,dx,dy]
    push_cast
    exact residueJ _ _ k (cond h _)
  apply exact_mod (b:=32768)
  change ((T x (4*k+2):ℤ):ZMod 65536)=((32768:ℕ):ZMod 65536)
  simp only [T,two,quad,cover,trans,deriv,dx,dy]
  push_cast
  exact (residueT _ _ k (cond h _)).trans (scaleT k)

end
end A366724.Reed
#print axioms A366724.Reed.exact_mod
#print axioms A366724.Reed.cond
#print axioms A366724.Reed.scaleT
#print axioms A366724.Reed.pattern
end

/- ReedLocal -/
section
namespace A366724.Reed
open Finset 
noncomputable section

open Fork Plumb Helix
variable {a g x k : ℤ}

theorem exact_nonzero {d x : ℤ} (h : Exact d x) (p : d ≠ 0) : x ≠ 0 := by
  obtain ⟨r,⟨k,w⟩,rfl⟩ := h
  exact mul_ne_zero p (by omega)

theorem local_image (l : Exact 8 (deriv x g)) (v : Exact 512 (H x g))
    (q : 524288 ∣ J x g) (r : Exact 32768 (T x g)) : Sixteen (actual x g) := by
  have w := integers (exact_nonzero l (by decide)) (exact_nonzero v (by decide))
  obtain ⟨a,p,b⟩ := l
  obtain ⟨h,t,d⟩ := v
  obtain ⟨j,e⟩ := q
  obtain ⟨m,u,f⟩ := r
  refine ⟨36*j^2-3*m*h^2,9*a^2*h^2,?_,?_,?_⟩
  · have s : Odd (3*m*h^2) := ((show Odd (3:ℤ) by decide).mul u).mul t.pow
    rw [Int.odd_iff] at s ⊢
    omega
  · exact ((show Odd (9:ℤ) by decide).mul p.pow).mul t.pow
  rw [b,d,e,f] at w
  push_cast at w ⊢
  apply mul_left_cancel₀ (by norm_num : (4294967296:ℚ) ≠ 0)
  linear_combination w

theorem components (p : g ≠ 0) (h : AP a 5 2 g) :
    deriv (Z a 5 2 g) g ≠ 0 ∧ H (Z a 5 2 g) g ≠ 0 ∧ Sixteen (actual (Z a 5 2 g) g) := by
  obtain ⟨⟨k,rfl⟩,v⟩ := data p h
  obtain ⟨i,f⟩ : ∃ i, Z a 5 2 (4*k+2)=32*i+10 ∨ Z a 5 2 (4*k+2)=32*i-10 := by
    rcases v with ⟨i,r⟩|⟨i,r⟩
    · exact ⟨i,Or.inl r⟩
    exact ⟨i,Or.inr r⟩
  obtain ⟨w,e,d,t⟩ := pattern f k
  exact ⟨exact_nonzero w (by decide),exact_nonzero e (by decide),local_image w e d t⟩

end
end A366724.Reed
#print axioms A366724.Reed.exact_nonzero
#print axioms A366724.Reed.local_image
#print axioms A366724.Reed.components
end

/- ReedEnd -/
section
namespace A366724.Reed
open Finset 
noncomputable section

open Fork Plumb Helix
variable {a g x k : ℤ}

theorem no_affine (p : deriv x g ≠ 0) (q : H x g ≠ 0) (l : Sixteen (actual x g))
    (z : poly (-14684) (-705600) (-116) 1536 x g=0) : False := by
  have r : poly (-14684) (-705600) (-116) 1536 (x:ℚ) g=0 := by
    unfold poly at z ⊢
    exact_mod_cast z
  have a : deriv (x:ℚ) g ≠ 0 := by unfold deriv dx at *;exact_mod_cast p
  have b : H (x:ℚ) g ≠ 0 := by unfold H hess dx dy at *;dsimp only at q ⊢;exact_mod_cast q
  obtain ⟨y,v⟩ := mapped r a b
  apply Helix.closed _ (y/13824) _ l
  unfold E actual
  unfold affine invI invJ at v
  linear_combination v/191102976

theorem seven_fifths (a g : ℤ) (p : g ≠ 0) : ¬ AP a 5 2 g := by
  intro h
  obtain ⟨u,v,q⟩ := components p h
  apply no_affine u v q
  have e := translate a 5 2 g
  unfold AP at h
  rw [h,sub_self,mul_zero] at e
  have s := (mul_eq_zero.mp e.symm).resolve_left (neg_ne_zero.mpr p)
  have z := linked.trans s
  norm_num [Plumb.A,Plumb.B,Plumb.C,Plumb.D,M] at z
  exact z

theorem jump (a g : ℤ) (p : g ≠ 0) :
    let f := fun n : ℤ ↦ (n-1)*(n^3+3*n^2-10*n+72)
    f a+f (a+12*g) ≠ 2*f (a+7*g) := by
  intro f h
  apply seven_fifths a g p
  unfold AP
  rw [show a+g*(5+2)+g*5=a+12*g by ring,show a+g*(5+2)=a+7*g by ring]
  exact h

end
end A366724.Reed
#print axioms A366724.Reed.no_affine
#print axioms A366724.Reed.seven_fifths
#print axioms A366724.Reed.jump
end
