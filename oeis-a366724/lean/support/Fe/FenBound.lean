import FenForms
import EiderCore

/- FenRaw -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {A B a b c d g h k l m p q r s t u v w x y z D H L X Y : ℝ}

def lead (a b k : ℝ) := b^2-a*(4*k-1)
def aux (a b k l : ℝ) := b^3-(6*k-1)*a*b+2*a^2*l
def phi (a b k l m : ℝ) := -(4*(a*m-b*l+3*k^2-k))
def psi (a b k l m : ℝ) :=
  4*((b^2-a*(4*k-1))*m+(4*k-1)*k^2-2*b*k*l+a*l^2)

def rawV (A a u w t y : ℝ) :=
  t^4-2*(3*u-a)*t^2*y^2+8*w*t*y^3+(a^2+2*u*a-3*u^2-4*A*a^2)*y^4

def rawU (A B a u w t y : ℝ) :=
  u*t^4-4*w*t^3*y+(4*A*a^2-6*u*a+6*u^2)*t^2*y^2+
  4*w*(a-u)*t*y^3+(4*B*a^3+a^2*u-2*a*u^2+u^3)*y^4

theorem raw_V (a b k l m x y : ℝ) :
    16*a^3*V a b k l m x y =
    rawV (phi a b k l m) a (lead a b k) (aux a b k l) (2*a*x+b*y) y := by
  unfold rawV V phi lead aux
  ring

theorem raw_U (a b k l m x y : ℝ) :
    16*a^4*U a b k l m x y =
    rawU (phi a b k l m) (psi a b k l m) a (lead a b k) (aux a b k l) (2*a*x+b*y) y := by
  unfold rawU U phi psi lead aux
  ring

theorem raw_curve (a b k l m : ℝ) :
    (aux a b k l)^2=cubic (-1) (phi a b k l m) (psi a b k l m) (lead a b k) a := by
  unfold cubic phi psi lead aux
  ring

end
end A366724.Fen
#print axioms A366724.Fen.raw_V
#print axioms A366724.Fen.raw_U
#print axioms A366724.Fen.raw_curve
end

/- FenShift -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {A B a b c d g h k l m p q r s t u v w x y z D H L X Y : ℝ}

def der (A r : ℝ) := 3*r^2-2*r+A
def tr (r : ℝ) := 3*r-1
def height (A r : ℝ) := 4*der A r-(tr r)^2
def mid (s L z t y : ℝ) :=
  (t^2-(s+L)*y^2)^2-4*s*(t-z*y)^2*y^2

theorem split_cubic (e : cubic (-1) A B r 1=0) (a s : ℝ) :
    cubic (-1) A B (s+r*a) a = s*(s^2+tr r*a*s+der A r*a^2) := by
  unfold cubic tr der at *
  linear_combination a^3*e

theorem raw_shift (e : cubic (-1) A B r 1=0)
    (d : s*z^2 = s^2+tr r*a*s+der A r*a^2) (t y : ℝ) :
    rawV A a (s+r*a) (s*z) t y = mid s (tr r*a) z t y ∧
    rawU A B a (s+r*a) (s*z) t y - r*a*rawV A a (s+r*a) (s*z) t y =
      s*(t^2-2*z*t*y+(s+tr r*a)*y^2)^2 := by
  unfold tr der at d
  unfold cubic at e
  unfold rawU rawV mid tr
  constructor
  · linear_combination 4*y^4*d
  linear_combination -4*t^2*y^2*d+4*a^3*y^4*e

def plus (z h L : ℝ) := 2*h^2+L+2*z*h
def lin (z h t y : ℝ) := t-z*y+h*y

