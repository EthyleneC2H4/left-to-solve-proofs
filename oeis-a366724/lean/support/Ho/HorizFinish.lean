import BiasFinish
import HorizGrid
import RowBin0
import RowBin1
import RowBin2
import RowBin3
import RowBin4

namespace A366724.Horizontal
open RowTest Local
variable {v x m L k K : ℕ} {u : ℕ → ℕ}

theorem complete : Cover 5500 17000 :=
  join (join part0 part1) (join part2 (join part3 part4))

theorem rate_large (k0 : 599 ≤ k) (g : Interior k v m L) : 17*k^2 < 10*m := by
  by_contra! upper
  have pm := g.hm
  have lower := strong g (by omega)
  obtain ⟨q,n,h,c,l,r⟩ := complete k m (by omega) (by omega)
  exact prevent k0 g.grid g.full (by omega) upper h c l r

theorem exclude (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (near : K ≤ 16*v) (lo : 600 ≤ K) (hi : K < 25000) : False := by
  have g := Narrowing.brief hv hm p e near lo hi
  have u0 := g.wide
  have q := Narrowing.eight_span hv hm p e near lo hi
  obtain ⟨L,f⟩ := middle hv hm p (show u 0 < K-1 by omega) (by omega)
  exact (g.eight q).not_gt (rate_large (by omega) f)

end A366724.Horizontal
#check @A366724.Horizontal.rate_large
#check @A366724.Horizontal.exclude
#print axioms A366724.Horizontal.complete
#print axioms A366724.Horizontal.rate_large
#print axioms A366724.Horizontal.exclude
