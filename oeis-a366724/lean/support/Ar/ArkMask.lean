import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.ZMod.Basic

/-! A modular filter for the norm of a small representative. -/
namespace A366724.Ark

def orBits (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => (f i) ||| orBits f i

def bits (n : ℕ) := (1 <<< n)-1

def squares (p : ℕ) : ℕ := orBits (fun i ↦ 1 <<< ((i*i)%p)) p

def plus (l t k : ℕ) :=
  l*l*l+163*t*l*l+7802609*k*k*l+729072000*t*t*t+8362223495*t*k*k+310685348055*k*k*k

def minus (l t k : ℕ) :=
  k*l*l+139440*t*t*l+18290044*t*k*l+1872579600*t*t*k

def form (p l t k : ℕ) := (plus l t k + p-minus l t k%p)%p

def band (p j k t : ℕ) := orBits (fun l ↦
    (squares p >>> ((j*form p l t k)%p) &&& 1) <<< l) p

def page (p j k : ℕ) := orBits (fun t ↦ band p j k t <<< (p*t)) p

def entry (p pg t : ℕ) := (pg >>> (p*t)) &&& bits p

def tiles (p n : ℕ) := bits (p*n)/bits p

def periodic (p pg t l N : ℕ) :=
  let row := entry p pg t
  let head := ((row ||| (row <<< p)) >>> l) &&& bits p
  head * tiles p (N/p+1)

structure Mod where
  p : ℕ
  u : ℕ
  b : ℕ

def reduce (p : ℕ) (x : ℤ) := (x%p).toNat

def bandMask (t l : ℤ) (n : ℕ) (h : Mod) :=
  periodic h.p h.b ((reduce h.p t*h.u)%h.p) (reduce h.p l) n

def select (t l : ℤ) (n : ℕ) : List Mod → ℕ
  | [] => bits n
  | h :: r => bandMask t l n h &&& select t l n r

def norm (a b c : ℤ) :=
  a^3+a^2*b-a^2*c-148296*a*b^2-18289936*a*b*c+7802609*a*c^2+
  736919604*b^3-884920140*b^2*c+7940882609*b*c^2+310685348055*c^3

def maybe (a b c : ℤ) :=
  let q := norm a b c
  let v := q.natAbs
  let w := v.sqrt
  decide (w*w=v) && decide (0 < q)

def walk (f : ℕ → Bool) : ℕ → ℕ → ℕ → Bool
  | 0, l, v => decide (v=0) || f l
  | n+1, l, v =>
    if v=0 then true else
      let k := 1 <<< n
      walk f n l (v &&& bits k) && walk f n (l+k) (v >>> k)

abbrev Record := ℤ × ℤ × ℤ
abbrev Hits := List Record
abbrev Mods := List (ℕ × ℕ)
def parameters (g : ℕ) (k : ℤ) (r : Mods) : List Mod :=
  r.map (fun t ↦ ⟨t.1,t.2,page t.1 g (reduce t.1 k)⟩)
def valid (g : ℕ) (r : Mods) :=
  r.all fun t ↦ decide (1 < t.1) && decide (g*t.2%t.1=1)
def low (h b c : ℤ) :=
  max (-|b|-|c|-958*b-6389*c) (-2*h-|b|-|c|+479*b+3195*c)
def high (h b c : ℤ) :=
  min (h+|b|+|c|-958*b-6389*c) (2*h+|b|+|c|+479*b+3195*c)
def hit (w : Hits) (g : ℕ) (b c l : ℤ) (i : ℕ) : Bool :=
  let a := 54*b+g*(l+i)
  if maybe a b c then w.contains (a,b,c) else true
def row (h g : ℕ) (c : ℤ) (w : Hits) (ps : List Mod) (b : ℤ) : Bool :=
  if (b=0 ∧ c=0) ∨ 2*(h:ℤ)+|b|+|c| < |735*b-6198*c| ∨ high h b c < low h b c then true
  else
    let l := (low h b c-54*b)/g
    let n := ((high h b c-54*b)/g-l+1).toNat
    decide (n ≤ 65536) && walk (hit w g b c l) 16 0 (select b l n ps)

def batch (f : ℤ → Bool) (start : ℤ) : ℕ → Bool
  | 0 => true
  | i+1 => f (start+i) && batch f start i

def test (h g : ℕ) (k : ℤ) (w : Hits) (r : Mods) (start : ℤ) (count : ℕ) :=
  batch (row h g (g*k) w (parameters g k r)) start count

end A366724.Ark
