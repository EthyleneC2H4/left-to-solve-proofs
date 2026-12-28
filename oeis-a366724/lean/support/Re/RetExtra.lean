import RetSlow
namespace A366724.Return
open Local Quartic Rigid
variable {K v x m A i k : ℕ}
theorem half_edge (l : 2048 ≤ K) (h : 9*K ≤ 25*v) (r : 25*v ≤ 13*K) :
    P (K+1)-P v ≤ ((v:ℤ)+1)*gap K v := by
  have a := mul_le_mul (show 2*(K:ℤ) ≤ 5*((K:ℤ)-v) by omega)
    (show 2*(K:ℤ) ≤ 25*(3*(v:ℤ)-K) by omega) (by positivity) (by omega)
  have b := pow_le_pow_left₀ (by positivity : 0 ≤ 25*(v:ℤ)) (show 25*(v:ℤ) ≤ 13*K by omega) 2
  have d : (K:ℤ)^2 ≤ 6*((K:ℤ)^2-3*(v:ℤ)^2) := by linarith only [b,sq_nonneg (K:ℤ)]
  have t := mul_le_mul a d (sq_nonneg _) (le_trans (by positivity) a)
  have g := mul_le_mul_of_nonneg_left b (Int.natCast_nonneg K)
  have f := mul_le_mul_of_nonneg_left
    (show 25*(v:ℤ) ≤ 13*K by omega) (Int.natCast_nonneg K)
  have h0 : (2048:ℤ) ≤ K := by omega
  have p1 := mul_le_mul_of_nonneg_left h0 (Int.natCast_nonneg K)
  have p2 := mul_le_mul_of_nonneg_left h0 (sq_nonneg (K:ℤ))
  have p3 := mul_le_mul_of_nonneg_left h0 (show 0 ≤ (K:ℤ)^3 by positivity)
  unfold gap P W
  rw [Nat.cast_sub (by omega : 1 ≤ K)]
  push_cast
  linarith only [p1,p2,p3,h0,t,g,f,Int.natCast_nonneg v,sq_nonneg (v:ℤ),
    show 0 ≤ (v:ℤ)^3 by positivity]


theorem Old.halfMore (c : Old K v x m) : K+4 ≤ 2*v := by
  by_contra! h
  have l := c.big
  have cap := c.half
  have t := half_edge c.big (by omega : 9*K ≤ 25*v) (by omega)
  have u := mul_le_mul_of_nonneg_left c.min_step (show (0:ℤ) ≤ (v:ℤ)+1 by positivity)
  linarith only [t,u,c.cost]

theorem Old.ends (c : Old K v x m) : distance K v ≤ 24*((m:ℤ)+K) := by
  have h := c.min_step
  have l := c.big
  unfold distance
  unfold gap W P at h
  rw [Nat.cast_sub (by omega : 1 ≤ K)] at h
  push_cast at h
  linarith only [h]
end A366724.Return
#print axioms A366724.Return.Old.halfMore
#print axioms A366724.Return.Old.ends
