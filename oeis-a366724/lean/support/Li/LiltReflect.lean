import LiltBall

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

open scoped ComplexConjugate
variable {a b c : ℂ} {x w : ℂ → ℂ}

theorem reflect (s : Seed a b c x w) :
    (fun t ↦ x (-t)) =ᶠ[𝓝 0] x ∧ (fun t ↦ -w (-t)) =ᶠ[𝓝 0] w := by
  have l : Tendsto (fun t : ℂ ↦ -t) (𝓝 0) (𝓝 0) := by
    have h := (continuousAt_id (x:=(0:ℂ))).neg.tendsto
    rw [Pi.neg_apply,id_eq,neg_zero] at h
    exact h
  have q : Flow a b c (fun t ↦ x (-t)) (fun t ↦ -w (-t)) 0 := by
    refine ⟨(l.eventually s.near).mono ?_⟩
    intro t p
    have g := (hasDerivAt_id' t).neg
    refine ⟨(p.fst.comp t g).congr_deriv ?_,(p.snd.comp t g).neg.congr_deriv ?_,?_⟩
    · ring
    · simp
    rw [neg_sq,p.energy]
  exact unique q s.toFlow (by simp) (by simp [s.w0])

theorem real_seed (s : Seed a b c x w) (ra : conj a=a) (rb : conj b=b) (rc : conj c=c) :
    (fun t ↦ conj (x (conj t))) =ᶠ[𝓝 0] x ∧ (fun t ↦ conj (w (conj t))) =ᶠ[𝓝 0] w := by
  have l : Tendsto (fun t : ℂ ↦ conj t) (𝓝 0) (𝓝 0) := by
    simpa using (Complex.continuous_conj.tendsto (0:ℂ))
  have q : Flow a b c (fun t ↦ conj (x (conj t))) (fun t ↦ conj (w (conj t))) 0 := by
    refine ⟨(l.eventually s.near).mono ?_⟩
    intro t p
    refine ⟨?_,?_,?_⟩
    · have d := p.fst.conj_conj
      simp only [starRingEnd_self_apply,map_mul,map_ofNat] at d
      exact d
    · have d := p.snd.conj_conj
      simp only [slope,starRingEnd_self_apply,map_add,map_mul,map_pow,map_one,map_ofNat,
        ra,rb,rc] at d
      exact d
    simpa [rhs,curve,ra,rb,rc] using congrArg conj p.energy
  exact unique q s.toFlow (by simp [s.x0]) (by simp [s.w0])

theorem double_local (p : Seed a b c x w) :
    ∀ᶠ t in 𝓝 0, base a b c (x t) (x t)*x (2*t)=4*rhs a b c (x t) := by
  obtain ⟨d,g,h⟩ := ball_seed p
  filter_upwards [Metric.ball_mem_nhds (0:ℂ) g,p.near] with t l e
  have u : ‖t‖ < d := by simpa using l
  rw [two_mul,shift_add p h u u,shift,same_mix,← e.energy]
  ring

end
end A366724.Lilt
#print axioms A366724.Lilt.reflect
#print axioms A366724.Lilt.real_seed
#print axioms A366724.Lilt.double_local
