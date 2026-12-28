import SeamFormula
import StemCycle

namespace A366724.Seam
open Lilt
noncomputable section

open Stem
variable {a b c : ℝ} {x w : ℂ → ℂ}

theorem group (h : Wide a b c x w) (s t : ℝ) :
    base (a:ℂ) b c (x s) (x t)*x (s+(t:ℂ))=shift (a:ℂ) b c (x s) (w s) (x t) (w t) :=
  (h.add t s).self_of_nhds

theorem add_velocity (h : Wide a b c x w) (s t : ℝ) :
    base (a:ℂ) b c (x s) (x t)^2 * w (s+(t:ℂ)) =
      addition (a:ℂ) b c (x s) (w s) (x t) (w t) := by
  have f := (h.active s).here
  have g : HasDerivAt x (2*w (s+(t:ℂ))) (s+(t:ℂ)) := by
    rw [← Complex.ofReal_add]
    exact (h.active _).here.fst
  have d : HasDerivAt (fun z : ℂ ↦ z+t) 1 (s:ℂ) := (hasDerivAt_id' _).add_const _
  have l := (base_deriv a b c (x t) f.fst).mul (g.comp (s:ℂ) d)
  have r := (mix_deriv a b c (x t) f.fst).add ((f.snd.const_mul 2).mul_const (w t))
  have k := l.unique (r.congr_of_eventuallyEq (h.add t s))
  apply combine f.energy (group h s t)
  simp only [Function.comp_apply] at k
  linear_combination k/2

theorem normalized {A B C : ℚ} (h : Wide A B C x w) (p : Params A B C) (s t : ℝ) :
    base (A:ℂ) B C (x s) (x t) ≠ 0 ∧
    base (A:ℂ) B C (x s) (x t)*x ((s+t:ℝ):ℂ)=
      shift (A:ℂ) B C (x s) (w s) (x t) (w t) ∧
    base (A:ℂ) B C (x s) (x t)^2*w ((s+t:ℝ):ℂ)=
      addition (A:ℂ) B C (x s) (w s) (x t) (w t) := by
  have l := group h s t
  have v := add_velocity h s t
  push_cast at l v ⊢
  refine ⟨?_,l,v⟩
  rw [← h.value,← h.value]
  have m := (h.motion p).base_pos s t
  unfold base at m ⊢
  exact_mod_cast m.ne'

end
end A366724.Seam
#print axioms A366724.Seam.group
#print axioms A366724.Seam.add_velocity
#print axioms A366724.Seam.normalized

