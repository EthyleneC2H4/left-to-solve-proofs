import StratumBuild
import HorizonChain

namespace A366724.Horizon
/-- The polynomial construction has no finite obstruction at the highest weight. -/
theorem every_segment : ∃ c : Chords, ∀ m : ℕ, ∃ s : Family, Segment c s m :=
  ⟨sequence,construct sequence⟩
end A366724.Horizon
#check @A366724.Horizon.every_segment
#print axioms A366724.Horizon.every_segment
