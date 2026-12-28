import DeepOnes
import SpanPath

namespace A366724.Deep
open Local
variable {n k w t : ℕ}

theorem horizon (s : Safe 50001 w) (r : Beam.Ready 1 t)
    (nn : 1 ≤ n) (top : n ≤ 1000000) (l : 53*n ≤ 63*(50001+w)) (g : 4*n ≤ 70*t) :
    safe (start (n+1)) := by
  rintro v hv ⟨u,m,hm,high,p⟩
  rcases hv.eq_or_lt with a|a
  · subst v
    exact only s top l nn hm high p
  obtain ⟨x,f,e,q⟩ := extract_path a p
  have last := (as_pos (q _ le_rfl)).2.2.1
  have lt : f (v+1) < n+1 := by
    by_contra! ge
    have := start_mono ge
    omega
  exact (Beam.last_bound r top g a hm q).not_ge (Nat.le_of_lt_succ lt)

theorem original (s : Safe 50001 w) (r : Beam.Ready 1 t)
    (nn : 1 ≤ n) (top : n ≤ 1000000) (l : 53*n ≤ 63*(50001+w)) (g : 4*n ≤ 70*t)
    (hk : 1 < k) (le : k ≤ n+1) :
    24*(OMA.S_oeis_a366724.firstIdx k:ℤ) =
      ((k:ℤ)-1)*((k:ℤ)^3+3*(k:ℤ)^2-10*k+72) :=
  Local.horizon hk le (horizon s r nn top l g)

end A366724.Deep
#check @A366724.Deep.original
#print axioms A366724.Deep.original
