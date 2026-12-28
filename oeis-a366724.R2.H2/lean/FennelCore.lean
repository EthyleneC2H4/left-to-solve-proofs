import QuinceAll
import HingeCore
import PineAt57q11

/- FennelCone -/
section
namespace A366724.Fennel
open Finset 
noncomputable section

variable {a h t g u v d r w x y z : ℤ}

def p1 (x : ℤ) := 4*x^3+18*x^2-2*x+66
def p2 (x : ℤ) := 6*x^2+18*x-1
def p3 (x : ℤ) := 4*x+6

theorem expand (k : Stone.P a+Stone.P (a+t)=2*Stone.P (a+h)) :
    t^4-2*h^4=p3 (a-1)*(2*h^3-t^3)+p2 (a-1)*(2*h^2-t^2)+p1 (a-1)*(2*h-t) := by
  unfold Stone.P at k
  unfold p1 p2 p3;linear_combination k

theorem region (p : 0<a) (b : 0 < h) (c : h<t) (s : 5*t ≤ 6*h)
    (k : Stone.P a+Stone.P (a+t)=2*Stone.P (a+h)) :
    a*h^3 < 2*(t^4-2*h^4) := by
  have i : 0 < t := by omega
  have q : 0 ≤ a-1 := by omega
  have d : h^2 ≤ h^3 := by
    nlinarith only [mul_le_mul_of_nonneg_right (show 1 ≤ h by omega) (sq_nonneg h)]
  have x : 0 ≤ 2*h^2-t^2 := by
    linarith only [pow_le_pow_left₀ (by positivity) s 2,sq_nonneg h]
  have y : 2*h^2-t^2 ≤ h^3 := by
    linarith only [d,pow_le_pow_left₀ b.le c.le 2]
  have r : 34*h^3 ≤ 125*(2*h^3-t^3) := by
    linarith only [pow_le_pow_left₀ (by positivity) s 3]
  have t₁ : 0<p1 (a-1) := by
    unfold p1;nlinarith only [sq_nonneg (a-1-1),sq_nonneg (a-1),show 0≤(a-1)^3 by positivity]
  have t₂ : -1≤p2 (a-1) := by unfold p2;nlinarith only [q,sq_nonneg (a-1)]
  have t₃ : 0<p3 (a-1) := by unfold p3;omega
  rw [expand k]
  have z := mul_le_mul_of_nonneg_left r t₃.le
  unfold p3 at z ⊢
  linarith only [mul_pos t₁ (by omega : 0<2*h-t),y,
    mul_le_mul_of_nonneg_right t₂ x,z,mul_le_mul_of_nonneg_right
      (by omega : 1≤a) (show 0≤h^3 by positivity),show 0 < h^3 by positivity]

theorem cone (p : 0<a) (b : 0 < h) (c : h<t)
    (k : Stone.P a+Stone.P (a+t)=2*Stone.P (a+h)) :
    2*h^4<t^4 := by
  by_cases w : 5*t ≤ 6*h
  · linarith only [region p b c w k,show 0<a*h^3 by positivity]
  linarith only [pow_lt_pow_left₀ (not_le.mp w) (by positivity) (by decide : 4≠0),
    show 0 < h^4 by positivity]

def Tight (a u v g : ℤ) :=
  2*(u+v)^4 < (2*u+v)^4 ∧
  (4*u ≤ v → a*(u+v)^3 < 2*g*((2*u+v)^4-2*(u+v)^4))

