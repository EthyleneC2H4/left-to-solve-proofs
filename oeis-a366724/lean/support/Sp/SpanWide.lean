import SpanData
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Sqrt
namespace A366724.Beam
open Series

def bits (n : ℕ) := (1 <<< n)-1
def lane : ℕ := 192
def S : ℕ := 1 <<< 152
def T : ℕ := 1 <<< 129
def B : ℕ := 1 <<< lane

def acc (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => f i+acc f i

def tape (s : ℕ) : ℕ → ℕ → ℕ
  | 0,k => s^k
  | n+1,k =>
    tape s n k + (acc (fun j ↦ k.choose j*(1 <<< (n+1))^(k-j)*tape s n j) (k+1)
      <<< (lane*(1 <<< n)))

def fixed (s k : ℕ) : ℕ :=
  match s,k with
  | 0,0 => tape 0 15 0
  | 0,1 => tape 0 15 1
  | 0,2 => tape 0 15 2
  | 0,3 => tape 0 15 3
  | 0,4 => tape 0 15 4
  | 0,5 => tape 0 15 5
  | 0,6 => tape 0 15 6
  | 0,7 => tape 0 15 7
  | 1,0 => tape 1 15 0
  | 1,1 => tape 1 15 1
  | 1,2 => tape 1 15 2
  | 1,3 => tape 1 15 3
  | 1,4 => tape 1 15 4
  | 1,5 => tape 1 15 5
  | 1,6 => tape 1 15 6
  | 1,7 => tape 1 15 7
  | s,k => tape s 15 k

theorem fixed_eq (s k : ℕ) : fixed s k=tape s 15 k := by
  unfold fixed
  split <;> rfl

def band (n s k : ℕ) := fixed s k &&& bits (lane*n)

def coefficient (d k : ℕ) (v : ℤ) := (v*d*S)/(unit*d^k)
def packed (n s d : ℕ) : ℕ → Poly → ℤ
  | _,[] => 0
  | k,v::q => coefficient d k v*band n s k+packed n s d (k+1) q

def start (c : Chart) (d : ℕ) := ((c.a-1)*d+1)/2
def stop (c : Chart) (d : ℕ) :=
  min 100001 (min (((c.b-1)*d+1)/2) ((Nat.sqrt (1500001*d)-d)/2+1))
def len (c : Chart) (d : ℕ) := stop c d-start c d
def parity (c : Chart) (d : ℕ) := ((c.a-1)*d)%2
def word (c : Chart) (d : ℕ) := (packed (len c d) (parity c d) d 0 c.q).toNat

def level (c : Chart) (d : ℕ) := max 90000 (4*c.a^2*d/3)
def tol (c : Chart) (d : ℕ) :=
  let l := level c d
  T+1+S*(100000000*(45000+116*d)+d*d*l)/(300000000*d*l)

def flags (n u z : ℕ) :=
  let o := band n 0 0
  let m := (z+o*(S+u)) &&& (o*(2*S-1))
  (o*(2*S+2*u)-m) &&& (o*(2*S))

def flag (c : Chart) (d : ℕ) := flags (len c d) (tol c d) (word c d)
def digit (z i : ℕ) := (z >>> (lane*i)) &&& bits lane
def proposed (z i u : ℕ) := (digit z i+u-S)/(2*S)

def good (c : Chart) (d : ℕ) :=
  decide (180000 ≤ 3*c.b^2*d ∧ start c d < stop c d)

end A366724.Beam

