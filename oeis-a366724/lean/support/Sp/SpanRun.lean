import SpanWide
import Mathlib.Data.Nat.Log
namespace A366724.Beam

def date (k : ℕ) := (k-1)*(k^3+3*k^2+72-10*k)
def cost (r d b : ℕ) :=
  let k := b+r
  let a := b-(r+d)
  let z := date a+date k
  let u := 2*date b
  let v := 10080*k
  decide (b < 45000 ∨ 1000000 < k ∨ r+d ≥ b ∨ 9*r > b ∨ z+v < u ∨ u+v < z)
def skip (r b : ℕ) :=
  let k := b+r
  let v := 3*date b
  let u := 2*date k
  let w := 15120*k
  if v+w < date 2049+u then true else
    let n := Nat.sqrt (Nat.sqrt (v+w-u))
    let j := if v+w < date n+u then n else n+1
    decide (1 < j ∧ date (j-1)+u+w < v ∧ v+w < date j+u)

def verify (r d b : ℕ) := cost r d b || skip r b

def seek (w : ℕ) : ℕ → ℕ → ℕ
  | 0,l => l
  | n+1,l =>
    let mid := l+(1 <<< n)
    if (w >>> (lane*mid))=0 then seek w n l else seek w n mid

def check (z u r d : ℕ) : ℕ → ℕ → Bool
  | 0,w => decide (w=0)
  | n+1,w => if w=0 then true else
    let i := seek w 15 0
    verify (r+i) d (proposed z i u) && check z u r d n (w &&& bits (lane*i))

def run (c : Chart) (d : ℕ) :=
  if good c d then
    let z := word c d
    let u := tol c d
    decide (len c d ≤ 32768 ∧ 2*u < S) && check z u (start c d) d 600 (flags (len c d) u z)
  else true

def all (d : ℕ) := plan.all (fun c ↦ run c d)

def part (a : ℕ) : ℕ → Bool
  | 0 => true
  | n+1 => all (a+n) && part a n

end A366724.Beam

