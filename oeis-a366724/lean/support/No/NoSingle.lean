import OneLarge
import Stage399
import Stage499
namespace A366724.RowTest

theorem no_single {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (eq : u (v+1) = u 0+1) : False := by
  obtain ⟨P,Q,g⟩ := one_band hv hm p eq
  rcases lt_or_ge (u (v+1)) 500 with h|h
  · exact (certified70.glue certified400) g.high h g
  exact g.large h

theorem multi {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) : u 0+2 ≤ u (v+1) := by
  have q := Cross.mixed hv hm p
  by_contra! h
  exact no_single hv hm p (by omega)

end A366724.RowTest
#check @A366724.RowTest.multi
#print axioms A366724.RowTest.no_single
#print axioms A366724.RowTest.multi
