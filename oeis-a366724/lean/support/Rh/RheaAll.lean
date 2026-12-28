import RheaLower
import RheaMiddle
import RheaUpper

namespace A366724.Rhea

theorem all {v : ℕ} (h : 2 ≤ v) : Linn.Approved v ∨ Done v := by
  rcases lt_or_ge v 61 with a|a
  · exact Lower_full v h a
  rcases lt_or_ge v 111 with b|b
  · exact Middle_full v a b
  rcases lt_or_ge v 179 with c|c
  · exact Upper_full v b c
  exact Or.inr (above c)

end A366724.Rhea
#print axioms A366724.Rhea.all
