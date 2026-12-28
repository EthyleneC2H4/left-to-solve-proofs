import HorizFinish
import Cut25
namespace A366724.Exact600

theorem terminal {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (early : u (v+1) ≤ 16*v) :
    u (v+1) < 600 := by
  by_contra! high
  exact Horizontal.exclude hv hm p rfl early high (TwoArc.terminal hv hm p early)

end A366724.Exact600
#check @A366724.Exact600.terminal
#print axioms A366724.Exact600.terminal
