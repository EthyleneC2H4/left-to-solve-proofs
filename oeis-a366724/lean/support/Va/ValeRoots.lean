import ValeLattice
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Continuity

/-! Rational intervals for the real root and the real and imaginary parts of a complex root. -/
namespace A366724.Vale
open Elm

structure Sky where
  t : ℝ
  s : ℝ
  cubic : F t 1=0
  quad : 4*s^2=3*t^2-6*t-13815945
  tl : 821903219/100000 ≤ t
  tu : t ≤ 821903220/100000
  sl : 68700839/10000 ≤ s
  su : s ≤ 68700840/10000

theorem exists_sky : Nonempty Sky := by
  let p (x : ℝ) := F x 1
  have ct : Continuous p := by unfold p F;continuity
  have v : (0:ℝ) ∈ Set.Icc (p (821903219/100000)) (p (821903220/100000)) := by
    constructor <;> norm_num [p,F]
  obtain ⟨x,⟨l,u⟩,h⟩ := intermediate_value_Icc
    (by norm_num : (821903219:ℝ)/100000 ≤ 821903220/100000) ct.continuousOn v
  let s := Real.sqrt ((3*x^2-6*x-13815945)/4)
  have q : 0 ≤ (3*x^2-6*x-13815945)/4 := by nlinarith
  have r : 4*s^2=3*x^2-6*x-13815945 := by unfold s;rw [Real.sq_sqrt q];ring
  have sp : 0 ≤ s := Real.sqrt_nonneg _
  refine ⟨x,s,h,r,l,u,?_,?_⟩
  · nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 821903219/100000) l 2]
  nlinarith [pow_le_pow_left₀ (by linarith : 0 ≤ x) u 2]

namespace Sky
noncomputable section
variable (e : Sky)

def r := (3-e.t)/2
def u := (e.t^2-435*e.t-2302224)/768
def v := (-e.u)/2
def w := -(e.t+432)*e.s/768

theorem tb : 8219 ≤ e.t ∧ e.t ≤ 8220 := by constructor <;> linarith [e.tl,e.tu]
theorem sb : 6870 ≤ e.s ∧ e.s ≤ 6871 := by constructor <;> linarith [e.sl,e.su]
theorem rb : -4109 ≤ e.r ∧ e.r ≤ -4108 := by unfold r;constructor <;> linarith [e.tl,e.tu]
theorem ub : 80305 ≤ e.u ∧ e.u ≤ 80306 := by
  have a := e.tl
  have b := e.tu
  unfold u
  constructor
  · nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 821903219/100000) a 2]
  nlinarith [pow_le_pow_left₀ (by linarith : 0 ≤ e.t) b 2]
theorem vb : -40153 ≤ e.v ∧ e.v ≤ -40152 := by
  unfold v;constructor <;> linarith [e.ub.1,e.ub.2]
theorem wb : -77388 ≤ e.w ∧ e.w ≤ -77387 := by
  have a := mul_le_mul e.tl e.sl (by norm_num) (by linarith [e.tl])
  have b := mul_le_mul e.tu e.su (by linarith [e.sl]) (by norm_num)
  unfold w
  constructor <;> linarith [e.sl,e.su]

def vol := (e.r-e.t)*e.w-(e.v-e.u)*e.s
theorem vol_bounds : 1780000000 < e.vol ∧ e.vol < 1782000000 := by
  have u : 12327 ≤ e.t-e.r := by linarith [e.tb.1,e.rb.2]
  have v : e.t-e.r ≤ 12329 := by linarith [e.tb.2,e.rb.1]
  have w : 120457 ≤ e.u-e.v := by linarith [e.ub.1,e.vb.2]
  have z : e.u-e.v ≤ 120459 := by linarith [e.ub.2,e.vb.1]
  have a := mul_le_mul u (neg_le_neg e.wb.2) (by norm_num) (by linarith)
  have b := mul_le_mul w e.sb.1 (by norm_num) (by linarith)
  have c := mul_le_mul v (neg_le_neg e.wb.1) (by linarith [e.wb.2]) (by norm_num)
  have d := mul_le_mul z e.sb.2 (by linarith [e.sb.1]) (by norm_num)
  unfold vol
  constructor <;> linarith only [a,b,c,d]

end
end Sky
end A366724.Vale
#print axioms A366724.Vale.exists_sky
#print axioms A366724.Vale.Sky.vol_bounds
