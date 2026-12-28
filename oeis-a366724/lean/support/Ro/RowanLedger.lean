import RowanGeometry
import RowanScreen

namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
variable {P : Base} {H : ℕ} {a b d : Elm ℤ}

def Exhausted := Covered 1 4980000 (classified 1) ∧ Covered 3 10360000 (classified 3)

theorem heights (h : OddU P) (f : Exhausted) :
    ∃ H, Height P H ∧ Covered P.g H (classified P.g) := by
  rcases h.group with e|e
  · exact ⟨4980000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.1⟩
  exact ⟨10360000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.2⟩

def Classes := ∀ P : Base, P.u%2=1 → 0<P.u → ∃ b : Elm ℤ, b ≠ 0 ∧
    ((∃ t : ℤ, P.A*emb t=b^2) ∨ ∃ k : ℤ, P.A*(emb (k^2)*origin)=b^2)

theorem collapse (f : Exhausted) : Classes := by
  intro P h p
  obtain ⟨H,v,z⟩ := heights (P:=P) h f
  obtain ⟨a,d,r,y,n,e,t⟩ := representative v p
  refine ⟨d,n,?_⟩
  by_cases w : a.y=0 ∧ a.z=0
  · have u : emb a.x=a := Elm.ext rfl w.1.symm w.2.symm
    exact Or.inl ⟨a.x,by rw [u];exact y⟩
  have u := necessary (P:=P) h (link r) (z _ _ _ (enter h t r y n w))
  exact Or.inr ⟨key a,by rw [← u];exact y⟩

end
end A366724.Rowan
#print axioms A366724.Rowan.heights
#print axioms A366724.Rowan.collapse
