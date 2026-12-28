import EndsOnes
import EndsPath

namespace A366724.LastFour
open Local
variable {n N M v x m : ℕ} {u : ℕ → ℕ}

theorem restrict (s : Safe 1 M) (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (test : u (v+1) ≤ 50000) : 10*M ≤ u (v+1) := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le' hv
  change u (n+3) ≤ 50000 at test
  have f := makeFrame hm p test
  have b := f.lo
  unfold lower at b
  change 10*M ≤ u (n+3)
  by_contra! l
  exact f.contradiction (s _ f.rp (by omega))

theorem horizon (s : Safe 1 M) (top : N ≤ 50001) (lim : N ≤ 10*M) :
    safe (start N) := by
  rintro v hv ⟨t,m,hm,high,p⟩
  rcases hv.eq_or_lt with a|a
  · subst v
    exact only hm (high.trans_le (start_mono top)) p
  obtain ⟨x,u,e,q⟩ := extract_path a p
  have last := (as_pos (q _ le_rfl)).2.2.1
  have lt : u (v+1) < N := by
    by_contra! ge
    have := start_mono ge
    omega
  exact lt.not_ge (lim.trans (restrict s a hm q (by omega)))

theorem original (s : Safe 1 M) (top : N ≤ 50001) (lim : N ≤ 10*M)
    (hn : 1 < n) (le : n ≤ N) :
    24*(OMA.S_oeis_a366724.firstIdx n:ℤ) =
      ((n:ℤ)-1)*((n:ℤ)^3+3*(n:ℤ)^2-10*n+72) :=
  Local.horizon hn le (horizon s top lim)

end A366724.LastFour
#check @A366724.LastFour.original
#print axioms A366724.LastFour.horizon
#print axioms A366724.LastFour.original
