import ResidueLayer

namespace A366724.Horizon
open Polynomial
noncomputable section

variable {m n : ℕ} {p q J N : V} {u w t : ℚ}

theorem trim_degree (a : p.natDegree ≤ n+1) (e : p.coeff (n+1)=0) :
    p.natDegree ≤ n := (Layer.down ⟨a,e⟩)

theorem scale_symbol (h : Layer (liftAt 2 J) (2*n) (C u*X^n)) (z : u ≠ 0) (w : ℚ) :
    Layer (liftAt 2 (scalar (w/u)*J)) (2*n) (C w*X^n) := by
  rw [map_mul,lift_scalar]
  exact (h.cmul _).rep (by rw [← mul_assoc,← map_mul, div_mul_cancel₀ _ z])

theorem subtract_edge (j : Layer (liftAt 2 J) (2*n) (C w*X^n))
    (l : Layer (liftAt 2 N) (2*(n+1)) (C w*X^n*(X-C t))) :
    Layer (liftAt 2 (N-X*J)) (2*(n+1)) (C (-(w*t))*X^n) := by
  rw [map_sub,map_mul]
  apply (l.sub (((layer_E 2).mul j).reindex (by omega))).rep
  rw [map_neg,map_mul]
  ring

theorem divide_norm (hn : 1 ≤ n) (hw : w ≠ 0) (ht : t ≠ 0)
    (j : Layer (liftAt 2 J) (2*n) (C w*X^n))
    (l : Layer (liftAt 2 N) (2*(n+1)) (C w*X^n*(X-C t))) :
    ∃ R : U, Layer R 2 t ∧ eval R J ≠ 0 ∧ (N-(X-C R)*J).natDegree < n := by
  let F := N-X*J
  have z : Layer (liftAt 2 F) (2*(n+1)) (C (-(w*t))*X^n) := subtract_edge j l
  have u : F.natDegree ≤ n := by
    obtain ⟨a,b⟩ := degree_at_edge z
    apply trim_degree a
    rw [b,coeff_C_mul_X_pow,if_neg (by omega),map_zero]
  have e : Layer (F.coeff n) 2 (-(w*t)) := by
    apply (outer_layer z (by omega : 2*(n+1)=2+2*n)).rep
    rw [coeff_C_mul_X_pow,if_pos rfl]
  let R := C (-(w⁻¹))*F.coeff n
  have v : Layer R 2 t := (e.cmul _).rep (by field_simp)
  refine ⟨R,v,edge_eval hw ht v j,?_⟩
  have r : N-(X-C R)*J=F+C R*J := by unfold F;ring
  rw [r]
  obtain ⟨d,b⟩ := edge_const j
  have f := (natDegree_add_le F (C R*J)).trans (max_le u ((natDegree_C_mul_le _ _).trans d))
  have y : (F+C R*J).coeff n=0 := by
    rw [coeff_add,coeff_C_mul,b]
    unfold R
    rw [mul_right_comm,← map_mul,show -(w⁻¹)*w= -1 by field_simp,map_neg,map_one]
    ring
  exact lt_of_le_of_ne f (fun l ↦ by
    have a := leadingCoeff_ne_zero.mpr (show F+C R*J ≠ 0 from by
      intro r;rw [r,natDegree_zero] at l;omega)
    exact a (by rw [leadingCoeff,l,y]))

end
end A366724.Horizon
#print axioms A366724.Horizon.divide_norm