theorem divide_form (q : z^2=s+L+h^2) (t y : ℝ) :
    (t^2-2*z*t*y+(s+L)*y^2)^2 = lin z h t y ^ 2 * lin z (-h) t y ^ 2 ∧
    4*h^2*mid s L z t y+2*L*(lin z h t y)^2*(lin z (-h) t y)^2 =
      plus z h L*(lin z h t y)^4+plus z (-h) L*(lin z (-h) t y)^4 := by
  rw [show s=z^2-L-h^2 by linarith only [q]]
  unfold mid lin plus
  constructor <;> ring

theorem opposite (q : z^2=s+tr r*a+h^2) (w : s*h^2=der A r*a^2) :
    plus z h (tr r*a)*plus z (-h) (tr r*a) = -(height A r)*a^2 := by
  unfold plus height
  linear_combination -4*h^2*q-4*w

end
end A366724.Fen
#print axioms A366724.Fen.split_cubic
#print axioms A366724.Fen.raw_shift
#print axioms A366724.Fen.divide_form
#print axioms A366724.Fen.opposite
end

/- FenBand -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {A B a b c d g h k l m p q r s t u v w x y z D H L X Y : ℝ}

def Band (A r u v : ℝ) :=
  0 ≤ u-r*v ∧ 9*(2*der A r*v+tr r*(u-r*v))^2+
    12*der A r*height A r*(u-r*v) ≤ 4*(der A r)^2*height A r

theorem press (e : 0 < a) (m : s*h^2 = D*a^2)
    (g : s*p = 16*a^4*x) (w : 4*h^2*(16*a^3*v)+2*(L*a)*p = y)
    (j : 9*y^2 ≤ 16*(H*a^2)*(4*a*h)^2*((4*a*h)^2-3*p)) :
    9*(2*D*v+L*x)^2+12*D*H*x ≤ 4*D^2*H := by
  have i : s*y = 32*a^5*(2*D*v+L*x) := by
    linear_combination -s*w + 64*a^3*v*m + 2*L*a*g
  have c : s*(4*a*h)^2=16*D*a^4 := by linear_combination 16*a^2*m
  have z : 9*(s*y)^2 ≤ 16*(H*a^2)*(s*(4*a*h)^2)*(s*(4*a*h)^2-3*(s*p)) := by
    linear_combination s^2*j
  rw [i,c,g] at z
  apply le_of_mul_le_mul_left _ (show 0 < 1024*a^10 by positivity)
  linear_combination z

end
end A366724.Fen
#print axioms A366724.Fen.press
end

/- FenMix -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {A B a b c d g h k l m p q r s t u v w x y z D H L X Y : ℝ}

theorem pair_bound (a₀ : 0 < a) (b z : ℝ) (h₀ : 0 < h)
    (u₀ : plus z h (L*a)*plus z (-h) (L*a) = -H*a^2) (w : 0 < H) :
    ∃ i j : ℤ, Eider.good i j ∧
      let t := 2*a*i+b*j
      let P := lin z h t j
      let Q := lin z (-h) t j
      9*(plus z h (L*a)*P^4+plus z (-h) (L*a)*Q^4)^2 ≤
        16*(H*a^2)*(4*a*h)^2*((4*a*h)^2-3*(P^2*Q^2)) := by
  have k : plus z h (L*a)*plus z (-h) (L*a) < 0 := by
    rw [u₀,neg_mul]
    exact neg_neg_of_pos (by positivity)
  have e : 2*a*(b-z-h)-(b-z+h)*(2*a)= -(4*a*h) := by ring
  obtain ⟨i,j,r,y⟩ := Eider.paired k (show 2*a*(b-z-h)-(b-z+h)*(2*a) ≠ 0 by
    rw [e];exact neg_ne_zero.mpr (by positivity))
  rw [neg_mul,u₀,neg_mul,neg_neg,e,neg_sq] at y
  refine ⟨i,j,r,?_⟩
  dsimp only
  rw [show lin z h (2*a*i+b*j) j = 2*a*i+(b-z+h)*j by unfold lin;ring,
    show lin z (-h) (2*a*i+b*j) j = 2*a*i+(b-z-h)*j by unfold lin;ring]
  simpa only [mul_assoc] using y

