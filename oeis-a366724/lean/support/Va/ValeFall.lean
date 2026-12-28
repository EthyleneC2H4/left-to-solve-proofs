import ValeStep
import ValeMinute

namespace A366724.Vale.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

variable {x y z t : ℚ} {P : Base} {R : W.Point}

theorem shift (p : y^2=cubic P.X) (q : t^2=cubic z)
    (low : ∀ {Q : Base}, Q.X=z → Q.num ≤ 1241626209168)
    (a : Chord.related P.X z) (c : Code (pt q) 0) :
    Code (pt p) 0 ∨ Lower (pt p) P := by
  obtain ⟨Q,rfl⟩ := model q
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
  have w : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 := by omega
  rcases w with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact .inr (zero_class rfl k)
  · exact shift p first (fun {_} f ↦ atA f) (relatedA k) oneA
  · exact shift p second (fun {_} f ↦ atB f) (relatedB k) oneB
  · exact shift p third (fun {_} f ↦ atC f) (relatedC k) oneC
  · exact shift p fourth (fun {_} f ↦ atD f) (relatedD k) oneD
  · exact shift p fifth (fun {_} f ↦ atE f) (relatedE k) oneE
  · exact shift p sixth (fun {_} f ↦ atF f) (relatedF k) oneF
  · exact shift p seventh (fun {_} f ↦ atG f) (relatedG k) oneG

theorem single (P : Base) (u : P.num ≤ 4300000) : P.X=8220 := by
  have z : norm P.num (-P.v) 0=P.w^2 := by
    rw [← P.eqn]
    unfold norm Base.num Elm.F
    ring
  have eq := Vale.only P.npos P.vp P.wp P.height u z P.square
  unfold Base.X
  exact (div_eq_iff (by exact_mod_cast P.vp.ne')).mpr (by exact_mod_cast eq)

theorem base_step (e : P.X=coord R) (u : P.num ≤ 4300000) : Code R 0 := by
  have v : coord R=coord A := e.symm.trans (single P u)
  rcases same v with t|t
  · rw [t];exact oneA
  rw [t];exact oneA.neg

theorem standard (R : W.Point) : R=0 ∨ ∃ P : Base, P.X=coord R := by
  cases R with
  | zero => exact .inl rfl
  | some x y f =>
    obtain ⟨P,k⟩ := model ((on_iff x y).mp f.1)
    exact .inr ⟨P,k⟩

end
end A366724.Vale.MW
#print axioms A366724.Vale.MW.one_step
#print axioms A366724.Vale.MW.base_step
