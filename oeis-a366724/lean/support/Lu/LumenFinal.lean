import LumenPositive
import BriarComplete

namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

theorem five_three (p : 0<a) (g : 0<m) : ¬Fork.AP a 3 2 m := all_steps Briar.complete p g

theorem jump (p : 0<a) (g : 0<m) : Stone.P a+Stone.P (a+8*m) ≠ 2*Stone.P (a+5*m) :=
  jumps Briar.complete p g

end
end A366724.Lumen
#print axioms A366724.Lumen.five_three
#print axioms A366724.Lumen.jump
