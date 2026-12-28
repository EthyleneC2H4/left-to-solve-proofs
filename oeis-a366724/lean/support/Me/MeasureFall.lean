import MeasureStep
import MeasureSmall

namespace A366724.Bay.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

variable {x y z t : ℚ} {P : Base} {R : W.Point}

theorem shift (p : y^2=cubic P.X) (q : t^2=cubic z)
    (low : ∀ {Q : Base}, Q.X=z → Q.num ≤ 38850548)
    (a : Chord.related P.X z) (c : Code (pt q) 0) :
    Code (pt p) 0 ∨ Lower (pt p) P := by
  obtain ⟨Q,rfl,_⟩ := model q
  exact orient p q (low rfl) a c

theorem affine (e : P.X=coord R) : ∃ y : ℚ, ∃ h : y^2=cubic P.X, R=pt h := by
  cases R with
  | zero =>
    have v : 0 < P.X := div_pos (by exact_mod_cast P.npos) (by exact_mod_cast P.vp)
    exact (v.ne' e).elim
  | some x y h =>
    change P.X=x at e
    subst x
    exact ⟨y,(on_iff _ _).mp h.1,rfl⟩

theorem one_step (h : Reviewed) (e : P.X=coord R) :
    Code R 0 ∨ Lower R P := by
  obtain ⟨y,p,rfl⟩ := affine e
  obtain ⟨i,g,k⟩ := classes h P
  have w : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by unfold Kind at g;omega
  rcases w with rfl|rfl|rfl|rfl
  · exact .inr (zero_class rfl k)
  · exact shift p first (fun {_} f ↦ atA f) (relatedA k) oneA
  · exact shift p second (fun {_} f ↦ atB f) (relatedB k) oneB
  exact shift p third (fun {_} f ↦ atC f) (relatedC k) oneC

theorem base_step (e : P.X=coord R) (u : P.num ≤ 17000) : Code R 0 := by
  have v : coord R=coord A := e.symm.trans (Minimum.base P u)
  rcases same v with t|t
  · rw [t];exact oneA
  rw [t];exact oneA.neg

theorem standard (R : W.Point) : R=0 ∨ ∃ P : Base, P.X=coord R := by
  cases R with
  | zero => exact .inl rfl
  | some x y f =>
    obtain ⟨P,k,_⟩ := model ((on_iff x y).mp f.1)
    exact .inr ⟨P,k⟩

end
end A366724.Bay.MW
#print axioms A366724.Bay.MW.one_step
#print axioms A366724.Bay.MW.base_step
