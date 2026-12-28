import OMAReductions.R_oeis_a366724_R2
namespace A366724.Pin

def arc (k d : ℕ) := ((3*k+2)*d+3*k*d^2-2*d^3)/6
def len (k : ℕ) := arc k k

def row (a n : ℕ) := ((1 <<< (a*n))-1)/((1 <<< a)-1 : ℕ)
def segment (k t : ℕ) (rev : Bool) : ℕ → ℕ → ℕ → ℕ
  | 0,d,n => if n==0 then 0 else (row (t*(d+1)) (k-d)) <<< (if rev then t*d else 0)
  | _+1,_,0 => 0
  | z+1,d,m+1 =>
    let h := (m+1)/2
    let a := segment k t rev z d h
    let b := segment k t rev z (d+h) (m+1-h)
    if rev then b ||| (a <<< (t*(arc k (d+m+1)-arc k (d+h))))
    else a ||| (b <<< (t*(arc k (d+h)-arc k d)))

def grid (k t : ℕ) (rev : Bool) := segment k t rev (k.log2+1) 0 k

def clip (g : ℕ) (p : ℤ) (n : ℕ) : ℕ :=
  ((g >>> p.toNat) <<< (-p).toNat) &&& ((1 <<< n)-1)

def time (k : ℕ) : ℤ :=
  (((k:ℤ)-1)*((k:ℤ)^3+3*(k:ℤ)^2-10*k+72))/24

def level (k : ℕ) := 4*k^3+18*k^2-2*k+66
structure Task where
  k : ℕ
  up : Bool

def base (k : ℕ) := 2*k+(if k==132 then 69 else 0)-27

def floorV (k : ℕ) :=
  if 510 ≤ k then 300 else if 400 ≤ k then 284 else if 230 ≤ k then 246
  else if 150 ≤ k then 190 else 70

def roofV (k : ℕ) :=
  if 510 ≤ k then 360 else if 400 ≤ k then 354 else if 230 ≤ k then 330
  else if 150 ≤ k then 297 else 218

def floorY (q : Task) :=
  if q.up then floorV q.k*q.k^3 else 100*base q.k*q.k^2

def roofY (q : Task) :=
  if q.up then roofV q.k*q.k^3 else 100*(base q.k+57)*q.k^2

def lower (q : Task) :=
  if q.up then (level q.k-4*q.k^2+23)/24 else q.k^2/2

def upper (q : Task) :=
  if q.up then (level q.k+14*q.k^2)/24 else 234*q.k^2/100

def days (q : Task) := upper q-lower q+1

def stage (q : Task) (i : ℤ) := if q.up then ((q.k:ℤ)+i).toNat else q.k

def offset (q : Task) (i : ℤ) := time (stage q i + 1)-time (q.k+1)-i*lower q

def sectionW (q : Task) (d : ℕ) (i : ℤ) : ℕ :=
  let h := stage q i
  let k := q.k
  let a := 2/i.natAbs
  let w := 2*days q+a*d*(k-d)
  if 0 < i then
    clip (grid h a true) ((a:ℤ)*(len h-1-(arc k d:ℤ)+d-offset q i)) w
  else
    clip (grid h a false) ((a:ℤ)*(arc k (d-1)+offset q i)) w

def one (q : Task) (y j : ℕ) : Bool :=
  let u := (y:ℤ)+offset q 3-3*j
  let v := (y:ℤ)+offset q (-3)+3*j
  !(decide (0 ≤ u) && decide (0 ≤ v) &&
    (grid (stage q 3) 1 false).testBit u.toNat && (grid (stage q (-3)) 1 false).testBit v.toNat)

def locate : ℕ → ℕ → ℕ
  | 0,_ => 0
  | n+1,z =>
    let w := 1 <<< n
    let h := z >>> w
    if h==0 then locate n z else w+locate n h

def rest (q : Task) (y : ℕ) : ℕ → ℕ → Bool
  | 0,z => z==0
  | n+1,z => if z==0 then true else
    let t := locate 23 z
    one q y (t/2) && rest q y n (z ^^^ (1 <<< t))

def mask (q : Task) (d j : ℕ) :=
  let a := d*j
  let b := d*(q.k-d-j)
  (((sectionW q d (-1) >>> (2*a)) &&& (sectionW q d 1 >>> (2*b))) &&&
    ((sectionW q d (-2) >>> a) &&& (sectionW q d 2 >>> b))) &&& ((1 <<< (2*days q))-1)

def tryAt (q : Task) (d j : ℕ) :=
  let y := arc q.k (d-1)+j*d
  if roofY q < 2400*y ∨ 2400*y < floorY q then true else
    let z := mask q d j
    if z==0 then true else rest q y 10 z

def all (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | n+1 => f n && all f n

def check (q : Task) (d : ℕ) :=
  if 2400*arc q.k d < floorY q ∨ roofY q < 2400*arc q.k (d-1) then true
  else all (tryAt q d) (q.k+1-d)

def scan (q : Task) (a n : ℕ) := all (fun i ↦ check q (a+i+1)) n

def run (q : Task) := scan q 0 q.k

end A366724.Pin
