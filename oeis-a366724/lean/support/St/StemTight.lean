import StemNorm

namespace A366724.Stem
open Lilt
noncomputable section

def smallP (s : ℝ) := (2+32*s)*s
def smallQ (s : ℝ) := 1+16*s^2

variable {s : ℝ}

theorem close (h : 0 ≤ s) (l : s ≤ 1/256) :
    0 ≤ smallP s ∧ smallP s ≤ 3*s ∧ 0 ≤ smallQ s ∧ smallQ s ≤ 1+s := by
  unfold smallP smallQ
  exact ⟨by positivity,by nlinarith only [h,mul_le_mul_of_nonneg_right l h],
    by positivity,by nlinarith only [h,mul_le_mul_of_nonneg_right l h]⟩

theorem small_first (h : 0 ≤ s) (l : s ≤ 1/256) :
    4*smallP s*((smallQ s)^3+smallP s*(smallQ s)^2+(smallP s)^2*smallQ s+(smallP s)^3) ≤
      smallP (4*s) := by
  obtain ⟨a,b,c,d⟩ := close h l
  have q : (1+4*s)^3 ≤ 1+14*s := by
    have e : s^2 ≤ s/256 := by nlinarith only [mul_le_mul_of_nonneg_left l h]
    linarith only [h,e,mul_le_mul_of_nonneg_left l (sq_nonneg s)]
  have w : (smallQ s+smallP s)^3 ≤ 1+14*s :=
    (pow_le_pow_left₀ (by positivity) (by linarith only [b,d] : smallQ s+smallP s ≤ 1+4*s) 3).trans q
  refine le_trans (b:=4*smallP s*(1+14*s)) ?_ ?_
  · apply mul_le_mul_of_nonneg_left _ (by positivity)
    linarith only [w,mul_nonneg a (sq_nonneg (smallQ s)),mul_nonneg c (sq_nonneg (smallP s))]
  unfold smallP
  linarith only [sq_nonneg s,mul_le_mul_of_nonneg_right l (sq_nonneg s)]

theorem small_second (h : 0 ≤ s) (l : s ≤ 1/256) :
    ((smallQ s)^2+(smallP s)^2)^2+4*(smallP s)^2*(2*smallP s*smallQ s+(smallP s)^2)
      ≤ smallQ (4*s) := by
  obtain ⟨a,b,c,d⟩ := close h l
  have p : (smallP s)^2 ≤ 9*s^2 := by
    linarith only [pow_le_pow_left₀ a b 2]
  have sq : s^2 ≤ 1/65536 := by
    linarith only [pow_le_pow_left₀ h l 2]
  have q : (smallQ s)^2 ≤ 1+33*s^2 := by
    unfold smallQ
    linarith only [sq_nonneg s,mul_le_mul_of_nonneg_right sq (sq_nonneg s)]
  have z : ((smallQ s)^2+(smallP s)^2)^2 ≤ 1+85*s^2 := by
    have m : (smallQ s)^2+(smallP s)^2 ≤ 1+42*s^2 := by linarith only [q,p]
    apply (pow_le_pow_left₀ (by positivity) m 2).trans
    linarith only [sq_nonneg s,mul_le_mul_of_nonneg_right sq (sq_nonneg s)]
  have t : 2*smallP s*smallQ s+(smallP s)^2 ≤ 1 := by
    linarith only [p,l,sq,mul_le_mul b d c (by positivity)]
  have u := mul_le_mul_of_nonneg_left t (sq_nonneg (smallP s))
  conv_rhs => unfold smallQ
  linarith only [z,u,p,sq_nonneg s]

end
end A366724.Stem
#print axioms A366724.Stem.small_first
#print axioms A366724.Stem.small_second

