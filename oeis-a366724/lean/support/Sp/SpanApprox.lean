import SpanPoly
namespace A366724.Span
open A366724.Bend A366724.Ladder
variable {v x m K S i j A : ℕ} {u : ℕ → ℕ}

theorem evaluate (x m i : ℕ) :
    root (x+i*m) = root x*Powers.root Powers.quarter ((i:ℝ)*step x m) := by
  have f := zero_step x m
  have t := mul_nonneg (Nat.cast_nonneg i) f
  have z : step x m*stamp x=24*(m:ℝ) :=
    div_mul_cancel₀ _ (show (stamp x:ℝ) ≠ 0 by unfold stamp;positivity)
  have e : (root x*Powers.root Powers.quarter ((i:ℝ)*step x m))^4 =
      root (x+i*m)^4 := by
    rw [mul_pow,root_pow,root_pow,show ∀ a : ℝ, a^4=(a^2)^2 by intro;ring,
      Powers.quarter_sq t,Powers.half_sq t]
    unfold stamp at z ⊢
    push_cast at z ⊢
    linarith only [congrArg (fun a : ℝ ↦ i*a) z]
  exact le_antisymm (less4 (mul_nonneg (root_nn _) (Powers.positive _ t).le) e.ge)
    (less4 (root_nn _) e.le)

namespace Short
variable (s : Short v x m K S u)
include s

theorem initial : (v+1:ℝ)*step x m ≤ 128*(S:ℝ)/K := by
  have b := (Trio.any_box s.hv (s.path 0 (by omega))).1
  rw [zero_mul,add_zero] at b
  have t := Nat.pow_le_pow_left (s.zone (i:=0) (by omega)).2.1 4
  have h : K^4 ≤ 16*stamp x := by linarith only [b,t]
  have l : (v+1)*(24*m)*K ≤ 128*S*stamp x := by
    linarith only [Nat.mul_le_mul_left (8*S) h,Nat.mul_le_mul_right K s.length]
  have kp : 0 < K := by have := s.big;omega
  rw [step,← mul_div_assoc,div_le_div_iff₀ (by unfold stamp;positivity) (by positivity)]
  exact_mod_cast l

theorem root_cap : root x ≤ 2*K := by
  have w := (Trio.any_box s.hv (s.path 0 (by omega))).2
  rw [zero_mul,add_zero] at w
  apply less4 (by positivity)
  rw [root_pow]
  have k := s.big
  have l := s.size
  exact_mod_cast w.le.trans (Nat.pow_le_pow_left (show u 0+2 ≤ 2*K by omega) 4)

theorem model_cost (hi : i ≤ v+1) :
    |points v u i - local_poly v (root x) (step x m) (29/(8*(K:ℝ))-1/2) i| ≤
      (64*(S:ℝ)/K^2 + 2*K*(128*(S:ℝ)/K)^(v+1)) := by
  let j := v+1-i
  let w := (j:ℝ)*step x m
  have ep : 0 < (K:ℝ) := by exact_mod_cast (show 0 < K by have := s.big;omega)
  have l : 0 ≤ w := mul_nonneg (Nat.cast_nonneg _) (zero_step _ _)
  have jv : j ≤ v+1 := Nat.sub_le _ _
  have cap : w ≤ 128*(S:ℝ)/K := by
    have f : (j:ℝ) ≤ v+1 := by exact_mod_cast jv
    exact (mul_le_mul_of_nonneg_right f (zero_step _ _)).trans s.initial
  have q := (Powers.estimate Powers.quarter_ok (v+1) (by omega) l).trans
    (pow_le_pow_left₀ l cap (v+1))
  have e : |root (x+j*m)-root x*Powers.head Powers.quarter (v+1) w| ≤
      2*K*(128*(S:ℝ)/K)^(v+1) := by
    rw [evaluate,← mul_sub,abs_mul,abs_of_nonneg (root_nn x)]
    exact mul_le_mul s.root_cap q (abs_nonneg _) (by positivity)
  have f := s.fit jv
  rw [mul_comm,← le_div_iff₀ (sq_pos_of_pos ep)] at f
  unfold points local_poly
  rw [show (v:ℝ)+1-i=j by unfold j;rw [Nat.cast_sub hi];push_cast;rfl]
  rw [abs_le] at f e ⊢
  change -_ ≤ (u j:ℝ)-(root x*Powers.head Powers.quarter (v+1) w+_) ∧
      (u j:ℝ)-(root x*Powers.head Powers.quarter (v+1) w+_) ≤ _
  constructor <;> linarith only [f.1,f.2,e.1,e.2]

end Short
end A366724.Span
#print axioms A366724.Span.Short.model_cost
