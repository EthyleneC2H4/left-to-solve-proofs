import LadCurve
namespace A366724.Ladder
open Differences
variable {x f g : ℕ → ℝ} {L k i j n : ℕ} {A W r : ℝ}

structure Smooth (x f g : ℕ → ℝ) (A W r : ℝ) (L : ℕ) : Prop where
  kp : 0 < A
  bp : 0 ≤ W
  rp : 0 < r
  cap : r ≤ 1
  val : ∀ i ≤ L, 1 ≤ x i
  integer : ∀ i, ∃ t : ℤ, x i=t
  rise : ∀ i < L, 1 ≤ x i-x (i+1)
  pos : ∀ i ≤ L, 0 < f i
  edge : ∀ i ≤ L, 0 ≤ f i-(x i+1/2) ∧ A*(f i-(x i+1/2)) ≤ W
  rel : ∀ i ≤ L, f i*f i=g i+29/4
  low : ∀ i ≤ L, 100 ≤ g i
  sq : ∀ i < L, g i*g i - g (i+1)*g (i+1)=r*(g 0)^2

theorem same_diff (rel : ∀ i ≤ L, f i=g i+29/4)
    (h : i+n+1 ≤ L) : Differences.diff f (n+1) i = Differences.diff g (n+1) i := by
  induction n generalizing i with
  | zero =>
    rw [diff_rec,diff_rec]
    change f (i+1)-f i=g (i+1)-g i
    rw [rel (i+1) (by omega),rel i (by omega)]
    ring
  | succ n ih =>
    rw [diff_rec,ih (by omega),ih (by omega),diff_rec g (n+1) i]

namespace Smooth
variable (p : Smooth x f g A W r L)
include p

theorem down : ∀ n, Down (fun t ↦ f t*f t) L n := by
  have gn (i) (t : i ≤ L) : 0 < g i := by linarith only [p.low i t]
  have g0 : ∀ n, Down g L n := down_of_square gn
    (down_linear (mul_nonneg p.rp.le (sq_nonneg _)) p.sq)
  intro n j h i hi
  rw [same_diff (f:=fun t ↦ f t*f t) p.rel hi]
  exact g0 n j h i hi

theorem smaller (h : i+1 ≤ L) : f (i+1) ≤ f i := by
  have z := down_of_square p.pos p.down 1 0 (by omega) i h
  change f (i+1)-f i ≤ 0 at z
  exact sub_nonpos.mp z

theorem mono (h : i ≤ j) (hj : j ≤ L) : f j ≤ f i := by
  induction j,h using Nat.le_induction with
  | base => exact le_rfl
  | succ j _ ih => exact (p.smaller hj).trans (ih (by omega))

theorem speed (h : i+1 ≤ L) : 2*r*f i ≤ 9*Differences.drop f 0 i := by
  have a := p.pos i (by omega)
  have b := p.pos (i+1) h
  have c := p.low i (by omega)
  have d := p.low (i+1) h
  have t := p.smaller h
  have m := p.mono (Nat.zero_le i) (by omega)
  have q0 := p.rel 0 (by omega)
  have q1 := p.rel i (by omega)
  have q2 := p.rel (i+1) h
  have le : g i ≤ g 0 := by linarith only [q0,q1,pow_le_pow_left₀ a.le m 2]
  have sg : 0 < g i := by linarith only [c]
  have ge := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ sg.le le 2) p.rp.le
  have y : r*g i ≤ 2*(g i-g (i+1)) := by
    apply le_of_mul_le_mul_left _ sg
    linarith only [ge,p.sq i h,sq_nonneg (g i-g (i+1))]
  have z : 8*f i*f i ≤ 9*g i := by linarith only [q1,c]
  rw [drop_zero]
  apply le_of_mul_le_mul_right _ a
  linarith only [y,mul_le_mul_of_nonneg_right z p.rp.le,q1,q2,sq_nonneg (f i-f (i+1))]

theorem gain (q : i+n+2 ≤ L) (prev : 3/4 ≤ Differences.drop f n (i+1)) :
    r ≤ 12*Differences.drop f (n+1) i := by
  have a := p.pos i (by omega)
  have b := p.pos (i+n+2) q
  have small := p.mono (by omega : i ≤ i+n+2) q
  have w := square_gain (down_of_square p.pos p.down (n+1)) q
  have extra : 0 ≤ Differences.drop (fun t ↦ f t*f t) (n+1) i :=
    neg_nonneg.mpr (p.down (n+2) (n+1) (by omega) i q)
  have d := p.speed (by omega : i+1 ≤ L)
  have rp := p.rp
  have z : 0 < Differences.drop f 0 i := by linarith only [d,mul_pos rp a]
  have u := mul_le_mul_of_nonneg_left prev z.le
  have v : 0 < Differences.drop f (n+1) i := by
    by_contra! h
    linarith only [w,extra,u,z,mul_nonpos_of_nonneg_of_nonpos (add_pos a b).le h]
  apply le_of_mul_le_mul_right _ a
  linarith only [u,d,w,extra,mul_le_mul_of_nonneg_right small v.le]

end Smooth
end A366724.Ladder
#print axioms A366724.Ladder.Smooth.gain
