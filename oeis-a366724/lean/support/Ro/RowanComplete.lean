import RowanAtlas
import HazelAtlas
import RowanSeries

namespace A366724.Rowan

theorem covered_odd : Exhausted := ⟨checked1,checked3⟩

theorem closed : Classes := collapse covered_odd

theorem covered_even : Hazel.Exhausted :=
  ⟨Hazel.checked8,Hazel.checked16,Hazel.checked24,Hazel.checked48⟩

theorem generated (R : MW.W.Point) :
    ∃ i j : ℤ, R=i • MW.A+j • MW.B := MW.generates closed covered_even R

end A366724.Rowan
#print axioms A366724.Rowan.closed
#print axioms A366724.Rowan.covered_even
#print axioms A366724.Rowan.generated
