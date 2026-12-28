import CycleClosem3
import CycleCloseW3
import CycleCloseA2
import CycleCloseA3
import CycleCloseB2
import CycleCloseC3
import CycleCloseB3
import CycleCloseW2
import CycleCloseW5
import CycleClosem5
namespace A366724.Bay.Cycle

variable {x m k : ℤ}

def Three (v : ℤ) : Prop := ∀ z : ℤ, v ≠ z^2 ∧ v ≠ z^3 ∧ v ≠ z^5

def Restrictions (x m k : ℤ) : Prop :=
  Three m ∧ Three k ∧ (∀ z : ℤ, m ≠ z^11 ∧ m ≠ z^17) ∧
  (∀ z : ℤ, x+m ≠ z^2 ∧ x+m ≠ z^3 ∧ x+5*m ≠ z^2 ∧ x+5*m ≠ z^3 ∧ x+7*m ≠ z^3)

theorem dates {n : ℕ} (e : m^2*J x m=8*k)
    (v : ¬Goal.Fits Goal.date n x m) (z : ℤ) : k ≠ z^n := by
  intro y
  exact v ⟨z,by rw [y] at e;exact e⟩

theorem exclude (e : plane x m=0) (s : 6 ≤ m) (f : m^2*J x m=8*k) :
    Restrictions x m k := by
  refine ⟨?_,?_,?_,?_⟩
  · intro z
    refine ⟨(Orbit.never_power e s z).1,?_,?_⟩
    · intro h
      apply Closem3.done e s
      exact ⟨z,by simp [Goal.value,Goal.factor,h]⟩
    intro h
    apply Closem5.done e s
    exact ⟨z,by simp [Goal.value,Goal.factor,h]⟩
  · exact fun z ↦ ⟨dates f (CloseW2.done e s) z,dates f (CloseW3.done e s) z,
      dates f (CloseW5.done e s) z⟩
  · exact fun z ↦ (Orbit.never_power e s z).2.2
  intro z
  refine ⟨?_,?_,?_,?_,?_⟩
  · exact fun h ↦ CloseA2.done e s ⟨z,by simpa [Goal.value,Goal.factor] using h⟩
  · exact fun h ↦ CloseA3.done e s ⟨z,by simpa [Goal.value,Goal.factor] using h⟩
  · exact fun h ↦ CloseB2.done e s ⟨z,by simpa [Goal.value,Goal.factor] using h⟩
  · exact fun h ↦ CloseB3.done e s ⟨z,by simpa [Goal.value,Goal.factor] using h⟩
  exact fun h ↦ CloseC3.done e s ⟨z,by simpa [Goal.value,Goal.factor] using h⟩

end A366724.Bay.Cycle
#print axioms A366724.Bay.Cycle.exclude

