import MeasureFree
import BayProjectionMap

namespace A366724.Bay.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

variable {x m : ℤ}

theorem between (h : plane x m=0) (s : 6 ≤ m) : 8*m < x ∧ x < 9*m := by
  unfold plane at h
  have v : 29 < m^2 := by nlinarith
  have y : 0 < (x+4*m)^2+m^2-29 := by linarith [sq_nonneg (x+4*m)]
  have a : 0 < x-8*m := by
    apply pos_of_mul_pos_left _ y.le
    rw [show (x-8*m)*((x+4*m)^2+m^2-29)=8*m^3+232*m-192 by linear_combination h]
    have t : 0 < m^3 := by have : 0 < m := by omega
                           positivity
    omega
  have q : 0 < (x+4*m)^2+x*m+18*m^2-29 := by nlinarith [sq_nonneg (x+4*m)]
  have b : 0 < 9*m-x := by
    apply pos_of_mul_pos_left _ q.le
    rw [show (9*m-x)*((x+4*m)^2+x*m+18*m^2-29)=162*m^3-261*m+192 by linear_combination -h]
    nlinarith
  omega

theorem project (h : plane x m=0) (s : 6 ≤ m) :
    0 < den x m ∧ 0 < num x m-2*den x m ∧ num x m-2*den x m < 254000*m := by
  obtain ⟨u,v⟩ := between h s
  unfold den num
  omega

def ratio (x m : ℤ) := (num x m:ℚ)/den x m-2

theorem address (h : plane x m=0) (s : 6 ≤ m) :
    ∃ P : Base, P.X=ratio x m ∧ P.num < 254000*m := by
  obtain ⟨u,v,w⟩ := project h s
  obtain ⟨P,e,_⟩ := model (image h u.ne')
  refine ⟨P,e,lt_of_le_of_lt (at_most ?_ v u) w⟩
  rw [e]
  push_cast
  rw [sub_div,mul_div_cancel_right₀ _ (by exact_mod_cast u.ne')]

theorem word_for (b : Reviewed) (h : plane x m=0) (s : 6 ≤ m)
    {n : ℕ} (l : 254000*m ≤ limit n) :
    ∃ i j : ℤ, |i| < 2^(n+1) ∧ |j| < 2^(n+1) ∧ coord (word i j)=ratio x m := by
  obtain ⟨P,a,v⟩ := address h s
  let R := pt (image h (project h s).1.ne')
  obtain ⟨i,j,u,w,e⟩ := by_level b n R P a (v.le.trans l)
  exact ⟨i,j,u,w,by rw [word,← e];rfl⟩

end
end A366724.Bay.MW
#print axioms A366724.Bay.MW.word_for
