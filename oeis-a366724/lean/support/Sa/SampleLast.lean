import SampleStack
namespace A366724.Sample.Part
open A366724.Bend A366724.Ladder
variable {x m K v S i j s : ℕ} {u : ℕ → ℕ}
variable (a : Part v x m K S j s u)
include a

theorem fifth (sk : 2^36*S < K) :
    K^4 < (6*S)^5 ∧ 0 < Fifth.quadratic (row u j s) := by
  let R := root (x+j*m)
  let y := step (x+j*m) (s*m)
  have hp : (0:ℝ) < K := a.rp.trans_le a.base.2.2
  have ep : 0 < y := a.xpos
  have k : 2^36*(S:ℝ) < K := by exact_mod_cast sk
  have v1 : 3*y ≤ 16*(S:ℝ)/K := a.velocity
  have v2 : 10^10*(16*(S:ℝ)/K)<3 := by
    rw [← mul_div_assoc,div_lt_iff₀ hp]
    linarith only [k,Nat.cast_nonneg (α:=ℝ) S]
  obtain ⟨w,g⟩ := a.build.fifth (show 10^10*y ≤ 1 by linarith only [v1,v2])
  change 1 ≤ 2*R^2*y^10 at g
  have h := pow_le_pow_left₀ a.rp.le a.base.2.2 2
  change R^2 ≤ (K:ℝ)^2 at h
  have b := pow_le_pow_left₀ (by positivity) v1 10
  rw [div_pow,le_div_iff₀ (by positivity)] at b
  have t : 1 ≤ 2*(K:ℝ)^2*y^10 := by
    linarith only [g,mul_le_mul_of_nonneg_right h (pow_nonneg ep.le 10)]
  have e : (K:ℝ)^8 < (6*S:ℝ)^10 := by
    apply lt_of_mul_lt_mul_left _ (sq_nonneg (K:ℝ))
    linarith only [mul_le_mul_of_nonneg_left b (sq_nonneg (K:ℝ)),
      mul_le_mul_of_nonneg_right t (pow_nonneg hp.le 10),pow_pos hp 10]
  refine ⟨?_,w⟩
  by_contra! z
  have p := Nat.pow_le_pow_left z 2
  rw [← pow_mul,← pow_mul] at p
  exact e.not_ge (by exact_mod_cast (show (6*S)^10 ≤ K^8 from p))


end A366724.Sample.Part
#print axioms A366724.Sample.Part.fifth
