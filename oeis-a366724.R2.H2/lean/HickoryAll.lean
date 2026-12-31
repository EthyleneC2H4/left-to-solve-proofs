import HickoryArch
import HackberryAll

namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d a u v g : ℤ} {p n : ℕ}

theorem checked : Complete := Hackberry.covered

theorem physical (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Needed a u d :=
  classify_case checked f i j l e

theorem all_ratios (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Needed a (g*u) (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (Ironwood.Necessary d ∧ (Heavy d ∨ (9∣d ∧ Occurs a u d ∧ Strong d))) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|w
  · exact .inl p.two
  exact .inr w

end
end A366724.Hickory
#print axioms A366724.Hickory.checked
#print axioms A366724.Hickory.physical
#print axioms A366724.Hickory.all_ratios
#print axioms A366724.Hickory.integer_case
