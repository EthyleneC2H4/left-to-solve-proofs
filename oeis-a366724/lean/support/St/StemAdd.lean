import StemCarry

namespace A366724.Stem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate

variable {a b c : ℝ} {x w : ℂ → ℂ}

def pairL (a b c : ℝ) (x : ℂ → ℂ) (s : ℝ) (t : ℂ) :=
  base (a:ℂ) b c (x t) (x s)*x (t+s)

def pairR (a b c : ℝ) (x w : ℂ → ℂ) (s : ℝ) (t : ℂ) :=
  shift (a:ℂ) b c (x t) (w t) (x s) (w s)

theorem Wide.left (k : Wide a b c x w) (s : ℝ) : OnLine (pairL a b c x s) := by
  intro t
  have h : AnalyticAt ℂ x ((t:ℂ)+s) := by
    rw [← Complex.ofReal_add];exact k.full.regular _
  exact (base_reg _ _ _ _ (k.full.regular t)).mul
    (AnalyticAt.comp (f:=fun z : ℂ ↦ z+s) (x:=(t:ℂ)) h (analyticAt_id.add analyticAt_const))

theorem Wide.right (k : Wide a b c x w) (s : ℝ) : OnLine (pairR a b c x w s) := by
  intro t
  exact (mix_reg _ _ _ _ (k.full.regular t)).add
    ((analyticAt_const.mul (k.active t).vel).mul analyticAt_const)

theorem Wide.left_move (k : Wide a b c x w) {s : ℝ} (n : w s ≠ 0) (t : ℝ) :
    pairL a b c x s t=pairR a b c x w s t :=
  (continuation (k.left s) (k.right s) (shift_germ k.root (k.active s) n) t).self_of_nhds

theorem real_limit {p q : ℂ → ℂ} (h : OnLine p) (k : OnLine q)
    (l : ∀ᶠ s : ℝ in 𝓝[≠] (0:ℝ), p (s:ℂ)=q (s:ℂ)) : p =ᶠ[𝓝 0] q := by
  have f : Tendsto Complex.ofReal (𝓝[≠] (0:ℝ)) (𝓝[≠] (0:ℂ)) := by
    have t : Tendsto Complex.ofReal (𝓝[≠] (0:ℝ)) (𝓝[≠] ((0:ℝ):ℂ)) := by
      apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      · exact (Complex.continuous_ofReal.tendsto _).mono_left nhdsWithin_le_nhds
      exact eventually_mem_nhdsWithin.mono fun _ r ↦ Complex.ofReal_injective.ne r
    simpa using t
  have i := h 0
  have j := k 0
  rw [Complex.ofReal_zero] at i j
  apply (i.frequently_eq_iff_eventually_eq j).mp
  intro e
  obtain ⟨s,y,z⟩ := (l.and (f.eventually e)).exists
  exact z y

theorem Wide.add (k : Wide a b c x w) (s t : ℝ) :
    pairL a b c x s =ᶠ[𝓝 (t:ℂ)] pairR a b c x w s := by
  apply continuation (k.left s) (k.right s) _ t
  apply real_limit (k.left s) (k.right s)
  obtain ⟨d,v,h⟩ := ball_seed k.root
  filter_upwards [mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds (0:ℝ) v),eventually_mem_nhdsWithin] with z l n
  have r : ‖(z:ℂ)‖ < 2*d := by
    rw [Metric.mem_ball,dist_zero_right] at l
    rw [Complex.norm_real]
    linarith only [l,v]
  have nz : z ≠ 0 := n
  have m : w z ≠ 0 := fun p ↦ nz (by simpa using (h _ r).2 p)
  have eq := k.left_move m s
  unfold pairL pairR shift base mix at eq ⊢
  rw [add_comm (z:ℂ) (s:ℂ)]
  linear_combination eq

end
end A366724.Stem
#print axioms A366724.Stem.Wide.left_move
#print axioms A366724.Stem.real_limit
#print axioms A366724.Stem.Wide.add
