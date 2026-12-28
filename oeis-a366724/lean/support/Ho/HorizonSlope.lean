import HorizonCurve

/-! Chord coordinates for the marked point, with the sequence indexed from 1. -/
namespace A366724.Horizon
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

def ordinate : W.Point → ℚ
  | .zero => 0
  | .some _ y _ => y

def t (i : ℕ) := -abscissa (i • mark)-8
def v (i : ℕ) := 28*ordinate (i • mark)+784-15*t i
def slopeAt (i : ℕ) := v i/t i

theorem one : t 1 = 0 ∧ v 1 = 0 ∧ slopeAt 1 = 0 := by
  norm_num [slopeAt,t,v,abscissa,ordinate,mark]

theorem two : t 2 = -19041/784 ∧ v 2=1568-30*t 2 := by
  have hn : (-28:ℚ) ≠ W.negY (-8) (-28) := by rw [neg];norm_num
  unfold v t mark
  rw [two_smul,Point.add_self_of_Y_ne hn]
  simp only [abscissa,ordinate,addY,neg,negAddY,chord,slope_of_Y_ne rfl hn]
  norm_num [W,negY]

theorem away {i : ℕ} (h : 2 ≤ i) : t i ≠ 0 := by
  have a := infinite i (by omega)
  unfold t
  generalize e : i • mark=q at *
  cases q with
  | zero => exact (a rfl).elim
  | some x y g =>
    rw [abscissa]
    intro z
    have w : x= -8 := by linarith
    rcases (Point.X_eq_iff (h₁:=g) (h₂:=regular)).mp w with u|u
    · have b : i • mark=mark := e.trans u
      have c : i=(i-1)+1 := by omega
      rw [c,add_smul,one_smul,add_eq_right] at b
      exact infinite (i-1) (by omega) b
    have b : i • mark= -mark := e.trans u
    apply infinite (i+1) (by omega)
    rw [add_smul,one_smul,b,neg_add_cancel]

theorem eqn (i : ℕ) (h : 1 ≤ i) :
    (v i)^2+(30*t i-1568)*v i+19041*(t i)^2+784*(t i)^3=0 := by
  have a := infinite i h
  unfold v t
  generalize i • mark=q at *
  cases q with
  | zero => exact (a rfl).elim
  | some x y g =>
    simp only [abscissa,ordinate]
    linear_combination 784*((on_iff x y).mp g.1)

theorem step {i : ℕ} (h : 2 ≤ i) :
    t (i+1) = -24-t i-((slopeAt i+15)/28)^2 ∧
    v (i+1) = 1568-(30+slopeAt i)*t (i+1) := by
  have a := infinite i (by omega)
  have k := away h
  unfold slopeAt v t
  rw [add_smul,one_smul]
  unfold t at k
  generalize e : i • mark=q at *
  cases q with
  | zero => exact (a rfl).elim
  | some x y g =>
    rw [abscissa] at k
    have hx : x ≠ -8 := by intro eq;apply k;linarith
    have ne : x- -8 ≠ 0 := sub_ne_zero.mpr hx
    rw [add_comm,mark,Point.add_of_X_ne (Ne.symm hx)]
    simp only [abscissa,ordinate,addY,neg,negAddY,chord,slope_of_X_ne (Ne.symm hx)]
    have e1 : (28*y+784-15*(-x-8))/(-x-8) = -28*((-28-y)/(-8-x))-15 := by
      have l : -8-x ≠ 0 := sub_ne_zero.mpr hx.symm
      field_simp
      ring
    rw [e1]
    constructor <;> ring

end
end A366724.Horizon
#print axioms A366724.Horizon.step
#print axioms A366724.Horizon.away
