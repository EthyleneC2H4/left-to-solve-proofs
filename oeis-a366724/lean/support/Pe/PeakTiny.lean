import PeakBody

namespace A366724.Peak
open Elm
noncomputable section

variable {P : Base} {e : Sky} {H : ℕ} {d q : Elm ℤ}

theorem tiny (y : P.A*q=d^2)
    (r : |e.a d| ≤ e.width P H) (s : |e.b d| ≤ e.radius P H) (t : |e.c d| ≤ e.radius P H) :
    Tiny e H q := by
  obtain ⟨a,b⟩ := e.alpha_positive P
  rw [sq] at y
  have u : e.a P.A*e.a q=(e.a d)^2 := by rw [← e.mult_a,y,e.mult_a,sq]
  have v : e.mag P.A*e.mag q=(e.mag d)^2 := by rw [← e.mag_mul,y,e.mag_mul,sq]
  have j := pow_le_pow_left₀ (abs_nonneg _) r 2
  rw [sq_abs,Sky.width,Real.sq_sqrt (by positivity),← u,mul_comm (H:ℝ)] at j
  have k := pow_le_pow_left₀ (abs_nonneg _) s 2
  have l := pow_le_pow_left₀ (abs_nonneg _) t 2
  rw [sq_abs,Sky.radius,Real.sq_sqrt (by positivity)] at k l
  have x : e.mag d ≤ 2*H*Real.sqrt (e.mag P.A) := by
    rw [Sky.mag];linarith only [k,l]
  have z := pow_le_pow_left₀ (show 0 ≤ e.mag d by unfold Sky.mag;positivity) x 2
  rw [← v,mul_pow,Real.sq_sqrt b.le,mul_comm (e.mag P.A)] at z
  have g := le_of_mul_le_mul_right z b
  unfold Sky.mag at g
  exact ⟨nonneg_of_mul_nonneg_right (u.symm ▸ sq_nonneg _) a,le_of_mul_le_mul_left j a,
    by nlinarith [sq_abs (e.b q),sq_nonneg (e.c q)],
    by nlinarith [sq_abs (e.c q),sq_nonneg (e.b q)]⟩

theorem representative (h : Height P H) :
    ∃ a d : Elm ℤ, Block P a ∧ P.A*a=d^2 ∧ d ≠ 0 ∧ ∃ e : Sky, Tiny e H a := by
  obtain ⟨k⟩ := exists_sky
  obtain ⟨z,w,n,u,v,t⟩ := k.short h
  obtain ⟨a,b,m⟩ := w.produce
  exact ⟨a,z,b,m,n,k,tiny m u v t⟩

end
end A366724.Peak
#print axioms A366724.Peak.representative
