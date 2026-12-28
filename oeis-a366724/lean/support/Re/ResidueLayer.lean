import Mathlib.Algebra.Polynomial.Div
import StratumBuild

/-! Extracting an exact linear cofactor by weighted division. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

variable {m n j k : ℕ} {p q : V} {a b w : U} {t u : ℚ}

theorem outer_layer (h : Layer (liftAt j p) m a) (e : m=k+j*n) :
    Layer (p.coeff n) k (a.coeff n) := by
  refine ⟨natDegree_le_iff_coeff_eq_zero.mpr (fun l r ↦ lift_bound h.le (by omega)),?_⟩
  rw [← h.atK,e,lift_top]

theorem degree_at_edge (h : Layer (liftAt 2 p) (2*n) a) :
    p.natDegree ≤ n ∧ p.coeff n=C (a.coeff n) := by
  have b := outer_layer (n:=n) (k:=0) h (by omega)
  refine ⟨natDegree_le_iff_coeff_eq_zero.mpr (fun l r ↦ lift_under h.le (by omega)),?_⟩
  ext i
  rw [coeff_C]
  split
  · next e => rw [e,b.atK]
  next e => exact coeff_eq_zero_of_natDegree_lt (b.le.trans_lt (by omega))

theorem edge_const (h : Layer (liftAt 2 p) (2*n) (C t*X^n)) :
    p.natDegree ≤ n ∧ p.coeff n=C t := by
  simpa using degree_at_edge h

theorem layer_line (h : Layer a 2 t) :
    Layer (liftAt 2 (X-C a)) 2 (X-C t) := by
  have e : Layer (a.map (C : ℚ →+* U)) 2 (C t) :=
    ⟨natDegree_map_le.trans h.le,by rw [coeff_map,h.atK]⟩
  rw [map_sub,lift_C]
  exact (layer_E _).sub e

theorem symbol_dvd (x : Layer (liftAt 2 p) m a) (v : a ≠ 0)
    (y : Layer (liftAt 2 q) n b) (w : b ≠ 0) (z : p ∣ q) : a ∣ b := by
  obtain ⟨f,rfl⟩ := z
  rw [map_mul] at y
  have u : liftAt 2 f ≠ 0 := right_ne_zero_of_mul (y.ne w)
  have j := y.full w
  rw [natDegree_mul (x.ne v) u,x.full v] at j
  exact ⟨_, by rw [← y.atK,← j,coeff_mul_add_eq_of_natDegree_le x.le le_rfl,x.atK]⟩

theorem edge_eval (v : u ≠ 0) (w : t ≠ 0) (x : Layer a 2 t)
    (y : Layer (liftAt 2 p) (2*n) (C u*X^n)) : p.eval a ≠ 0 := by
  have e : C u*X^n ≠ (0:U) := mul_ne_zero (C_ne_zero.mpr v) (pow_ne_zero _ X_ne_zero)
  intro z
  have b := symbol_dvd (layer_line x) (X_sub_C_ne_zero t) y e (dvd_iff_isRoot.mpr z)
  have k := eval_eq_zero_of_dvd_of_eval_eq_zero b (show eval t (X-C t)=0 by simp)
  rw [eval_mul,eval_C,eval_pow,eval_X] at k
  exact mul_ne_zero v (pow_ne_zero n w) k

end
end A366724.Horizon
#print axioms A366724.Horizon.edge_eval
