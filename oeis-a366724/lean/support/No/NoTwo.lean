import FullPhase
import Strip88
import Strip299
import Strip499
namespace A366724.RowTest

theorem no_two {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (eq : u (v+1)=u 0+2) : False := by
  obtain ⟨L,g⟩ := two_of hv hm p eq
  rcases lt_or_ge (u 0+1) 500 with h|h
  · exact (short69.glue (short89.glue short300)) g.high h g
  exact g.large h

theorem three {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) : u 0+3 ≤ u (v+1) := by
  have a := multi hv hm p
  by_contra! h
  exact no_two hv hm p (by omega)

theorem wide_jump {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (large : 501 ≤ u (v+1)) : 11*(u (v+1)-1)^2 < 20*m := by
  have a := multi hv hm p
  obtain ⟨L,q⟩ := middle hv hm p (show u 0 < u (v+1)-1 by omega) (by omega)
  exact strong q (by omega)

end A366724.RowTest
#check @A366724.RowTest.three
#check @A366724.RowTest.wide_jump
#print axioms A366724.RowTest.no_two
#print axioms A366724.RowTest.three
#print axioms A366724.RowTest.wide_jump
