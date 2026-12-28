import ArborBridge
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Analysis.Complex.Basic

namespace A366724.Arbor
open Polynomial
noncomputable section

open Filter
open scoped Topology

abbrev near : Ultrafilter ℂ := Ultrafilter.of (𝓝[≠] (0:ℂ))
abbrev H := Germ (near : Filter ℂ) ℂ
abbrev send : (ℂ → ℂ) →+* H := Germ.coeRingHom _

scoped instance germAlgebra : Algebra ℚ H :=
  (send.comp (algebraMap ℚ (ℂ → ℂ))).toAlgebra

theorem atZero {f g : ℂ → ℂ} (e : f =ᶠ[𝓝 0] g) : send f=send g :=
  Germ.coe_eq.mpr (e.filter_mono ((Ultrafilter.of_le _).trans nhdsWithin_le_nhds))

theorem away {f : ℂ → ℂ} (e : ∀ᶠ z in 𝓝[≠] (0:ℂ), f z ≠ 0) : send f≠0 := by
  intro h
  have j : f =ᶠ[(near : Filter ℂ)] (fun _ ↦ 0) := Germ.coe_eq.mp h
  obtain ⟨z,t,u⟩ := (j.and (e.filter_mono (Ultrafilter.of_le _))).exists
  exact u t

theorem send_single (f : ℂ → ℂ) (p : P) :
    aeval (send f) p = send (fun z ↦ aeval (f z) p) := by
  have g : aeval f p = (fun z ↦ aeval (f z) p) := by
    ext1 z
    exact (aeval_algHom_apply (Pi.evalRingHom _ z).toRatAlgHom f p).symm
  rw [← g]
  exact aeval_algHom_apply send.toRatAlgHom f p

theorem send_double (x y : ℂ → ℂ) (p : P[X]) :
    aevalAeval (send x) (send y) p = send (fun z ↦ aevalAeval (x z) (y z) p) := by
  have g : aevalAeval x y p = (fun z ↦ aevalAeval (x z) (y z) p) := by
    ext1 z
    exact transport_eval (Pi.evalRingHom _ z) x y p
  rw [← g]
  exact (transport_eval send x y p).symm

end
end A366724.Arbor
#print axioms A366724.Arbor.atZero
#print axioms A366724.Arbor.away
#print axioms A366724.Arbor.send_single
#print axioms A366724.Arbor.send_double
