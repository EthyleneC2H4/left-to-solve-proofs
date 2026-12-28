import ForkRestore
import TubeCheck

namespace A366724.Tube
open Fork
variable {u v x g a d N : ℤ} {r : ℕ}

theorem translate (x u v g : ℤ) :
    eval (data u v) x g=Fork.base u v x g-29*(v*x+(v^2-2*u^2)*g)+192*v := by
  unfold eval data Fork.base
  dsimp only
  ring

theorem realize (x u v g : ℤ) :
    plane u v (Z x u v g) g=v^2*eval (data u v) (2*x+1) g := by
  rw [translate]
  unfold plane head M Fork.base Z
  ring

theorem point {t : ℝ} (z : 0 < u) (w : 0 < v) (k : limit u v t)
    (p : 0 < d) (r : 0 < offset u v a d) :
    let δ := (d:ℝ)*direction u v t-a
    let m : ℝ := offset u v a d
    let b := coef (u:ℝ) v m (d*t) d
    0 < b ∧ (leading u v (offset u v a d) d:ℝ) = -(v:ℝ)*δ*b := by
  intro δ m b
  have wp : (0:ℝ)<v := by exact_mod_cast w
  have up : (0:ℝ)<u := by exact_mod_cast z
  have dp : (0:ℝ)<d := by exact_mod_cast p
  have tp := k.1
  have q : 0 < m := by unfold m;exact_mod_cast r
  have l := eval_limit (g:=(d:ℝ)) k
  constructor
  · have a₁ := margin up wp q (mul_pos tp dp) dp l.ge
    rw [mul_comm t] at a₁
    unfold b
    linarith only [a₁,show 0 < 2900*(u:ℝ)*v*d*m by positivity]
  have i : -(v:ℝ)*δ=m-d*t := by
    unfold δ direction m offset
    push_cast
    field_simp
    ring
  rw [i]
  unfold b m coef leading
  push_cast
  unfold scale at l
  linear_combination l

theorem interval {t : ℝ} (z : 0 < u) (w : 0 < v) (k : limit u v t)
    (s : test u v N a d r) :
    (a:ℝ) < d*direction u v t ∧ d*direction u v t < a+1 := by
  obtain ⟨dp,_,_,pos,m,n⟩ := s
  have e : 0 < offset u v (a+1) d := by unfold offset at *;nlinarith
  have wp : (0:ℝ)<v := by exact_mod_cast w
  obtain ⟨cl,l⟩ := point z w k dp pos
  obtain ⟨ch,h⟩ := point z w k dp e
  have x : (leading u v (offset u v a d) d:ℝ)<0 := by exact_mod_cast m
  have y : (0:ℝ)<leading u v (offset u v (a+1) d) d := by exact_mod_cast n
  rw [l] at x
  rw [h,Int.cast_add,Int.cast_one] at y
  constructor
  · by_contra! t₀
    exact x.not_ge (mul_nonneg (mul_nonneg_of_nonpos_of_nonpos (by linarith)
      (sub_nonpos.mpr t₀)) cl.le)
  by_contra! t₀
  exact y.not_ge (mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
    (by linarith) (sub_nonneg.mpr t₀)) ch.le)

end A366724.Tube
#print axioms A366724.Tube.interval
