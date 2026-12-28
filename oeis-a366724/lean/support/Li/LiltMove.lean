import LiltDelta

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

variable {a b c y u : ℂ} {x w z v : ℂ → ℂ}

theorem tangent_shift {s : ℂ} (h : HasDerivAt x (2*w s) s) (k : DifferentiableAt ℂ z s)
    (l : base a b c (x s) y*z s=shift a b c (x s) (w s) y u)
    (p : 2*u*v s= -axis a b c y (z s) (x s))
    (e : ∀ᶠ t in 𝓝 s, sheet a b c (x t) y (z t)=0)
    (uw : u ≠ 0) (nw : w s ≠ 0) : deriv z s=2*v s := by
  have f := sheet_deriv a b c y h k.hasDerivAt
  have g := f.unique ((hasDerivAt_const s (0:ℂ)).congr_of_eventuallyEq e)
  rw [shift_axis l,show axis a b c y (z s) (x s)= -(2*u*v s) by rw [p,neg_neg]] at g
  apply mul_left_cancel₀ (mul_ne_zero (mul_ne_zero (by norm_num : (4:ℂ) ≠ 0) nw) uw)
  linear_combination g

theorem flow_from_sheet (k : Seed a b c x w) (q : u^2=rhs a b c y) (u₀ : u ≠ 0)
    (r : AnalyticAt ℂ z 0) (m : AnalyticAt ℂ v 0) (v₀ : v 0=u)
    (e : ∀ᶠ s in 𝓝 0, base a b c (x s) y*z s=shift a b c (x s) (w s) y u)
    (h : ∀ s, 2*u*v s= -axis a b c y (z s) (x s)) : Flow a b c z v 0 := by
  have den : ∀ᶠ t in 𝓝 0, base a b c (x t) y ≠ 0 :=
    (base_reg a b c y k.reg).continuousAt.eventually_ne (by rw [k.x0,start_base];norm_num)
  have c₀ : ∀ᶠ s in 𝓝 0, sheet a b c (x s) y (z s)=0 := by
    filter_upwards [den,k.near,e] with s i j l
    exact shifted i j.energy q l
  have vel : ∀ᶠ s in 𝓝 0, v s^2=rhs a b c (z s) :=
    c₀.mono fun s a ↦ shift_energy a q (mul_ne_zero (by norm_num) u₀) (h s)
  have w₁ : ∀ᶠ t in 𝓝[≠] (0:ℂ), w t ≠ 0 := by
    apply k.vel.eventually_eq_zero_or_eventually_ne_zero.resolve_left
    intro l
    exact moving (seed_slope k) one_ne_zero (l.mono fun _ p ↦ not_ne_iff.mpr p)
  have f₁ : ∀ᶠ s in 𝓝[≠] (0:ℂ), deriv z s = 2*v s := by
    filter_upwards [w₁,k.near.filter_mono nhdsWithin_le_nhds,
      r.eventually_analyticAt.filter_mono nhdsWithin_le_nhds,e.filter_mono nhdsWithin_le_nhds,
      c₀.eventually_nhds.filter_mono nhdsWithin_le_nhds] with t n p i j l
    exact tangent_shift p.fst i.differentiableAt j (h t) l u₀ n
  have d := r.deriv.frequently_eq_iff_eventually_eq
    (show AnalyticAt ℂ (fun s ↦ 2*v s) 0 from analyticAt_const.mul m)
  have l := d.mp f₁.frequently
  apply lift_energy r m _ vel
  · exact (m.continuousAt.eventually_ne (by rw [v₀];exact u₀)).frequently
  filter_upwards [l,r.eventually_analyticAt] with t a b
  exact b.differentiableAt.hasDerivAt.congr_deriv a

end
end A366724.Lilt
#print axioms A366724.Lilt.tangent_shift
#print axioms A366724.Lilt.flow_from_sheet
