import OMAReductions.R_oeis_a366724_R2
namespace A366724.Filters

def value (p i : ℕ) :=
  (i^4+2*i^3+82*i+13*p^2-13*i^2)%p

def collect (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => f i ||| collect f i

def box (n : ℕ) := (1 <<< n)-1
def catalog (p : ℕ) := collect (fun i ↦ 1 <<< (p*value p i+i)) p
def pre (p t : ℕ) := (catalog p >>> (p*t)) &&& box p

def cell (p h a : ℕ) :=
  let b := (a+h)%p
  let r := (2*value p b+p-value p a)%p
  let allowed := pre p r
  (allowed ||| (allowed <<< p)) >>> b

def strip (p h : ℕ) := collect (cell p h) p &&& box p

def board (p : ℕ) := collect (fun h ↦ strip p h <<< (p*h)) p

def read (p h : ℕ) := (board p >>> (p*(h%p))) &&& box p

def tiles (p n : ℕ) := box (p*n)/box p
def periodic (p h N : ℕ) := read p h * tiles p (N/p+1)
def scan (h N : ℕ) : List ℕ → ℕ
  | [] => box (h-6)
  | p::l => periodic p h N &&& scan h N l

def sweep (N : ℕ) (l : List ℕ) : ℕ → ℕ → Bool
  | _,0 => true
  | i,r+1 => decide (scan i N l ≤ 1) && sweep N l (i+1) r

def moduli : List ℕ := [5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79]

end A366724.Filters
