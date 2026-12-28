import FencePath
import Fence361
import Fence600
import Fence810
import Fence1024
import Fence1152
import Fence1280
import Fence1408
import Fence1536
import Fence1664
import Fence1792
import Fence1920
import Fence2048
namespace A366724.Fence

theorem checked : Safe 100 2048 :=
  (chain (chain (chain (chain (chain (chain (chain (chain (chain (chain (chain through361 through600) through810) through1024) through1152) through1280) through1408) through1536) through1664) through1792) through1920) through2048)

theorem ge2048 {v x m : ℕ} {u : ℕ → ℕ}
    (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (far : 16*v < u (v+1)) : 2048 ≤ u (v+1) :=
  restricted checked hv hm p far

theorem no_one {t m : ℕ} (hi : t < Local.start 2048) (hm : 1 ≤ m)
    (e : ∀ i < 1+2, i*m ≤ t ∧ Local.pos 1 (t-i*m)) : False := by
  rcases lt_or_ge t (Local.start 100) with a|a
  · have w := (Local.passes_iff (by decide : 2 ≤ 100)).mp Depot.all100
    exact w 1 le_rfl ⟨t,m,hm,a,e⟩
  exact ones (by decide) checked a hi hm e

end A366724.Fence
#print axioms A366724.Fence.checked
#print axioms A366724.Fence.ge2048
#print axioms A366724.Fence.no_one
