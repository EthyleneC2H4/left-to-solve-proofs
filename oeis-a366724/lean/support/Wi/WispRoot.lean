import WispCount
import LiltModels

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

open Lilt

variable {a b c : ℚ} {x w : ℂ → ℂ} {p q : Poly} {m n d e : ℕ}

theorem avoid [(model a b c).IsElliptic] (v : Seed a b c x w)
    (co : m.Coprime n) (mp : 0 < m) (np : 0 < n) (k : d < m^2 ∨ e < n^2)
    (h : p ≠ 0) (i : dx p ≤ d) (j : dy p ≤ e) (z : Rooted p) :
    Test p (C (firstPoly a b c n)) ((firstPoly a b c m).map C) := by
  intro q r g u t s
  have f : line q (samples x n) (samples x m) 0=0 := by
    simpa only [line,samples,mul_zero,v.x0] using z q r g
  have y := start v np mp
  have b₀ := vanish y.toOrbit ⟨y.law,r,u,t,s⟩ f
  have m₀ := (arc v).tight co mp np r.ne_zero b₀
  have o : dx q ≤ d := (natDegree_le_of_dvd (map_dvd swap g)
    (by simpa using h : swap p ≠ 0)).trans i
  have o' : dy q ≤ e := (natDegree_le_of_dvd g h).trans j
  exact k.elim (fun u ↦ u.not_ge (m₀.1.trans o)) (fun u ↦ u.not_ge (m₀.2.trans o'))

theorem rooted {p q : Poly} (r : Rooted (p*q)) : Rooted p :=
  fun t h w ↦ r t h (dvd_mul_of_dvd_left w _)

theorem partition (p : Poly) (n : p ≠ 0) :
    ∃ f g, p=f*g ∧ Rooted f ∧ aevalAeval (0:ℂ) 0 g ≠ 0 := by
  induction p using UniqueFactorizationMonoid.induction_on_prime with
  | h₁ => exact (n rfl).elim
  | h₂ t k =>
    exact ⟨1,t,(one_mul t).symm,fun _ a b ↦ (a.not_dvd_one b).elim,
      (k.map (aevalAeval (0:ℂ) 0)).ne_zero⟩
  | h₃ t q h k ih =>
    obtain ⟨f,g,r,j,u⟩ := ih h
    by_cases w : aevalAeval (0:ℂ) 0 q=0
    · refine ⟨q*f,g,by rw [r,mul_assoc],?_,u⟩
      intro a h l
      rcases h.dvd_mul.mp l with p|p
      · obtain ⟨d,e⟩ := h.irreducible.associated_of_dvd k.irreducible p
        have d₀ := (d.isUnit.map (aevalAeval (0:ℂ) 0)).ne_zero
        rw [← e,map_mul] at w
        exact (mul_eq_zero.mp w).resolve_right d₀
      exact j _ h p
    refine ⟨f,q*g,by rw [r,mul_left_comm],j,?_⟩
    rw [map_mul]
    exact mul_ne_zero w u

end
end A366724.Wisp
#print axioms A366724.Wisp.avoid
#print axioms A366724.Wisp.partition

