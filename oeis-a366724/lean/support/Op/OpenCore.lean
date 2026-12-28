import FarScan
import PinRun
namespace A366724.Opening
open Depot

def gap (u y w j : ℕ) : Bool :=
  decide (1 ≤ j ∧ floor24 j+w+y < u ∧ u+w < floor24 (j+1)+y)
def noneAt (u y w k : ℕ) :=
  decide (u+w < y+floor24 2) || gap u y w (seek (u+w-y) 24 1 k)
def candidate (u y : ℕ) :=
  let i := u-2*y
  let j := 3*u-2*y
  let t := 320*j^3-184*i^2*j
  let z := 80*i*j^2-21*i^3
  (t+z,t-z)
def projected (x y w c : ℕ) : Bool :=
  let p := candidate (2*y) x
  let e := (p.1*(2*c+1)-p.2)/(2*p.2)
  gap (2*y) x w e || gap (2*y) x w (e+1) || gap (2*y) x w (e-1)
def drop (b c : ℕ) :=
  let x := floor24 b
  let y := floor24 c
  let w := 3*b^2
  projected x y w c || noneAt (2*y) x w (2*b+1) || noneAt (2*x) y w b

def low (b : ℕ) :=
  seek (2*floor24 b-floor24 2048-3*b^2-1) 24 b (2*b+1)
def high (b : ℕ) :=
  seek (2*floor24 b+3*b^2) 24 b (2*b+1)
def interval (b l h : ℕ) :=
  decide (l ≤ b ∨ floor24 l+floor24 2048+3*b^2 < 2*floor24 b) &&
    decide (2*floor24 b+3*b^2 < floor24 (h+1)) &&
    Pin.all (fun i ↦ drop b (l+i+1)) (h-l)
def step (b : ℕ) := interval b (low b) (high b)
def flat (b : ℕ) :=
  let g := (1189207115*(2*b+1))/2000000000
  let l := if floor24 g+floor24 2048+3*b^2 < 2*floor24 b then g else g-1
  let h := if 2*floor24 b+3*b^2 < floor24 g then g-1 else g
  interval b l h
def region (a n : ℕ) := Pin.all (fun i ↦ step (a+i)) n
def long (a n : ℕ) := Pin.all (fun i ↦ flat (a+i)) n
end A366724.Opening
