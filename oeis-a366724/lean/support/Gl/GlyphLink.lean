import GlyphBound
namespace A366724.Rowan.Glyph
variable {a b p : Bin} {x y z t : ℚ}

theorem link_bound (bp : 0 < p.lo) (c : Has p t) (u : Has a x) (v : Has b y)
    (eq : S*z*(S*t*same (S:ℚ) (S*x) (S*y))=6400^4*(S:ℚ)^4*(S*x-S*y)^2) :
    Has (link p a b) z := by
  obtain ⟨l,r⟩ := spread u v
  obtain ⟨l₁,r₁⟩ := same_bound u v
  have w := same_pos a.lo b.lo
  have le := mul_le_mul c.1 l₁ (Nat.cast_nonneg _) ((Nat.cast_nonneg _).trans c.1)
  have ge := mul_le_mul c.2 r₁ ((Nat.cast_nonneg _).trans l₁) (Nat.cast_nonneg _)
  rw [← Nat.cast_mul] at le ge
  refine bracket (Nat.mul_pos bp w) eq ?_ ?_ le ge
  · have f := pow_le_pow_left₀ (Nat.cast_nonneg _) l 2
    rw [sq_abs] at f
    rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_pow,Nat.cast_pow,Nat.cast_ofNat]
    exact mul_le_mul_of_nonneg_left f (mul_nonneg (by norm_num : (0:ℚ) ≤ 6400^4) (pow_nonneg (Nat.cast_nonneg S) 4))
  have f := pow_le_pow_left₀ (abs_nonneg _) r 2
  rw [sq_abs] at f
  rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_pow,Nat.cast_pow,Nat.cast_ofNat]
  exact mul_le_mul_of_nonneg_left f (mul_nonneg (by norm_num : (0:ℚ) ≤ 6400^4) (pow_nonneg (Nat.cast_nonneg S) 4))

end A366724.Rowan.Glyph
#print axioms A366724.Rowan.Glyph.link_bound

