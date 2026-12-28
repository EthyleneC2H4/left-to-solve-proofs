import LiltMove
import LiltUnique

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

variable {a b c y u s : ℂ} {x w z v : ℂ → ℂ}

theorem shift_rule (p : Seed a b c x w) (q : Flow a b c z v 0)
    (u₀ : v 0 ≠ 0) :
    ∀ᶠ t in 𝓝 0, base a b c (x t) (z 0)*z t=shift a b c (x t) (w t) (z 0) (v 0) := by
  let y := z 0
  let u := v 0
  let g := fun t ↦ base a b c (x t) y
  let k := fun t ↦ shift a b c (x t) (w t) y u
  let Z := fun t ↦ k t/g t
  let V := fun t ↦ -axis a b c y (Z t) (x t)/(2*u)
  have w₀ : 2*u ≠ 0 := mul_ne_zero (by norm_num) u₀
  have e : u^2=rhs a b c y := q.here.energy
  have g₁ : g 0=1 := by unfold g;rw [p.x0,start_base]
  have g₀ : g 0 ≠ 0 := by rw [g₁];exact one_ne_zero
  have xa : AnalyticAt ℂ g 0 := base_reg a b c y p.reg
  have ka : AnalyticAt ℂ k 0 :=
    (mix_reg a b c y p.reg).add ((analyticAt_const.mul p.vel).mul analyticAt_const)
  have za : AnalyticAt ℂ Z 0 := ka.div xa g₀
  have va : AnalyticAt ℂ V 0 := (axis_reg a b c y p.reg za).neg.div analyticAt_const w₀
  have h : ∀ᶠ t in 𝓝 0, base a b c (x t) y*Z t=shift a b c (x t) (w t) y u :=
    (xa.continuousAt.eventually_ne g₀).mono fun t r ↦ mul_div_cancel₀ (k t) r
  have r (t) : 2*u*V t= -axis a b c y (Z t) (x t) := mul_div_cancel₀ _ w₀
  have e₀ : Z 0=y := by
    unfold Z
    rw [g₁,div_one]
    simp [k,shift,p.x0,p.w0,start_mix]
  have v₁ : V 0=u := by
    apply mul_left_cancel₀ w₀
    rw [r,axis,p.x0,e₀,same_mix,← e]
    ring
  have d := flow_from_sheet p e u₀ za va v₁ h r
  have l := (unique d q e₀ v₁).1
  filter_upwards [l,h] with t f b
  rw [f] at b
  exact b

theorem translate (p : Flow a b c x w s) :
    Flow a b c (fun t ↦ x (t+s)) (fun t ↦ w (t+s)) 0 := by
  have h : Tendsto (fun t ↦ t+s) (𝓝 (0:ℂ)) (𝓝 s) := by
    simpa using (continuousAt_id (x:=(0:ℂ))).add_const s |>.tendsto
  refine ⟨(h.eventually p.near).mono ?_⟩
  intro t e
  have d : HasDerivAt (fun t ↦ t+s) 1 t := (hasDerivAt_id' t).add_const s
  exact ⟨(e.fst.comp t d).congr_deriv (mul_one _),(e.snd.comp t d).congr_deriv
    (mul_one _),e.energy⟩

theorem shift_germ (p : Seed a b c x w) (q : Flow a b c x w s)
    (u₀ : w s ≠ 0) :
    ∀ᶠ t in 𝓝 0, base a b c (x t) (x s)*x (t+s)=shift a b c (x t) (w t) (x s) (w s) := by
  have j := translate q
  simpa only [zero_add] using shift_rule p j (by simpa using u₀)

end
end A366724.Lilt
#print axioms A366724.Lilt.shift_rule
#print axioms A366724.Lilt.translate
#print axioms A366724.Lilt.shift_germ
