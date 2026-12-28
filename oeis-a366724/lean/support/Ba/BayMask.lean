import ArkCorrect

/-! A modular filter for the norm of a small representative. -/
namespace A366724.Bay
open A366724.Ark (orBits squares Mod reduce Hits Mods walk select batch)

def plus (l t k : ℕ) :=
  l*l*l+643*t*l*l+215239209*k*k*l+891403776*t*t*t+331871721515*t*k*k+7941890473271*k*k*k

def minus (l t k : ℕ) :=
  k*l*l+481440*t*t*l+57862928*t*k*l+20662803552*t*t*k

def form (p l t k : ℕ) := (plus l t k + p-minus l t k%p)%p

def band (p j k t : ℕ) := orBits (fun l ↦
    (squares p >>> ((j*form p l t k)%p) &&& 1) <<< l) p

def page (p j k : ℕ) := orBits (fun t ↦ band p j k t <<< (p*t)) p

def norm (a b c : ℤ) :=
  a^3+a^2*b-a^2*c-619256*a*b^2-57862500*a*b*c+215239209*a*c^2+
  1014078420*b^3-8280182756*b^2*c+285810530789*b*c^2+7941890473271*c^3

def maybe (a b c : ℤ) :=
  let q := norm a b c
  let v := q.natAbs
  let w := v.sqrt
  decide (w*w=v) && decide (0 < q)

def parameters (g : ℕ) (k : ℤ) (r : Mods) : List Mod :=
  r.map (fun t ↦ ⟨t.1,t.2,page t.1 g (reduce t.1 k)⟩)
def low (h b c : ℤ) :=
  max (-|b|-|c|-1208*b-16401*c) (-2*h-|b|-|c|+604*b+8201*c)
def high (h b c : ℤ) :=
  min (h+|b|+|c|-1208*b-16401*c) (2*h+|b|+|c|+604*b+8201*c)
def hit (w : Hits) (g : ℕ) (b c l : ℤ) (i : ℕ) : Bool :=
  let a := 214*b+g*(l+i)
  if maybe a b c then w.contains (a,b,c) else true
def row (h g : ℕ) (c : ℤ) (w : Hits) (ps : List Mod) (b : ℤ) : Bool :=
  if (b=0 ∧ c=0) ∨ 2*(h:ℤ)+|b|+|c| < |689*b-20420*c| ∨ high h b c < low h b c then true
  else
    let l := (low h b c-214*b)/g
    let n := ((high h b c-214*b)/g-l+1).toNat
    decide (n ≤ 262144) && walk (hit w g b c l) 18 0 (select b l n ps)

def test (h g : ℕ) (k : ℤ) (w : Hits) (r : Mods) (start : ℤ) (count : ℕ) :=
  batch (row h g (g*k) w (parameters g k r)) start count

end A366724.Bay
