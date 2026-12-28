import LiltReflect
import ArborShape
import ArborGrow

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

def model {R : Type} [CommRing R] (a b c : R) : WeierstrassCurve R := ⟨0,a,0,b,c⟩

theorem model_map {R S : Type} [CommRing R] [CommRing S] (φ : R →+* S) (a b c : R) :
    (model a b c).map φ=model (φ a) (φ b) (φ c) := by
  simp [model,WeierstrassCurve.map]

open Arbor in
theorem rule {R : Type} [CommRing R] (a b c x y : R) :
    project (model a b c) (picture x y) =
      ![Lilt.base a b c x y,2*mix a b c x y,(x-y)^2] := by
  ext1 i
  fin_cases i <;>
    simp [project,model,picture,Lilt.base,mix,WeierstrassCurve.b₂,WeierstrassCurve.b₄,
      WeierstrassCurve.b₆,WeierstrassCurve.b₈] <;> ring

theorem next {a b c x w y u p q : ℂ} (d : base a b c x y ≠ 0)
    (e : w^2=rhs a b c x) (r : u^2=rhs a b c y)
    (s : base a b c x y*p=shift a b c x w y u)
    (t : base a b c x y*q=shift a b c x w y (-u)) :
    Arbor.Next (model a b c) x y p q := by
  have g : base a b c x y*(p+q)=2*mix a b c x y := by
    unfold shift at s t
    rw [mul_add,s,t]
    ring
  have f : base a b c x y*(p*q)=(x-y)^2 := by
    apply mul_left_cancel₀ d
    rw [show base a b c x y*(base a b c x y*(p*q))=
        base a b c x y*p*(base a b c x y*q) by ring,s,t]
    unfold shift
    have k := sides a b c x y
    rw [← e,← r] at k
    linear_combination k
  refine ⟨base a b c x y,d,?_⟩
  intro i
  rw [rule]
  fin_cases i
  · exact (mul_one _).symm
  · exact g.symm
  exact f.symm

end
end A366724.Lilt
#print axioms A366724.Lilt.model_map
#print axioms A366724.Lilt.rule
#print axioms A366724.Lilt.next
