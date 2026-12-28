import EndsZone
import FirstOrigin
import LadUniform

namespace A366724.LastFour
open Local
variable {v n x m : ℕ} {u : ℕ → ℕ}

theorem smallLabel (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (test : u (v+1) ≤ 50000) : v ≤ 16 ∧ 2049 ≤ u 0 := by
  have bound := (Ladder.exponent hv hm p rfl).trans test
  have size : v ≤ 16 := by
    by_contra! high
    have t := (Nat.pow_le_pow_right (by decide : 0 < 2) (show 16 ≤ v-1 by omega)).trans bound
    exact (by decide : ¬ (2:ℕ)^16 ≤ 50000) t
  refine ⟨size,?_⟩
  rcases Opening.first hv hm p with h|h
  · exact h
  have y := Cross.path_mono p (show 1 ≤ v+1 by omega) le_rfl
  have big (s : ℕ) (g : 16 ≤ s) (e : 2^s ≤ u 1) : False := by
    have z := Nat.pow_le_pow_right (by decide : 0 < 2) g
    exact (by decide : ¬ (2:ℕ)^16 ≤ 50000) (z.trans (e.trans (y.trans test)))
  exact (big 99999 (by decide) h.2.2).elim

theorem makeFrame (hm : 1 ≤ m) (p : Cross.path (n+2) x m u)
    (test : u (n+3) ≤ 50000) :
    Frame (u (n+3)-u (n+2)) (u (n+2)-u (n+1)-(u (n+3)-u (n+2))) (u (n+2)) (u n) := by
  have hv : 2 ≤ n+2 := by omega
  obtain ⟨hs,f⟩ := smallLabel hv hm p test
  have ft := f.trans (Cross.path_mono p (Nat.zero_le n) (by omega))
  have lim : 3*(n+2) ≤ u (n+2+1) := by
    have e := (Step2048.distant hv hm p).1
    omega
  have h1 := Cross.all_distinct hv hm p lim (show n < n+1 by omega) (by omega)
  have h2 := Cross.all_distinct hv hm p lim (show n+1 < n+2 by omega) (by omega)
  have h3 := Cross.all_distinct hv hm p lim (show n+2 < n+3 by omega) le_rfl
  have hq : 3*(n+2)^2 ≤ u (n+2) := by
    have k := Nat.pow_le_pow_left hs 2
    norm_num at k
    omega
  have dec := Cross.path_jump hv hm p (i:=n+1) le_rfl hq (by omega)
  refine brackets (m:=m) hv hs (p n (by omega)) ?_ ?_ ?_ ft h1 h2 h3 test dec
  · convert p (n+1) (by omega) using 1
    ring
  · convert p (n+2) (by omega) using 1
    ring
  · convert p (n+3) le_rfl using 1
    ring

theorem last_bound (s : Safe 1 5001) (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) : 50000 < u (v+1) := by
  by_contra! small
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le' hv
  change u (n+3) ≤ 50000 at small
  have e := makeFrame hm p small
  have a := e.lo
  unfold lower at a
  exact e.contradiction (s _ e.rp (by omega))

end A366724.LastFour
#print axioms A366724.LastFour.makeFrame
#print axioms A366724.LastFour.last_bound
