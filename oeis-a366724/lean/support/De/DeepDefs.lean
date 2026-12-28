import SieveTable
namespace A366724.Deep

abbrev Exceptions := List (ℕ × ℕ × ℕ)

def lo (h : ℕ) := 10*h/53+1
def hi (h : ℕ) := min (h-182) (1000001-h)
def clip (h cap : ℕ) :=
  (Filters.run h cap Filters.list &&& Filters.box (hi h)) >>> lo h

def certified (l : Exceptions) (h z : ℕ) :=
  l.any (fun q ↦ decide (q.1=h) && decide (lo h ≤ q.2.1) && decide (z=1 <<< (q.2.1-lo h)))
def fast (cap : ℕ) (l : Exceptions) (h : ℕ) :=
  let z := clip h cap
  decide (z=0) || certified l h z

def each (f : ℕ → Bool) (l : ℕ) : ℕ → Bool
  | 0 => true
  | i+1 => f (l+i) && each f l i

def cover (l : Exceptions) (cap i k : ℕ) :=
  each (fun h ↦ decide (hi h ≤ cap+1) && fast cap l h) i k

def fail (h m p : ℕ) :=
  decide (0 < p) && each (fun a ↦ decide
    ((2*Filters.value p ((a+h)%p)+p-Filters.value p a)%p ≠
      Filters.value p ((a+h+m)%p))) 0 p
def valid (l : Exceptions) := l.all (fun q ↦ fail q.1 q.2.1 q.2.2)

end A366724.Deep

