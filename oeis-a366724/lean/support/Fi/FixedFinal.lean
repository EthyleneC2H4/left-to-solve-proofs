import FixedBase
import PeakDone
import ValeFinal

namespace A366724.Fixed
open Contact Dec26 Quartic
variable {a m d : ℕ}

theorem convert_steps (p : d=m ∨ d=3*m) : m+d=2*m ∨ m+d=4*m := by omega

theorem integral (e : Hit a m d) (div : m ∣ m+d) :
    (m+d=2*m ∨ m+d=4*m) ∧ 10^(10^308:ℕ) < m := by
  have z : m ∣ d := (Nat.dvd_add_right (Nat.dvd_refl m)).mp div
  obtain ⟨p,t⟩ := obtain_limits Peak.complete Vale.complete e z
  exact ⟨convert_steps p,t⟩

theorem no_five (e : Hit a m d) : d ≠ 4*m :=
  five Peak.complete e

theorem mother :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Joint.Beyond ∧ rest C ∧ Sun.paths) :=
  main_step Peak.complete Vale.complete

end A366724.Fixed
#check @A366724.Fixed.integral
#check @A366724.Fixed.mother
#print axioms A366724.Fixed.integral
#print axioms A366724.Fixed.no_five
#print axioms A366724.Fixed.mother

