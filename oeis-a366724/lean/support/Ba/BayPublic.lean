import BayDone
import BayDual
import BayEight
namespace A366724.Bay

theorem integral {x m : ℤ} (f : x^3-47*x*m^2-144*m^3-29*x+192=0) :
    (3:ℤ) ∣ x ↔ (4:ℤ) ∣ x := all_integers examined f

theorem three_link {x m : ℤ} (f : x^3-47*x*m^2-144*m^3-29*x+192=0)
    (p : 53 ∣ m-2) (q : 487 ∣ m-2) (s : 3 ∣ m-2) :
    3 ∣ (3*x^2+26*x*m+61*m^2-29) := gap_three examined f p q s

end A366724.Bay
#check @A366724.Bay.integral
#check @A366724.Bay.three_link
#print axioms A366724.Bay.integral
#print axioms A366724.Bay.three_link
