import StoneControl
namespace A366724.Stone

variable {a b c r s t u v w x y : ℤ}

theorem slope_size (p : 0 < c) (l : a < b) (m : b < c)
    (h : P a+P c=2*P b) (q : tangent a b c r s t) (z : tangent a b c u v w)
    (n : r*v-s*u ≠ 0)
    (j : |r| ≤ c*x) (k : |s| ≤ c*x) (o : |u| ≤ c*y) (f : |v| ≤ c*y) :
    c ≤ 2*Int.gcd (b-a) (c-b)*x*y := by
  have e := leap p l m h q z n
  have g : |r*v-s*u| ≤ c*x*(c*y)+c*x*(c*y) := by
    apply le_trans (abs_sub _ _)
    rw [abs_mul,abs_mul]
    exact add_le_add (mul_le_mul j f (abs_nonneg _) ((abs_nonneg _).trans j))
      (mul_le_mul k o (abs_nonneg _) ((abs_nonneg _).trans k))
  apply le_of_mul_le_mul_right _ (by positivity : 0 < c^2)
  linarith only [e,mul_le_mul_of_nonneg_left g
    (show (0:ℤ) ≤ Int.gcd (b-a) (c-b) by positivity)]

theorem primitive_size (p : 0 < c)
    (h : P a+P c=2*P b) (q : tangent a b c r s t) (z : tangent a b c u v w)
    (n : r*v-s*u ≠ 0)
    (j : |r| ≤ c*x) (k : |s| ≤ c*x) (o : |u| ≤ c*y) (f : |v| ≤ c*y) :
    c ≤ 2*(common (der a) (der b) (der c):ℤ)*x*y := by
  let G := common (der a) (der b) (der c)
  have gp : (0:ℤ) < G := by
    unfold G common
    have dn := size c p
    have f : 0 < der c := lt_of_lt_of_le (by positivity) dn
    exact_mod_cast (Int.gcd_pos_of_ne_zero_right _ f.ne')
  have d : der c ∣ (G:ℤ)*|r*v-s*u| := by
    have b₁ := minor h q z
    rw [← exact_gcd h] at b₁
    rcases le_total 0 (r*v-s*u) with g|g
    · rwa [abs_of_nonneg g]
    rwa [abs_of_nonpos g,mul_neg,dvd_neg]
  have e := (size c p).trans (Int.le_of_dvd (mul_pos gp (abs_pos.mpr n)) d)
  have g : |r*v-s*u| ≤ c*x*(c*y)+c*x*(c*y) := by
    apply le_trans (abs_sub _ _)
    rw [abs_mul,abs_mul]
    exact add_le_add (mul_le_mul j f (abs_nonneg _) ((abs_nonneg _).trans j))
      (mul_le_mul k o (abs_nonneg _) ((abs_nonneg _).trans k))
  change c ≤ 2*(G:ℤ)*x*y
  apply le_of_mul_le_mul_right _ (by positivity : 0 < c^2)
  linarith only [e,mul_le_mul_of_nonneg_left g gp.le]

end A366724.Stone
#print axioms A366724.Stone.primitive_size
#print axioms A366724.Stone.slope_size