theorem mix (e : cubic (-1) A B r 1=0) (a₀ : 0 < a)
    (s₀ : 0 < s) (z₀ : z^2=s+tr r*a+h^2) (h₀ : s*h^2=der A r*a^2)
    (i : 16*a^3*v=rawV A a (s+r*a) (s*z) t y)
    (j : 16*a^4*u=rawU A B a (s+r*a) (s*z) t y)
    (f : 9*(plus z h (tr r*a)*(lin z h t y)^4+
      plus z (-h) (tr r*a)*(lin z (-h) t y)^4)^2 ≤
      16*(height A r*a^2)*(4*a*h)^2*((4*a*h)^2-3*((lin z h t y)^2*(lin z (-h) t y)^2))) :
    Band A r u v := by
  have c : s*z^2=s^2+tr r*a*s+der A r*a^2 := by linear_combination s*z₀+h₀
  obtain ⟨n,o⟩ := raw_shift e c t y
  obtain ⟨p,q⟩ := divide_form z₀ t y
  rw [p] at o
  have k : s*((lin z h t y)^2*(lin z (-h) t y)^2)=16*a^4*(u-r*v) := by
    linear_combination -o-j+r*a*i
  rw [← n,← i,mul_assoc (2*(tr r*a))] at q
  refine ⟨?_,press a₀ h₀ k q f⟩
  apply nonneg_of_mul_nonneg_right _ (by positivity : 0 < 16*a^4)
  rw [← k];positivity

end
end A366724.Fen
#print axioms A366724.Fen.pair_bound
#print axioms A366724.Fen.mix
end

/- FenProfile -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {A B a b c d g h k l m p q r s t u v w x y z D H L X Y : ℝ}

theorem profile (e : cubic (-1) A B r 1=0) (a₀ : 0 < a)
    (n : 0 < s) (w₀ : w^2=cubic (-1) A B (s+r*a) a)
    (d : 0 < der A r) :
    ∃ z h : ℝ, 0<h ∧ w=s*z ∧ z^2=s+tr r*a+h^2 ∧ s*h^2=der A r*a^2 := by
  rw [split_cubic e] at w₀
  let h := √(der A r*a^2/s)
  have x : 0 < h := by unfold h;positivity
  have y : s*h^2=der A r*a^2 := by
    unfold h
    rw [Real.sq_sqrt (by positivity),mul_div_cancel₀ _ n.ne']
  have z : w=s*(w/s) := (mul_div_cancel₀ _ n.ne').symm
  refine ⟨w/s,h,x,z,?_,y⟩
  apply mul_left_cancel₀ (pow_ne_zero 2 n.ne')
  rw [z] at w₀
  linear_combination w₀ - s*y

theorem reduced_bound (e : cubic (-1) A B r 1=0)
    (d : 0 < der A r) (g : 0 < height A r) (a₀ : 0<a)
    (n : 0 < lead a b k-r*a) (f : phi a b k l m = A) (j : psi a b k l m = B) :
    ∃ i o : ℤ, Eider.good i o ∧ Band A r (U a b k l m i o) (V a b k l m i o) := by
  let s := lead a b k-r*a
  have c : lead a b k = s+r*a := by unfold s;ring
  have m₀ := raw_curve a b k l m
  rw [f,j,c] at m₀
  obtain ⟨z,h,h₀,y,w,q⟩ := profile e a₀ n m₀ d
  obtain ⟨i,o,r₀,k₀⟩ := pair_bound a₀ b z h₀ (opposite w q) g
  have v := raw_V a b k l m i o
  have u := raw_U a b k l m i o
  rw [c,f,y] at v
  rw [c,f,j,y] at u
  exact ⟨i,o,r₀,mix e a₀ n w q v u k₀⟩

end
end A366724.Fen
#print axioms A366724.Fen.profile
#print axioms A366724.Fen.reduced_bound
end