theorem ratio (p : 0<a) (b : 0<u) (c : 0<v) (h : 0<g) (k : Fork.AP a u v g) :
    Tight a u v g := by
  rw [Fork.AP,add_assoc,← mul_add,show u+v+u=2*u+v by ring] at k
  have s : g*(u+v)<g*(2*u+v) := by linarith only [mul_pos h b]
  have u₀ : 0<g*(u+v) := by positivity
  refine ⟨?_,?_⟩
  · apply lt_of_mul_lt_mul_left _ (show 0≤g^4 by positivity)
    linarith only [cone p u₀ s k]
  intro j
  have w : 5*(g*(2*u+v))≤6*(g*(u+v)) := by
    linarith only [mul_le_mul_of_nonneg_left j h.le]
  apply lt_of_mul_lt_mul_left _ (show 0≤g^3 by positivity)
  linarith only [region p u₀ s w k]

end
end A366724.Fennel
#print axioms A366724.Fennel.region
#print axioms A366724.Fennel.cone
#print axioms A366724.Fennel.ratio
end

/- FennelWidth -/
section
namespace A366724.Fennel
open Finset 
noncomputable section

variable {a h t g u v d r w x y z : ℤ}

theorem edge (p : 0<a) (b : 0<u) (c : 0<v) (h : 0 < g) (k : Fork.AP a u v g) :
    7*v<30*u := by
  by_contra! q
  have i : 37*(2*u+v) ≤ 44*(u+v) := by linarith only [q]
  linarith only [pow_le_pow_left₀ (by positivity) i 4,
    (ratio p b c h k).1,show 0<(u+v)^4 by positivity]

theorem peak (y : 6 ≤ r) (p : 0<d) (f : Sable.base d r w=0) :
    w<d^2 := by
  by_contra! q
  have u : 0<w := lt_of_lt_of_le (by positivity) q
  have t : 36 ≤ w+6*r := by omega
  have v : 36*r^2 ≤ (w+6*r)^2 := by
    linarith only [pow_le_pow_left₀ (by positivity : 0≤6*r) (show 6*r≤w+6*r by omega) 2]
  have k : 4*r+w ≤ w+6*r := by omega
  have j : 9*(4*r^2)+9*29*(4*r+w) < 9*(w+6*r)^2 := by
    linarith only [v,k,t,mul_le_mul_of_nonneg_right t (show 0≤w+6*r by omega)]
  unfold Sable.base at f
  linarith only [f,mul_lt_mul_of_pos_right j (show 0<d^2 by positivity),
    mul_le_mul_of_nonneg_left q (sq_nonneg (w+6*r)),
    show 0<d^4*(4*r+w)+192*d^3 by positivity]

theorem start (y : 2 ≤ u) (p : 0<d) (f : Fork.AP a u d 1) :
    4*a*d<3*(2*u+d)^2 := by
  have r : 6 ≤ Fork.M u d := by
    unfold Fork.M; nlinarith only [y,p]
  have i := peak r p (Sable.equation f)
  unfold Sable.shift Fork.Z Fork.M at i
  linarith only [i,p,show 0<u*d by positivity,sq_nonneg d]

theorem height (p : 0<a) (b : 0<u) (c : 0<v) (h : 0 < g) (m : 2 ≤ g*u)
    (k : Fork.AP a u v g) : (4*a)^12 < 3^12*10^1134*(g*v)^25 := by
  have q := start m (mul_pos h c) (Sable.rescale k)
  rw [show 2*(g*u)+(g*v)=g*(2*u+v) by ring] at q
  have t := pow_lt_pow_left₀ q (by positivity) (by decide : 12≠0)
  rw [mul_pow,mul_pow (3:ℤ),← pow_mul,show 2*12=24 by decide] at t
  apply lt_of_mul_lt_mul_right _ (show 0 ≤ (g*v)^12 by positivity)
  apply lt_of_lt_of_le t
  have w := Quince.last p b c h k
  rw [mul_assoc (3^12*_),← pow_add,show 25+12=37 by decide,mul_assoc]
  exact mul_le_mul_of_nonneg_left w (by positivity)

end
end A366724.Fennel
#print axioms A366724.Fennel.edge
#print axioms A366724.Fennel.peak
#print axioms A366724.Fennel.start
#print axioms A366724.Fennel.height
end
