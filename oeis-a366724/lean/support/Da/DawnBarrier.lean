import DawnApprox

namespace A366724.Dawn
open Polynomial
noncomputable section

variable {N n : ℕ} {k c : ℚ} {f : Fn} {z : ℤ}

theorem tight {u t : ℚ} (kp : 0 ≤ k) (em : 2*k < N)
    (s : (N:ℚ)*u ≤ 1) (h : (N:ℚ)*t ≤ 1) : k*(u+t)<1 := by
  have v : (0:ℚ) < N := by linarith only [kp,em]
  apply lt_of_mul_lt_mul_left _ v.le
  linarith only [mul_le_mul_of_nonneg_left s kp,mul_le_mul_of_nonneg_left h kp,em]

theorem Input.ratio (b : Input) (y : ℚ) : b.u*(y/b.h)=1568*(b.e:ℚ)*y := by
  unfold Input.u Input.h
  have a := b.posd
  field_simp

theorem contradiction (c : ℤ) (nc : c ≠ 0) (b : Input) (y : ℚ)
    (s : (N:ℚ)*b.u ≤ 1) (big : |(c:ℚ)|+1 < N)
    (g : |y/b.h-c|<1) (e : (b.e:ℚ)*y=z) : False := by
  have w := abs_add_le (y/b.h-c) (c:ℚ)
  rw [sub_add_cancel] at w
  have t : |y/b.h| < N := by linarith only [g,w,big]
  have small := (mul_lt_mul_of_pos_left t b.posu).trans_le
    (show b.u*N ≤ 1 by rwa [mul_comm])
  rw [← abs_of_pos b.posu,← abs_mul,b.ratio,mul_assoc,e,abs_mul,
      abs_of_pos (by norm_num : (0:ℚ) < 1568)] at small
  by_cases q : z=0
  · rw [q,Int.cast_zero] at e
    have y0 := (mul_eq_zero.mp e).resolve_left b.pose.ne'
    rw [y0,zero_div,zero_sub,abs_neg] at g
    exact g.not_ge (by exact_mod_cast Int.one_le_abs nc)
  have r : (1:ℚ) ≤ |(z:ℚ)| := by exact_mod_cast Int.one_le_abs q
  linarith only [small,r]

theorem principle (e : witness n ≠ 0) :
    ∃ M : ℕ, 18000 ≤ M ∧ ∀ b : Input,
      (M:ℚ)*b.u ≤ 1 → (M:ℚ)*(b.d*b.u^n) ≤ 1 → False := by
  obtain ⟨g,h,K,k,u⟩ := (high_ready n).approx
  obtain ⟨M,t⟩ := exists_nat_gt (18000+2*K+|(witness n:ℚ)| : ℚ)
  have v := abs_nonneg (witness n:ℚ)
  refine ⟨M,?_,?_⟩
  · exact_mod_cast (by linarith only [k,t,v] : (18000:ℚ) ≤ M)
  intro b a c
  obtain ⟨z,hz⟩ := h b
  apply contradiction (witness n) e b (g b) a (by linarith only [k,t]) _ hz
  exact (u b).trans_lt (tight k (by linarith only [t,v]) a c)

theorem integral_exclusion (e : witness (n+1) ≠ 0) :
    ∃ M : ℕ, 18000 ≤ M ∧ ∀ b : Input,
      (M:ℤ)*b.e ≤ b.d → (M:ℤ)*b.e^(n+1) ≤ b.d^n → False := by
  obtain ⟨M,t,u⟩ := principle e
  refine ⟨M,t,fun b v w ↦ u b ?_ ?_⟩
  · rw [Input.u,← mul_div_assoc,div_le_one b.posd]
    exact_mod_cast v
  rw [Input.u,div_pow,pow_succ (b.d:ℚ),← mul_div_assoc,
    mul_comm (b.d:ℚ),mul_div_mul_right _ _ b.posd.ne',← mul_div_assoc,
    div_le_one (pow_pos b.posd _)]
  exact_mod_cast w

end
end A366724.Dawn
#print axioms A366724.Dawn.principle
#print axioms A366724.Dawn.integral_exclusion
