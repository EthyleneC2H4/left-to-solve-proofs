import BayKernel
import BayThree
namespace A366724.Bay
open Elm

local instance prime53 : Fact (Nat.Prime 53) := ⟨by norm_num⟩
local instance prime487 : Fact (Nat.Prime 487) := ⟨by norm_num⟩

variable {P Q S : Base} {i : ℕ}

theorem together (h : Kind P.g i) (u : Residue (mark 53 37 17 i))
    (v : Residue (mark 487 123 235 i)) : i=0 := by
  have a := yes_iff.mpr u
  have b := yes_iff.mpr v
  have f : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by unfold Kind at h;omega
  rcases f with rfl|rfl|rfl|rfl
  · rfl
  · exact ((by decide +kernel : yes (mark 53 37 17 1) ≠ true) a).elim
  · exact ((by decide +kernel : yes (mark 487 123 235 2) ≠ true) b).elim
  exact ((by decide +kernel : yes (mark 53 37 17 3) ≠ true) a).elim

theorem descend (h : Reviewed) (u : First 53 37 P) (v : First 487 123 P) :
    ∃ Q, Double P Q := by
  obtain ⟨i,f,g⟩ := classes h P
  have q := converted f g
  have a := together (P:=P) f (first_spot.near q u) (second_spot.near q v)
  rw [a] at g
  exact half g

theorem stepThree (h : Double Q S) (b : ¬3 ∣ S.g) :
    (Q.u:ZMod 3)=0 ∨ Zero 3 Q := by
  have test : ∀ u v x y : ZMod 3, u+214*v ≠ 0 →
      4*F u v*v*(x-2*y)=G u v*y → x=0 ∨ y=0 := by decide +kernel
  refine test _ _ _ _ ?_ (h.image 3)
  intro z
  apply b
  rw [Base.d3]
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp
  push_cast
  exact z

theorem endThree (h : Double P Q) (b : (Q.u:ZMod 3)=0 ∨ Zero 3 Q) : Zero 3 P := by
  have test : ∀ u v x y : ZMod 3, (u=0 ∨ v=0) → (v=0 → u ≠ 0) →
      4*F u v*v*(x-2*y)=G u v*y → y=0 := by decide +kernel
  exact test _ _ _ _ b (fun e ↦ Q.nonvanish e) (h.image 3)

theorem dual_link (h : Reviewed) (u : 53 ∣ P.v) (v : 487 ∣ P.v) : 3 ∣ P.v := by
  have a : Zero 53 P := (ZMod.intCast_zmod_eq_zero_iff_dvd P.v 53).mpr u
  have b : Zero 487 P := (ZMod.intCast_zmod_eq_zero_iff_dvd P.v 487).mpr v
  obtain ⟨Q,k⟩ := descend h (.inl a) (.inl b)
  have y := first_spot.pull (by decide) k a
  have z := second_spot.pull (by decide) k b
  obtain ⟨S,w⟩ := descend h y z
  obtain ⟨i,f,r⟩ := classes h S
  have q := converted f r
  have g := together (P:=S) f (first_spot.before (by decide) q y w)
    (second_spot.before (by decide) q z w)
  have n : ¬3 ∣ S.g := by unfold Kind at f;omega
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd P.v 3).mp (endThree k (stepThree w n))

end A366724.Bay
#print axioms A366724.Bay.dual_link
