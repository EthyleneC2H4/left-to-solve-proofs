import BinomialMono
namespace A366724.Powers
open Finset
variable {p : ℚ} {x : ℝ}

theorem nonzero_c (h : admissible p) (n : ℕ) : c p n ≠ 0 := by
  unfold c
  exact_mod_cast nonzero h n

theorem unit_c (h : admissible p) (n : ℕ) : |c p n| ≤ 1 := by
  unfold c
  exact_mod_cast unit_coeff h n

theorem remainder (h : admissible p) (n : ℕ) (hx : 0 ≤ x) :
    |root p x-poly p n x| ≤ x^(n+1) := by
  have lo := edge_sign p n hx
  have hi := edge_sign p (n+1) hx
  have pos : 0 < (n:ℝ)+1-p := by
    have t : (p:ℝ)<1 := by exact_mod_cast h.2
    linarith only [t,Nat.cast_nonneg (α:=ℝ) n]
  have low : 0 ≤ c p (n+1)*(root p x-poly p n x) := by
    apply le_of_mul_le_mul_left _ (show (0:ℝ)<(n:ℝ)+1 by positivity)
    rw [mul_zero,← mul_assoc,advance,neg_mul,← mul_neg,neg_sub]
    exact lo
  have high : 0 ≤ c p (n+1)*(poly p (n+1) x-root p x) := by
    apply le_of_mul_le_mul_left _ pos
    rw [mul_zero,← mul_assoc]
    unfold load at hi
    push_cast at hi
    exact hi
  rw [poly_next] at high
  have g := abs_le.mp (unit_c h (n+1))
  have u := mul_le_mul_of_nonneg_right g.1 (pow_nonneg hx (n+1))
  have v := mul_le_mul_of_nonneg_right g.2 (pow_nonneg hx (n+1))
  rw [abs_le]
  rcases (nonzero_c h (n+1)).lt_or_gt with q|q
  · rcases mul_nonneg_iff.mp low with z|z
    · exact (q.not_ge z.1).elim
    rcases mul_nonneg_iff.mp high with a|a
    · exact (q.not_ge a.1).elim
    constructor <;> linarith only [z.2,a.2,u,pow_nonneg hx (n+1)]
  rcases mul_nonneg_iff.mp low with z|z
  · rcases mul_nonneg_iff.mp high with a|a
    · constructor <;> linarith only [z.2,a.2,v,pow_nonneg hx (n+1)]
    exact (q.not_ge a.1).elim
  exact (q.not_ge z.1).elim

theorem estimate (h : admissible p) (n : ℕ) (hn : 0 < n) (hx : 0 ≤ x) :
    |root p x-∑ i ∈ range n, c p i*x^i| ≤ x^n := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  exact remainder h n hx

end A366724.Powers
#print axioms A366724.Powers.estimate

