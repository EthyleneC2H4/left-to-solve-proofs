import MyrtleGauss
import WispRoot

namespace A366724.Myrtle
open Polynomial Polynomial.Bivariate
noncomputable section
open Wisp Orchid
variable {p q : Poly} {c : ℚ}

theorem rescale_rooted (k : c ≠ 0) (e : Rooted p) : Rooted (rescale c p) := by
  intro f r l
  apply e _ r
  apply (r.dvd_mul.mp (show f ∣ C (C c)*p from l)).resolve_left
  intro a
  have z : (C (C c) : Poly)*C (C c⁻¹)=1 := by rw [← map_mul,← map_mul,
    mul_inv_cancel₀ k,map_one,map_one]
  apply r.not_dvd_one
  rw [← z]
  exact dvd_mul_of_dvd_left a _

theorem rescale_nz (k : c ≠ 0) (e : aevalAeval (0:ℂ) 0 p ≠ 0) :
    aevalAeval (0:ℂ) 0 (rescale c p) ≠ 0 := by
  rw [rescale,map_mul,aevalAeval_C,aeval_C]
  exact mul_ne_zero ((_root_.map_ne_zero _).mpr k) e

theorem split (p : Poly) (n : p ≠ 0) (h : integral p) :
    ∃ f g, p=f*g ∧ Rooted f ∧ integral f ∧ integral g ∧ aevalAeval (0:ℂ) 0 g ≠ 0 := by
  obtain ⟨f,g,rfl,m,t⟩ := Wisp.partition p n
  obtain ⟨c,k,e,l⟩ := integer_factor f g (left_ne_zero_of_mul n) h
  exact ⟨_,_,(rescale_mul k f g).symm,rescale_rooted k m,e,l,
    rescale_nz (inv_ne_zero k) t⟩

theorem chosen_factor {U : ℝ} (p : Poly) (n : p ≠ 0) (h : integral p)
    (l : 1 ≤ U) (v : box p U) :
    ∃ f, f ≠ 0 ∧ Rooted f ∧ integral f ∧ dx f ≤ dx p ∧ dy f ≤ dy p ∧ box f (size p U) ∧
      ∀ x y : ℂ → ℂ, AnalyticAt ℂ x 0 → AnalyticAt ℂ y 0 → x 0=0 → y 0=0 →
        analyticOrderAt (line f x y) 0 = analyticOrderAt (line p x y) 0 := by
  obtain ⟨f,g,rfl,a,b,c,d⟩ := split p n h
  obtain ⟨e,k⟩ := factors n
  refine ⟨f,left_ne_zero_of_mul n,a,b,by rw [e];omega,by rw [k];omega,factor_height n c l v,?_⟩
  intro x y xx yy x₀ y₀
  have t : line g x y 0 ≠ 0 := by rwa [line,x₀,y₀]
  rw [line_mul,analyticOrderAt_mul (regular _ xx yy) (regular _ xx yy),
    analyticOrderAt_eq_zero.mpr (Or.inr t),add_zero]

end
end A366724.Myrtle
#print axioms A366724.Myrtle.split
#print axioms A366724.Myrtle.chosen_factor
