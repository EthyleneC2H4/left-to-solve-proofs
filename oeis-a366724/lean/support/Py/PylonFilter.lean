import BirchPair
import WeldTwo
import WeldMore19
import KelpResult

namespace A366724.Pylon
open Finset 
noncomputable section

open Fork
variable {a g u v : ℤ}

def considered (u v : ℤ) := (u=7 ∧ v=6) ∨ (u=11 ∧ v=6) ∨ (u=17 ∧ v=2) ∨
    (u=15 ∧ v=14) ∨ (u=11 ∧ v=14) ∨ (u=17 ∧ v=18)

def viable (u v : ℤ) := ¬considered u v ∧
  (Odd u → (u+v)%8=(3*u)%8 → Kelp.Cases (v/2) ((2*u+v)/4))

theorem necessary (p : g ≠ 0) (h : AP a u v g) : viable u v := by
  refine ⟨?_,fun k w ↦ Kelp.window k w p h⟩
  rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩)
  · exact Weld.exclude_thirteen a g p h
  · exact Weld.exclude_seventeen a g p h
  · exact Weld.ray19_17_empty a g p h
  · exact Birch.ray29_15_empty a g p h
  · exact Birch.ray25_11_empty a g p h
  exact Birch.ray35_17_empty a g p h

theorem impossible (p : g ≠ 0) (e : considered u v) :
    Stone.P a+Stone.P (a+g*(u+v)+g*u) ≠ 2*Stone.P (a+g*(u+v)) :=
  fun h ↦ (necessary (a:=a) (u:=u) (v:=v) p h).1 e

end
end A366724.Pylon
#print axioms A366724.Pylon.necessary
#print axioms A366724.Pylon.impossible

