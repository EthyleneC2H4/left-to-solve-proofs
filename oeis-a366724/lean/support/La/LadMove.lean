import LadSum
namespace A366724.Ladder
open Differences

structure Route (x f : ℕ → ℝ) (K B r : ℝ) (L : ℕ) : Prop where
  kp : 0 < K
  bp : 0 ≤ B
  rp : 0 < r
  cap : r ≤ 1
  val : ∀ i ≤ L, 1 ≤ x i
  integer : ∀ i, ∃ t : ℤ, x i=t
  rise : ∀ i < L, 1 ≤ x i-x (i+1)
  pos : ∀ i ≤ L, 0 < f i
  edge : ∀ i ≤ L, 0 ≤ x i+1/2-f i ∧ K*(x i+1/2-f i) ≤ 4*B
  diff : ∀ i < L, f i^4-f (i+1)^4=r*f 0^4

variable {x f : ℕ → ℝ} {K B r : ℝ} {i j n L d : ℕ}
namespace Route
variable (p : Route x f K B r L)
include p

theorem smaller (hi : i+1 ≤ L) : f (i+1) ≤ f i := by
  have b := p.pos (i+1) hi
  have a := p.pos i (by omega)
  have c := p.pos 0 (by omega)
  by_contra! bad
  have h := pow_lt_pow_left₀ bad a.le (by decide : 4 ≠ 0)
  linarith only [h,p.diff i hi,show 0 ≤ r*f 0^4 from mul_nonneg p.rp.le (by positivity)]

theorem mono (g : i ≤ j) (h : j ≤ L) : f j ≤ f i := by
  induction j,g using Nat.le_induction with
  | base => exact le_rfl
  | succ j _ ih => exact (p.smaller h).trans (ih (by omega))

theorem speed (h : i+1 ≤ L) : r*f i ≤ 4*Differences.drop f 0 i := by
  have a := p.pos i (by omega)
  have b := p.pos (i+1) h
  have t := p.smaller h
  have g := mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ a.le (p.mono (Nat.zero_le i) (by omega)) 4) p.rp.le
  have u : f i^3+f i^2*f (i+1)+f i*f (i+1)^2+f (i+1)^3 ≤ 4*f i^3 := by
    linarith only [mul_le_mul_of_nonneg_left t (sq_nonneg (f i)),
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ b.le t 2) a.le,
      pow_le_pow_left₀ b.le t 3]
  rw [drop_zero]
  apply le_of_mul_le_mul_right _ (show 0 < (f i)^3 by positivity)
  linarith only [g,p.diff i h,mul_le_mul_of_nonneg_left u (sub_nonneg.mpr t)]

theorem gain (q : i+n+2 ≤ L) (prev : 1/2 ≤ Differences.drop f n (i+1)) :
    r ≤ 16*Differences.drop f (n+1) i := by
  have a := p.pos i (by omega)
  have b := p.pos (i+n+2) q
  have small := p.mono (by omega : i ≤ i+n+2) q
  have t := fourth_gain p.pos (mul_nonneg p.rp.le (pow_nonneg (p.pos 0 (by omega)).le 4)) p.diff q
  have d := p.speed (by omega : i+1 ≤ L)
  have rp := p.rp
  have z : 0 < Differences.drop f 0 i := by linarith only [d,mul_pos rp a]
  have u := mul_le_mul_of_nonneg_left prev z.le
  have v : 0 < Differences.drop f (n+1) i := by
    by_contra! w
    linarith only [t,u,z,mul_nonpos_of_nonneg_of_nonpos (add_pos a b).le w]
  apply le_of_mul_le_mul_right _ a
  linarith only [u,d,t,mul_le_mul_of_nonneg_right small v.le]

end Route
end A366724.Ladder
#print axioms A366724.Ladder.Route.gain
