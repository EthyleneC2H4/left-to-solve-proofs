import Contact17Gap
namespace A366724.Jet
variable {a b d I J : ℤ} {u z : ℝ}

noncomputable def a3 : ℝ := -31689309632437275/524288
noncomputable def a1 : ℝ := 20862519037017/64
noncomputable def b3 : ℝ := -14565834797125959/16384
noncomputable def b1 : ℝ := -151359866686287/64
noncomputable def P (a b : ℤ) : ℝ := -5059638366552*a + 8443492379784*b
noncomputable def Q (a b : ℤ) : ℝ := -131428462913496*a + 104252724603720*b
def shift : ℤ := 59713174551744

noncomputable def A (a b : ℤ) (u : ℝ) := a3*u^3+a1*u-P a b
noncomputable def B (a b : ℤ) (u : ℝ) := b3*u^3+b1*u-Q a b

theorem solve (aa : 10^40*|A a b u| ≤ 1) (bb : 10^40*|B a b u| ≤ 1) :
    10^40*|u - U a b| ≤ 1 ∧ 10^40*|u^3 - V a b| ≤ 1 := by
  have w : |A a b u| ≤ 1/10^40 := (le_div_iff₀ (by norm_num)).mpr (by rwa [mul_comm])
  have t : |B a b u| ≤ 1/10^40 := (le_div_iff₀ (by norm_num)).mpr (by rwa [mul_comm])
  rw [abs_le] at w t
  unfold A a3 a1 P at w
  unfold B b3 b1 Q at t
  unfold U V numU numV denU denV
  push_cast
  constructor <;> rw [mul_comm,← le_div_iff₀ (by norm_num : (0:ℝ) < 10^40),abs_le] <;>
    constructor <;> linarith only [w,t]

theorem barrier (ha : |a| ≤ 9) (hb : |b| ≤ 9) (up : 1 ≤ 10^21*u)
    (aa : 10^40*|A a b u| ≤ 1) (bb : 10^40*|B a b u| ≤ 1) : False := by
  obtain ⟨w,t⟩ := solve aa bb
  have u0 := bounded ha hb
  rcases em (a ≠ 0 ∨ b ≠ 0) with h|h
  · have g := check_gap ha hb h
    have su := abs_le.mp u0
    have vu : |u| ≤ 101 := by
      rw [abs_le]
      constructor <;> linarith only [w,su,le_abs_self (u-U a b),neg_le_abs (u-U a b)]
    have f : |u^2+u*U a b+U a b^2| ≤ 40000 := by
      refine (abs_add_le _ _).trans ((add_le_add (abs_add_le _ _) le_rfl).trans ?_)
      rw [abs_pow,abs_mul,abs_pow]
      nlinarith only [sq_le_sq₀ (abs_nonneg u) (by norm_num) |>.mpr vu,
        sq_le_sq₀ (abs_nonneg (U a b)) (by norm_num) |>.mpr u0,
        mul_le_mul vu u0 (abs_nonneg _) (by norm_num : (0:ℝ) ≤ 101)]
    have q := mul_le_mul_of_nonneg_left f (abs_nonneg (u-U a b))
    rw [← abs_mul,show (u-U a b)*(u^2+u*U a b+U a b^2)=u^3-U a b^3 by ring] at q
    have k := abs_sub_le (U a b^3) (u^3) (V a b)
    rw [abs_sub_comm (U a b^3) (u^3)] at k
    linarith only [g,k,q,w,t]
  push Not at h
  rcases h with ⟨rfl,rfl⟩
  norm_num [U,numU,denU] at w
  linarith only [up,w,le_abs_self u]

end A366724.Jet
#print axioms A366724.Jet.solve
#print axioms A366724.Jet.barrier

