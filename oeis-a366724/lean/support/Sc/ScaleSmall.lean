import ScaleSeed
namespace A366724.Bay.MW.Seed
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

variable {P : Base} {R S T : W.Point}

theorem alone (h : Code R 0) (e : P.X=coord R) (s : P.num ≤ 2000000) : R=A ∨ R= -A := by
  obtain ⟨i,j,u,v,rfl⟩ := h
  rw [zero_add,pow_one] at u v
  have i0 := abs_lt.mp u
  have j0 := abs_lt.mp v
  have w : i= -1 ∨ i=0 ∨ i=1 := by omega
  have z : j= -1 ∨ j=0 ∨ j=1 := by omega
  rcases w with rfl|rfl|rfl <;> rcases z with rfl|rfl|rfl <;>
    simp only [neg_smul,one_zsmul,zero_zsmul,zero_add,add_zero] at e ⊢
  · exact (bigD.neg.exclude (by rwa [neg_add]) s).elim
  · exact Or.inr trivial
  · exact (bigC.neg.exclude (by rwa [← subtract,sub_eq_add_neg,neg_add,neg_neg]) s).elim
  · exact (bigB.neg.exclude e s).elim
  · have y : 0 < P.X := div_pos (by exact_mod_cast P.npos) (by exact_mod_cast P.vp)
    exact (y.ne' e).elim
  · exact (bigB.exclude e s).elim
  · exact (bigC.exclude (by rwa [← subtract,sub_eq_add_neg]) s).elim
  · exact Or.inl trivial
  exact (bigD.exclude e s).elim

theorem translate (h : Code T 0) (e : P.X=coord (A+A+T)) (s : P.num ≤ 10^12) :
    Code (A+A+T) 0 := by
  obtain ⟨i,j,u,v,rfl⟩ := h
  rw [zero_add,pow_one] at u v
  have i0 := abs_lt.mp u
  have j0 := abs_lt.mp v
  have z : i= -1 ∨ i=0 ∨ i=1 := by omega
  rcases z with rfl|rfl|rfl
  · refine ⟨1,j,by norm_num,v,?_⟩
    rw [neg_smul,one_zsmul]
    abel
  · have w : j= -1 ∨ j=0 ∨ j=1 := by omega
    rcases w with rfl|rfl|rfl <;>
      simp only [neg_smul,one_zsmul,zero_zsmul,zero_add,add_zero] at e ⊢
    · exact (bigUnB.exclude e s).elim
    · exact (bigU.exclude e s).elim
    exact (bigUB.exclude e s).elim
  have w : j= -1 ∨ j=0 ∨ j=1 := by omega
  rcases w with rfl|rfl|rfl <;>
    simp only [neg_smul,one_zsmul,zero_zsmul,add_zero] at e ⊢
  · exact (bigUC.exclude e s).elim
  · exact (bigUA.exclude e s).elim
  exact (bigUD.exclude e s).elim

theorem lift (h : Code T 0) (e : P.X=coord (S+S+T)) (s : P.num ≤ 10^12)
    (q : S=A ∨ S= -A) : Code (S+S+T) 0 := by
  rcases q with rfl|rfl
  · exact translate h e s
  have v := (translate h.neg (P:=P) (by rw [← coord_neg (A+A+ -T),neg_add,neg_add,neg_neg];exact e) s).neg
  rwa [neg_add,neg_add,neg_neg] at v

end
end A366724.Bay.MW.Seed
#print axioms A366724.Bay.MW.Seed.lift

