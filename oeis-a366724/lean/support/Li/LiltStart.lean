import LiltInverse

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

def curve {R : Type} [CommRing R] (a b c x : R) := 1+a*x+b*x^2+c*x^3
def rhs {R : Type} [CommRing R] (a b c x : R) := x*curve a b c x
def slope {R : Type} [CommRing R] (a b c x : R) := 1+2*a*x+3*b*x^2+4*c*x^3

theorem root_eq (z : ℂ) : z.sqrt^2=z := by
  rw [Complex.sqrt,← Complex.cpow_mul_ofNat,inv_mul_cancel₀ (by norm_num),Complex.cpow_one]

theorem root_regular : AnalyticAt ℂ Complex.sqrt 1 :=
  Complex.analyticAt_iff_eventually_differentiableAt.mpr
    ((eventually_mem_set.mpr (Complex.isOpen_slitPlane.mem_nhds Complex.one_mem_slitPlane)).mono
      fun _ h ↦ Complex.differentiableAt_sqrt h)

theorem analytic_curve {x : ℂ → ℂ} {z : ℂ} (a b c : ℂ) (h : AnalyticAt ℂ x z) :
    AnalyticAt ℂ (fun t ↦ curve a b c (x t)) z := by
  unfold curve
  exact ((analyticAt_const.add (analyticAt_const.mul h)).add
    (analyticAt_const.mul (h.pow 2))).add (analyticAt_const.mul (h.pow 3))

theorem roots (a b c : ℂ) : ∃ y : ℂ → ℂ, y 0=0 ∧ AnalyticAt ℂ y 0 ∧ deriv y 0=1 ∧
    ∀ᶠ z in 𝓝 (0:ℂ), (deriv y z)^2=curve a b c (y z^2) := by
  let g := fun z : ℂ ↦ (curve a b c (z^2)).sqrt
  have r : AnalyticAt ℂ g 0 := by
    have l : AnalyticAt ℂ Complex.sqrt (curve a b c ((0:ℂ)^2)) := by
      simpa [curve] using root_regular
    have z : AnalyticAt ℂ (fun t : ℂ ↦ t^2) 0 :=
      (analyticAt_id (𝕜:=ℂ) (z:=(0:ℂ))).pow 2
    have q := analytic_curve a b c z
    exact AnalyticAt.comp (f:=fun t ↦ curve a b c (t^2)) (x:=(0:ℂ)) l q
  have g₀ : g 0=1 := by simp [g,curve]
  obtain ⟨y,p,q,h⟩ := local_solution r g₀
  refine ⟨y,p,q,by rw [h.self_of_nhds.deriv,p,g₀],?_⟩
  filter_upwards [h] with z u
  rw [u.deriv]
  exact root_eq _

theorem rhs_deriv {x : ℂ → ℂ} {z d : ℂ} (a b c : ℂ) (h : HasDerivAt x d z) :
    HasDerivAt (fun t ↦ rhs a b c (x t)) (slope a b c (x z)*d) z := by
  have p := h.mul ((((hasDerivAt_const z (1:ℂ)).add (h.const_mul a)).add
    ((h.pow 2).const_mul b)).add ((h.pow 3).const_mul c))
  apply p.congr_deriv
  simp [slope]
  ring

end
end A366724.Lilt
#print axioms A366724.Lilt.root_eq
#print axioms A366724.Lilt.roots
#print axioms A366724.Lilt.rhs_deriv
