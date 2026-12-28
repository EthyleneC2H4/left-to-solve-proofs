import SieveJoin
namespace A366724.LastFour
open Local Quartic Contact

variable {a b c x y z t m N : ℕ}

theorem plain (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (u : P a+P c=2*P b) : 50000 < b-a := by
  obtain ⟨h,rfl⟩ := Nat.exists_eq_add_of_le ab.le
  obtain ⟨l,rfl⟩ := Nat.exists_eq_add_of_le bc.le
  have e : Moving.Actual a h l := ⟨ha,by omega,by omega,u⟩
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le e.fall.le
  have t := Filters.beyond (m:=l) (d:=d) e
  omega

theorem apart (yz : y < z) (ap : x+z=2*y)
    (hx : OnePosition x) (hy : OnePosition y) (hz : OnePosition z)
    (low : z < start 50001) : False := by
  rcases hz with eq|⟨c,hc,ec⟩
  · omega
  rcases hy with eq|⟨b,hb,eb⟩
  · exact no_two hc (by omega)
  have bc : b < c := by
    by_contra! bad
    have := p_strict.monotone bad
    omega
  have hi : c < 50001 := by
    by_contra! bad
    have f := p_strict.monotone bad
    rw [start_agree (by decide : 2 ≤ 50001)] at f
    omega
  rcases hx with eq|⟨a,ha,ea⟩
  · have two : 2 ≤ b := by
      by_contra! h
      rw [show b=1 by omega,show P 1=0 by decide] at eb
      omega
    have l : 2*(b:ℤ)+1 ≤ 100001 := by omega
    exact exceptional_1000 two bc (l.trans (by decide +kernel : (100001:ℤ) ≤ 10^1000))
      (by omega)
  have ab : a < b := by
    by_contra! bad
    have := p_strict.monotone bad
    omega
  have g := plain ha ab bc (by omega)
  omega

theorem only (hm : 1 ≤ m) (ht : t < start 50001)
    (l : ∀ i < 1+2, i*m ≤ t ∧ pos 1 (t-i*m)) : False := by
  have p := l 2 (by decide)
  have q := l 1 (by decide)
  have r := l 0 (by decide)
  rw [one_mul] at q
  rw [zero_mul,Nat.sub_zero] at r
  exact apart (by omega) (by omega) (packed_one p.2)
    (packed_one q.2) (packed_one r.2) ht

end A366724.LastFour
#print axioms A366724.LastFour.plain
#print axioms A366724.LastFour.only
