import RetBase
namespace A366724.Return
open Local Quartic Rigid
variable {K v x m A i k : ℕ}

theorem div_edge (l : 2048 ≤ K) (h : 9*K ≤ 25*v) (r : 2*v ≤ K) :
    P (K+1)-P v ≤ ((v:ℤ)+1)*gap K v := by
  have a := mul_le_mul (show (K:ℤ) ≤ 2*((K:ℤ)-v) by omega)
    (show 2*(K:ℤ) ≤ 25*(3*(v:ℤ)-K) by omega) (by positivity) (by omega)
  have b := pow_le_pow_left₀ (by positivity : 0 ≤ 2*(v:ℤ)) (show 2*(v:ℤ) ≤ K by omega) 2
  have d : (K:ℤ)^2 ≤ 4*((K:ℤ)^2-3*(v:ℤ)^2) := by linarith only [b]
  have t := mul_le_mul a d (sq_nonneg _) (le_trans (by positivity) a)
  have g := mul_le_mul_of_nonneg_left b (Int.natCast_nonneg K)
  have f := mul_le_mul_of_nonneg_left
    (show 2*(v:ℤ) ≤ K by omega) (Int.natCast_nonneg K)
  have h0 : (2048:ℤ) ≤ K := by omega
  have p1 := mul_le_mul_of_nonneg_left h0 (Int.natCast_nonneg K)
  have p2 := mul_le_mul_of_nonneg_left h0 (sq_nonneg (K:ℤ))
  have p3 := mul_le_mul_of_nonneg_left h0 (show 0 ≤ (K:ℤ)^3 by positivity)
  unfold gap P W
  rw [Nat.cast_sub (by omega : 1 ≤ K)]
  push_cast
  linarith only [p1,p2,p3,h0,t,g,f,Int.natCast_nonneg v,sq_nonneg (v:ℤ),
    show 0 ≤ (v:ℤ)^3 by positivity]

theorem total_room (kr : K=v+i) (s : i ≤ v) (t : 2 ≤ i) (l : 2048 ≤ K) :
    P (K+1)-P v ≤ 4*((v:ℤ)+1)*(i+2:ℤ)*(K:ℤ)^2 := by
  let a : ℤ := (i:ℤ)-2
  let b : ℤ := (v:ℤ)-i
  have ap : 0 ≤ a := by unfold a;omega
  have bp : 0 ≤ b := by unfold b;omega
  have p : 48 ≤ 98*a+124*b := by unfold a b;omega
  have f : 0 ≤ 98*a+124*b-48 := by omega
  unfold P
  push_cast
  rw [show (K:ℤ)=2*a+b+4 by unfold a b;omega,show (v:ℤ)=a+b+2 by unfold a b;omega,
      show (i:ℤ)=a+2 by unfold a;omega]
  apply sub_nonneg.mp
  linarith only [f,show 0 ≤ a^4 by positivity,
    show 0 ≤ a^3*b by positivity,
    show 0 ≤ a^3 by positivity,
    show 0 ≤ a^2*b^2 by positivity,
    show 0 ≤ a^2*b by positivity,
    show 0 ≤ a^2 by positivity,
    show 0 ≤ a*b^2 by positivity,
    show 0 ≤ a*b by positivity,
    show 0 ≤ b^3 by positivity,
    show 0 ≤ b^2 by positivity]

namespace Old
variable (c : Old K v x m)
include c
theorem split : K < 2*v ∨ 25*v < 9*K := by
  by_contra! f
  have t := div_edge c.big f.2 f.1
  have u := mul_le_mul_of_nonneg_left c.min_step (show (0:ℤ) ≤ (v:ℤ)+1 by positivity)
  linarith only [t,u,c.cost]

theorem old_cap (l : K ≤ 2*v) : 6*m ≤ (K-v+2)*K^2 := by
  have g := c.room
  have t := total_room (by omega : K=v+(K-v)) (by omega) (by omega) c.big
  apply Int.ofNat_le.mp
  push_cast
  apply le_of_mul_le_mul_left _ (show (0:ℤ) < (v:ℤ)+1 by positivity)
  linarith only [t,c.cost]
end Old
end A366724.Return
#print axioms A366724.Return.Old.split
#print axioms A366724.Return.Old.old_cap
