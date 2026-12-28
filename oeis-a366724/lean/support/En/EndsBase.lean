import EndDates

namespace A366724.LastFour
open Depot

def lower (r : ℕ) := max 2049 (9*r)
def upper (r : ℕ) := 50000-r
def xcoord (r d : ℕ) := (2*r+d)*(2*r+d)

def plus (r d y : ℕ) :=
  let x := xcoord r d
  let z := d*d
  6*(x+z)*(y*y)+x*x+6*x*z+z*z+116*d*y

def minus (r d y : ℕ) :=
  let x := xcoord r d
  let z := d*d
  (4*(y*y)+12*x+4*z)*(d*y)+58*(x+z)+768*d

def left (r d b : ℕ) :=
  let y := 2*b+1
  decide (minus r d y + 32768*y < plus r d y)

def right (r d b : ℕ) :=
  let y := 2*b+1
  decide (plus r d y + 32768*y < minus r d y)

def missing (r b : ℕ) :=
  let k := b+r
  let v := 3*floor24 b
  let u := 2*floor24 k
  let w := 9792*k
  if v+w < floor24 2049 + u then true else
    let n := Nat.sqrt (Nat.sqrt (v+w-u))
    let j := if v+w < floor24 n+u then n else n+1
    decide (1 < j ∧ floor24 (j-1)+u+w < v ∧ v+w < floor24 j+u)

def point (r d b : ℕ) :=
  left r d b || right r d b || missing r b

/-- The rational expression only proposes an index.
    Its validity plays no role in the proof, which checks both sides. -/
def hint (r d : ℕ) :=
  let x := xcoord r d
  let z := d*d
  let y := (3402*x*x-z*(3645*x+329*z))/(6*d*(378*x-307*z))
  min (upper r) (max (lower r-1) ((y-1)/2))

def every (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | i+1 => f i && every f i

def early (r d b : ℕ) := decide (b < lower r) || left r d b
def late (r d b : ℕ) := decide (upper r < b) || right r d b

def site (r d : ℕ) :=
  let b := hint r d
  (early r d b && late r d (b+1)) ||
    (early r d (b-3) && late r d (b+4) &&
      every (fun i ↦ point r d (b-2+i)) 6)

def bisect (f : ℕ → Bool) : ℕ → ℕ → ℕ → ℕ
  | 0,a,_ => a
  | n+1,a,b =>
    let c := (b+a)/2
    if f c then bisect f n c b else bisect f n a c

def check (r : ℕ) :=
  let a := bisect (fun d ↦ left r d (upper r)) 13 0 r
  let b := bisect (fun d ↦ !right r d (lower r)) 13 0 r + 1
  decide (a ≤ r ∧ 0 < b ∧ b ≤ r) &&
  (decide (a=0) || left r a (upper r)) && right r b (lower r) &&
  every (fun i ↦ site r (a+1+i)) (b-(a+1))

def block (r n : ℕ) := every (fun i ↦ check (r+i)) n

end A366724.LastFour
