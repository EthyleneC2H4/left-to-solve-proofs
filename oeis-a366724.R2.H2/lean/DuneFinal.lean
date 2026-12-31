import DuneJump
import JuncoAll

namespace A366724.Dune

theorem closed : Checked := Junco.all

theorem seven_two_empty (a g : ℤ) (h : g ≠ 0) : ¬Fork.AP a 2 5 g := seven_two closed a g h

theorem seven_two_jump (a g : ℤ) (h : g ≠ 0) :
    Stone.P a + Stone.P (a+9*g) ≠ 2*Stone.P (a+7*g) := jump closed a g h

theorem plane_empty (x y : ℤ) :
    x^3 - 1727*x*y^2 - 63504*y^3 - 725*x + 24000 ≠ 0 := by
  intro h
  apply impossible closed x y
  unfold Plumb.poly
  linear_combination h

theorem curve_empty (x y : ℚ) :
    y^2 ≠ x^3-x^2-836102296*x-724549367621780 := no_affine closed x y

end A366724.Dune
#print axioms A366724.Dune.closed
#print axioms A366724.Dune.seven_two_empty
#print axioms A366724.Dune.seven_two_jump
#print axioms A366724.Dune.plane_empty
#print axioms A366724.Dune.curve_empty
