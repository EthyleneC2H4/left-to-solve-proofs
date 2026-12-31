import FenCore

/- FenReduced -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

structure Reduced (A B a b k l m : ℤ) : Prop where
  left : 4*(a*m-b*l+3*k^2-k)+A=0
  right : 4*((b^2-a*(4*k-1))*m+(4*k-1)*k^2-2*b*k*l+a*l^2)-B=0

theorem Frame.reduced (f : Frame (-1) A B u a w b (4*k-1) (4*l) (16*m)) :
    Reduced A B a b k l m := by
  constructor
  · apply mul_left_cancel₀ (show (4:ℤ) ≠ 0 by decide)
    linear_combination f.left
  apply mul_left_cancel₀ (show (4:ℤ) ≠ 0 by decide)
  linear_combination f.right

def V {R : Type} [CommRing R] (a b k l m x y : R) :=
  a*x^4+2*b*x^3*y+(6*k-1)*x^2*y^2+2*l*x*y^3+m*y^4

def U {R : Type} [CommRing R] (a b k l m x y : R) :=
  (b^2-a*(4*k-1))*x^4+4*(k*b-a*l)*x^3*y+
  ((12*k-2)*k-4*a*m-2*b*l)*x^2*y^2+4*(k*l-b*m)*x*y^3+(l^2-(4*k-1)*m)*y^4

theorem Reduced.turn (h : Reduced A B a b k l m) : Reduced A B m l k b a := by
  constructor
  · linear_combination h.left
  linear_combination h.right

def slideB (a b t : ℤ) := b+2*a*t
def slideK (a b k t : ℤ) := k+b*t+a*t^2
def slideL (a b k l t : ℤ) := l+(6*k-1)*t+3*b*t^2+2*a*t^3

theorem Reduced.slide (h : Reduced A B a b k l m) (t : ℤ) :
    Reduced A B a (slideB a b t) (slideK a b k t)
      (slideL a b k l t) (V a b k l m t 1) := by
  unfold slideB slideK slideL V
  constructor
  · linear_combination h.left
  linear_combination h.right

theorem Reduced.eval (h : Reduced A B a b k l m) :
    (b^3-(6*k-1)*a*b+2*a^2*l)^2=cubic (-1) A B (b^2-a*(4*k-1)) a := by
  unfold cubic
  linear_combination -((b^2-a*(4*k-1))*a^2)*h.left+a^3*h.right

end
end A366724.Fen
#print axioms A366724.Fen.Frame.reduced
#print axioms A366724.Fen.Reduced.turn
#print axioms A366724.Fen.Reduced.slide
#print axioms A366724.Fen.Reduced.eval
end

/- FenSteps -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

theorem stepV (a b k l m t x y : ℤ) :
    V (V a b k l m t 1) (slideL a b k l t) (slideK a b k t)
      (slideB a b t) a y x = V a b k l m (x+y*t) y := by
  unfold slideL slideK slideB V
  ring

theorem stepU (a b k l m t x y : ℤ) :
    U (V a b k l m t 1) (slideL a b k l t) (slideK a b k t)
      (slideB a b t) a y x = U a b k l m (x+y*t) y := by
  unfold slideL slideK slideB U V
  ring

end
end A366724.Fen
#print axioms A366724.Fen.stepV
#print axioms A366724.Fen.stepU
end

/- FenEuclid -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

theorem Reduced.reduce {a b k l m x y : ℤ} (h : Reduced A B a b k l m) (r : x ≠ 0 ∨ y ≠ 0) :
    ∃ a' b' k' l' m' i : ℤ, Reduced A B a' b' k' l' m' ∧ i ≠ 0 ∧
      V a b k l m x y = a'*i^4 ∧ U a b k l m x y = (b'^2-a'*(4*k'-1))*i^4 := by
  by_cases e : y=0
  · subst y
    exact ⟨a,b,k,l,m,x,h,r.resolve_right (by simp),by simp [V],by simp [U]⟩
  have z := (h.slide (x/y)).turn
  have j : (x%y).natAbs < y.natAbs := by
    have i := Int.emod_nonneg x e
    have f := Int.emod_lt x e
    omega
  obtain ⟨a',b',k',l',m',i,h',s,v,u⟩ :=
    Reduced.reduce z (x:=y) (y:=x%y) (Or.inl e)
  rw [stepV,Int.emod_add_mul_ediv] at v
  rw [stepU,Int.emod_add_mul_ediv] at u
  exact ⟨a',b',k',l',m',i,h',s,v,u⟩
termination_by y.natAbs

theorem Reduced.square (h : Reduced A B a b k l m) (r : x ≠ 0 ∨ y ≠ 0) :
    ∃ w : ℤ, w^2=cubic (-1) A B (U a b k l m x y) (V a b k l m x y) := by
  obtain ⟨a',b',k',l',m',i,h',_,v,u⟩ := h.reduce r
  refine ⟨(b'^3-(6*k'-1)*a'*b'+2*a'^2*l')*i^6,?_⟩
  rw [mul_pow,h'.eval,u,v]
  unfold cubic
  ring

end
end A366724.Fen
#print axioms A366724.Fen.Reduced.reduce
#print axioms A366724.Fen.Reduced.square
end
