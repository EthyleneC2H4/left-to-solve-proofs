import ArborExtent

namespace A366724.Arbor
open Polynomial
noncomputable section

open IntermediateField

variable {L : Type} [Field L] [Algebra ℚ L] (W : WeierstrassCurve ℚ)

theorem embed {F L : Type} [Field F] [Field L] [Algebra F L] {x : L}
    (tr : Transcendental F x) : ∃ φ : RatFunc F →+* L, φ RatFunc.X=x := by
  let e := RatFunc.algEquivOfTranscendental x tr
  refine ⟨(F⟮x⟯).val.toRingHom.comp e.toRingHom,?_⟩
  exact RatFunc.algEquivOfTranscendental_X x tr

theorem transport (φ : K →+* L) : (base W).map φ=W.map (algebraMap ℚ L) := by
  rw [base,WeierstrassCurve.map_map]
  exact congrArg W.map (Subsingleton.elim _ _)

omit [Algebra ℚ L] in
theorem lift_picture (φ : K →+* L) (x y : K) :
    (fun i ↦ φ (picture x y i))=picture (φ x) (φ y) := by
  ext1 i
  fin_cases i <;> simp [picture]

theorem lift_step (φ : K →+* L) (x y : K) (i : Fin 3) :
    φ (project (base W) (picture x y) i)=
      project (W.map (algebraMap ℚ L)) (picture (φ x) (φ y)) i := by
  have e := apply_project (base W) (picture x y) φ
  rw [transport,lift_picture] at e
  exact congrFun e i

theorem reflect (φ : K →+* L) {x y a b : K}
    (h : Next (W.map (algebraMap ℚ L)) (φ x) (φ y) (φ a) (φ b)) :
    Next (base W) x y a b := by
  obtain ⟨d,k,e⟩ := h
  have t : φ (project (base W) (picture x y) 0)=d := by
    rw [lift_step,e]
    simp [picture]
  refine ⟨project (base W) (picture x y) 0,fun n ↦ k ?_,?_⟩
  · rw [← t,n,map_zero]
  intro i
  apply φ.injective
  rw [map_mul,t,lift_step,e,show φ (picture a b i)=_ from congrFun (lift_picture φ a b) i]

theorem advance (φ : K →+* L) {x y b : K} {a : L}
    (h : Next (W.map (algebraMap ℚ L)) (φ x) (φ y) a (φ b)) :
    ∃ z, φ z=a := by
  obtain ⟨d,n,e⟩ := h
  let q := project (base W) (picture x y)
  have t : φ (q 0)=d := by
    unfold q
    rw [lift_step,e]
    simp [picture]
  refine ⟨q 1/q 0-b,?_⟩
  rw [map_sub,map_div₀,t]
  unfold q
  rw [lift_step,e]
  simp [picture,n]

end
end A366724.Arbor
#print axioms A366724.Arbor.embed
#print axioms A366724.Arbor.reflect
#print axioms A366724.Arbor.advance
