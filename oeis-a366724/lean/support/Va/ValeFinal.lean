import ValeCovered1
import ValeCovered3
import ValeCovered4
import ValeCovered12
import ValeCovered64
import ValeCovered192
import ValeCovered256
import ValeCovered768
import ValeRank
namespace A366724.Vale

theorem complete : Reviewed := by
  intro g v
  rcases v with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact reviewed1
  · exact reviewed3
  · exact reviewed4
  · exact reviewed12
  · exact reviewed64
  · exact reviewed192
  · exact reviewed256
  · exact reviewed768

theorem generated (R : MW.W.Point) :
    ∃ i j l : ℤ, R=i • MW.A+j • MW.B+l • MW.C := MW.generates complete R

end A366724.Vale
#print axioms A366724.Vale.complete
#print axioms A366724.Vale.generated
