import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.AddSubMap
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

namespace A366724.Arbor
open Polynomial
noncomputable section

abbrev K := RatFunc ℚ
abbrev P := Polynomial ℚ
abbrev triple (R : Type) := Fin 3 → R

def project {R : Type} [CommRing R] (W : WeierstrassCurve R) (x : triple R) : triple R :=
  ![x 0*x 0-W.b₄*(x 0*x 2)-W.b₆*(x 1*x 2)-W.b₈*(x 2*x 2),
    2*(x 1*x 0)+W.b₂*(x 0*x 2)+W.b₄*(x 1*x 2)+W.b₆*(x 2*x 2),
    x 1*x 1-4*(x 0*x 2)]

def join {R : Type} [CommRing R] (a b c d : R) : triple R := ![a*c,a*d+b*c,b*d]

theorem actual {R : Type} [CommRing R] (W : WeierstrassCurve R) (x : triple R) :
    project W x = fun i ↦ (MvPolynomial.eval x) (W.addSubMap i) := by
  ext i
  fin_cases i <;> simp [project,WeierstrassCurve.addSubMap] <;> ring

theorem intact {R : Type} [CommRing R] [IsReduced R] (W : WeierstrassCurve R)
    [W.IsElliptic] {x : triple R} (h : x ≠ 0) : project W x ≠ 0 := by
  rw [actual]
  exact W.addSubMap_ne_zero h

theorem inject {R : Type} [CommRing R] [IsDomain R] {a b c d : R}
    (f : a ≠ 0 ∨ b ≠ 0) (g : c ≠ 0 ∨ d ≠ 0) : join a b c d ≠ 0 := by
  intro h
  have s : a*c=0 := congrFun h 0
  have t : a*d+b*c=0 := congrFun h 1
  have u : b*d=0 := congrFun h 2
  rcases mul_eq_zero.mp s with k|k
  · have b₀ := f.resolve_left (not_not.mpr k)
    have d₀ := (mul_eq_zero.mp u).resolve_left b₀
    have c₀ := g.resolve_right (not_not.mpr d₀)
    simp [k,b₀,c₀] at t
  have d₀ := g.resolve_left (not_not.mpr k)
  have b₀ := (mul_eq_zero.mp u).resolve_right d₀
  have a₀ := f.resolve_right (not_not.mpr b₀)
  simp [k,a₀,d₀] at t

theorem apply_project {R S : Type} [CommRing R] [CommRing S]
    (W : WeierstrassCurve R) (x : triple R) (φ : R →+* S) :
    (fun i ↦ φ (project W x i))=project (W.map φ) (fun i ↦ φ (x i)) := by
  ext i
  fin_cases i <;> simp [project,map_ofNat,WeierstrassCurve.map_b₂,WeierstrassCurve.map_b₄,
    WeierstrassCurve.map_b₆,WeierstrassCurve.map_b₈]

theorem apply_join {R S : Type} [CommRing R] [CommRing S]
    (a b c d : R) (φ : R →+* S) :
    (fun i ↦ φ (join a b c d i))=join (φ a) (φ b) (φ c) (φ d) := by
  ext i
  fin_cases i <;> simp [join]

structure Frame (x : triple P) (n : ℕ) : Prop where
  height : ∀ i, (x i).natDegree ≤ n
  top : (fun i ↦ (x i).coeff n) ≠ 0
  primitive : ∀ p : P, Irreducible p → (fun i ↦ AdjoinRoot.mk p (x i)) ≠ 0

end
end A366724.Arbor
#print axioms A366724.Arbor.intact
#print axioms A366724.Arbor.inject
#print axioms A366724.Arbor.apply_project
