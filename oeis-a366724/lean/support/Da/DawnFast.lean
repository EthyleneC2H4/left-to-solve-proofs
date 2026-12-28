import DawnMark
namespace A366724.Dawn.Code

variable {p : ℕ}

abbrev Data (p : ℕ) := ℕ → Word p

def multiplier (w : Data p) : ℕ → ZMod p
  | 0 => 1
  | n+1 => w n 0 n * multiplier w n

def horner (w : Data p) (q : Word p) (i j : ℕ) : ℕ → ZMod p
  | 0 => q i j
  | k+1 => w k 0 k * horner w q i j k - (multiplier w k*q 0 k)*w k i j

def expect (w : Data p) : ℕ → Word p
  | 0 => one
  | 1 => start (w 1)
  | n+2 => fun i j ↦ horner w (rise n (w (n+1)) (w n)) i j (n+2)

def every (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | n+1 => f n && every f n

def load (p : ℕ) [NeZero p] (l : List ℕ) : Data p :=
  fun i k j ↦ if j ≤ i+k then
    ((l.getD i 0 >>> (9*((2*i+k+1)*k/2+j)))%512 : ℕ)
  else 0

def check (w : Data p) [NeZero p] (i k : ℕ) :=
  every (fun j ↦ decide (w i k j=expect w i k j)) (i+k+1)

def run (w : Data p) [NeZero p] (N i : ℕ) :=
  every (fun k ↦ check w i k) (N+2-i)

def batch (w : Data p) [NeZero p] (N start count : ℕ) :=
  every (fun a ↦ run w N (start+a)) count

theorem good {f : ℕ → Bool} {j n : ℕ} (e : every f n=true) (l : j < n) : f j=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [every,Bool.and_eq_true] at e
    rcases Nat.lt_succ_iff.mp l |>.eq_or_lt with t|t
    · exact t.symm ▸ e.1
    exact ih e.2 t

end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.good
