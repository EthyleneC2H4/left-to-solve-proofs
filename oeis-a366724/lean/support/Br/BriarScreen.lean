import BriarRingData

namespace A366724.Briar
open Finset 
noncomputable section

def reject (g : ℕ) (a : Elm ℤ) := !(ContentOk g a)
def classified (g : ℕ) : Verdict := fun x y z ↦ reject g ⟨x,y,z⟩=true
def rejects (g : ℕ) (w : Ark.Hits) := w.all fun r ↦ reject g ⟨r.1,r.2.1,r.2.2⟩

theorem read_hits {w : Ark.Hits} {g : ℕ} (t : rejects g w=true) :
    ∀ y ∈ w, classified g y.1 y.2.1 y.2.2 := List.all_eq_true.mp t

theorem necessary {a : Elm ℤ} {P : Base} (l : Linked P a) :
    ¬classified P.g a.x a.y a.z := by
  change ¬ reject P.g a=true
  rw [reject,legitimate l]
  decide

end
end A366724.Briar
#print axioms A366724.Briar.read_hits
#print axioms A366724.Briar.necessary
