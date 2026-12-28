import OMAReductions.R_oeis_a366724_R2

namespace A366724.Bend

noncomputable def upper (z : ℝ) := 1-z/4-3*z^2/32-7*z^3/128-77*z^4/2048
noncomputable def lower (z : ℝ) := upper z-z^5/25

variable {z : ℝ}
set_option maxHeartbeats 4000000
theorem quarter (hz : 0 ≤ z) (b : 11*z ≤ 3) :
    0 ≤ lower z ∧ 0 ≤ upper z ∧ (lower z)^4 ≤ 1-z ∧ 1-z ≤ (upper z)^4 := by
  have h (i : ℕ) := mul_le_mul_of_nonneg_right b (pow_nonneg hz i)
  have p (i : ℕ) := pow_nonneg hz i
  have a : 0 ≤ lower z := by
    unfold lower upper
    linarith only [b,h 1,h 2,h 3,h 4]
  have c : 0 ≤ upper z := by
    unfold lower at a
    linarith only [a,p 5]
  refine ⟨a,c,?_,?_⟩
  · unfold lower upper
    linarith only [h 5,h 6,h 7,h 8,h 9,h 10,h 11,h 12,h 13,h 14,h 15,h 16,h 17,h 18,h 19,
      p 5,p 6,p 7,p 8,p 9,p 10,p 11,p 12,p 13,p 14,p 15,p 16,p 17,p 18,p 19,p 20]
  unfold upper
  linarith only [h 5,h 6,h 7,h 8,h 9,h 10,h 11,h 12,h 13,h 14,h 15,
    p 5,p 6,p 7,p 8,p 9,p 10,p 11,p 12,p 13,p 14,p 15,p 16]

theorem bend (hz : 0 ≤ z) (b : 11*z ≤ 1) :
    15*(1-3*lower z+3*upper (2*z)-lower (3*z)) ≤ 8*z^3 := by
  unfold lower upper
  have t := mul_le_mul_of_nonneg_right b (pow_nonneg hz 3)
  have u := mul_le_mul_of_nonneg_right b (pow_nonneg hz 4)
  linarith only [t,u,pow_nonneg hz 3]

end A366724.Bend
#print axioms A366724.Bend.quarter
#print axioms A366724.Bend.bend
