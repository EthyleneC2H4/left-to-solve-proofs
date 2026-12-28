import BendFar
namespace A366724.Return
open Local Quartic Rigid
variable {K v x m A i k : ℕ}

structure Old (K v x m : ℕ) : Prop where
  big : 2048 ≤ K
  charge : K ≤ 16*v^2
  step : 1 ≤ m
  low : 2 ≤ v
  room : v+2 ≤ K
  base : x < start K
  last : start K ≤ x+(v+1)*m
  top : x+(v+1)*m < start (K+1)
  prior : ∀ i, x+i*m < start K → pos v (x+i*m)

def gap (K v : ℕ) := P K-P (K-1)-W v (K-1)

namespace Old
variable (c : Old K v x m)
include c

theorem hit (h : x+i*m < start K) :
    ∃ a, Cross.located v (x+i*m) a ∧ a < K := by
  obtain ⟨a,t⟩ := packed_other c.low (c.prior i h)
  refine ⟨a,t,?_⟩
  by_contra! bad
  exact h.not_ge ((start_mono bad).trans (as_pos t).2.2.1)

theorem cost : 24*((v:ℤ)+1)*m < P (K+1)-P v := by
  obtain ⟨a,t,_⟩ := c.hit (i:=0) (by simpa using c.base)
  obtain ⟨_,e,lo,_⟩ := as_pos t
  rw [zero_mul,add_zero] at lo
  have b := ((start_mono e).trans lo)
  have p : start v+(v+1)*m < start (K+1) := by have := c.top;omega
  have w := Int.ofNat_lt.mpr p
  push_cast at w
  rw [start_agree (by have := c.big;omega),start_agree c.low]
  linarith only [w]

theorem min_step : gap K v ≤ 24*(m:ℤ) := by
  let i := (start K-1-x)/m
  have small := c.base
  have ok : x+i*m < start K := by
    have g : i*m ≤ start K-1-x := Nat.div_mul_le_self _ _
    omega
  have big : start K ≤ x+i*m+m := by
    have g : start K-1-x < i*m+m := Nat.lt_div_mul_add c.step
    omega
  obtain ⟨a,t,ak⟩ := c.hit ok
  have u := (slot_cap c.low t).2
  have e := p_strict.monotone (show a ≤ K-1 by omega)
  have f := W_mono v (show a ≤ K-1 by omega)
  have d := Int.ofNat_le.mpr big
  have p := start_agree (by have := c.big;omega : 2 ≤ K)
  push_cast at d u
  unfold gap
  linarith only [d,u,e,f,p]

theorem middle (vk : 25*v ≤ 9*K) : x+(v-1)*m < start K := by
  have l := c.big
  have hv := c.low
  have t := c.min_step
  have z := upper_W v (K-1)
  have n := mul_le_mul (show 25*(v:ℤ) ≤ 9*K by omega)
    (show 100*((v:ℤ)+1) ≤ 37*K by omega) (by positivity) (by positivity)
  have d := mul_le_mul_of_nonneg_left n (Int.natCast_nonneg K)
  have b : (2048:ℤ) ≤ K := by omega
  have e := mul_le_mul_of_nonneg_right b (Int.natCast_nonneg K)
  have f := mul_le_mul_of_nonneg_right b (sq_nonneg (K:ℤ))
  have u : P (K+1)-P K < 48*(m:ℤ) := by
    unfold gap P at t
    unfold P
    rw [Nat.cast_sub (by omega : 1 ≤ K)] at t z
    push_cast at t z ⊢
    linarith only [t,z,d,b,e,f,Int.natCast_nonneg v, sq_nonneg (v:ℤ)]
  rw [start_agree (by omega),start_agree (by omega)] at u
  have g := c.top
  have a : (v+1)*m=(v-1)*m+2*m := by rw [← Nat.add_mul,show v-1+2=v+1 by omega]
  omega

end Old
end A366724.Return
#print axioms A366724.Return.Old.cost
#print axioms A366724.Return.Old.min_step
#print axioms A366724.Return.Old.middle
