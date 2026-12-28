import FlexGap
namespace A366724.Flex
open Nine
open Seven (tailX)
variable {q : Part} {k d : ℤ} {w j : Eight} {s t : ℤ → ℤ}

theorem charge_pos (q : Part) (w j : Eight) : 0 ≤ charge q w j :=
  add_nonneg (mul_nonneg (by decide) (le_max_left _ _)) (le_max_left _ _)

theorem almost (w i y z k d : ℤ) (z0 : 0 ≤ z) (zh : z ≤ k-d+8) :
    w*tailX k d i y z ≤ k*(w*lead i y) + d*(w*mid i y) + w*base i y+
      24*(k-d+8)*(max 0 w*y^2) := by
  have t := mul_le_mul (le_max_right 0 w) zh z0 (le_max_left _ _)
  have v := mul_le_mul_of_nonneg_right t (sq_nonneg y)
  unfold tailX lead mid base
  linarith only [v]

theorem collect (h : ∀ i, |i| ≤ 4 → 0 ≤ t i ∧ t i ≤ k-d+8) (w : Eight) :
    dot w (fun i ↦ tailX k d i (s i) (t i)) ≤
      k * moment w (tab s) lead + d * moment w (tab s) mid + moment w (tab s) base +
        24*(k-d+8)*mass w (tab s) := by
  have one (a i : ℤ) (e : |i| ≤ 4) :=
    almost a i (s i) (t i) k d (h _ e).1 (h _ e).2
  simp only [mass,pw,dot,moment,eval8,tab]
  linarith only [one w.a (-1) (by decide),one w.b 1 (by decide),
    one w.c (-2) (by decide),one w.d 2 (by decide),one w.e (-3) (by decide),
    one w.f 3 (by decide),one w.g (-4) (by decide),one w.h 4 (by decide)]

theorem envelope (p : Spot q k d) (w j : Eight) :
    100*(k*moment w j lead+d*moment w j mid+24*(k-d)*mass w j) ≤ slopeMax q w j*k := by
  have a : bulk w j q.lo ≤ slopeMax q w j := le_trans (le_max_left _ _) (le_max_right _ _)
  have b : bulk w j q.hi ≤ slopeMax q w j := le_trans (le_max_right _ _) (le_max_right _ _)
  rcases le_total (24*mass w j) (moment w j mid) with e|e
  · have u := mul_le_mul_of_nonneg_right p.high (sub_nonneg.mpr e)
    have x := mul_le_mul_of_nonneg_right b (by have := p.big;omega : 0 ≤ k)
    unfold bulk at x
    linarith only [x,u]
  have u := mul_le_mul_of_nonneg_right p.low (sub_nonneg.mpr e)
  have x := mul_le_mul_of_nonneg_right a (by have := p.big;omega : 0 ≤ k)
  unfold bulk at x
  linarith only [x,u]

theorem fee (p : Spot q k d) (w : Eight)
    (h : ∀ i, |i| ≤ 4 → 0 ≤ t i ∧ t i ≤ k-d+8) :
    22000 * dot w (fun i ↦ tailX k d i (s i) (t i)) ≤ charge q w (tab s)*k := by
  have c : moment w (tab s) base + 192*mass w (tab s) ≤ edge w (tab s) := le_max_right _ _
  have f := mul_le_mul_of_nonneg_right p.big
    (show 0 ≤ edge w (tab s) from le_max_left _ _)
  unfold charge
  linarith only [collect (s:=s) h w,envelope p w (tab s),c,f]

theorem mirror (w : Eight) (f : ℤ → ℤ) : dot (neg w) f = -dot w f := by
  simp only [dot,eval8,neg];ring

end A366724.Flex
#print axioms A366724.Flex.fee
