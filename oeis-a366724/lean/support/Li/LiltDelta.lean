import LiltSymmetry

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

variable {R : Type} [CommRing R]

def db (a b c x y : R) := -2*b*y-4*c*y^2+2*x*((b^2-4*a*c)*y^2-4*c*y)
def dm (a b c x y : R) := 1+2*a*y+b*y^2+2*x*(b*y+2*c*y^2)

def parabola (q r s x : R) := q+r*x+s*x^2

theorem base_poly (a b c x y : R) :
    base a b c x y=parabola 1 (-2*b*y-4*c*y^2) ((b^2-4*a*c)*y^2-4*c*y) x := by
  unfold base parabola
  ring

theorem mix_poly (a b c x y : R) :
    mix a b c x y=parabola y (1+2*a*y+b*y^2) (b*y+2*c*y^2) x := by
  unfold mix parabola
  ring

variable {x z : ℂ → ℂ} {t i j : ℂ}

theorem parabola_deriv (q r s : ℂ) (h : HasDerivAt x i t) :
    HasDerivAt (fun v ↦ parabola q r s (x v)) ((r+2*x t*s)*i) t := by
  apply (((hasDerivAt_const t q).add (h.const_mul r)).add ((h.pow 2).const_mul s)).congr_deriv
  norm_num
  ring

theorem base_deriv (a b c y : ℂ) (h : HasDerivAt x i t) :
    HasDerivAt (fun v ↦ base a b c (x v) y) (db a b c (x t) y*i) t := by
  simp only [base_poly,db]
  exact parabola_deriv _ _ _ h

theorem mix_deriv (a b c y : ℂ) (h : HasDerivAt x i t) :
    HasDerivAt (fun v ↦ mix a b c (x v) y) (dm a b c (x t) y*i) t := by
  simp only [mix_poly,dm]
  exact parabola_deriv _ _ _ h

theorem sheet_deriv (a b c y : ℂ) (h : HasDerivAt x i t) (k : HasDerivAt z j t) :
    HasDerivAt (fun v ↦ sheet a b c (x v) y (z v))
      (2*(axis a b c y (z t) (x t)*i + axis a b c (x t) y (z t)*j)) t := by
  have e := (((base_deriv a b c y h).mul (k.pow 2)).sub
    (((mix_deriv a b c y h).const_mul 2).mul k)).add ((h.sub_const y).pow 2)
  apply e.congr_deriv
  simp only [axis,db,dm,mix,base,Pi.pow_apply]
  norm_num
  ring

theorem base_reg (a b c y : ℂ) (h : AnalyticAt ℂ x t) :
    AnalyticAt ℂ (fun v ↦ base a b c (x v) y) t := by
  simp only [base_poly,parabola]
  exact (analyticAt_const.add (analyticAt_const.mul h)).add (analyticAt_const.mul (h.pow 2))

theorem mix_reg (a b c y : ℂ) (h : AnalyticAt ℂ x t) :
    AnalyticAt ℂ (fun v ↦ mix a b c (x v) y) t := by
  simp only [mix_poly,parabola]
  exact (analyticAt_const.add (analyticAt_const.mul h)).add (analyticAt_const.mul (h.pow 2))

theorem axis_reg (a b c y : ℂ) (hx : AnalyticAt ℂ x t) (hz : AnalyticAt ℂ z t) :
    AnalyticAt ℂ (fun v ↦ axis a b c y (z v) (x v)) t := by
  have d (r : ℂ) : base a b c y r=base a b c r y := by unfold base;ring
  have m (r : ℂ) : mix a b c y r=mix a b c r y := by unfold mix;ring
  have e : (fun v ↦ axis a b c y (z v) (x v)) =
      (fun v ↦ base a b c (z v) y*x v-mix a b c (z v) y) := by
    ext1 v
    rw [axis,d,m]
  rw [e]
  exact ((base_reg a b c y hz).mul hx).sub (mix_reg a b c y hz)

end
end A366724.Lilt
#print axioms A366724.Lilt.base_deriv
#print axioms A366724.Lilt.mix_deriv
#print axioms A366724.Lilt.sheet_deriv
#print axioms A366724.Lilt.base_reg
#print axioms A366724.Lilt.mix_reg

#print axioms A366724.Lilt.axis_reg
