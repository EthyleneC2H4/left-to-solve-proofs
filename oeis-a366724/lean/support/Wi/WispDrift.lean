import WispRoot
import StemRadius

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section
open Lilt Stem
variable {x w : ℂ → ℂ} {a b c s : ℝ} {n : ℤ}

def drift (x : ℂ → ℂ) (n : ℤ) (s : ℝ) (t : ℂ) := x (n*t+s)

def vel (w : ℂ → ℂ) (n : ℤ) (s : ℝ) (t : ℂ) := 2*(n:ℂ)*w (n*t+s)

theorem line_arg (n : ℤ) (s : ℝ) : AnalyticAt ℂ (fun t : ℂ ↦ n*t+s) 0 :=
  (analyticAt_const.mul analyticAt_id).add analyticAt_const

theorem line_shift (n : ℤ) (s : ℝ) :
    Tendsto (fun t : ℂ ↦ n*t+s) (𝓝 0) (𝓝 (s:ℂ)) := by
  simpa only [mul_zero,zero_add] using (line_arg n s).continuousAt.tendsto

theorem line_d (n : ℤ) (s : ℝ) (t : ℂ) :
    HasDerivAt (fun z : ℂ ↦ n*z+s) (n:ℂ) t :=
  (((hasDerivAt_id' t).const_mul (n:ℂ)).add_const (s:ℂ)).congr_deriv (mul_one _)

theorem dr (h : AnalyticAt ℂ x (s:ℂ)) (n : ℤ) : AnalyticAt ℂ (drift x n s) 0 := by
  apply AnalyticAt.comp (f:=fun t : ℂ ↦ n*t+s) (g:=x) (x:=0) _ (line_arg n s)
  simpa only [mul_zero,zero_add] using h

theorem vel_reg (h : Wide a b c x w) (n : ℤ) (s : ℝ) : AnalyticAt ℂ (vel w n s) 0 :=
  analyticAt_const.mul (dr (h.active s).vel _)

theorem drift_eq (h : Wide a b c x w) (n : ℤ) (s : ℝ) :
    deriv (drift x n s) =ᶠ[𝓝 0] vel w n s := by
  filter_upwards [(line_shift n s).eventually (h.active s).near] with z p
  change deriv (x ∘ (fun t : ℂ ↦ n*t+s)) z=_
  rw [(p.fst.comp z (line_d n s z)).deriv,vel]
  ring

theorem velocity_deriv (h : Wide a b c x w) (n : ℤ) (s : ℝ) :
    HasDerivAt (vel w n s) (2*(n:ℂ)^2*Lilt.slope (a:ℂ) b c (x s)) 0 := by
  have l := (h.active s).here.snd
  have g : HasDerivAt w (Lilt.slope (a:ℂ) b c (x s)) (n*(0:ℂ)+s) := by
    rwa [mul_zero,zero_add]
  apply ((g.comp 0 (line_d n s 0)).const_mul (2*(n:ℂ))).congr_deriv
  ring

end
end A366724.Wisp
#print axioms A366724.Wisp.drift_eq
#print axioms A366724.Wisp.velocity_deriv
