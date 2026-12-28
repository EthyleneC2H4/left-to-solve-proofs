import PeakLattice
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Continuity

/-! Rational intervals for the real root and the real and imaginary parts of a complex root. -/
namespace A366724.Peak
open Elm

structure Sky where
  t : ℝ
  s : ℝ
  cubic : F t 1=0
  quad : 4*s^2=3*t^2-2*t-135681
  tl : 357098369/100000 ≤ t
  tu : t ≤ 357098370/100000
  sl : 30867843/10000 ≤ s
  su : s ≤ 30867844/10000

theorem exists_sky : Nonempty Sky := by
  let p (x : ℝ) := F x 1
  have ct : Continuous p := by unfold p F;continuity
  have v : (0:ℝ) ∈ Set.Icc (p (357098369/100000)) (p (357098370/100000)) := by
    constructor <;> norm_num [p,F]
  obtain ⟨x,⟨l,u⟩,h⟩ := intermediate_value_Icc
    (by norm_num : (357098369:ℝ)/100000 ≤ 357098370/100000) ct.continuousOn v
  let s := Real.sqrt ((3*x^2-2*x-135681)/4)
  have q : 0 ≤ (3*x^2-2*x-135681)/4 := by nlinarith
  have r : 4*s^2=3*x^2-2*x-135681 := by unfold s;rw [Real.sq_sqrt q];ring
  have sp : 0 ≤ s := Real.sqrt_nonneg _
  refine ⟨x,s,h,r,l,u,?_,?_⟩
  · nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 357098369/100000) l 2]
  nlinarith [pow_le_pow_left₀ (by linarith : 0 ≤ x) u 2]

namespace Sky
noncomputable section
variable (e : Sky)

def r := (1-e.t)/2
def u := (e.t^2-5*e.t-22608)/12
def v := (1-e.u)/2
def w := -(e.t+4)*e.s/12

theorem tb : 3570 ≤ e.t ∧ e.t ≤ 3571 := by constructor <;> linarith [e.tl,e.tu]
theorem sb : 3086 ≤ e.s ∧ e.s ≤ 3087 := by constructor <;> linarith [e.sl,e.su]
theorem rb : -1785 ≤ e.r ∧ e.r ≤ -1784 := by unfold r;constructor <;> linarith [e.tl,e.tu]
theorem ub : 1059288 ≤ e.u ∧ e.u ≤ 1059289 := by
  have a := e.tl
  have b := e.tu
  unfold u
  constructor
  · nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 357098369/100000) a 2]
  nlinarith [pow_le_pow_left₀ (by linarith : 0 ≤ e.t) b 2]
theorem vb : -529644 ≤ e.v ∧ e.v ≤ -529643 := by
  unfold v;constructor <;> linarith [e.ub.1,e.ub.2]
theorem wb : -919601 ≤ e.w ∧ e.w ≤ -919600 := by
  have a := mul_le_mul e.tl e.sl (by norm_num) (by linarith [e.tl])
  have b := mul_le_mul e.tu e.su (by linarith [e.sl]) (by norm_num)
  unfold w
  constructor <;> linarith [e.sl,e.su]

def vol := (e.r-e.t)*e.w-(e.v-e.u)*e.s
theorem vol_bounds : 9820000000 < e.vol ∧ e.vol < 9840000000 := by
  have u : 5354 ≤ e.t-e.r := by linarith [e.tb.1,e.rb.2]
  have v : e.t-e.r ≤ 5357 := by linarith [e.tb.2,e.rb.1]
  have w : 1588931 ≤ e.u-e.v := by linarith [e.ub.1,e.vb.2]
  have z : e.u-e.v ≤ 1588933 := by linarith [e.ub.2,e.vb.1]
  have a := mul_le_mul u (neg_le_neg e.wb.2) (by norm_num) (by linarith)
  have b := mul_le_mul w e.sb.1 (by norm_num) (by linarith)
  have c := mul_le_mul v (neg_le_neg e.wb.1) (by linarith [e.wb.2]) (by norm_num)
  have d := mul_le_mul z e.sb.2 (by linarith [e.sb.1]) (by norm_num)
  unfold vol
  constructor <;> linarith only [a,b,c,d]

end
end Sky
end A366724.Peak
#print axioms A366724.Peak.exists_sky
#print axioms A366724.Peak.Sky.vol_bounds
