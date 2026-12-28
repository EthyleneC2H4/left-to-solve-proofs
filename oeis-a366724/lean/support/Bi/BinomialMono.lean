import BinomialEdge
namespace A366724.Powers
variable {p : ℚ} {x : ℝ}

theorem positive (p : ℚ) (hx : 0 ≤ x) : 0 < root p x :=
  Real.rpow_pos_of_pos (by positivity) _

theorem root_deriv (p : ℚ) (hx : 0 ≤ x) :
    HasDerivAt (root p) ((p:ℝ)*root p x/(1+x)) x := by
  have q : 1+x ≠ 0 := by positivity
  have f := ((hasDerivAt_id' x).const_add 1).rpow_const (p:=(p:ℝ)) (Or.inl q)
  rw [one_mul,Real.rpow_sub_one q,← mul_div_assoc] at f
  exact f

noncomputable def quotient (p : ℚ) (n : ℕ) (x : ℝ) :=
  load p n*(poly p n x/root p x)

theorem derivative (p : ℚ) (n : ℕ) (hx : 0 ≤ x) :
    HasDerivAt (quotient p n) (load p n^2*x^n/((1+x)*root p x)) x := by
  obtain ⟨d,dh,e⟩ := derive_poly p n x
  have f := root_deriv p hx
  have q := positive p hx
  have t := (dh.div f q.ne').const_mul (load p n)
  have y : 0 < 1+x := by positivity
  have z : load p n^2*x^n/((1+x)*root p x) =
      load p n*((d*root p x - poly p n x*((p:ℝ)*root p x/(1+x)))/root p x^2) := by
    field_simp
    linear_combination -load p n * e
  rw [z]
  exact t

theorem edge_sign (p : ℚ) (n : ℕ) (hx : 0 ≤ x) :
    0 ≤ load p n*(poly p n x-root p x) := by
  have mo : MonotoneOn (quotient p n) (Set.Ici 0) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _)
      (f':=fun y ↦ load p n^2*y^n/((1+y)*root p y))
    · exact fun y hy ↦ (derivative p n (show 0 ≤ y from hy)).continuousAt.continuousWithinAt
    · exact fun y hy ↦ (derivative p n (show 0 ≤ y from interior_subset hy)).hasDerivWithinAt
    intro y hy
    have t : 0 ≤ y := interior_subset hy
    have z := positive p t
    positivity
  have a := mo Set.self_mem_Ici hx hx
  unfold quotient at a
  rw [poly_zero,show root p 0=1 by simp [root],div_one,mul_one,← mul_div_assoc] at a
  have eq := (le_div_iff₀ (positive p hx)).mp a
  linarith only [eq]

end A366724.Powers
#print axioms A366724.Powers.edge_sign
