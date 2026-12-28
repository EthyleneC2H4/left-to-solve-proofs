import StemPos

namespace A366724.Stem
open Lilt
noncomputable section

variable {a b c t y : ℝ}

theorem Params.drive (p : Params a b c) (h : 0 ≤ t) (l : t ≤ 1/4) :
    1/2 ≤ Lilt.slope a b c t := by
  have a₁ := (abs_le.mp p.small).1
  have e : t^2 ≤ 1/16 := by linarith only [pow_le_pow_left₀ h l 2]
  have v : t^3 ≤ 1/64 := by linarith only [pow_le_pow_left₀ h l 3]
  unfold Lilt.slope
  linarith only [l,e,v,mul_le_mul_of_nonneg_right a₁ h,
    mul_le_mul_of_nonneg_right p.first (sq_nonneg t),
    mul_le_mul_of_nonneg_right p.second (pow_nonneg h 3)]

theorem Params.cut (p : Params a b c) (h : 0 ≤ t) (l : t ≤ 1) :
    Lilt.slope a b c t + 1 ≤ 4*curve a b c t := by
  have a₁ := (abs_le.mp p.small).1
  have f : t^2 ≤ 1 := by linarith only [pow_le_pow_left₀ h l 2]
  unfold Lilt.slope curve
  linarith only [l,f,mul_le_mul_of_nonneg_right a₁ h,
    mul_le_mul_of_nonneg_right p.first (sq_nonneg t)]

theorem Params.bounded (p : Params a b c) (h : 0 ≤ t) (l : t ≤ 1)
    (v : y^2=rhs a b c t) : |y| ≤ 2 := by
  have b₀ : b ≤ 0 := by linarith only [p.upper]
  have c₀ : c ≤ 0 := by linarith only [p.neg]
  have u := (abs_le.mp p.small).2
  unfold rhs curve at v
  have e : y^2 ≤ 2 := by
    linarith only [v,l,pow_le_pow_left₀ h l 2,mul_le_mul_of_nonneg_right u (sq_nonneg t),
      mul_nonpos_of_nonpos_of_nonneg b₀ (pow_nonneg h 3),
      mul_nonpos_of_nonpos_of_nonneg c₀ (pow_nonneg h 4)]
  rw [abs_le]
  constructor <;> nlinarith only [e]

theorem Params.brake (p : Params a b c) (h : 1/4 ≤ t) (l : t ≤ 1) (w : 0 ≤ y)
    (v : y^2=rhs a b c t) : Lilt.slope a b c t-32*y ≤ -1 := by
  have g : 0 < t := by linarith
  have t₀ : 0 ≤ curve a b c t :=
    nonneg_of_mul_nonneg_right (show 0 ≤ rhs a b c t by rw [← v];positivity) g
  have u := (abs_le.mp (p.bounded g.le l v)).2
  unfold rhs at v
  linarith only [p.cut g.le l,v,mul_le_mul_of_nonneg_right h t₀,
    mul_le_mul_of_nonneg_left u w]

theorem Params.last (p : Params a b c) (h : 1/4 ≤ t) (e : curve a b c t=0)
    (z : 0 ≤ rhs a b c y) : y ≤ t := by
  by_contra! l
  have t₀ : 0 < t := by linarith
  have k : 0 ≤ curve a b c y := nonneg_of_mul_nonneg_right z (t₀.trans l)
  have a₁ := (abs_le.mp p.small).2
  have r : a + b*(t+y)+c*(t^2+t*y+y^2) < 0 := by
    linarith only [a₁,h,l,mul_le_mul_of_nonneg_right p.upper
      (by linarith only [h,l] : 0 ≤ t+y),
      mul_nonpos_of_nonpos_of_nonneg (by linarith only [p.neg] : c ≤ 0)
        (by have : 0 < y := t₀.trans l;positivity : 0 ≤ t^2+t*y+y^2)]
  unfold curve at e k
  linarith only [e,k,mul_neg_of_pos_of_neg (sub_pos.mpr l) r]

end
end A366724.Stem
#print axioms A366724.Stem.Params.drive
#print axioms A366724.Stem.Params.cut
#print axioms A366724.Stem.Params.bounded
#print axioms A366724.Stem.Params.brake
#print axioms A366724.Stem.Params.last
