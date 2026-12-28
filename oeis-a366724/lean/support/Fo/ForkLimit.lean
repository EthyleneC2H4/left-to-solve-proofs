import ForkResult
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.FunProp

namespace A366724.Fork
variable {u v x t g : ℝ}

def limit (u v t : ℝ) := 0 < t ∧
  t*(t^2+v^4-12*(u*(u+v))^2)=4*scale u v

def real_point (u v g x : ℝ) :=
  x*(x^2+(v^2*g)^2-12*(u*(u+v)*g)^2)=4*scale u v*g^3+29*v^2*x-192*v^3

theorem exists_limit (up : 0 < u) (vp : 0 < v) : ∃ t : ℝ, limit u v t := by
  let m := u*(u+v)
  let k := 4*scale u v
  have mp : 0 < m := by unfold m;positivity
  have kp : 0 < k := by unfold k scale;positivity
  let z := 4*m+k+1
  have zp : 0 < z := by unfold z;positivity
  let F := fun w : ℝ ↦ w*(w^2+v^4-12*m^2)
  have low : F 0 < k := by unfold F;simpa using kp
  have high : k ≤ F z := by
    have r : 1 ≤ z^2+v^4-12*m^2 := by
      unfold z
      rw [← sub_nonneg]
      ring_nf
      positivity
    unfold F
    have f : k ≤ z := by unfold z;linarith
    linarith only [f,mul_le_mul_of_nonneg_left r zp.le]
  have c : Continuous F := by unfold F;fun_prop
  obtain ⟨t,⟨a,_⟩,b⟩ := intermediate_value_Icc zp.le c.continuousOn
    (show k ∈ Set.Icc (F 0) (F z) from ⟨low.le,high⟩)
  exact ⟨t,lt_of_le_of_ne a (by intro e;rw [e,b] at low;exact (lt_irrefl _ low)),b⟩

theorem eval_limit (r : limit u v t) :
    t*g*((t*g)^2+(v^2*g)^2-12*(u*(u+v)*g)^2)=4*scale u v*g^3 := by
  linear_combination g^3*r.2

theorem unique_limit {w : ℝ} (up : 0 < u) (vp : 0 < v) (r : limit u v t) (s : limit u v w) :
    t=w := by
  have p : 0 < w^2+v^4-12*(u*(u+v))^2 := by
    apply pos_of_mul_pos_right _ s.1.le
    rw [s.2];unfold scale;positivity
  have g : 0 < t^2+t*w+(w^2+v^4-12*(u*(u+v))^2) :=
    add_pos (add_pos (sq_pos_of_ne_zero r.1.ne') (mul_pos r.1 s.1)) p
  apply mul_right_cancel₀ g.ne'
  linear_combination r.2-s.2

theorem sharp (up : 0 < u) (vp : 0 < v) (gp : 0 < g) (s : 20*v < x)
    (e : real_point u v g x) (y : limit u v t) :
    0 < x-t*g ∧ 100*u*g*(x-t*g) < 253*v := by
  have tp := y.1
  have xp : 0 < x := by linarith only [s,vp]
  have r := eval_limit (g:=g) y
  let C := coef u v x (t*g) g
  have p : (x-t*g)*C = 29*v^2*x-192*v^3 := by
    unfold C coef
    unfold real_point at e
    linear_combination e-r
  have f : 2900*u*v*g*x < 253*C :=
    margin up vp xp (mul_pos tp gp) gp r.ge
  have cp : 0 < C := by linarith only [f,show 0 < 2900*u*v*g*x by positivity]
  have h : 0 < x-t*g := by
    apply pos_of_mul_pos_left _ cp.le
    rw [p,show 29*v^2*x-192*v^3=v^2*(29*x-192*v) by ring]
    exact mul_pos (by positivity) (by linarith only [s,vp])
  refine ⟨h,?_⟩
  apply lt_of_mul_lt_mul_right _ (show 0 ≤ 29*v*x by positivity)
  linarith only [mul_lt_mul_of_pos_left f h,p,show 0 < v^3 by positivity]

end A366724.Fork
#print axioms A366724.Fork.exists_limit
#print axioms A366724.Fork.unique_limit
#print axioms A366724.Fork.sharp
