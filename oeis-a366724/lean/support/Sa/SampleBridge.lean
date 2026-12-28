import SampleApprox
namespace A366724.Sample
open A366724.Bend A366724.Fourth
variable {x R : ℝ} {P : ℕ → ℕ} {i : ℕ}

structure Approx (P : ℕ → ℕ) (R x : ℝ) : Prop where
  xp : 0 < x
  rp : 0 < R
  cub : 1 ≤ R*x^3
  small : ∀ i ≤ 3, |half (P i)/R| ≤ 3
  est : ∀ i : ℕ, i ≤ 3 → ∃ t : ℝ, 0 ≤ t ∧ t^2=(R*Fourth.pure (i*x))^2+29/4 ∧
    R^2 * |half (P i)-t| ≤ 216*(R*x^3)

namespace Approx
variable (h : Approx P R x)
include h

theorem first (cap : 8192*x ≤ 1) (hi : i ≤ 3) :
    |half (P i)/R-recenter (29/(8*R^2)) (i*x)| ≤ 512*x^9 := by
  have z : (i:ℝ) ≤ 3 := by exact_mod_cast hi
  obtain ⟨t,l,u,f⟩ := h.est i hi
  exact coarse h.xp cap (mul_nonneg (Nat.cast_nonneg _) h.xp.le)
    (mul_le_mul_of_nonneg_right z h.xp.le) h.rp h.cub l u f

theorem window (cap : 8192*x ≤ 1) :
    Window x ((h1 P:ℝ)/R) ((h2 P:ℝ)/R) ((h3 P:ℝ)/R) := by
  have rp := h.rp
  have lim : 29/(8*R^2) ≤ 4*x^6 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [pow_le_pow_left₀ zero_le_one h.cub 2]
  have a := h.first cap (i:=0) (by decide)
  have b := h.first cap (i:=1) (by decide)
  have c := h.first cap (i:=2) (by decide)
  have d := h.first cap (i:=3) (by decide)
  norm_num only [Nat.cast_ofNat,Nat.cast_zero,Nat.cast_one,zero_mul,one_mul] at a b c d
  have t := combine h.xp cap (by positivity) lim a b c d
  convert t using 1 <;> dsimp only [h1,h2,h3,half] <;> push_cast <;> ring

theorem fourth (cap : 8192*x ≤ 1) :
    1 ≤ 2*R^2*x^8 ∧ witness P < 0 :=
  integral_loss h.xp cap h.rp (h.window cap)

theorem second (cap : 10^10*x ≤ 1) (hi : i ≤ 3) :
    Fifth.Fits (Fifth.err (29/(8*R^2)) x) (half (P i)/R)
      (Fifth.weighted (29/(8*R^2)) (i*x)) := by
  have z : (i:ℝ) ≤ 3 := by exact_mod_cast hi
  obtain ⟨t,l,u,f⟩ := h.est i hi
  exact ⟨h.small i hi,precise h.xp cap (mul_nonneg (Nat.cast_nonneg _) h.xp.le)
    (mul_le_mul_of_nonneg_right z h.xp.le) h.rp h.cub l u f⟩

theorem fifth (cap : 10^10*x ≤ 1) :
    0 < Fifth.quadratic P ∧ 1 ≤ 2*R^2*x^10 := by
  have r := h.rp
  have t := h.window (by linarith only [h.xp,cap])
  have a := h.second cap (i:=0) (by decide)
  have b := h.second cap (i:=1) (by decide)
  have c := h.second cap (i:=2) (by decide)
  have d := h.second cap (i:=3) (by decide)
  norm_num only [Nat.cast_ofNat,Nat.cast_zero,Nat.cast_one,zero_mul,one_mul] at a b c d
  refine Fifth.strict (i:=witness P) h.xp cap r h.cub a b c d t ?_ ?_
  · unfold witness quad
    push_cast
    field_simp
  unfold Fifth.quadratic Fifth.energy half
  push_cast
  field_simp
  ring

end Approx
end A366724.Sample
#print axioms A366724.Sample.Approx.fourth
#print axioms A366724.Sample.Approx.fifth
