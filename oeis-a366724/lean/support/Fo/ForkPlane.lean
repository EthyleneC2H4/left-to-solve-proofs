import StoneBound
import Mathlib.Tactic.GCongr

namespace A366724.Fork

def M (u v : ℤ) := u*(u+v)
def Z (a u v g : ℤ) := v*(2*a+1)+g*(v^2-2*u^2)

def head (R T x : ℤ) := x^3+(T^2-12*R^2)*x-4*R^2*(T+4*R)
def plane (u v x g : ℤ) := head (M u v*g) (v^2*g) x-29*v^2*x+192*v^3

theorem translate (a u v g : ℤ) :
    2*v^2*(Stone.P a+Stone.P (a+g*(u+v)+g*u)-2*Stone.P (a+g*(u+v))) =
      -g*plane u v (Z a u v g) g := by
  unfold Stone.P plane Z head M
  ring

structure Ray (u v g : ℤ) : Prop where
  up : 0 < u
  vp : 0 < v
  gp : 0 < g
  side : 10*v < 43*u
  high : 100 ≤ u*g

variable {a u v g x R T : ℤ}

theorem Ray.bounds (h : Ray u v g) :
    100*v ≤ M u v*g ∧ 2*(v^2*g) ≤ 7*(M u v*g) ∧ v^2 ≤ v^2*g := by
  have z := h.up
  have t := h.vp
  have p := h.gp
  refine ⟨?_,?_,?_⟩
  · unfold M
    nlinarith only [mul_le_mul_of_nonneg_right h.high t.le,
      show 0 ≤ u^2*g by positivity]
  · have c : 2*v^2 ≤ 7*M u v := by
      have s := mul_nonneg (sub_nonneg.mpr h.side.le) (by positivity : 0 ≤ 43*u+10*v)
      have e := mul_le_mul_of_nonneg_left h.side.le z.le
      have f := mul_le_mul_of_nonneg_left h.side.le t.le
      unfold M
      nlinarith only [e,f,s,sq_nonneg u]
    linarith only [mul_le_mul_of_nonneg_right c p.le]
  nlinarith only [mul_le_mul_of_nonneg_left (show 1 ≤ g by omega) (sq_nonneg v)]

theorem left (r : 100*v ≤ R) (t : 2*T ≤ 7*R) (k : v^2 ≤ T) (p : 0 < v)
    (h : -2*R ≤ x) (f : head R T x=29*v^2*x-192*v^3) : 20*v < x := by
  by_contra! low
  have y : 0 < R := by omega
  have j : 0 ≤ T := (sq_nonneg _).trans k
  have a : (x+2*R)^2*(x-4*R) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) (by omega)
  have b1 : T^2*x ≤ R^2*T := by
    have t₀ : T*x ≤ R^2 := by
      nlinarith only [mul_le_mul_of_nonneg_left low j,
        mul_le_mul_of_nonneg_right t p.le,mul_le_mul_of_nonneg_right r y.le,sq_nonneg R]
    linarith only [mul_le_mul_of_nonneg_left t₀ j]
  have b2 : 29*v^2*x-192*v^3 ≥ -60*R*T := by
    linarith only [mul_le_mul_of_nonneg_left h (sq_nonneg v),
      mul_le_mul_of_nonneg_right r (sq_nonneg v),mul_le_mul_of_nonneg_left k y.le,
      show 0 < v^3 by positivity]
  have c : 60*R*T < 3*R^2*T := by
    have a₀ : 0 < T := lt_of_lt_of_le (by positivity) k
    linarith only [mul_pos (by omega : 0 < 3*R-60) (mul_pos y a₀)]
  unfold head at f
  linarith only [a,b1,b2,c,f]

theorem start (p : 0 < a) (h : Ray u v g) (f : plane u v (Z a u v g) g=0) :
    20*v < Z a u v g := by
  obtain ⟨r,t,k⟩ := h.bounds
  apply left r t k h.vp _ (by unfold plane at f;linarith only [f])
  have y := h.vp
  have w := h.up
  have l := h.gp
  unfold M Z
  apply sub_nonneg.mp
  ring_nf
  positivity

end A366724.Fork
#print axioms A366724.Fork.start
#print axioms A366724.Fork.translate
