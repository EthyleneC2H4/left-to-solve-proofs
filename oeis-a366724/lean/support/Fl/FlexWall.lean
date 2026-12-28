import FlexMotion
import Deck66
import Deck67
import Deck68
import Deck70
import Deck72
import Deck74

namespace A366724.Flex
open Local Arc
variable {k d b r : ℤ} {s t : ℤ → ℤ}

theorem wall (p : Chain k b d r s t) : False := by
  have h := p.pk
  obtain ⟨l,u⟩ := p.dc
  rcases le_or_gt (100*d) (67*k) with f66|e66
  · exact forbid p ⟨admissible66,h,by change 66*k ≤ 100*d;omega,f66⟩ deck66
  rcases le_or_gt (100*d) (68*k) with f67|e67
  · exact forbid p ⟨admissible67,h,by change 67*k ≤ 100*d;omega,f67⟩ deck67
  rcases le_or_gt (100*d) (70*k) with f68|e68
  · exact forbid p ⟨admissible68,h,by change 68*k ≤ 100*d;omega,f68⟩ deck68
  rcases le_or_gt (100*d) (72*k) with f70|e70
  · exact forbid p ⟨admissible70,h,by change 70*k ≤ 100*d;omega,f70⟩ deck70
  rcases le_or_gt (100*d) (74*k) with f72|e72
  · exact forbid p ⟨admissible72,h,by change 72*k ≤ 100*d;omega,f72⟩ deck72
  exact forbid p ⟨admissible74,h,by change 74*k ≤ 100*d;omega,u⟩ deck74

theorem stop {K k v x m n : ℕ} (big : 22000 ≤ k) (vk : v+4 ≤ k)
    (sm : 55*m ≤ k^3) (lo : rate k ≤ n*m) (hi : n*m ≤ rate (k+1))
    (left : x < start (k-4)) (right : k+5 < K)
    (hm : 1 ≤ m) (p : ∀ j : ℕ, x+j*m < start K → pos v (x+j*m)) : False := by
  obtain ⟨z,kl,ku,be⟩ := choose_center big lo hi
  obtain ⟨d,r,s,t,e⟩ := transverse (x:=x) (v:=v) (K:=K) (by omega : 22000 ≤ z)
    (by omega) (sm.trans (Nat.pow_le_pow_left kl 3)) be
    (left.trans_le (start_mono (by omega))) (by omega) hm p
  exact wall e

end A366724.Flex
#print axioms A366724.Flex.wall
#print axioms A366724.Flex.stop
