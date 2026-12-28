import ArkCorrect

/-! A modular filter for the norm of a small representative. -/
namespace A366724.Peak
open A366724.Ark (orBits squares Mod reduce Hits Mods walk select batch)

def plus (l t k : ℕ) :=
  l*l*l+13*t*l*l+k*l*l+4096218282*k*k*l+45402899184*t*t*t+
  10726727219858*t*k*k+1192957127545322554*k*k*k

def minus (l t k : ℕ) :=
  33864*t*t*l+11350737016*t*k*l+98309250048*t*t*k

def form (p l t k : ℕ) := (plus l t k + p-minus l t k%p)%p

def band (p j k t : ℕ) := orBits (fun l ↦
    (squares p >>> ((j*form p l t k)%p) &&& 1) <<< l) p

def page (p j k : ℕ) := orBits (fun t ↦ band p j k t <<< (p*t)) p

def norm (a b c : ℤ) :=
  a^3+a^2*b+a^2*c-33920*a*b^2-11350737024*a*b*c+4096218282*a*c^2+
  45403034784*b^3-52906301968*b^2*c+10710342346730*b*c^2+1192957127545322554*c^3

def maybe (a b c : ℤ) :=
  let q := norm a b c
  let v := q.natAbs
  let w := v.sqrt
  decide (w*w=v) && decide (0 < q)

def parameters (g : ℕ) (k : ℤ) (r : Mods) : List Mod :=
  r.map (fun t ↦ ⟨t.1,t.2,page t.1 g (reduce t.1 k)⟩)
def low (h b c : ℤ) :=
  max (-|b|-|c|-3571*b-1059288*c) (-2*h-|b|-|c|+1785*b+529644*c)
def high (h b c : ℤ) :=
  min (h+|b|+|c|-3571*b-1059288*c) (2*h+|b|+|c|+1785*b+529644*c)
def hit (w : Hits) (g : ℕ) (b c l : ℤ) (i : ℕ) : Bool :=
  let a := 4*b+g*(l+i)
  if maybe a b c then w.contains (a,b,c) else true
def width (h g : ℕ) := (h+2*(h/1600+h/480000+2))/g+2

def row (h g : ℕ) (c : ℤ) (w : Hits) (ps : List Mod) (b : ℤ) : Bool :=
  if (b=0 ∧ c=0) ∨ 2*(h:ℤ)+|b|+|c| < |3087*b-919600*c| ∨ high h b c < low h b c then true
  else
    let l := (low h b c-4*b)/g
    let n := ((high h b c-4*b)/g-l+1).toNat
    decide (n ≤ width h g ∧ width h g ≤ 8388608) && walk (hit w g b c l) 23 0
      (select b l (width h g) ps &&& Ark.bits n)

def test (h g : ℕ) (k : ℤ) (w : Hits) (r : Mods) (start : ℤ) (count : ℕ) :=
  batch (row h g (g*k) w (parameters g k r)) start count

end A366724.Peak
