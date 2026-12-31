import LilacCore

namespace A366724.Twig
open Finset 
noncomputable section

structure Item where
  read : ℤ
  cost : ℤ

namespace Item
def plus (x y : Item) : Item := ⟨x.read+y.read,x.cost+y.cost⟩
def scale (k : ℤ) (x : Item) : Item := ⟨k*x.read,|k| *x.cost⟩
def inc (B : ℤ) (x : Item) : Item := ⟨B*x.read,x.cost⟩
def cut (M : ℤ) (x : Item) : Item := ⟨x.read%M,x.cost⟩
def code (B : ℤ) : List ℤ → Item
  | [] => ⟨0,0⟩
  | h::t => plus ⟨h,|h|⟩ (inc B (code B t))
def valid (B M : ℤ) (x : Item) := x.cost<B ∧ M ∣ x.read
instance (B M : ℤ) (x : Item) : Decidable (valid B M x) := by unfold valid;infer_instance
def quart (B : ℤ) (x : Item) :=
  plus (scale (-96) x) (inc B (plus (scale 164 x) (inc B
    (plus (scale (-26) x) (inc B (plus (scale 4 x) (inc B (scale 2 x))))))))
end Item

structure Vec where
  a : Item
  b : Item
  c : Item
  d : Item

namespace Vec
def plus (x y : Vec) : Vec :=
  ⟨x.a.plus y.a,x.b.plus y.b,x.c.plus y.c,x.d.plus y.d⟩
def sc (k : ℤ) (x : Vec) : Vec := ⟨x.a.scale k,x.b.scale k,x.c.scale k,x.d.scale k⟩
def shift (B : ℤ) (x : Vec) : Vec := ⟨x.a.inc B,x.b.inc B,x.c.inc B,x.d.inc B⟩
def step (B : ℤ) (x : Vec) : Vec :=
  ⟨x.d.quart B,x.a.plus (x.d.scale (-82)),x.b.plus (x.d.scale 13),x.c.plus (x.d.scale (-2))⟩
def cut (M : ℤ) (x : Vec) : Vec := ⟨x.a.cut M,x.b.cut M,x.c.cut M,x.d.cut M⟩
def valid (B M : ℤ) (x : Vec) :=
  x.a.valid B M ∧ x.b.valid B M ∧ x.c.valid B M ∧ x.d.valid B M
instance (B M : ℤ) (x : Vec) : Decidable (valid B M x) := by unfold valid;infer_instance

def total (B : ℤ) (x : Vec) := plus (plus (shift B x) (step B x)) x
def diff (B : ℤ) (x : Vec) := plus (step B x) (sc (-1) (shift B x))
def arc (B : ℤ) (x : Vec) :=
  plus (total B (plus (plus (total B (total B x)) (diff B (diff B x))) (sc (-29) x))) (sc 192 x)
def line (B a : ℤ) (x : Vec) := plus (step B x) (sc a x)
def other (B a : ℤ) (x : Vec) :=
  line B (7-a) (plus (step B (line B (-5) x)) (sc 16 x))
end Vec

structure Dual where
  p : Vec
  q : Vec

namespace Dual
open Vec
def times (B M a h t : ℤ) (x : Dual) : Dual :=
  ⟨cut M (other B a (plus (sc (h*t) x.p) (arc B x.q))),
   cut M (other B a (plus (sc h x.p) (sc (h*t) x.q)))⟩

def run (B M a h t : ℤ) (x : Dual) : ℕ → Dual
  | 0 => x
  | n+1 => times B M a h t (run B M a h t x n)
def valid (B M : ℤ) (x : Dual) := x.p.valid B M ∧ x.q.valid B M
instance (B M : ℤ) (x : Dual) : Decidable (valid B M x) := by unfold valid;infer_instance
end Dual

structure Row where
  a : List ℤ
  b : List ℤ
  c : List ℤ
  d : List ℤ

def Row.code (B : ℤ) (x : Row) : Vec :=
  ⟨Item.code B x.a,Item.code B x.b,Item.code B x.c,Item.code B x.d⟩

structure Data where
  top : ℤ
  p : Row
  q : Row

def Data.input (B : ℤ) (D : ℕ) (x : Data) : Dual :=
  let r := x.p.code B
  ⟨⟨r.a.plus ⟨x.top*B^D,|x.top|⟩,r.b,r.c,r.d⟩,x.q.code B⟩

def check (B a h t : ℤ) (D n : ℕ) (x : Data) :=
  Dual.valid B (B^n) (Dual.run B (B^n) a h t (x.input B D) n)
instance (B a h t : ℤ) (D n : ℕ) (x : Data) : Decidable (check B a h t D n x) := by
  unfold check;infer_instance

end
end A366724.Twig

