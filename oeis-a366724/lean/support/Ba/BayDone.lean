import BayClass
import BayCover1
import BayLocal1
import BayCover3
import BayLocal3
import BayCover4
import BayLocal4
import BayCover8
import BayLocal8
import BayCover12
import BayLocal12
import BayCover16
import BayLocal16
import BayCover24
import BayLocal24
import BayCover48
import BayLocal48

namespace A366724.Bay

theorem examined : Reviewed := by
  intro P a z h
  rcases P.choices with e|e|e|e|e|e|e|e
  · rw [e] at z
    exact tested_row cover1 ok1 e z h
  · rw [e] at z
    exact tested_row cover3 ok3 e z h
  · rw [e] at z
    exact tested_row cover4 ok4 e z h
  · rw [e] at z
    exact tested_row cover8 ok8 e z h
  · rw [e] at z
    exact tested_row cover12 ok12 e z h
  · rw [e] at z
    exact tested_row cover16 ok16 e z h
  · rw [e] at z
    exact tested_row cover24 ok24 e z h
  · rw [e] at z
    exact tested_row cover48 ok48 e z h

theorem full_classes {x y : ℚ} (f : y^2=x^3+5*x^2-619248*x-1015316928) :
    ∃ i, Kind (indexG x) i ∧ Kummer x i := cosets examined f

theorem effect {x y : ℚ} (f : y^2=x^3+5*x^2-619248*x-1015316928) :
    3 ∣ indexG x ↔ 8 ∣ indexG x := parity_transfer examined f

end A366724.Bay
#check @A366724.Bay.full_classes
#print axioms A366724.Bay.examined
#print axioms A366724.Bay.full_classes
#print axioms A366724.Bay.effect
