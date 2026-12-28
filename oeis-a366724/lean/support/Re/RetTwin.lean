import RetCrude
namespace A366724.TwoArc.Part
open Local Arc Steep
variable {v K A x m H h r : ℕ}
structure Track (K v A x m r : ℕ) : Prop where
  big : 25000 ≤ K
  v0 : 2 ≤ v
  path : ∀ i, x+i*m < start K → pos v (x+i*m)
  m0 : 1 ≤ m
  va : v ≤ A
  ak : A < K
  kr : K=v+r
  prev : r^3 ≤ 400*K^2
  lo : start A ≤ x
  left : x < start (A+1)
  hi : start K ≤ x+(v+1)*m
  last : x+(v+1)*m < start (K+1)
  top : 6*m ≤ (r+2)*K^2
  gap : r*(r-1)*K ≤ 3*m

namespace Track
variable (p : Track K v A x m r)
include p
theorem small : 50*r ≤ 13*K := by
  by_contra! bad
  have h := Nat.pow_lt_pow_left bad (by decide : 3 ≠ 0)
  have k := Nat.mul_le_mul_right (K^2) p.big
  linarith only [p.prev,h,k,Nat.zero_le (K^2)]

theorem limit : 4*m ≤ (K-A+1)*K^2 := by
  have x := p.small
  have t := p.kr
  exact cost (by have := p.big;omega) (by omega) p.va p.ak p.lo p.last

theorem sixtyfour : r^3 ≤ 64*K^2 := by
  by_contra! large
  have big := p.big
  have small := p.small
  have kr := p.kr
  have kp : 0 < K := by omega
  have a0 : 14*K^2 < r^3 := by linarith only [large,Nat.zero_le (K^2)]
  obtain ⟨rp,h,hp,hr,sc,z⟩ := choose big a0
  have fix : 8*h*K < r^2 := by
    by_contra! bad
    have a := Nat.pow_le_pow_left bad 2
    have b := Nat.mul_le_mul_right (K^2) z
    have c := Nat.mul_lt_mul_of_pos_right large (by omega : 0 < r)
    linarith only [a,b,c]
  have reach := longer rp kp fix p.gap p.limit
  let H := max (A+1) (K-r/2)
  have l : A+1 ≤ H := le_max_left _ _
  have u : K-r/2 ≤ H := le_max_right _ _
  have h0 : 2 ≤ H := by omega
  have hk : H+2*h ≤ K := by unfold H;omega
  have sq : 3*K^2 ≤ 4*H^2 := by
    have a := Nat.pow_le_pow_left (show 87*K ≤ 100*H by omega) 2
    linarith only [a,Nat.zero_le (K^2)]
  have slope := Nat.mul_le_mul_right (K-h-(H+h)) sq
  have step : 2*m ≤ (K-h-(H+h))*H^2 := by
    rcases le_total (A+1) (K-r/2) with e|e
    · have t : H=K-r/2 := max_eq_right e
      have c := Nat.mul_le_mul_right (K^2)
        (show 100*(r+2) ≤ 225*(K-h-(H+h)) by omega)
      linarith only [p.top,c,slope]
    have t : H=A+1 := max_eq_left e
    have c := Nat.mul_le_mul_right (K^2)
      (show 2*(K-A+1) ≤ 3*(K-h-(H+h)) by omega)
    linarith only [p.limit,c,slope]
  exact Return.Ring.blocks (by omega : 3000 ≤ K) p.v0 p.path p.m0
    (by omega : v+2 ≤ H) (by omega : r-4 ≤ 2*(H-v-2))
    (p.left.trans_le (start_mono l)) hk p.hi (enough h0 hk step)
    (inside64 rp (by omega) kp fix) (bend rp kp sq p.top sc)
end Track
namespace Track
variable (p : Track K v A x m r)
include p

theorem small14 : 50*r ≤ 7*K := by
  by_contra! bad
  have h := Nat.pow_lt_pow_left bad (by decide : 3 ≠ 0)
  have k := Nat.mul_le_mul_right (K^2) p.big
  linarith only [p.sixtyfour,h,k,Nat.zero_le (K^2)]

theorem fourteen : r^3 ≤ 14*K^2 := by
  by_contra! large
  have big := p.big
  have small := p.small14
  have kr := p.kr
  have kp : 0 < K := by omega
  obtain ⟨rp,h,hp,hr,sc,z⟩ := choose big large
  have fix : 372*h*K < 100*r^2 := by
    by_contra! bad
    have a := Nat.pow_le_pow_left bad 2
    have b := Nat.mul_le_mul_right (K^2) z
    have c := Nat.mul_lt_mul_of_pos_right large (by omega : 0 < r)
    linarith only [a,b,c,Nat.zero_le (K^2*r)]
  have reach := long hp rp kp fix p.gap p.limit
  let H := max (A+1) (K-43*r/100)
  have l : A+1 ≤ H := le_max_left _ _
  have u : K-43*r/100 ≤ H := le_max_right _ _
  have h0 : 2 ≤ H := by omega
  have hk : H+2*h ≤ K := by unfold H;omega
  have sq : 88*K^2 ≤ 100*H^2 := by
    have a := Nat.pow_le_pow_left (show 939*K ≤ 1000*H by omega) 2
    linarith only [a,Nat.zero_le (K^2)]
  have slope := Nat.mul_le_mul_right (K-h-(H+h)) sq
  have step : 2*m ≤ (K-h-(H+h))*H^2 := by
    rcases le_total (A+1) (K-43*r/100) with e|e
    · have t : H=K-43*r/100 := max_eq_right e
      have c := Nat.mul_le_mul_right (K^2)
        (show 100*(r+2) ≤ 264*(K-h-(H+h)) by omega)
      linarith only [p.top,c,slope]
    have t : H=A+1 := max_eq_left e
    have c := Nat.mul_le_mul_right (K^2)
      (show 100*(K-A+1) ≤ 176*(K-h-(H+h)) by omega)
    linarith only [p.limit,c,slope]
  have a : 3*K^2 ≤ 4*H^2 := by linarith only [sq,Nat.zero_le (K^2)]
  exact Return.Ring.blocks (by omega : 3000 ≤ K) p.v0 p.path p.m0
    (by omega : v+2 ≤ H) (by omega : 1135*r/1000 ≤ 2*(H-v-2))
    (p.left.trans_le (start_mono l)) hk p.hi (enough h0 hk step)
    (inside14 rp (by omega) kp fix) (bend rp kp a p.top sc)
end Track
end A366724.TwoArc.Part
#print axioms A366724.TwoArc.Part.Track.fourteen
