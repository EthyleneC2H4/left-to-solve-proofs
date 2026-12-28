import StemForce
import StemValues
import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace A366724.Stem
open Lilt
noncomputable section

open Set
theorem gain {x v : ℝ → ℝ} {a b k : ℝ} (d : ∀ t, HasDerivAt x (v t) t)
    (l : a ≤ b) (h : ∀ t ∈ Ioo a b, k ≤ v t) : k*(b-a) ≤ x b-x a := by
  rcases l.eq_or_lt with rfl|p
  · simp
  obtain ⟨t,r,z⟩ := exists_hasDerivAt_eq_slope x v p
    (continuous_iff_continuousAt.mpr fun t ↦ (d t).continuousAt).continuousOn (fun t _ ↦ d t)
  exact (le_div_iff₀ (sub_pos.mpr p)).mp ((h t r).trans_eq z)

theorem loss {x v : ℝ → ℝ} {a b k : ℝ} (d : ∀ t, HasDerivAt x (v t) t)
    (l : a ≤ b) (h : ∀ t ∈ Ioo a b, v t ≤ k) : x b-x a ≤ k*(b-a) := by
  rcases l.eq_or_lt with rfl|p
  · simp
  obtain ⟨t,r,z⟩ := exists_hasDerivAt_eq_slope x v p
    (continuous_iff_continuousAt.mpr fun t ↦ (d t).continuousAt).continuousOn (fun t _ ↦ d t)
  exact (div_le_iff₀ (sub_pos.mpr p)).mp (z.symm.trans_le (h t r))

structure Motion (a b c : ℝ) (x w : ℝ → ℝ) : Prop where
  params : Params a b c
  x0 : x 0=0
  w0 : w 0=0
  pos : ∀ t, 0 ≤ x t
  energy : ∀ t, w t^2=rhs a b c (x t)
  dx : ∀ t, HasDerivAt x (2*w t) t
  dw : ∀ t, HasDerivAt w (Lilt.slope a b c (x t)) t
  neg : ∀ t, x (-t)=x t ∧ w (-t)= -w t
  add : ∀ s t, base a b c (x s) (x t)*x (s+t)=shift a b c (x s) (w s) (x t) (w t)

variable {a b c : ℝ} {x w : ℝ → ℝ}

theorem Wide.motion {y v : ℂ → ℂ} (p : Wide a b c y v) (k : Params a b c) :
    Motion a b c (re y) (re v) := by
  refine ⟨k,by simp [re,p.root.x0],by simp [re,p.root.w0],fun t ↦ (p.condition t).1,
    p.real_energy,p.dX,p.dW,?_,p.real_add⟩
  intro t
  obtain ⟨l,r⟩ := p.neg t
  unfold re
  rw [l,r,Complex.neg_re]
  exact ⟨rfl,rfl⟩

theorem Motion.top (p : Motion a b c x w) (t : ℝ) : x t ≤ 1 :=
  p.params.limitX (by rw [← p.energy];positivity)

theorem Motion.cap (p : Motion a b c x w) (t : ℝ) : |w t| ≤ 2 :=
  p.params.bounded (p.pos t) (p.top t) (p.energy t)

theorem Motion.wpos (p : Motion a b c x w) {s : ℝ} (u : 0 < s) (v : s ≤ 1/16) :
    0 < w s := by
  have l : ∀ t ∈ Ioo 0 s, 1/2 ≤ Lilt.slope a b c (x t) := by
    intro t z
    apply p.params.drive (p.pos t)
    have e := loss p.dx z.1.le (k:=4) fun i _ ↦ by
      linarith only [(abs_le.mp (p.cap i)).2]
    rw [p.x0] at e
    linarith only [e,z.2,v]
  have r := gain p.dw u.le l
  rw [p.w0] at r
  linarith only [r,u]

end
end A366724.Stem
#print axioms A366724.Stem.gain
#print axioms A366724.Stem.Wide.motion
#print axioms A366724.Stem.Motion.wpos
