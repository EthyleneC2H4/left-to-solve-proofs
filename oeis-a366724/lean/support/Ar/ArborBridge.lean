import ArborLift
import Mathlib.Algebra.Algebra.Hom.Rat

namespace A366724.Arbor
open Polynomial
noncomputable section

variable {L : Type} [Field L] [Algebra ℚ L] (W : WeierstrassCurve ℚ)

theorem copy (y : ℕ → L) (e : y 0=0) (t : Transcendental ℚ (y 1))
    (h : ∀ n, Next (W.map (algebraMap ℚ L)) (y (n+1)) (y 1) (y (n+2)) (y n)) :
    ∃ (φ : K →+* L) (p : ℕ → K), Chain W p ∧ ∀ n, φ (p n)=y n := by
  obtain ⟨φ,k⟩ := embed t
  have l : ∀ n, ∃ x : K, φ x=y n := by
    intro n
    induction n using Nat.twoStepInduction with
    | zero => exact ⟨0,by rw [e,map_zero]⟩
    | one => exact ⟨RatFunc.X,k⟩
    | more n ih jh =>
      obtain ⟨r,i⟩ := ih
      obtain ⟨s,j⟩ := jh
      have m := h n
      rw [← i,← j,← k] at m
      exact advance W φ m
  choose p a using l
  refine ⟨φ,p,⟨φ.injective ?_,φ.injective ?_,?_⟩,a⟩
  · rw [a,e,map_zero]
  · rw [a,k]
  intro n
  apply reflect W φ
  simp only [a]
  exact h n

theorem transport_eval {R S : Type} [CommRing R] [CommRing S] [Algebra ℚ R] [Algebra ℚ S]
    (φ : R →+* S) (x y : R) (p : P[X]) :
    φ (aevalAeval x y p)=aevalAeval (φ x) (φ y) p := by
  induction p using Polynomial.induction_on' with
  | add a b u v => rw [map_add,map_add,u,v,map_add]
  | monomial n a =>
    have h : φ (aeval x a)=aeval (φ x) a := (aeval_algHom_apply φ.toRatAlgHom x a).symm
    rw [← C_mul_X_pow_eq_monomial,map_mul,map_mul,aevalAeval_C,h,map_pow,map_pow,
      aevalAeval_Y,map_mul,aevalAeval_C,map_pow,aevalAeval_Y]

theorem needed [W.IsElliptic] (y : ℕ → L) (e : y 0=0) (t : Transcendental ℚ (y 1))
    (h : ∀ n, Next (W.map (algebraMap ℚ L)) (y (n+1)) (y 1) (y (n+2)) (y n))
    {a b : ℕ} (co : a.Coprime b) (ap : 0 < a) (bp : 0 < b)
    {q : P[X]} (n : q ≠ 0) (z : aevalAeval (y b) (y a) q=0) :
    a^2 ≤ (Bivariate.swap q).natDegree ∧ b^2 ≤ q.natDegree := by
  obtain ⟨φ,p,f,g⟩ := copy W y e t h
  apply f.necessary co ap bp n
  apply φ.injective
  rw [transport_eval,g,g,z,map_zero]

end
end A366724.Arbor
#print axioms A366724.Arbor.copy
#print axioms A366724.Arbor.transport_eval
#print axioms A366724.Arbor.needed
