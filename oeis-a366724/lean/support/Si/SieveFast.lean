import SieveLift
namespace A366724.Filters

abbrev Table := List (ℕ × ℕ)

def valid : Table → Prop
  | [] => True
  | (p,w)::l => 0 < p ∧ board p=w ∧ valid l

def cellRow (h N : ℕ) (p w : ℕ) := ((w >>> (p*(h%p))) &&& box p)*tiles p (N/p+1)

def run (h N : ℕ) : Table → ℕ
  | [] => box (h-6)
  | (p,w)::l => cellRow h N p w &&& run h N l

def check (N : ℕ) (l : Table) : ℕ → ℕ → Bool
  | _,0 => true
  | i,r+1 => decide (run i N l ≤ 1) && check N l (i+1) r

variable {l : Table} {h m a N i n : ℕ}

theorem pass (v : valid l) (e : Moving.Actual a h m) (lm : m ≤ N) (start : m+7 ≤ h) :
    (run h N l).testBit m = true := by
  induction l with
  | nil =>
    rw [run,box,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
    omega
  | cons p l ih =>
    rcases p with ⟨p,w⟩
    rw [valid] at v
    rw [run,← v.2.1,Nat.testBit_and,Bool.and_eq_true]
    exact ⟨hit v.1 e lm,ih v.2.2⟩

theorem bound (r : check N l i n=true) (lo : i ≤ h) (hi : h < i+n) :
    run h N l ≤ 1 := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    rw [check,Bool.and_eq_true,decide_eq_true_eq] at r
    rcases lo.eq_or_lt with q|q
    · rw [← q];exact r.1
    exact ih r.2 q (by omega)

theorem prohibit (v : valid l) (ok : check N l i n=true)
    (lo : i ≤ h) (hi : h < i+n) (lm : m ≤ N) (large : m+7 ≤ h) :
    ¬Moving.Actual a h m := by
  intro e
  have k := pass v e lm large
  have r := bound ok lo hi
  have f := Nat.testBit_eq_false_of_lt (r.trans_lt (Nat.one_lt_two_pow (by have := e.hl;omega : m ≠ 0)))
  rw [f] at k
  contradiction

end A366724.Filters
#print axioms A366724.Filters.prohibit
