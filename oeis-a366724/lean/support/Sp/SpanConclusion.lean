import SpanApprox
namespace A366724.Span
variable {v x m K S : ℕ} {u : ℕ → ℕ}

theorem Short.lower (s : Short v x m K S u) :
    K^v ≤ 4*(256*S)^(v+1) := by
  have h := require_error s.positive (fun i h ↦ s.model_cost h)
  have k : 0 < (K:ℝ) := by exact_mod_cast (show 0 < K by have := s.big;omega)
  have r : (2:ℝ)^(v+1) ≤ 4*K := by rw [pow_succ];linarith only [s.exp]
  have u1 : 4096*(S:ℝ) < K := by exact_mod_cast s.near
  have a : (2:ℝ)^(v+1)*(64*S/(K:ℝ)^2) ≤ 1/2 := by
    rw [← mul_div_assoc,div_le_iff₀ (sq_pos_of_pos k)]
    linarith only [mul_le_mul_of_nonneg_right r (Nat.cast_nonneg (α:=ℝ) S),
      mul_lt_mul_of_pos_left u1 k,mul_nonneg k.le (Nat.cast_nonneg S)]
  rw [mul_add] at h
  have g : 1 ≤ 4*(K:ℝ)*(2^(v+1)*(128*(S:ℝ)/K)^(v+1)) := by linarith only [a,h]
  rw [← mul_pow,← mul_div_assoc,show (2:ℝ)*(128*S)=256*S by ring,div_pow,
    ← mul_div_assoc,le_div_iff₀ (by positivity),one_mul,pow_succ (K:ℝ)] at g
  have f : (K:ℝ)^v ≤ 4*(256*(S:ℝ))^(v+1) := by
    apply le_of_mul_le_mul_right _ k
    linarith only [g]
  exact_mod_cast f

theorem lower (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (last : K=u (v+1)) (width : K+2=u 0+S) :
    K^v ≤ (4096*S)^(v+1) := by
  obtain ⟨f,k⟩ := Step2048.distant hv hm p
  rw [← last] at f k
  rcases le_or_gt K (4096*S) with h|h
  · exact (Nat.pow_le_pow_right (by omega : 0 < K) (by omega : v ≤ v+1)).trans
      (Nat.pow_le_pow_left h _)
  have s : Short v x m K S u := ⟨hv,hm,p,last,k,f,width,h⟩
  refine s.lower.trans ?_
  rw [show 4096*S=16*(256*S) by ring,mul_pow 16 (256*S)]
  exact Nat.mul_le_mul_right _ ((by decide : (4:ℕ) ≤ 16^1).trans
    (Nat.pow_le_pow_right (by decide : 0 < 16) (by omega : 1 ≤ v+1)))

theorem close (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    u (v+1)^v ≤ (4096*(u (v+1)+2-u 0))^(v+1) := by
  have c := Cross.path_mono p (Nat.zero_le (v+1)) le_rfl
  exact lower hv hm p rfl (by omega)

end A366724.Span
#check @A366724.Span.close
#print axioms A366724.Span.Short.lower
#print axioms A366724.Span.close
