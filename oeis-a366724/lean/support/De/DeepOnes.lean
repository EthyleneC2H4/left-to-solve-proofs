import SecantCofactor
import DeepGood
namespace A366724.Deep
open Local Quartic Contact

variable {a b c x y z t m N n w : ℕ}

theorem plain (s : Safe 50001 w) (top : n ≤ 1000000) (lim : 53*n ≤ 63*(50001+w)) (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (u : P a+P c=2*P b) : n < c := by
  by_contra! bound
  obtain ⟨h,rfl⟩ := Nat.exists_eq_add_of_le ab.le
  obtain ⟨l,rfl⟩ := Nat.exists_eq_add_of_le bc.le
  have e : Moving.Actual a h l := ⟨ha,by omega,by omega,u⟩
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le e.fall.le
  have t := Filters.beyond (m:=l) (d:=d) e
  have v : Hit a l d := e
  have g := Secant.Solution.imbalance v
  have y := v.right
  apply s a (l+d) l (by omega) (by omega) _ _ e
  · unfold Deep.lo;omega
  unfold Deep.hi;omega

theorem apart (s : Safe 50001 w) (top : n ≤ 1000000) (lim : 53*n ≤ 63*(50001+w)) (nn : 1 ≤ n) (yz : y < z) (ap : x+z=2*y)
    (hx : OnePosition x) (hy : OnePosition y) (hz : OnePosition z)
    (low : z < start (n+1)) : False := by
  rcases hz with eq|⟨c,hc,ec⟩
  · omega
  rcases hy with eq|⟨b,hb,eb⟩
  · exact no_two hc (by omega)
  have bc : b < c := by
    by_contra! bad
    have := p_strict.monotone bad
    omega
  have hi : c < n+1 := by
    by_contra! bad
    have f := p_strict.monotone bad
    rw [start_agree (show 2 ≤ n+1 by omega)] at f
    omega
  rcases hx with eq|⟨a,ha,ea⟩
  · have two : 2 ≤ b := by
      by_contra! h
      rw [show b=1 by omega,show P 1=0 by decide] at eb
      omega
    have l : 2*(b:ℤ)+1 ≤ 2000001 := by omega
    exact exceptional_1000 two bc (l.trans (by decide +kernel : (2000001:ℤ) ≤ 10^1000))
      (by omega)
  have ab : a < b := by
    by_contra! bad
    have := p_strict.monotone bad
    omega
  have g := plain s top lim ha ab bc (by omega)
  omega

theorem only (s : Safe 50001 w) (top : n ≤ 1000000) (lim : 53*n ≤ 63*(50001+w)) (nn : 1 ≤ n) (hm : 1 ≤ m) (ht : t < start (n+1))
    (l : ∀ i < 1+2, i*m ≤ t ∧ pos 1 (t-i*m)) : False := by
  have p := l 2 (by decide)
  have q := l 1 (by decide)
  have r := l 0 (by decide)
  rw [one_mul] at q
  rw [zero_mul,Nat.sub_zero] at r
  exact apart s top lim nn (by omega) (by omega) (packed_one p.2)
    (packed_one q.2) (packed_one r.2) ht

end A366724.Deep
#print axioms A366724.Deep.plain
#print axioms A366724.Deep.only
