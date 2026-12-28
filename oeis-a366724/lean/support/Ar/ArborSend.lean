import ArborGerm

namespace A366724.Arbor
open Polynomial
noncomputable section

open Filter
open scoped Topology

def image {R : Type} [CommRing R] [Algebra ℚ R] (W : WeierstrassCurve ℚ) (a b : R) :=
   project (W.map (algebraMap ℚ R)) (picture a b)

theorem image_map {R S : Type} [CommRing R] [CommRing S] [Algebra ℚ R] [Algebra ℚ S]
    (φ : R →+* S) (W : WeierstrassCurve ℚ) (a b : R) (i : Fin 3) :
    φ (image W a b i)=image W (φ a) (φ b) i := by
  have e : (fun j ↦ φ (picture a b j)) = picture (φ a) (φ b) := by
    ext1 j
    fin_cases j <;> simp [picture]
  have h := apply_project (W.map (algebraMap ℚ R)) (picture a b) φ
  rw [e,WeierstrassCurve.map_map,
    show φ.comp (algebraMap ℚ R)=algebraMap ℚ S from Subsingleton.elim _ _] at h
  exact congrFun h i

theorem send_image (W : WeierstrassCurve ℚ) (a b : ℂ → ℂ) (i : Fin 3) :
    image W (send a) (send b) i = send (fun z ↦ image W (a z) (b z) i) := by
  rw [← image_map send]
  apply congrArg send
  ext1 z
  exact image_map (Pi.evalRingHom _ z) W a b i

theorem send_picture (a b : ℂ → ℂ) (i : Fin 3) :
    picture (send a) (send b) i = send (fun z ↦ picture (a z) (b z) i) := by
  fin_cases i <;> simp [picture] <;> rfl

theorem normalize (W : WeierstrassCurve ℚ) {x y a b : ℂ}
    (h : Next (W.map (algebraMap ℚ ℂ)) x y a b) :
    image W x y 0 ≠ 0 ∧ ∀ i, image W x y i=image W x y 0*picture a b i := by
  obtain ⟨d,n,e⟩ := h
  have q : image W x y 0=d := by unfold image;rw [e];simp [picture]
  rw [q]
  exact ⟨n,e⟩

theorem send_step (W : WeierstrassCurve ℚ) {x y a b : ℂ → ℂ}
    (h : ∀ᶠ z in 𝓝 0, Next (W.map (algebraMap ℚ ℂ)) (x z) (y z) (a z) (b z)) :
    Next (W.map (algebraMap ℚ H)) (send x) (send y) (send a) (send b) := by
  refine ⟨image W (send x) (send y) 0,?_,?_⟩
  · rw [send_image]
    exact away ((h.mono fun _ t ↦ (normalize W t).1).filter_mono nhdsWithin_le_nhds)
  intro i
  change image W _ _ i=_
  rw [send_image,send_image,send_picture,← map_mul]
  exact atZero (h.mono fun _ t ↦ (normalize W t).2 i)

end
end A366724.Arbor
#print axioms A366724.Arbor.image_map
#print axioms A366724.Arbor.send_step
