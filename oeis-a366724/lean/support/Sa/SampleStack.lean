import SampleRow
namespace A366724.Sample.Part
open A366724.Bend A366724.Ladder
variable {x m K v S i j s : ℕ} {u : ℕ → ℕ}
variable (a : Part v x m K S j s u)
include a

theorem build :
    Approx (row u j s) (root (x+j*m)) (step (x+j*m) (s*m)) := by
  let X := x+j*m
  let H := s*m
  have g := a.rp
  have t := a.cubic
  have o : (1:ℝ) ≤ s := by exact_mod_cast a.sp
  refine ⟨a.xpos,g,(one_le_pow₀ o).trans t,?_,?_⟩
  · intro i hi
    have y := (a.toShort.zone (a.room hi)).2.2.1
    have h : (row u j s i:ℝ) ≤ K := by exact_mod_cast y
    have f : (6:ℝ)*K ≤ 7*u j := by exact_mod_cast a.base.1
    have l : (2048:ℝ) ≤ K := by exact_mod_cast a.big
    unfold half
    rw [abs_of_nonneg (div_nonneg (by positivity) g.le),div_le_iff₀ g]
    linarith only [l,h,f,a.base.2.1]
  intro i hi
  let T := X+i*H
  have r : root X ≤ (row u j s i:ℝ)+2 := by
    have cap := (Trio.any_box a.hv (a.path _ a.pj)).2
    have mono := Cross.path_mono a.path (show j ≤ j+i*s by omega) (a.room hi)
    apply less4 (by positivity)
    rw [root_pow]
    exact_mod_cast (cap.le.trans (Nat.pow_le_pow_left (Nat.add_le_add_right mono 2) 4))
  refine ⟨shifted T,(shifted_pos T).le,?_,?_⟩
  · unfold Fourth.pure
    rw [← Span.evaluate,sq (shifted _),shifted_pow]
    unfold T X H root midroot
    rw [Real.sq_sqrt (Real.sqrt_nonneg _)]
  have b := high a.hv (a.toShort.zone (a.room hi)).1 (a.point hi) a.wide g.le r
  exact b.trans (mul_le_mul_of_nonneg_left
    ((pow_le_pow_right₀ o (show 2 ≤ 3 by decide)).trans t) (by norm_num))

theorem fourth (sk : 65536*S < K) :
    K^3 < (8*S)^4 ∧ Fourth.witness (row u j s) < 0 := by
  let R := root (x+j*m)
  let y := step (x+j*m) (s*m)
  have hp : (0:ℝ) < K := a.rp.trans_le a.base.2.2
  have ep : 0 < y := a.xpos
  have k : 65536*(S:ℝ) < K := by exact_mod_cast sk
  have v1 : 3*y ≤ 16*(S:ℝ)/K := a.velocity
  have v2 : 4096*(16*(S:ℝ)/K)<1 := by
    rw [← mul_div_assoc,div_lt_one hp]
    linarith only [k]
  obtain ⟨g,w⟩ := a.build.fourth (show 8192*y ≤ 1 by linarith only [v1,v2])
  change 1 ≤ 2*R^2*y^8 at g
  have h := pow_le_pow_left₀ a.rp.le a.base.2.2 2
  change R^2 ≤ (K:ℝ)^2 at h
  have b := pow_le_pow_left₀ (by positivity) v1 8
  rw [div_pow,le_div_iff₀ (by positivity)] at b
  have t : 1 ≤ 2*(K:ℝ)^2*y^8 := by
    linarith only [g,mul_le_mul_of_nonneg_right h (pow_nonneg ep.le 8)]
  have e : (K:ℝ)^6 < (8*S:ℝ)^8 := by
    apply lt_of_mul_lt_mul_left _ (sq_nonneg (K:ℝ))
    linarith only [mul_le_mul_of_nonneg_left b (sq_nonneg (K:ℝ)),
      mul_le_mul_of_nonneg_right t (pow_nonneg hp.le 8),pow_pos hp 8]
  refine ⟨?_,w⟩
  by_contra! z
  have p := Nat.pow_le_pow_left z 2
  rw [← pow_mul,← pow_mul] at p
  exact e.not_ge (by exact_mod_cast (show (8*S)^8 ≤ K^6 from p))

end A366724.Sample.Part
#print axioms A366724.Sample.Part.build
#print axioms A366724.Sample.Part.fourth
