import StemAdd

namespace A366724.Stem
open Lilt
noncomputable section

open Filter
open scoped Topology

open scoped ComplexConjugate
variable {a b c : ℝ} {x w : ℂ → ℂ}

def re (x : ℂ → ℂ) (t : ℝ) := (x t).re

theorem Wide.value (h : Wide a b c x w) (t : ℝ) : (re x t:ℂ)=x t := by
  obtain ⟨z,e,_⟩ := h.full.axis t
  rw [re,e,Complex.ofReal_re]

theorem Wide.condition (h : Wide a b c x w) (t : ℝ) :
    0 ≤ re x t ∧ 0 ≤ rhs a b c (re x t) := by
  obtain ⟨z,e,i,j⟩ := h.full.axis t
  rw [re,e,Complex.ofReal_re]
  exact ⟨i,j⟩

theorem Wide.speed (h : Wide a b c x w) (t : ℝ) : (re w t:ℂ)=w t := by
  have v := (real_seed h.root (by simp) (by simp) (by simp)).2
  exact Complex.conj_eq_iff_re.mp (real_values (fun s ↦ (h.active s).vel) v t)

theorem Wide.neg (h : Wide a b c x w) (s : ℝ) :
    x (-s:ℝ) = x s ∧ w (-s:ℝ) = -w s := by
  have a₁ : OnLine (fun t ↦ x (-t)) := by
    intro r
    have g : AnalyticAt ℂ x (-(r:ℂ)) := by rw [← Complex.ofReal_neg];exact (h.active _).reg
    exact AnalyticAt.comp (x:=(r:ℂ)) (f:=fun t ↦ -t) g analyticAt_id.neg
  have a₂ : OnLine (fun t ↦ -w (-t)) := by
    intro r
    have g : AnalyticAt ℂ w (-(r:ℂ)) := by rw [← Complex.ofReal_neg];exact (h.active _).vel
    exact (AnalyticAt.comp (x:=(r:ℂ)) (f:=fun t ↦ -t) g analyticAt_id.neg).neg
  obtain ⟨p,q⟩ := reflect h.root
  have l := (continuation a₁ h.full.regular p s).self_of_nhds
  have m := (continuation a₂ (fun t ↦ (h.active t).vel) q s).self_of_nhds
  rw [Complex.ofReal_neg]
  exact ⟨l,by rw [← m,neg_neg]⟩

theorem Wide.real_add (h : Wide a b c x w) (s t : ℝ) :
    base a b c (re x s) (re x t) * re x (s+t) =
      shift a b c (re x s) (re w s) (re x t) (re w t) := by
  have v := (h.add t s).self_of_nhds
  apply Complex.ofReal_injective
  unfold pairL pairR shift base mix at v
  unfold shift base mix
  push_cast
  simp only [h.value,h.speed,Complex.ofReal_add]
  exact v

theorem Wide.real_energy (h : Wide a b c x w) (s : ℝ) :
    re w s^2=rhs a b c (re x s) := by
  apply Complex.ofReal_injective
  have e := (h.active s).here.energy
  unfold rhs curve at e ⊢
  push_cast
  simp only [h.speed,h.value]
  exact e

theorem Wide.dX (h : Wide a b c x w) (t : ℝ) : HasDerivAt (re x) (2*re w t) t := by
  apply (h.active t).here.fst.real_of_complex.congr_deriv
  simp [re]

theorem Wide.dW (h : Wide a b c x w) (t : ℝ) :
    HasDerivAt (re w) (Lilt.slope a b c (re x t)) t := by
  apply (h.active t).here.snd.real_of_complex.congr_deriv
  rw [← h.value]
  unfold Lilt.slope
  norm_cast

end
end A366724.Stem
#print axioms A366724.Stem.Wide.value
#print axioms A366724.Stem.Wide.speed
#print axioms A366724.Stem.Wide.neg
#print axioms A366724.Stem.Wide.real_add
#print axioms A366724.Stem.Wide.real_energy
#print axioms A366724.Stem.Wide.dX
#print axioms A366724.Stem.Wide.dW
