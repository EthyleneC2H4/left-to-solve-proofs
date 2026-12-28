import OMAReductions.R_oeis_a366724_R2
namespace A366724.Powers
variable {D : ℕ}

noncomputable def rt : ℝ := Real.sqrt 2
noncomputable def offset : ℝ := 87*rt/4

theorem basics : 1 ≤ rt ∧ rt ≤ 2 ∧ rt^2=2 := by
  have e : rt^2=2 := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  have p : 0 ≤ rt := Real.sqrt_nonneg _
  refine ⟨?_,?_,e⟩ <;> nlinarith only [e,p]

theorem offset_size : 0 < offset ∧ offset ≤ 44 ∧ 8*offset^2 = 7569 ∧
    2*rt*offset=87 := by
  unfold offset
  obtain ⟨l,u,h⟩ := basics
  refine ⟨?_,?_,?_,?_⟩ <;> linarith only [l,u,h]

theorem offset_ne (hp : 0 < D) (t : ℤ) : (t:ℝ) ≠ D*offset := by
  intro e
  have z := (irrational_iff_ne_rational _).mp irrational_sqrt_two (4*t) (87*(D:ℤ)) (by positivity)
  apply z
  push_cast
  apply (eq_div_iff (by positivity)).mpr
  unfold offset rt at e
  linarith only [e]

theorem spread (hp : 0 < D) (t : ℤ) : 1 ≤ 1000*(D:ℝ) * |(t:ℝ)-D*offset| := by
  have d : (1:ℝ) ≤ D := by exact_mod_cast hp
  have pos := offset_size.1
  have u := offset_size.2.1
  have k : (8:ℝ)*(t-D*offset)*(t+D*offset)=8*(t:ℝ)^2-7569*(D:ℝ)^2 := by
    linear_combination -(D:ℝ)^2*offset_size.2.2.1
  have ne : (8:ℝ)*(t:ℝ)^2-7569*(D:ℝ)^2≠0 := by
    rw [← k]
    refine mul_ne_zero (mul_ne_zero (by norm_num) (sub_ne_zero.mpr (offset_ne hp t))) ?_
    have a := offset_ne hp (-t)
    rw [Int.cast_neg] at a
    exact fun g ↦ a (by linarith only [g])
  have val : 1 ≤ |(8:ℝ)*(t:ℝ)^2-7569*(D:ℝ)^2| := by
    have q : (8:ℤ)*t^2-7569*(D:ℤ)^2≠0 := by exact_mod_cast ne
    exact_mod_cast (show (1:ℤ) ≤ |8*t^2-7569*(D:ℤ)^2| by have := abs_pos.mpr q;omega)
  rw [← k,abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<8)] at val
  by_cases g : |(t:ℝ)-D*offset| ≤ 1
  · have r : |(t:ℝ)+D*offset| ≤ 100*(D:ℝ) := by
      have w := mul_le_mul_of_nonneg_left u (Nat.cast_nonneg (α:=ℝ) D)
      have a := abs_le.mp g
      rw [abs_le]
      constructor <;> linarith only [w,d,a.1,a.2,mul_nonneg (Nat.cast_nonneg D) pos.le]
    have y := mul_le_mul_of_nonneg_left r (by positivity : 0 ≤ 8 * |(t:ℝ)-D*offset|)
    linarith only [val,y,mul_nonneg (Nat.cast_nonneg D) (abs_nonneg ((t:ℝ)-D*offset))]
  linarith only [le_of_not_ge g,mul_le_mul_of_nonneg_right d (abs_nonneg ((t:ℝ)-D*offset))]

end A366724.Powers
#print axioms A366724.Powers.spread

