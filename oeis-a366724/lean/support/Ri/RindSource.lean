import RindCode

namespace A366724.Rind
open Finset
noncomputable section

open Filter
open scoped Topology

variable {z : Basis} {K : ℕ} {B L : ℝ} {i : ℤ} {a b c : ℚ}
def track (x : ℂ → ℂ) (i : ℤ) (t : ℂ) := x (i*t)

def acc (a b c : ℚ) (x : ℂ → ℂ) (i : ℤ) (t : ℂ) :=
  i*((den:ℂ)+2*(den*(a:ℂ))*x t+3*(den*(b:ℂ))*x t^2+4*(den*(c:ℂ))*x t^3)

theorem Jet.speed {u : ℂ → ℂ} (h : Jet z den K L 1 u) (l : |(i:ℝ)| ≤ B) :
    Jet z den K L ((2:ℝ)*den*B) (fun t ↦ 2*(den:ℂ)*i*u t) := by
  have k := (Stamp.int z i).mono l
  have n := ((Stamp.natural z 2).times (Stamp.natural z den)).times k
  have y := h.smul n
  simpa only [Nat.cast_ofNat,mul_one] using y

theorem Jet.accel {x : ℂ → ℂ} (h : Jet z den K L 1 x) (m : Model a b c)
    (l : |(i:ℝ)| ≤ B) : Jet z den K L (rate K B) (acc a b c x i) := by
  have e := Jet.const den K h.scale (Stamp.natural z den)
  have u := h.smul ((Stamp.natural z 2).times (placed m.a0 z))
  have v := (h.power 2).smul ((Stamp.natural z 3).times (placed m.b0 z))
  have w := (h.power 3).smul ((Stamp.natural z 4).times (placed m.c0 z))
  have f := (((e.add u).add v).add w).smul ((Stamp.int z i).mono l)
  simp only [Nat.cast_ofNat,mul_one] at f
  apply f.weaken
  have g := (abs_nonneg _).trans l
  let k : ℝ := (K:ℝ)+1
  have p : 1 ≤ k := by unfold k;simp
  have r : k^2 ≤ k^3 := pow_le_pow_right₀ p (by decide)
  have q : 1 ≤ k^3 := one_le_pow₀ p
  unfold rate
  change B*((den:ℝ)+2*(den:ℝ)+3*(den:ℝ)*k^2+4*(den:ℝ)*k^3) ≤ (10:ℝ)*den*B*k^3
  linarith only [mul_le_mul_of_nonneg_left q (by positivity : 0 ≤ B*den),
    mul_le_mul_of_nonneg_left r (by positivity : 0 ≤ B*den)]

theorem rate_step (u : 0 ≤ B) {n : ℕ} (l : n ≤ K) : rate n B ≤ rate K B := by
  unfold rate
  gcongr

theorem rate_min (u : 0 ≤ B) (K : ℕ) : (2:ℝ)*den*B ≤ rate K B := by
  unfold rate
  have v : (1:ℝ) ≤ K+1 := by simp
  have e := mul_le_mul_of_nonneg_left (one_le_pow₀ (n:=3) v) (by positivity : 0 ≤ (den:ℝ)*B)
  linarith only [e,show 0 ≤ (den:ℝ)*B by positivity]

end
end A366724.Rind
#print axioms A366724.Rind.Jet.speed
#print axioms A366724.Rind.Jet.accel
#print axioms A366724.Rind.rate_min
