import LiltTranslate

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

variable {a b c s : ℂ} {x w : ℂ → ℂ} {d : ℝ}

def localBall (x w : ℂ → ℂ) (a b c : ℂ) (d : ℝ) :=
  ∀ t : ℂ, ‖t‖ < 2*d → Flow a b c x w t ∧ (w t=0 → t=0)

theorem ball_seed (p : Seed a b c x w) : ∃ d : ℝ, 0 < d ∧ localBall x w a b c d := by
  have q : ∀ᶠ t in 𝓝[≠] (0:ℂ), w t ≠ 0 := by
    apply p.vel.eventually_eq_zero_or_eventually_ne_zero.resolve_left
    intro e
    exact moving (seed_slope p) one_ne_zero (e.mono fun _ n ↦ not_ne_iff.mpr n)
  have h := p.near.eventually_nhds.and (eventually_nhdsWithin_iff.mp q)
  obtain ⟨r,v,m⟩ := Metric.mem_nhds_iff.mp h
  refine ⟨r/2,by positivity,?_⟩
  intro t l
  have e := m (show t ∈ Metric.ball (0:ℂ) r by
    rw [Metric.mem_ball,dist_zero_right];linarith only [l])
  exact ⟨⟨e.1⟩,fun j ↦ by_contra fun n ↦ e.2 n j⟩

theorem shift_add (p : Seed a b c x w) (h : localBall x w a b c d) (hs : ‖s‖ < d)
    {t : ℂ} (ht : ‖t‖ < d) :
    base a b c (x t) (x s)*x (t+s)=shift a b c (x t) (w t) (x s) (w s) := by
  have pos : 0 < d := lt_of_le_of_lt (norm_nonneg _) hs
  by_cases n : w s=0
  · have := (h s (by linarith)).2 n
    subst s
    simp [p.x0,p.w0,base,mix,shift]
  let B := Metric.ball (0:ℂ) d
  have q (z : ℂ) (k : z ∈ B) : Flow a b c x w z ∧ Flow a b c x w (z+s) := by
    rw [show B=Metric.ball (0:ℂ) d from rfl,Metric.mem_ball,dist_zero_right] at k
    exact ⟨(h z (by linarith only [k,pos])).1,(h _ ((norm_add_le z s).trans_lt
      (by linarith only [k,hs]))).1⟩
  let F := fun z ↦ base a b c (x z) (x s)*x (z+s)
  let G := fun z ↦ shift a b c (x z) (w z) (x s) (w s)
  have r : AnalyticOnNhd ℂ F B := by
    intro z k
    have e : AnalyticAt ℂ (fun v ↦ x (v+s)) z :=
      AnalyticAt.comp (f:=fun v : ℂ ↦ v+s) (x:=z) (q z k).2.reg
        (analyticAt_id.add analyticAt_const)
    exact (base_reg a b c (x s) (q z k).1.reg).mul e
  have l : AnalyticOnNhd ℂ G B := by
    intro z k
    exact (mix_reg a b c (x s) (q z k).1.reg).add
      ((analyticAt_const.mul (q z k).1.vel).mul analyticAt_const)
  exact r.eqOn_of_preconnected_of_eventuallyEq l (convex_ball (0:ℂ) d).isPreconnected
    (Metric.mem_ball_self pos) (shift_germ p (h s (by linarith only [hs,pos])).1 n)
    (by simpa [B] using ht)

end
end A366724.Lilt
#print axioms A366724.Lilt.ball_seed
#print axioms A366724.Lilt.shift_add
