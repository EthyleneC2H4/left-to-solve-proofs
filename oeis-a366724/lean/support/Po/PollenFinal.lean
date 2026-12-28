import PollenPositive
import RowanComplete

namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

theorem three_two (p : 0<a) (g : 0<m) : ¬Fork.AP a 2 1 m :=
  all_steps Rowan.closed Rowan.covered_even p g

theorem jump (p : 0<a) (g : 0<m) : Stone.P a+Stone.P (a+5*m) ≠ 2*Stone.P (a+3*m) :=
  jumps Rowan.closed Rowan.covered_even p g

end
end A366724.Pollen
#print axioms A366724.Pollen.three_two
#print axioms A366724.Pollen.jump
