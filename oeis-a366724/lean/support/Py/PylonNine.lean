import PylonFilter
import BirchNine
import WeldMore23

namespace A366724.Pylon
open Finset 
noncomputable section

open Fork
variable {a g u v : ℤ}

def listed (u v : ℤ) := considered u v ∨ (u=5 ∧ v=2) ∨ (u=23 ∧ v=6) ∨ (u=9 ∧ v=26)

theorem nine (h : listed u v) (a g : ℤ) (p : g ≠ 0) : ¬AP a u v g := by
  rcases h with s|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact impossible p s
  · exact Reed.seven_fifths _ _ p
  · exact Weld.ray29_23_empty _ _ p
  exact Birch.ray35_9_empty _ _ p

def live (u v : ℤ) := ¬listed u v ∧
  (Odd u → (u+v)%8=(3*u)%8 → Kelp.Cases (v/2) ((2*u+v)/4))

theorem test (p : g ≠ 0) (h : AP a u v g) : live u v :=
  ⟨fun s ↦ nine s _ _ p h,(necessary p h).2⟩

theorem allowed (p : g ≠ 0) :
    AP a u v g ↔ live u v ∧ AP a u v g :=
  ⟨fun h ↦ ⟨test p h,h⟩,fun h ↦ h.2⟩

end
end A366724.Pylon
#print axioms A366724.Pylon.nine
#print axioms A366724.Pylon.test
#print axioms A366724.Pylon.allowed
