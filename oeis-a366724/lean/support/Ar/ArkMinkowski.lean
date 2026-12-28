import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.MeasureTheory.Group.GeometryOfNumbers
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
open Module MeasureTheory Set

/-! A rectangular form of the geometry of numbers in dimension three. -/
namespace A366724.Ark
open scoped ENNReal

abbrev Space := Fin 3 → ℝ
abbrev Mat := Matrix (Fin 3) (Fin 3) ℝ

theorem volume_box {u v : ℝ} (a : 0 < u) (b : 0 < v) :
    let w : Space := ![u,v,v]
    volume (Set.Icc (-w) w) = ENNReal.ofReal (u*v^2) * 2^3 := by
  dsimp only
  rw [Real.volume_Icc_pi,Fin.prod_univ_three]
  change ENNReal.ofReal (u- -u)*ENNReal.ofReal (v- -v)*ENNReal.ofReal (v- -v)=_
  have t : 0 ≤ u- -u := by linarith
  have r : 0 ≤ v- -v := by linarith
  rw [← ENNReal.ofReal_mul t,
    ← ENNReal.ofReal_mul (mul_nonneg t r)]
  rw [show (u- -u)*(v- -v)*(v- -v)=u*v^2*2^3 by ring,ENNReal.ofReal_mul (by positivity),
    ENNReal.ofReal_pow (by norm_num)]
  norm_num

theorem short_vector (A : Mat) (w : Space) (n : A.det ≠ 0)
    (z : ENNReal.ofReal |A.det| * 2^3 < volume (Set.Icc (-w) w)) :
    ∃ q : Fin 3 → ℤ, (∑ i, q i • A i) ≠ (0:Space) ∧
      (∑ i, q i • A i) ∈ Set.Icc (-w) w := by
  let b := basisOfLinearIndependentOfCardEqFinrank
    (Matrix.linearIndependent_rows_of_det_ne_zero n) (by simp)
  have be : ⇑b=(fun i ↦ A i) := coe_basisOfLinearIndependentOfCardEqFinrank _ _
  have symm : ∀ x ∈ Set.Icc (-w) w, -x ∈ Set.Icc (-w) w := by
    intro x h
    exact ⟨neg_le_neg h.2,neg_le.mp h.1⟩
  have e : volume (ZSpan.fundamentalDomain b)*2^finrank ℝ Space < volume (Set.Icc (-w) w) := by
    rw [ZSpan.volume_fundamentalDomain,be,show finrank ℝ Space=3 by simp [Space]]
    exact z
  have : Countable (Submodule.span ℤ (Set.range b)).toAddSubgroup :=
    inferInstanceAs (Countable (Submodule.span ℤ (Set.range b)))
  obtain ⟨x,k,g⟩ := exists_ne_zero_mem_lattice_of_measure_mul_two_pow_lt_measure
    (ZSpan.isAddFundamentalDomain' b volume) symm (convex_Icc _ _) e
  have y : (x:Space) ∈ Submodule.span ℤ (Set.range b) := x.property
  obtain ⟨q,f⟩ := (Submodule.mem_span_range_iff_exists_fun ℤ).mp y
  conv at f => lhs; rw [be]
  refine ⟨q,?_,?_⟩
  · rw [f]
    exact fun z ↦ k (Subtype.ext z)
  rwa [f]

theorem box (A : Mat) {u v : ℝ} (hp : 0 < u) (vp : 0 < v) (n : A.det ≠ 0)
    (h : |A.det| < u*v^2) :
    ∃ q : Fin 3 → ℤ, (∑ i, q i • A i) ≠ (0:Space) ∧
      |(∑ i, q i • A i) 0| ≤ u ∧ |(∑ i, q i • A i) 1| ≤ v ∧ |(∑ i, q i • A i) 2| ≤ v := by
  let w : Space := ![u,v,v]
  have t : ENNReal.ofReal |A.det| * 2^3 < volume (Set.Icc (-w) w) := by
    rw [volume_box hp vp]
    exact (ENNReal.mul_lt_mul_iff_left (by norm_num) (by finiteness)).mpr
      ((ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr h)
  obtain ⟨q,b,x,y⟩ := short_vector A w n t
  exact ⟨q,b,abs_le.mpr ⟨x 0,y 0⟩,abs_le.mpr ⟨x 1,y 1⟩,abs_le.mpr ⟨x 2,y 2⟩⟩

end A366724.Ark
#print axioms A366724.Ark.box
