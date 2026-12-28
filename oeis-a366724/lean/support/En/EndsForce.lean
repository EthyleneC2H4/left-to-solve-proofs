import EndsBase

namespace A366724.LastFour

def X (r d : ℤ) := (2*r+d)^2
def Z (d : ℤ) := d^2
def V (r d : ℤ) := 12*X r d+4*Z d-116
def W (r d : ℤ) := 58*(X r d+Z d)+768*d
def G (r d : ℤ) := X r d^2+6*X r d*Z d+Z d^2

def R (r d y : ℤ) :=
  (6*(X r d+Z d)-4*d*y)*y^2+G r d-V r d*d*y-W r d

variable {r d x y : ℤ}

theorem coefficients (hd : 1 ≤ d) (dr : d ≤ r) :
    V r d ≤ 112*r^2 ∧ W r d ≤ 1348*r^2 ∧ 0 ≤ G r d := by
  have dp : 0 ≤ d := by omega
  have rp : 0 ≤ r := by omega
  have rd : d ≤ r^2 := by nlinarith only [hd,dr,sq_nonneg (r-1)]
  have a : X r d ≤ 9*r^2 := by
    unfold X
    nlinarith only [mul_nonneg (show 0 ≤ r-d by omega) (show 0 ≤ 5*r+d by omega)]
  have b : Z d ≤ r^2 := pow_le_pow_left₀ dp dr 2
  unfold V W G
  refine ⟨by linarith only [a,b],by linarith only [a,b,rd],?_⟩
  unfold X Z
  positivity

theorem margin (hd : 1 ≤ d) (dr : d ≤ r)
    (x0 : 4000 ≤ x) (y0 : 4000 ≤ y) (xr : 18*r ≤ x) (yr : 18*r ≤ y) :
    32768*x*y ≤ 4*d*x^2*y^2-V r d*d*x*y+(G r d-W r d)*(x+y) := by
  obtain ⟨a,b,c⟩ := coefficients hd dr
  have dp : 0 ≤ d := by omega
  have rp : 0 ≤ r := by omega
  have xp : 0 ≤ x := by omega
  have yp : 0 ≤ y := by omega
  have base : 1348*(x+y) ≤ x*y := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr x0) (sub_nonneg.mpr y0),x0,y0]
  have small : 324*r^2 ≤ x*y := by
    linarith only [mul_le_mul xr yr (by positivity) xp]
  have big : 32768 ≤ x*y := by
    linarith only [mul_le_mul x0 y0 (by decide) xp]
  have l : V r d*d + r^2 + 32768 ≤ 4*d*x*y := by
    linarith only [mul_le_mul_of_nonneg_right a dp,mul_le_mul_of_nonneg_left small dp,
      mul_le_mul_of_nonneg_right hd (sq_nonneg r),mul_le_mul_of_nonneg_right hd
      (mul_nonneg xp yp),big,sq_nonneg r]
  linarith only [mul_le_mul_of_nonneg_right l (mul_nonneg xp yp),
    mul_le_mul_of_nonneg_right b (add_nonneg xp yp),
    mul_le_mul_of_nonneg_right base (sq_nonneg r),mul_nonneg c (add_nonneg xp yp)]

theorem identity (r d x y : ℤ) :
    R r d x*y^2-R r d y*x^2 =
      (y-x)*(4*d*x^2*y^2-V r d*d*x*y+(G r d-W r d)*(x+y)) := by
  unfold R
  ring

theorem tilt (hd : 1 ≤ d) (dr : d ≤ r)
    (x0 : 4000 ≤ x) (y0 : 4000 ≤ y) (xr : 18*r ≤ x) (yr : 18*r ≤ y) (xy : x ≤ y) :
    (32768*y < R r d y → 32768*x < R r d x) ∧
    (R r d x < -(32768*x) → R r d y < -(32768*y)) := by
  have w := mul_le_mul_of_nonneg_left (margin hd dr x0 y0 xr yr) (sub_nonneg.mpr xy)
  rw [← identity] at w
  have px : 0 < x^2 := pow_pos (by omega) _
  have py : 0 < y^2 := pow_pos (by omega) _
  constructor
  · intro h
    exact (mul_lt_mul_iff_left₀ py).mp (by linarith only [w,mul_lt_mul_of_pos_right h px])
  intro h
  have g : 0 ≤ (y-x)*(32768*x*y) := by
    have := sub_nonneg.mpr xy
    have : 0 < x := by omega
    have : 0 < y := by omega
    positivity
  exact (mul_lt_mul_iff_left₀ px).mp (by linarith only [w,g,mul_lt_mul_of_pos_right h py])

end A366724.LastFour
#print axioms A366724.LastFour.tilt

