import LadFull
namespace A366724.Ladder
variable {K v x m n B d : ℕ} {u : ℕ → ℕ}

def subtotal (v : ℕ) : ℕ → ℕ
  | 0 => 1
  | d+1 => subtotal v d + v.factorial/((d+1).factorial * (v-(d+1)).factorial)

def value (v B : ℕ) : ℕ → ℕ
  | 0 => 9*(v+1)^3/5
  | d+1 =>
    let y := value v B d
    if 3*(36*B^2*(v+1)^2*2^d)^3 ≤ 5*y^5 then max y (subtotal v (d+1)) else y

def tune (v : ℕ) := if v ≤ 15 then 2 else if v ≤ 80 then 3 else 4
def goal (v : ℕ) := if 25 ≤ v then 2^v else 2^(v-1)
def enough (v : ℕ) := decide (v+1 ≤ tune v ^ 4 ∧ goal v ≤ value v (tune v) v)

theorem subtotal_eq (h : n ≤ v) : subtotal v n = pile v n := by
  induction n with
  | zero => rw [pile_zero,subtotal]
  | succ n ih =>
    rw [subtotal,ih (by omega),← Nat.choose_eq_factorial_div_factorial h]
    rw [pile,pile,Finset.sum_range_succ _ (n+1)]

theorem increment (hv : 14 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (lb : v+1 ≤ B^4) (h : n ≤ v) : value v B n ≤ K := by
  induction n with
  | zero =>
    have b := Step2048.distant (by omega : 2 ≤ v) hm p
    have t := Bend.full_cubic (by omega) hm p e (b.2.trans_eq e.symm) (b.1.trans_eq e.symm)
    rw [value]
    omega
  | succ n ih =>
    specialize ih (by omega)
    rw [value]
    split
    · rename_i a
      rw [max_le_iff,subtotal_eq h]
      exact ⟨ih,cost_bound hv hm p e lb (a.trans (Nat.mul_le_mul_left 5 (Nat.pow_le_pow_left ih 5)))⟩
    exact ih

set_option maxRecDepth 16000 in
set_option maxHeartbeats 30000000 in
theorem sweep : Pin.all (fun j ↦ enough (14+j)) 81=true := by decide +kernel

theorem interval (hv : 14 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (hi : v < 95) : goal v ≤ K := by
  have r := Pin.all_good.mp sweep (v-14) (by omega)
  rw [Nat.add_sub_of_le hv,enough,decide_eq_true_eq] at r
  exact r.2.trans (increment hv hm p e r.1 le_rfl)

end A366724.Ladder
#print axioms A366724.Ladder.sweep
#print axioms A366724.Ladder.interval
