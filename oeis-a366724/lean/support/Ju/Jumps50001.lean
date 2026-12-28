import EndsCriterion
import Through50001
import PairLink

namespace A366724.Jumps50001
open LastFour

theorem distant {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) : 50000 < u (v+1) :=
  last_bound fullCheck hv hm p

theorem prefix_iff {n : ℕ} (hn : 2 ≤ n) :
    (∀ m, 1 < m → m ≤ n → Local.formula m) ↔
      ∀ r d, locate r d+r < n → screen r d=true :=
  through fullCheck hn

theorem mother : (type_of% @OMA.S_oeis_a366724.main) ↔ ∀ r d, screen r d=true :=
  equivalent fullCheck

theorem together : (∀ r d, screen r d=true) ↔
    Mirror.Left ∧ Cover.Rest ∧ Energy.Quad ∧ Energy.Many :=
  mother.symm.trans Cover.mother

end A366724.Jumps50001
#check @A366724.Jumps50001.mother
#check @A366724.Jumps50001.prefix_iff
#print axioms A366724.Jumps50001.distant
#print axioms A366724.Jumps50001.prefix_iff
#print axioms A366724.Jumps50001.mother
#print axioms A366724.Jumps50001.together
