import StemAxis

namespace A366724.Stem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate

variable {a b c r : ℝ} {x w p q y : ℂ → ℂ}

theorem Patch.denom {s : ℝ} (l : Patch a b c x r p q) (e : ‖(s:ℂ)‖ < r) :
    q (s:ℂ) ≠ 0 :=
  norm_pos_iff.mp (lt_of_lt_of_le zero_lt_one ((l.real _ e (by simp)).norm))

theorem Patch.around {t : ℂ} (l : Patch a b c x r p q) (z : Matches a b c x y)
    (e : ‖t‖ < r) (n : q t ≠ 0) : y =ᶠ[𝓝 t] p/q := by
  filter_upwards [(l.aq _ e).continuousAt.eventually_ne n,
    continuousAt_id.norm.eventually (gt_mem_nhds e)] with u nu ru
  exact z _ _ _ l u ru nu

theorem Patch.original (l : Patch a b c x r p q) (z : Matches a b c x y) :
    y =ᶠ[𝓝 0] x := by
  have e : ‖(0:ℂ)‖ < r := by rw [norm_zero];exact l.pos
  have n : q 0 ≠ 0 := norm_pos_iff.mp
    (lt_of_lt_of_le zero_lt_one ((l.real _ e (by simp)).norm))
  filter_upwards [l.around z e n,l.agree,(l.aq _ e).continuousAt.eventually_ne n] with t g h v
  rw [g,Pi.div_apply,h,mul_div_cancel_right₀ _ v]

theorem Patch.ordinary (l : Patch a b c x r p q) (z : Matches a b c x y)
    {s : ℝ} (h : ‖(s:ℂ)‖ < r) :
    AnalyticAt ℂ y (s:ℂ) ∧ ∃ t : ℝ, y (s:ℂ)=(t:ℂ) ∧ 0 ≤ t ∧ 0 ≤ rhs a b c t := by
  have n := l.denom h
  obtain ⟨t,d,e,_,_,i,j⟩ := l.real _ h (by simp)
  refine ⟨((l.ap _ h).div (l.aq _ h) n).congr (l.around z h n).symm,t,?_,i,j⟩
  rw [z _ _ _ l _ h n,e,mul_div_cancel_right₀ _ n]

structure Full (a b c : ℝ) (x : ℂ → ℂ) : Prop where
  plane : ∀ r : ℝ, 0 < r → ∃ p q, Patch a b c x r p q ∧
    ∀ t, ‖t‖ < r → q t ≠ 0 → x t=p t/q t
  regular : OnLine x
  axis : ∀ s : ℝ, ∃ t : ℝ, x (s:ℂ)=(t:ℂ) ∧ 0 ≤ t ∧ 0 ≤ rhs a b c t

theorem extend (k : Params a b c) (s : Seed a b c x w) :
    ∃ y, y =ᶠ[𝓝 0] x ∧ Full a b c y := by
  obtain ⟨y,t⟩ := glue a b c x
  obtain ⟨p,q,h⟩ := expanded k s zero_lt_one
  have e := h.original t
  have u (v : ℝ) : AnalyticAt ℂ y (v:ℂ) ∧
      ∃ z : ℝ, y (v:ℂ)=(z:ℂ) ∧ 0 ≤ z ∧ 0 ≤ rhs a b c z := by
    obtain ⟨f,g,l⟩ := expanded k s (show 0 < ‖(v:ℂ)‖+1 by positivity)
    exact l.ordinary t (lt_add_one _)
  refine ⟨y,e,?_,fun v ↦ (u v).1,fun v ↦ (u v).2⟩
  intro d d₀
  obtain ⟨f,g,l⟩ := expanded k s d₀
  refine ⟨f,g,⟨l.pos,l.ap,l.aq,?_,l.small,l.real⟩,t d f g l⟩
  filter_upwards [l.agree,e] with z i j
  rw [j,i]

end
end A366724.Stem
#print axioms A366724.Stem.Patch.ordinary
#print axioms A366724.Stem.extend
