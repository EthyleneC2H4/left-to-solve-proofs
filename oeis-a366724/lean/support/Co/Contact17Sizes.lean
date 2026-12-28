import CubicExact
import Mathlib.Analysis.Real.Sqrt

namespace A366724.Jet
variable {K S m t : ℕ} {y z : ℝ}

structure Window (K S m t : ℕ) : Prop where
  kp : 0 < K
  sp : 0 < S
  mp : 0 < m
  bottom : K^4 ≤ t
  top : t ≤ (3*K)^4
  jump : m ≤ 2*S*K^3
  stride : K^19 ≤ (3600*m)^5

noncomputable def root4 (t : ℕ) := Real.sqrt (Real.sqrt (t:ℝ))

theorem root4_pow (t : ℕ) : root4 t^4=t := by
  rw [show root4 t^4=(root4 t^2)^2 by ring,root4,Real.sq_sqrt (by positivity),
    Real.sq_sqrt (by positivity)]

theorem Window.root (h : Window K S m t) : (K:ℝ) ≤ root4 t ∧ root4 t ≤ 3*K := by
  have l : (K:ℝ)^4 ≤ t := by exact_mod_cast h.bottom
  have r : (t:ℝ) ≤ (3*(K:ℝ))^4 := by exact_mod_cast h.top
  rw [← root4_pow t] at l r
  exact ⟨le_of_pow_le_pow_left₀ (by decide : 4 ≠ 0) (by unfold root4;positivity) l,
    le_of_pow_le_pow_left₀ (by decide : 4 ≠ 0) (by positivity) r⟩

theorem enough (h : Window K S m t) (yp : 0 < y) (up : y ≤ 3*K) :
    1 ≤ 10^21*(y*(192*m/y^4)^5) := by
  have u := pow_le_pow_left₀ yp.le up 19
  have t : (K:ℝ)^19 ≤ (3600*(m:ℝ))^5 := by exact_mod_cast h.stride
  field_simp
  linarith only [u,t,show 0 ≤ (m:ℝ)^5 by positivity]

theorem fine_size (h : Window K S m t) (bottom : (K:ℝ) ≤ y)
    (far : 10^233*S < K) :
    10^230*(192*m/y^4) ≤ 1 := by
  have k : 0 < (K:ℝ) := by exact_mod_cast h.kp
  have yp := k.trans_le bottom
  have p : (10:ℝ)^233*S < K := by exact_mod_cast far
  have u : (m:ℝ) ≤ 2*S*(K:ℝ)^3 := by exact_mod_cast h.jump
  have q := mul_lt_mul_of_pos_right p (show 0 < (K:ℝ)^3 by positivity)
  field_simp
  linarith only [u,q,pow_le_pow_left₀ k.le bottom 4,show 0 ≤ (S:ℝ)*K^3 by positivity]

set_option maxHeartbeats 1000000 in
theorem fine_power (h : Window K S m t) (bottom : (K:ℝ) ≤ y)
    (shallow : (10^17*S)^17 ≤ K^14) :
    10^230*(y^3*(192*m/y^4)^17) ≤ 1 := by
  have k : 0 < (K:ℝ) := by exact_mod_cast h.kp
  have yp := k.trans_le bottom
  have g : ((10:ℝ)^17*S)^17 ≤ (K:ℝ)^14 := by exact_mod_cast shallow
  have u : (m:ℝ) ≤ 2*S*(K:ℝ)^3 := by exact_mod_cast h.jump
  have p := mul_le_mul_of_nonneg_right g (show 0 ≤ (K:ℝ)^51 by positivity)
  field_simp
  linarith only [pow_le_pow_left₀ (by positivity) u 17,p,pow_le_pow_left₀ k.le bottom 65,
      show 0 ≤ (S:ℝ)^17*K^51 by positivity]

theorem Window.asymptotic (h : Window K S m t) (far : 10^233*S < K)
    (shallow : (10^17*S)^17 ≤ K^14) :
    Fine (root4 t) (192*m/root4 t^4) := by
  have k : 0 < (K:ℝ) := by exact_mod_cast h.kp
  have yp := k.trans_le h.root.1
  have m0 := h.mp
  exact ⟨by positivity,yp,fine_size h h.root.1 far,enough h yp h.root.2,
    fine_power h h.root.1 shallow⟩

end A366724.Jet
#print axioms A366724.Jet.Window.asymptotic
