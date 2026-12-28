import ArborShape

namespace A366724.Arbor
open Polynomial
noncomputable section

structure Level (p : P) (n : ℕ) (a : ℚ) : Prop where
  bound : p.natDegree ≤ n
  value : p.coeff n=a

variable {m n : ℕ} {a b : ℚ} {p q : P}

theorem Level.add (h : Level p n a) (w : Level q n b) : Level (p+q) n (a+b) :=
  ⟨(natDegree_add_le _ _).trans (max_le h.bound w.bound),by rw [coeff_add,h.value,w.value]⟩

theorem Level.sub (h : Level p n a) (w : Level q n b) : Level (p-q) n (a-b) :=
  ⟨(natDegree_sub_le _ _).trans (max_le h.bound w.bound),by rw [coeff_sub,h.value,w.value]⟩

theorem Level.mul (h : Level p m a) (w : Level q n b) : Level (p*q) (m+n) (a*b) :=
  ⟨natDegree_mul_le_of_le h.bound w.bound,by
    rw [coeff_mul_add_eq_of_natDegree_le h.bound w.bound,h.value,w.value]⟩

theorem Level.scale (h : Level p n a) (c : ℚ) : Level (C c*p) n (c*a) :=
  ⟨(natDegree_C_mul_le _ _).trans h.bound,by rw [coeff_C_mul,h.value]⟩

theorem Level.twice (h : Level p n a) : Level (2*p) n (2*a) := by
  simpa only [map_ofNat] using h.scale 2

theorem Level.four (h : Level p n a) : Level (4*p) n (4*a) := by
  simpa only [map_ofNat] using h.scale 4

theorem Frame.transform {x : triple P} (s : Frame x n) (W : WeierstrassCurve ℚ)
    [W.IsElliptic] : Frame (project (W.map C) x) (n+n) := by
  let X := fun i ↦ (x i).coeff n
  have r (i j : Fin 3) : Level (x i*x j) (n+n) (X i*X j) :=
    (Level.mul ⟨s.height i,rfl⟩ ⟨s.height j,rfl⟩)
  have h (i : Fin 3) : Level (project (W.map C) x i) (n+n) (project W X i) := by
    simp only [project,WeierstrassCurve.map_b₂,WeierstrassCurve.map_b₄,
      WeierstrassCurve.map_b₆,WeierstrassCurve.map_b₈]
    fin_cases i
    · exact (((r 0 0).sub ((r 0 2).scale _)).sub ((r 1 2).scale _)).sub ((r 2 2).scale _)
    · exact (((r 1 0).twice.add ((r 0 2).scale _)).add ((r 1 2).scale _)).add ((r 2 2).scale _)
    exact (r 1 1).sub (r 0 2).four
  refine ⟨fun i ↦ (h i).bound,?_,?_⟩
  · have z := intact W s.top
    exact fun e ↦ z ((funext (fun i ↦ (h i).value)).symm.trans e)
  intro p ip
  let : Fact (Irreducible p) := ⟨ip⟩
  rw [apply_project]
  exact intact _ (s.primitive p ip)

end
end A366724.Arbor
#print axioms A366724.Arbor.Frame.transform
