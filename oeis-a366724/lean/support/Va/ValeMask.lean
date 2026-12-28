import ArkCorrect

/-! A modular filter for the norm of a small representative. -/
namespace A366724.Vale
open A366724.Ark (orBits squares Mod reduce Hits Mods walk select batch)

def plus (l t k : ℕ) :=
  l*l*l+1299*t*l*l+1151981166*k*k*l+525214089216*t*t*t+
  4073249499789*t*k*k+610408146182713*k*k*k

def minus (l t k : ℕ) :=
  2891520*t*t*l+2053247781*t*k*l+1769443070976*t*t*k

def form (p l t k : ℕ) := (plus l t k + p-minus l t k%p)%p

def band (p j k t : ℕ) := orBits (fun l ↦
    (squares p >>> ((j*form p l t k)%p) &&& 1) <<< l) p

def page (p j k : ℕ) := orBits (fun t ↦ band p j k t <<< (p*t)) p

def norm (a b c : ℤ) :=
  a^3+3*a^2*b-3453984*a*b^2-2053247781*a*b*c+1151981166*a*c^2+
  526625028864*b^3-882440029584*b^2*c+3575593636077*b*c^2+610408146182713*c^3

def maybe (a b c : ℤ) :=
  let q := norm a b c
  let v := q.natAbs
  let w := v.sqrt
  decide (w*w=v) && decide (0 < q)

def parameters (g : ℕ) (k : ℤ) (r : Mods) : List Mod :=
  r.map (fun t ↦ ⟨t.1,t.2,page t.1 g (reduce t.1 k)⟩)
def low (h b c : ℤ) :=
  max (-|b|-|c|-8219*b-80306*c) (-2*h-|b|-|c|+4108*b+40153*c)
def high (h b c : ℤ) :=
  min (h+|b|+|c|-8219*b-80306*c) (2*h+|b|+|c|+4108*b+40153*c)
def hit (w : Hits) (g : ℕ) (b c l : ℤ) (i : ℕ) : Bool :=
  let a := 432*b+g*(l+i)
  if maybe a b c then w.contains (a,b,c) else true
def width (h g : ℕ) := (h+2*(h/3600+h/38000+2))/g+2

def row (h g : ℕ) (c : ℤ) (w : Hits) (ps : List Mod) (b : ℤ) : Bool :=
  if (b=0 ∧ c=0) ∨ 2*(h:ℤ)+|b|+|c| < |6870*b-77387*c| ∨ high h b c < low h b c then true
  else
    let l := (low h b c-432*b)/g
    let n := ((high h b c-432*b)/g-l+1).toNat
    decide (n ≤ width h g ∧ width h g ≤ 2097152) && walk (hit w g b c l) 21 0
      (select b l (width h g) ps &&& Ark.bits n)

def test (h g : ℕ) (k : ℤ) (w : Hits) (r : Mods) (start : ℤ) (count : ℕ) :=
  batch (row h g (g*k) w (parameters g k r)) start count

end A366724.Vale
