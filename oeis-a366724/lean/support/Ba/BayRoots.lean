import BayLattice
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Continuity

/-! Rational intervals for the real root and the real and imaginary parts of a complex root. -/
namespace A366724.Bay
open Elm

structure Sky where
  t : ℝ
  s : ℝ
  cubic : F t 1=0
  quad : 4*s^2=3*t^2-2*t-2477025
  tl : 120821507/100000 ≤ t
  tu : t ≤ 120821508/100000
  sl : 689186/1000 ≤ s
  su : s ≤ 689187/1000

theorem exists_sky : Nonempty Sky := by
  let p (x : ℝ) := F x 1
  have ct : Continuous p := by unfold p F;continuity
  have v : (0:ℝ) ∈ Set.Icc (p (120821507/100000)) (p (120821508/100000)) := by
    constructor <;> norm_num [p,F]
  obtain ⟨x,⟨l,u⟩,h⟩ := intermediate_value_Icc
    (by norm_num : (120821507:ℝ)/100000 ≤ 120821508/100000) ct.continuousOn v
  let s := Real.sqrt ((3*x^2-2*x-2477025)/4)
  have q : 0 ≤ (3*x^2-2*x-2477025)/4 := by nlinarith
  have r : 4*s^2=3*x^2-2*x-2477025 := by unfold s;rw [Real.sq_sqrt q];ring
  have sp : 0 ≤ s := Real.sqrt_nonneg _
  refine ⟨x,s,h,r,l,u,?_,?_⟩
  · nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 120821507/100000) l 2]
  nlinarith [pow_le_pow_left₀ (by linarith : 0 ≤ x) u 2]

namespace Sky
noncomputable section
variable (e : Sky)

def r := (1-e.t)/2
def u := (e.t^2-215*e.t-412782)/48
def v := (-1-e.u)/2
def w := -(e.t+214)*e.s/48

theorem tb : 1208 ≤ e.t ∧ e.t ≤ 1209 := by constructor <;> linarith [e.tl,e.tu]
theorem sb : 689 ≤ e.s ∧ e.s ≤ 690 := by constructor <;> linarith [e.sl,e.su]
theorem rb : -604 ≤ e.r ∧ e.r ≤ -603 := by unfold r;constructor <;> linarith [e.tl,e.tu]
theorem ub : 16400 ≤ e.u ∧ e.u ≤ 16401 := by
  have a := e.tl
  have b := e.tu
  unfold u
  constructor
  · nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 120821507/100000) a 2]
  nlinarith [pow_le_pow_left₀ (by linarith : 0 ≤ e.t) b 2]
theorem vb : -8201 ≤ e.v ∧ e.v ≤ -8200 := by
  unfold v;constructor <;> linarith [e.ub.1,e.ub.2]
theorem wb : -20421 ≤ e.w ∧ e.w ≤ -20420 := by
  have a := mul_le_mul e.tl e.sl (by norm_num) (by linarith [e.tl])
  have b := mul_le_mul e.tu e.su (by linarith [e.sl]) (by norm_num)
  unfold w
  constructor <;> linarith [e.sl,e.su]

def vol := (e.r-e.t)*e.w-(e.v-e.u)*e.s
theorem vol_bounds : 53900000 < e.vol ∧ e.vol < 53999000 := by
  have u : 1811 ≤ e.t-e.r := by linarith [e.tb.1,e.rb.2]
  have v : e.t-e.r ≤ 1813 := by linarith [e.tb.2,e.rb.1]
  have w : 24600 ≤ e.u-e.v := by linarith [e.ub.1,e.vb.2]
  have z : e.u-e.v ≤ 24602 := by linarith [e.ub.2,e.vb.1]
  have a := mul_le_mul u (neg_le_neg e.wb.2) (by norm_num) (by linarith)
  have b := mul_le_mul w e.sb.1 (by norm_num) (by linarith)
  have c := mul_le_mul v (neg_le_neg e.wb.1) (by linarith [e.wb.2]) (by norm_num)
  have d := mul_le_mul z e.sb.2 (by linarith [e.sb.1]) (by norm_num)
  unfold vol
  constructor <;> linarith only [a,b,c,d]

end
end Sky
end A366724.Bay
#print axioms A366724.Bay.exists_sky
#print axioms A366724.Bay.Sky.vol_bounds
