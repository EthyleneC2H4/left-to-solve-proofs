import FarScan
import PinRun
namespace A366724.Fence
open Depot

def cost (K v : ℕ) := if v = 1 then 24 else 12*K*v*(v+1)
def wide (K : ℕ) := cost K ((K-1)/16)

def miss (K b i w : ℕ) : Bool :=
  let X := (i+1)*(floor24 b+w)
  let Y := i*floor24 K
  if X < Y then true else
    let j := seek (X-Y) 11 1 K
    decide (1 ≤ j ∧ floor24 j+w+i*(floor24 K+w) < (i+1)*floor24 b ∧ X < Y+floor24 (j+1))

def fix (K b v : ℕ) : ℕ → Bool
  | 0 => false
  | i+1 => miss K b (i+1) (cost K v) || fix K b v i

def march (K b : ℕ) : ℕ → ℕ → Bool
  | 0,i => miss K b i (wide K)
  | n+1,i => miss K b i (wide K) || (fix K b i i && march K b n (i+1))

def check (K : ℕ) : Bool :=
  let a := 4*K/5
  decide (2*(floor24 a+wide K)<floor24 K) &&
  Pin.all (fun i ↦ march K (a+1+i) 17 1) (K-a-1)

def row (a n : ℕ) := Pin.all (fun i ↦ check (a+i)) n

end A366724.Fence
