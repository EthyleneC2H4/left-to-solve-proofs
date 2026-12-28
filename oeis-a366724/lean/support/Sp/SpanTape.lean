import SpanRun
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

namespace A366724.Beam
open Finset

theorem b_pow (n : ℕ) : B^n=2^(lane*n) := by rw [B,Nat.shiftLeft_eq,one_mul,pow_mul]

def stack (n : ℕ) (f : ℕ → ℕ) := ∑ i ∈ range n, B^i*f i

theorem acc_eq (f : ℕ → ℕ) (n : ℕ) : acc f n=∑ i ∈ range n, f i := by
  induction n with
  | zero => simp [acc]
  | succ n ih => rw [acc,sum_range_succ,ih,add_comm]

theorem stretch (k n m s : ℕ) :
    stack (n+m) (fun i ↦ (2*i+s)^k)=stack n (fun i ↦ (2*i+s)^k)+
      (∑ j ∈ range (k+1), k.choose j*(2*n)^(k-j)*stack m (fun i ↦ (2*i+s)^j))*B^n := by
  unfold stack
  rw [sum_range_add]
  apply congrArg (_+·)
  simp only [mul_sum,sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  rw [show 2*(n+i)+s=(2*i+s)+2*n by ring,add_pow,mul_sum,pow_add]
  apply sum_congr rfl
  intro j _
  rw [Nat.cast_id]
  ring

theorem tape_spec (s n k : ℕ) : tape s n k=stack (2^n) (fun i ↦ (2*i+s)^k) := by
  induction n generalizing k with
  | zero => simp [tape,stack]
  | succ n ih =>
    rw [tape,acc_eq,Nat.shiftLeft_eq,Nat.shiftLeft_eq,one_mul,← b_pow,
      show 2^(n+1)=2^n+2^n by ring,stretch]
    simp only [ih,Nat.shiftLeft_eq,one_mul,show 2^n+2^n=2*2^n by ring]

end A366724.Beam
#print axioms A366724.Beam.tape_spec
