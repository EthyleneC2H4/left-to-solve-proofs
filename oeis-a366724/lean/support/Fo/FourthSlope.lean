import SpanJump
import FourthInteger
namespace A366724.Fourth
open A366724.Bend A366724.Ladder
variable {x m K S i : ℕ} {p : ℕ → ℕ}

theorem step_pos (x m : ℕ) (hm : 1 ≤ m) : 0 < step x m := by
  unfold step stamp
  positivity

theorem end_le (x m : ℕ) : step (x+3*m) m ≤ step x m := by
  unfold step
  have lo : stamp x ≤ stamp (x+3*m) := by unfold stamp;omega
  exact div_le_div_of_nonneg_left (by positivity) (by unfold stamp;positivity)
    (by exact_mod_cast lo)

variable (h : Span.Short 2 x m K S p)
include h

theorem first_range : 6*K ≤ 7*p 0 ∧ (p 0:ℝ) ≤ root x ∧ root x ≤ (K:ℝ) := by
  have c := h.cost
  norm_num at c
  have t := h.size
  have v := h.near
  have u := Trio.any_box h.hv (h.path 0 (by decide))
  rw [zero_mul,add_zero] at u
  refine ⟨by omega,less4 (root_nn _) ?_,less4 (by positivity) ?_⟩
  · rw [root_pow]
    exact_mod_cast u.1
  rw [root_pow]
  exact_mod_cast (u.2.le.trans (Nat.pow_le_pow_left (show p 0+2 ≤ K by omega) 4))

theorem cubic : 1 ≤ root x*(step x m)^3 := by
  obtain ⟨l,t,_⟩ := first_range h
  have kp : (2048:ℝ) ≤ K := by exact_mod_cast h.big
  have e : (6:ℝ)*K ≤ 7*p 0 := by exact_mod_cast l
  have s : 5*((K:ℝ)+1) ≤ 9*root x := by linarith only [e,t,kp]
  have g := h.bend
  change 9 ≤ 5*(K+1:ℝ)*(step (x+3*m) m)^3 at g
  have j := pow_le_pow_left₀ (zero_step _ _) (end_le x m) 3
  have w := mul_le_mul s j (by have := zero_step (x+3*m) m;positivity)
    (by have := root_nn x;positivity)
  linarith only [g,w]

theorem sharper : 3*step x m ≤ 16*(S:ℝ)/K := by
  have u := (Trio.any_box h.hv (h.path 0 (by decide))).1
  rw [zero_mul,add_zero] at u
  have t := Nat.pow_le_pow_left (first_range h).1 4
  have e : K^4 ≤ 2*stamp x := by linarith only [u,t,Nat.zero_le (K^4)]
  have f := h.length
  have z : 3*(24*m)*K ≤ 16*S*stamp x := by
    linarith only [Nat.mul_le_mul_left (8*S) e,Nat.mul_le_mul_right K f]
  have k := h.big
  rw [step,← mul_div_assoc,div_le_div_iff₀ (by unfold stamp;positivity) (by positivity)]
  exact_mod_cast z

theorem narrow (s : 65536*S < K) : 8192*step x m ≤ 1 := by
  have g := sharper h
  have p : (65536:ℝ)*S < K := by exact_mod_cast s
  have r : 4096*(16*(S:ℝ)/K)<1 := by
    have k := h.big
    rw [← mul_div_assoc,div_lt_one (by positivity)]
    linarith only [p]
  linarith only [r,g]

end A366724.Fourth
#print axioms A366724.Fourth.cubic
#print axioms A366724.Fourth.narrow
