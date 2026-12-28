import StemLine

namespace A366724.Stem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate

structure Wide (a b c : ℝ) (x w : ℂ → ℂ) : Prop where
  full : Full a b c x
  root : Seed a b c x w
  active : ∀ s : ℝ, Flow a b c x w (s:ℂ)

variable {x w y v : ℂ → ℂ} {a b c : ℝ}

theorem replacement (g : Seed a b c x w)
    (e : y =ᶠ[𝓝 0] x) (h : v =ᶠ[𝓝 0] w) : Seed a b c y v := by
  refine ⟨⟨?_⟩,e.self_of_nhds.trans g.x0,h.self_of_nhds.trans g.w0,
    (analyticOrderAt_congr e).trans g.order⟩
  filter_upwards [e.eventuallyEq_nhds,h.eventuallyEq_nhds,g.near] with t l r p
  refine ⟨?_,?_,?_⟩
  · rw [r.self_of_nhds]
    exact p.fst.congr_of_eventuallyEq l
  · rw [l.self_of_nhds]
    exact p.snd.congr_of_eventuallyEq r
  rw [r.self_of_nhds,l.self_of_nhds,p.energy]

theorem active_flow (u : Seed a b c x w) (m : OnLine x) (n : OnLine w) (s : ℝ) :
    Flow a b c x w (s:ℂ) := by
  have d : OnLine (fun z ↦ Lilt.slope (a:ℂ) b c (x z)) := by
    intro z
    unfold Lilt.slope
    exact ((analyticAt_const.add (analyticAt_const.mul (m z))).add
      (analyticAt_const.mul ((m z).pow 2))).add (analyticAt_const.mul ((m z).pow 3))
  have e : OnLine (fun z ↦ rhs (a:ℂ) b c (x z)) :=
    fun t ↦ (m t).mul (analytic_curve _ _ _ (m t))
  have m₁ : OnLine (deriv x) := fun t ↦ (m t).deriv
  have n₁ : OnLine (deriv w) := fun t ↦ (n t).deriv
  have w₂ : OnLine (fun z ↦ 2*w z) := fun t ↦ analyticAt_const.mul (n t)
  have h : OnLine (fun z ↦ w z^2) := fun t ↦ (n t).pow 2
  have l := continuation m₁ w₂ (u.near.mono fun _ t ↦ t.fst.deriv) s
  have r := continuation n₁ d (u.near.mono fun _ t ↦ t.snd.deriv) s
  have q := continuation h e (u.near.mono fun _ t ↦ t.energy) s
  refine ⟨?_⟩
  filter_upwards [l,r,q,(m s).eventually_analyticAt,(n s).eventually_analyticAt]
    with z i j k p b
  exact ⟨p.differentiableAt.hasDerivAt.congr_deriv i,
    b.differentiableAt.hasDerivAt.congr_deriv j,k⟩

theorem wide (k : Params a b c) : ∃ x w, Wide a b c x w := by
  obtain ⟨x,w,s⟩ := origin a b c
  obtain ⟨y,e,f⟩ := extend k s
  let v := fun z ↦ deriv y z/2
  have q : v =ᶠ[𝓝 0] w := by
    filter_upwards [e.deriv,s.near] with t l u
    unfold v
    rw [l,u.fst.deriv,mul_div_cancel_left₀ _ (by norm_num)]
  have p := replacement s e q
  have m : OnLine v := fun t ↦
    (f.regular t).deriv.div analyticAt_const (by norm_num)
  exact ⟨y,v,f,p,active_flow p f.regular m⟩

end
end A366724.Stem
#print axioms A366724.Stem.replacement
#print axioms A366724.Stem.active_flow
#print axioms A366724.Stem.wide
