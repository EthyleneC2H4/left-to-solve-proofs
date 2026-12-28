import DawnTower
namespace A366724.Dawn.Code
variable {p : ℕ}
abbrev Word (p : ℕ) := ℕ → ℕ → ZMod p
def one (i j : ℕ) : ZMod p := if i=0 ∧ j=0 then 1 else 0

def lower (q : Word p) (i j : ℕ) : ZMod p :=
  if j=0 then 0 else q i (j-1)

def plus (f : ℕ → ZMod p) : ℕ → ZMod p
  | 0 => 0
  | n+1 => plus f n+f n

def prod (q : Word p) (i j : ℕ) :=
  plus (fun a ↦ plus (fun b ↦ q a b*q (i-a) (j-b)) (j+1)) (i+1)

def start (q : Word p) (i j : ℕ) : ZMod p :=
  if i=0 then if j=1 then 19041 else 0
  else
    30*lower q (i-1) j +
    if i=1 then
      if j=0 then 1568*43848 else if j=2 then 1568*784 else 0
    else
      lower (prod q) (i-2) j + (1568*43848)*q (i-2) j -
      if i=2 then
        if j=0 then 1568^2*109734912 else if j=1 then 1568^2*613872 else 0
      else 0

def build (p : ℕ) : ℕ → Word p
  | 0 => fun _ _ ↦ 0
  | k+1 =>
    let w := build p k
    fun i j ↦ if i=k then start w k j else w i j

def rise (n : ℕ) (u v : Word p) : Word p := fun i j ↦
  v 0 n * u (i+1) j - u 0 (n+1)*lower v (i+1) j

def clean (r : ℕ → Word p) (q : Word p) : ℕ → Word p
  | 0 => q
  | n+1 =>
    let w := clean r q n
    fun i j ↦ r n 0 n * w i j - w 0 n * r n i j

def tower (r0 : Word p) : ℕ → ℕ → Word p
  | 0 => fun i ↦ if i=0 then one else r0
  | n+1 =>
    let r := tower r0 n
    let q := rise n (r (n+1)) (r n)
    fun i ↦ if i=n+2 then clean r q (n+2) else r i

def test (p n : ℕ) : ZMod p :=
  tower (build p (n+1)) (n-1) n 1 0

end A366724.Dawn.Code
