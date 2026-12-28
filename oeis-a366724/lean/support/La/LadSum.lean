import R2Now

namespace A366724.Ladder
open Finset Differences
variable {i d j L r : ℕ} {x : ℕ → ℝ}

def pile (i d : ℕ) := ∑ s ∈ Finset.range (d+1), i.choose s

theorem pile_zero (i : ℕ) : pile i 0=1 := by simp [pile]
theorem zero_pile (d : ℕ) : pile 0 d=1 := by
  unfold pile
  rw [Finset.sum_range_succ']
  simp

theorem add_pile (i d : ℕ) :
    pile (i+1) (d+1) = pile i (d+1)+pile i d := by
  unfold pile
  rw [Finset.sum_range_succ' (fun s ↦ (i+1).choose s),
    Finset.sum_range_succ' (fun s ↦ i.choose s) (d+1)]
  simp only [Nat.choose_succ_succ, Finset.sum_add_distrib,Nat.choose_zero_right,Nat.succ_eq_add_one]
  omega

theorem last (i d : ℕ) : i.choose d ≤ pile i d := by
  rw [pile,Finset.sum_range_succ]
  omega

theorem pile_growth (x : ℕ → ℝ) (pos : ∀ n ≤ d, ∀ t, t+n+1 ≤ L → 1 ≤ Differences.drop x n t)
    (q : j+r ≤ d) (len : i+j+1 ≤ L) :
    (pile i r:ℝ) ≤ Differences.drop x j i := by
  induction i generalizing j r with
  | zero =>
    rw [zero_pile,Nat.cast_one]
    exact pos j (by omega) 0 len
  | succ i ih =>
    cases r with
    | zero =>
      rw [pile_zero,Nat.cast_one]
      exact pos j (by omega) (i+1) len
    | succ r =>
      rw [add_pile,Nat.cast_add]
      have g := add_le_add (ih (j:=j) (r:=r+1) q (by omega))
        (ih (j:=j+1) (r:=r) (by omega) (by omega))
      rw [drop_succ] at g
      linarith only [g]

theorem sum_limit (pos : ∀ n ≤ d, ∀ t, t+n+1 ≤ L → 1 ≤ Differences.drop x n t)
    (endp : 1 ≤ x L) : (pile L (d+1):ℝ) ≤ x 0 := by
  have claim (i : ℕ) (h : i ≤ L) : (pile i (d+1):ℝ)+x i ≤ x 0+1 := by
    induction i with
    | zero =>
      rw [zero_pile,Nat.cast_one]
      linarith
    | succ i ih =>
      have e := pile_growth x pos (show 0+d ≤ d by omega) (show i+0+1 ≤ L by omega)
      rw [drop_zero] at e
      rw [add_pile,Nat.cast_add]
      linarith only [e,ih (by omega)]
  linarith only [claim L le_rfl,endp]

theorem headway (d : ℕ) : pile (2*d+3) (d+1)=4^(d+1) := by
  rw [pile,show 2*d+3=2*(d+1)+1 by omega]
  exact Nat.sum_range_choose_halfway _

end A366724.Ladder
#print axioms A366724.Ladder.sum_limit
#print axioms A366724.Ladder.headway
