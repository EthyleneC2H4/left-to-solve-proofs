import PeakRay
import PeakCovered1
import PeakCovered2
import PeakCovered3
import PeakCovered4
import PeakCovered6
import PeakCovered12

namespace A366724.Peak

theorem complete : Exhausted := by
  intro g a
  rcases a with rfl|rfl|rfl|rfl|rfl|rfl
  · exact reviewed1
  · exact reviewed2
  · exact reviewed3
  · exact reviewed4
  · exact reviewed6
  exact reviewed12

theorem rank_zero (x y : ℚ) :
    y^2 ≠ x^3-x^2-33920*x-45403034784 := empty complete x y

theorem plane (x y : ℚ) :
    x^3-11*x*y^2-450*y^3-29*x+192 ≠ 0 :=
  affine complete x y

theorem ray (a m : ℚ) (n : m ≠ 0) :
    value a+value (a+5*m+m)≠2*value (a+5*m) :=
  no_jump complete a m n

end A366724.Peak
#check @A366724.Peak.ray
#print axioms A366724.Peak.complete
#print axioms A366724.Peak.rank_zero
#print axioms A366724.Peak.plane
#print axioms A366724.Peak.ray
