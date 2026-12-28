import StemDouble

namespace A366724.Stem
open Lilt
noncomputable section

structure Params (a b c : ℝ) : Prop where
  small : |a| ≤ 1/100
  first : -1 ≤ b
  upper : b ≤ -1/20
  second : -1 ≤ c
  neg : c ≤ -9/10
  discr : 0 ≤ b^2-4*a*c
  limit : a+b+c ≤ -1

variable {a b c x : ℝ}

theorem Params.den (p : Params a b c) (h : 0 ≤ x) : 1 ≤ bot a b c x := by
  rw [bot_expand]
  have f : 0 ≤ -2*b := by linarith only [p.upper]
  have g : 0 ≤ -8*c := by linarith only [p.neg]
  linarith only [mul_nonneg f (sq_nonneg x),mul_nonneg g (pow_nonneg h 3),
    mul_nonneg p.discr (pow_nonneg h 4)]

theorem Params.limitX (p : Params a b c) (e : 0 ≤ rhs a b c x) : x ≤ 1 := by
  by_contra! z
  have x₀ : 0 < x := by linarith only [z]
  have v : x ≤ x^2 := by nlinarith
  have u : x ≤ x^3 := by nlinarith [mul_le_mul_of_nonneg_right v x₀.le]
  have t : 0 ≤ curve a b c x := nonneg_of_mul_nonneg_right e x₀
  unfold curve at t
  linarith only [z,t,mul_le_mul_of_nonneg_right p.limit x₀.le,
    mul_le_mul_of_nonpos_left v (by linarith only [p.upper] : b ≤ 0),
    mul_le_mul_of_nonpos_left u (by linarith only [p.neg] : c ≤ 0)]

def twice {R : Type} [Field R] (a b c x : R) := top a b c x / bot a b c x

theorem Params.forward (p : Params a b c) (h : 0 ≤ x) (e : 0 ≤ rhs a b c x) :
    0 ≤ twice a b c x ∧ 0 ≤ rhs a b c (twice a b c x) := by
  have d : 0 < bot a b c x := lt_of_lt_of_le zero_lt_one (p.den h)
  refine ⟨div_nonneg (show 0 ≤ 4*rhs a b c x by positivity) d.le,?_⟩
  have eq : twice a b c x*bot a b c x=top a b c x := div_mul_cancel₀ _ d.ne'
  apply nonneg_of_mul_nonneg_left _ (pow_pos d 4)
  rw [keep eq (by norm_num)]
  positivity

theorem Params.gate (p : Params a b c) (h : |x| ≤ 1/4) : 0 < curve a b c x := by
  have b₁ : |b| ≤ 1 := abs_le.mpr ⟨p.first,by linarith only [p.upper]⟩
  have c₁ : |c| ≤ 1 := abs_le.mpr ⟨p.second,by linarith only [p.neg]⟩
  have r := mul_le_mul p.small h (abs_nonneg _) (by norm_num)
  have s := mul_le_mul b₁ (pow_le_pow_left₀ (abs_nonneg _) h 2) (by positivity) zero_le_one
  have t := mul_le_mul c₁ (pow_le_pow_left₀ (abs_nonneg _) h 3) (by positivity) zero_le_one
  rw [← abs_mul,abs_le] at r
  rw [← abs_pow,← abs_mul,abs_le] at s t
  unfold curve
  linarith only [r.1,s.1,t.1]

end
end A366724.Stem
#print axioms A366724.Stem.Params.den
#print axioms A366724.Stem.Params.limitX
#print axioms A366724.Stem.Params.forward
#print axioms A366724.Stem.Params.gate
