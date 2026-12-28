import QuadInfinity
namespace A366724.Planes
variable {A B C D : ℤ}

theorem strip (h : Factors 1 (13*A) (13*B) (13*C) (13*D)) :
    Factors 1 A B C D := by
  obtain ⟨p,q,f⟩ := h
  refine ⟨p,q,?_⟩
  intro x y z t h
  apply f
  push_cast
  linarith only [h]

theorem norm_zero (h : Factors 1 A B C D) (a : A=0) (b : B=0) (c : C=0) (d : D=0) :
    False := by
  subst A B C D
  obtain ⟨p,q,f⟩ := h
  have w : Factors 1 0 0 0 1 := by
    refine ⟨p,q,fun x y z t _ ↦ f _ _ _ _ (by simp)⟩
  exact (by decide : (↑(1:ℤ):F) ≠ 0) (w.finite (by decide) (by decide) (by decide))

theorem unique (h : Factors 1 A B C D) :
    A=C ∧ B= -2*C ∧ D=0 ∧ C≠0 := by
  generalize s : A.natAbs+B.natAbs+C.natAbs+D.natAbs=n
  induction n using Nat.strong_induction_on generalizing A B C D with
  | h n ih =>
    by_cases c : (C:F)=0
    · by_cases a : (A:F)=0
      · by_cases b : (B:F)=0
        · have d := h.finite a b c
          obtain ⟨aq,rfl⟩ := (vanished _).mp a
          obtain ⟨bq,rfl⟩ := (vanished _).mp b
          obtain ⟨cq,rfl⟩ := (vanished _).mp c
          obtain ⟨dq,rfl⟩ := (vanished _).mp d
          have f := strip h
          have big : 0 < aq.natAbs+bq.natAbs+cq.natAbs+dq.natAbs := by
            by_contra! bad
            exact norm_zero f (by omega) (by omega) (by omega) (by omega)
          simp only [Int.natAbs_mul,show (13:ℤ).natAbs=13 from rfl] at s
          obtain ⟨u,v,w,x⟩ := ih _ (by omega : aq.natAbs+bq.natAbs+cq.natAbs+dq.natAbs<n) f rfl
          exact ⟨by rw [u],by rw [v];ring,by rw [w,mul_zero],mul_ne_zero (by decide) x⟩
        exact (no_middle h.middle.chart b (by rw [Int.cast_neg,a,neg_zero])
          (by rw [Int.cast_neg,c,neg_zero])).elim
      obtain ⟨e,_,_⟩ := fixed h.reverse.chart a
      have t : C=A := by omega
      exact (a (t ▸ c)).elim
    obtain ⟨p,q,r⟩ := fixed h.chart c
    exact ⟨by omega,by omega,r,fun d ↦ c (by rw [d,Int.cast_zero])⟩

theorem converse (e : C≠0) : Factors 1 C (-2*C) C 0 := by
  refine ⟨⟨1,-2,0,0,1,0,0,0,0,0⟩,⟨2,-4,0,0,14,0,0,0,0,-116⟩,?_⟩
  intro x y z t f
  have c : (C:ℚ) ≠ 0 := by exact_mod_cast e
  push_cast at f
  have r : z=2*y-x := by
    apply mul_left_cancel₀ c
    linarith only [f]
  rw [r]
  simp only [quartic,Form.eval]
  push_cast
  ring

theorem iff_plane : Factors 1 A B C D ↔ A=C ∧ B= -2*C ∧ D=0 ∧ C≠0 := by
  refine ⟨unique,?_⟩
  rintro ⟨rfl,rfl,rfl,e⟩
  exact converse e

end A366724.Planes
#check @A366724.Planes.iff_plane
#print axioms A366724.Planes.unique
#print axioms A366724.Planes.iff_plane
