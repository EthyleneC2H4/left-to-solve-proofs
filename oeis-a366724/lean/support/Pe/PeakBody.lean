import PeakEmbeddings
import ArkMinkowski

/-! The box in the three embedding coordinates. -/
namespace A366724.Peak
open Elm
open A366724.Ark (Mat box)
noncomputable section

structure Height (P : Base) (H : ℕ) : Prop where
  pos : 0 < H
  volume : 96825600000000000000*P.g^2 < H^3

structure Tiny (e : Sky) (H : ℕ) (a : Elm ℤ) : Prop where
  nonneg : 0 ≤ e.a a
  real_le : e.a a ≤ H
  re : |e.b a| ≤ 2*H
  im : |e.c a| ≤ 2*H

namespace Sky

variable (e : Sky) (P : Base) (p q : ℤ)

def rows : Mat :=
  ![![(P.w:ℝ),P.w,0],
    ![e.t-p,e.r-p,e.s],
    ![P.g*e.u-q,P.g*e.v-q,P.g*e.w]]

theorem detrows :
    (e.rows P p q).det = P.w*(P.g:ℝ)*e.vol := by
  rw [Matrix.det_fin_three]
  simp [rows,vol]
  ring

theorem eval_rows (z : Fin 3 → ℤ) :
    let d := vec P p q (z 0) (z 1) (z 2)
    (∑ i, z i • (e.rows P p q) i)=![e.a d,e.b d,e.c d] := by
  dsimp only
  rw [Fin.sum_univ_three]
  funext i
  fin_cases i <;> simp [rows,vec,a,b,c,zsmul_eq_mul] <;> ring

def width (H : ℕ) := Real.sqrt (H*e.a P.A)
def radius (H : ℕ) := Real.sqrt (H*Real.sqrt (e.mag P.A))

theorem size {H : ℕ} (v : Height P H) :
    |(e.rows P p q).det| < e.width P H*(e.radius P H)^2 := by
  have u := e.vol_bounds
  have g : (0:ℝ)<P.g := by exact_mod_cast P.pos
  have n : (0:ℝ)<P.w := by exact_mod_cast P.wp
  have h : (0:ℝ)<H := by exact_mod_cast v.pos
  have l : (96825600000000000000:ℝ)*P.g^2 < (H:ℝ)^3 := by exact_mod_cast v.volume
  obtain ⟨r,a⟩ := e.alpha_positive P
  rw [detrows]
  have w : (e.width P H*(e.radius P H)^2)^2 = (H:ℝ)^3*P.w^2 := by
    unfold width radius
    rw [Real.sq_sqrt (by positivity),mul_pow,Real.sq_sqrt (by positivity),
      mul_pow,Real.sq_sqrt a.le,← e.original]
    ring
  have k : e.vol^2 < 96825600000000000000 := by nlinarith [u.1,u.2]
  have x : |P.w*(P.g:ℝ)*e.vol|^2 < (e.width P H*(e.radius P H)^2)^2 := by
    rw [w,sq_abs,mul_pow,mul_pow]
    have y := mul_lt_mul_of_pos_left k (show 0 < (P.g:ℝ)^2 by positivity)
    rw [mul_comm ((P.g:ℝ)^2) 96825600000000000000] at y
    rw [mul_assoc,mul_comm ((P.w:ℝ)^2)]
    exact mul_lt_mul_of_pos_right (y.trans l) (by positivity)
  exact lt_of_pow_lt_pow_left₀ 2 (by unfold width radius;positivity) x

variable {P} {H : ℕ}
theorem short (h : Height P H) :
    ∃ d : Elm ℤ, Member P d ∧ d ≠ 0 ∧ |e.a d| ≤ e.width P H ∧
      |e.b d| ≤ e.radius P H ∧ |e.c d| ≤ e.radius P H := by
  obtain ⟨u,v,l⟩ := lattice P
  have vp := h.pos
  obtain ⟨a,b⟩ := e.alpha_positive P
  have s := e.vol_bounds.1
  have w := P.wp
  have g := P.pos
  have ne : (e.rows P u v).det ≠ 0 := by
    rw [detrows]
    have : 0 < e.vol := by linarith
    positivity
  obtain ⟨z,n,k,t,f⟩ := box _ (by unfold width;positivity) (by unfold radius;positivity)
    ne (e.size P u v h)
  let d := vec P u v (z 0) (z 1) (z 2)
  have j : (∑ i, z i • (e.rows P u v) i)=![e.a d,e.b d,e.c d] := e.eval_rows _ _ _ _
  rw [j] at n k t f
  refine ⟨d,l _ _ _,?_,k,t,f⟩
  intro r
  apply n
  rw [r]
  funext i
  fin_cases i <;> simp [Sky.a,Sky.b,Sky.c,zero_def]

end Sky
end
end A366724.Peak
#print axioms A366724.Peak.Sky.short
