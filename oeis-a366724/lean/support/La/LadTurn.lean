import LadSmooth
namespace A366724.Ladder.Smooth
open Differences
variable {x f g : ℕ → ℝ} {K B r : ℝ} {i n L d : ℕ}
variable (p : Smooth x f g K B r L)
include p

theorem close (h : i+n+1 ≤ L) :
    K*|Differences.drop x n i-Differences.drop f n i| ≤ B*2^n := by
  induction n generalizing i with
  | zero =>
    have a := p.edge i (by omega)
    have b := p.edge (i+1) h
    have c := mul_nonneg p.kp.le a.1
    have d := mul_nonneg p.kp.le b.1
    rw [drop_zero,drop_zero,← abs_of_pos p.kp,← abs_mul,abs_le]
    constructor <;> linarith only [a.2,b.2,c,d]
  | succ n ih =>
    have a := ih (i:=i+1) (by omega)
    have b := ih (i:=i) (by omega)
    have t := abs_sub (Differences.drop x n (i+1)-Differences.drop f n (i+1))
       (Differences.drop x n i-Differences.drop f n i)
    rw [drop_succ,drop_succ,show ∀ a b c d : ℝ, a-b-(c-d)=a-c-(b-d) by intros;ring,pow_succ]
    linarith only [a,b,mul_le_mul_of_nonneg_left t p.kp.le]

theorem positive (h : i+n+1 ≤ L) (budget : 12*B*2^n < K*r) :
    1 ≤ Differences.drop x n i := by
  induction n generalizing i with
  | zero =>
    rw [drop_zero]
    exact p.rise _ h
  | succ n ih =>
    have pk := p.kp
    have pr := p.rp
    have small : 12*B*2^n < K*r := by
      rw [pow_succ] at budget
      linarith only [budget,mul_pos pk pr]
    have u := ih (i:=i+1) (by omega) small
    have b := p.close (i:=i+1) (n:=n) (by omega)
    have c : 3/4 ≤ Differences.drop f n (i+1) := by
      have q := le_abs_self (Differences.drop x n (i+1)-Differences.drop f n (i+1))
      apply le_of_mul_le_mul_left _ pk
      linarith only [b,mul_le_mul_of_nonneg_left q pk.le,
        mul_le_mul_of_nonneg_left u pk.le,small,mul_le_mul_of_nonneg_left p.cap pk.le,pk]
    have g := p.gain (i:=i) h c
    have t := p.close (i:=i) (n:=n+1) h
    have ab := neg_le_abs (Differences.drop x (n+1) i-Differences.drop f (n+1) i)
    have good : 0 < Differences.drop x (n+1) i := by
      apply pos_of_mul_pos_right _ pk.le
      linarith only [budget,t,mul_le_mul_of_nonneg_left g pk.le,mul_le_mul_of_nonneg_left ab pk.le]
    obtain ⟨z,eq⟩ := integer_diff p.integer (n+1+1) i
    unfold Differences.drop at good ⊢
    rw [eq,← Int.cast_neg] at good ⊢
    have hz : 0 < -z := by exact_mod_cast good
    exact_mod_cast (show (1:ℤ) ≤ -z from hz)

theorem force (budget : 12*B*2^d < K*r) :
    (pile L (d+1):ℝ) ≤ x 0 := by
  refine sum_limit ?_ (p.val L le_rfl)
  intro j h i w
  exact p.positive w (lt_of_le_of_lt
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) h)
      (mul_nonneg (by norm_num) p.bp)) budget)

end A366724.Ladder.Smooth
#print axioms A366724.Ladder.Smooth.force
