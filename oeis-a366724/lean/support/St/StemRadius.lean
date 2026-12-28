import StemCycle

namespace A366724.Stem
open Lilt
noncomputable section

variable {a b c t s z : ℝ} {x w : ℝ → ℝ}

theorem Cycle.fold (h : Cycle a b c x w t) (s : ℝ) :
    ∃ n : ℤ, |s-n*(2*t)| ≤ t ∧ |(n:ℝ)| ≤ 8*|s|+1 ∧ x (s-n*(2*t))=x s := by
  let n := ⌊s/(2*t)+1/2⌋
  have g : 0 < 2*t := by linarith only [h.pos]
  have l : n*(2*t) ≤ (s/(2*t)+1/2)*(2*t) :=
    mul_le_mul_of_nonneg_right (Int.floor_le _) g.le
  have r : (s/(2*t)+1/2)*(2*t) < ((n:ℝ)+1)*(2*t) :=
    mul_lt_mul_of_pos_right (Int.lt_floor_add_one _) g
  rw [add_mul,div_mul_cancel₀ s g.ne'] at l r
  have e : |s-n*(2*t)| ≤ t := abs_le.mpr ⟨by linarith only [l],by linarith only [r]⟩
  refine ⟨n,e,?_,(h.phase.int_mul n).sub_eq _⟩
  have m := abs_add_le s (-(s-n*(2*t)))
  rw [abs_neg,show s+ -(s-n*(2*t))=n*(2*t) by ring,
    abs_mul,abs_of_pos g] at m
  apply le_of_mul_le_mul_right _ g
  linarith only [m,e,mul_le_mul_of_nonneg_left h.lo (abs_nonneg s),h.pos]

theorem Cycle.short (h : Cycle a b c x w t) (k : x s ≤ 1/4) :
    ∃ n : ℤ, |(n:ℝ)| ≤ 8*|s|+1 ∧ (s-n*(2*t))^2 ≤ 2*x s := by
  obtain ⟨n,e,f,q⟩ := h.fold s
  have r := h.near e (q.trans_le k)
  exact ⟨n,f,by rwa [q] at r⟩

theorem Cycle.nonzero (h : Cycle a b c x w t) (n : s ≠ 0) (l : |s| ≤ t) : x s ≠ 0 := by
  intro z
  have p := h.near l (by rw [z];norm_num)
  rw [z,mul_zero] at p
  exact (sq_pos_of_ne_zero n).not_ge p

theorem Motion.product (h : Motion a b c x w) (s t : ℝ) :
    Lilt.base a b c (x s) (x t)*(x (s+t)*x (s-t))=(x s-x t)^2 := by
  have k := h.add s (-t)
  rw [(h.neg _).1,(h.neg _).2,← sub_eq_add_neg] at k
  apply mul_left_cancel₀ (h.base_pos s t).ne'
  rw [show ∀ a b c : ℝ, a*(a*(b*c))=a*b*(a*c) by intros;ring,h.add,k]
  have e := sides a b c (x s) (x t)
  rw [← h.energy,← h.energy] at e
  unfold shift
  linear_combination e

theorem Motion.equal (h : Motion a b c x w) (e : x s=x t) :
    x (s+t)=0 ∨ x (s-t)=0 := by
  have r := h.product s t
  rw [show x s-x t=0 by rw [e,sub_self],zero_pow (by decide : (2:ℕ)≠0)] at r
  exact mul_eq_zero.mp ((mul_eq_zero.mp r).resolve_left (h.base_pos s t).ne')

theorem Motion.values (h : Motion a b c x w) (s t : ℝ) :
    x (s+t) ≤ |x s-x t| ∨ x (s-t) ≤ |x s-x t| := by
  by_contra! z
  have d : |x s-x t| * |x s-x t| < x (s+t)*x (s-t) :=
    (mul_le_mul_of_nonneg_right z.1.le (abs_nonneg _)).trans_lt
      (mul_lt_mul_of_pos_left z.2 ((abs_nonneg _).trans_lt z.1))
  have l := mul_le_mul_of_nonneg_right (h.params.base (h.pos s) (h.pos t))
    (mul_nonneg (h.pos (s+t)) (h.pos (s-t)))
  rw [h.product,one_mul,← sq_abs] at l
  exact d.not_ge (by rwa [← sq])

theorem Cycle.zero_slope (h : Cycle a b c x w t) {v : ℝ} (e : w v=0) :
    Lilt.slope a b c (x v) ≠ 0 := by
  have y := h.run.energy v
  rw [e,zero_pow (by decide : (2:ℕ)≠0),rhs] at y
  rcases mul_eq_zero.mp y.symm with k|k
  · simp [k,Lilt.slope]
  linarith only [k,h.run.params.cut (h.run.pos v) (h.run.top v)]

end
end A366724.Stem
#print axioms A366724.Stem.Cycle.fold
#print axioms A366724.Stem.Cycle.short
#print axioms A366724.Stem.Cycle.nonzero
#print axioms A366724.Stem.Motion.product
#print axioms A366724.Stem.Motion.values
#print axioms A366724.Stem.Cycle.zero_slope
