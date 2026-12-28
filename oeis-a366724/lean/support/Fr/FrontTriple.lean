import FrontReach

/-! Bounds on ordinary three-term progressions expressed in the original indices. -/
namespace A366724.Horizon
open Quartic

theorem triples (n : ℕ) (hn : 0 < n) :
    ∃ B : ℕ, 0 < B ∧ ∀ a b c : ℕ, 1 ≤ a → a < b → b < c →
      P a+P c=2*P b →
      let d := 2*b-a-c
      let l := c-a
      let y := 2*b+1
      7 ≤ d ∧ l^(2*n) ≤ B*d^(3*n+1) ∧ y^n ≤ B*d^(2*n+1) ∧
      y^(3*n+1) ≤ B*l^(4*n+2) := by
  obtain ⟨B,k,u⟩ := reach n hn
  refine ⟨B,k,?_⟩
  intro a b c ha ab bc e
  obtain ⟨h,rfl⟩ := Nat.exists_eq_add_of_le ab.le
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le bc.le
  have inc_eq : inc a h=inc (a+h) m := by unfold inc;linarith
  have v := descending_jump ha (by omega) (by omega) inc_eq
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le v.le
  have j : 2 ≤ d := by
    by_contra! l
    exact exclude_one ha (l:=m) (by omega) (by rwa [show d=1 by omega] at inc_eq)
  have r : 7 ≤ d := by
    by_contra! l
    exact exclude_small ha j (by omega) (by omega) inc_eq
  dsimp only
  rw [show 2*(a+(m+d))-a-(a+(m+d)+m)=d by omega,
    show a+(m+d)+m-a=m+d+m by omega]
  exact ⟨r,u _ _ _ r inc_eq⟩

end A366724.Horizon
#check @A366724.Horizon.triples
#print axioms A366724.Horizon.triples
