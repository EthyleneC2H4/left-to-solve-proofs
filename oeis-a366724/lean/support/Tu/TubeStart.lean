import TubeAll
namespace A366724.Tube
open Fork

theorem stage (complete : Each slopes) {a u v g : ℕ} (up : 2 ≤ u) (ub : u ≤ 5)
    (vp : 0 < v) (co : u.Coprime v) (side : 10*v < 43*u)
    (ap : 0 < a) (gp : 0 < g) (span : 1000000 < g*(2*u+v))
    (f : AP a u v g) : 2^4096 ≤ g := by
  have w := finite_rays complete up ub vp co side
    (by exact_mod_cast ap : (0:ℤ) < a) (by exact_mod_cast gp : (0:ℤ) < g)
    (by exact_mod_cast span) f
  exact_mod_cast w

end A366724.Tube
#check @A366724.Tube.stage
#print axioms A366724.Tube.stage
