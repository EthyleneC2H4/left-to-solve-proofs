import OMAReductions.R_oeis_a366724_R2

/-! The ordinary quartic progression translated to its first index.
    Both jumps start at the first index here. -/
namespace A366724.Moving

def A (a : ℤ) := 4*a+2
def B (a : ℤ) := 6*a^2+6*a-13
def C (a : ℤ) := 4*a^3+6*a^2-26*a+82
def R (a x : ℤ) := x^3 + A a*x^2 + B a*x + C a

def Point (a h u : ℤ) : Prop := u * R a u = 2*h * R a h

def P (x : ℕ) : ℤ :=
  ((x:ℤ)-1)*((x:ℤ)^3+3*(x:ℤ)^2-10*x+72)

theorem translate {a h l : ℕ} (e : P (a+h)-P a=P (a+h+l)-P (a+h)) :
    Point a h (h+l : ℕ) := by
  unfold Point R A B C
  unfold P at e
  push_cast at e ⊢
  linear_combination -e

abbrev Vec := List ℤ
abbrev Block := List Vec

def ev (a : ℤ) : Vec → ℤ
  | [] => 0
  | t::l => t+a*ev a l

def add : Vec → Vec → Vec
  | [],l => l
  | v,[] => v
  | s::l,t::q => (s+t)::add l q

def mul (z : ℤ) (l : Vec) := l.map (fun t ↦ z*t)
def scalA (l : Vec) := add (mul (-2) l) (0::mul (-4) l)
def scalB (l : Vec) := add (mul 13 l) (0::add (mul (-6) l) (0::mul (-6) l))
def scalC (l : Vec) := add (mul (-82) l)
  (0::add (mul 26 l) (0::add (mul (-6) l) (0::mul (-4) l)))

theorem ev_add (a : ℤ) (p q : Vec) : ev a (add p q)=ev a p+ev a q := by
  induction p generalizing q with
  | nil => simp [ev,add]
  | cons t p ih =>
    cases q with
    | nil => simp [ev,add]
    | cons s q => rw [add,ev,ev,ev,ih];ring

theorem ev_mul (a z : ℤ) (p : Vec) : ev a (mul z p)=z*ev a p := by
  unfold mul
  induction p with
  | nil => simp [ev]
  | cons t p ih => rw [List.map_cons,ev,ev,ih];ring

theorem ev_A (a : ℤ) (p : Vec) : ev a (scalA p) = -(A a)*ev a p := by
  simp only [scalA,A,ev_add,ev_mul,ev]
  ring
theorem ev_B (a : ℤ) (p : Vec) : ev a (scalB p) = -(B a)*ev a p := by
  simp only [scalB,B,ev_add,ev_mul,ev]
  ring
theorem ev_C (a : ℤ) (p : Vec) : ev a (scalC p) = -(C a)*ev a p := by
  simp only [scalC,C,ev_add,ev_mul,ev]
  ring

def val (a h : ℤ) : Block → ℤ
  | [] => 0
  | t::l => ev a t+h*val a h l
def plus : Block → Block → Block
  | [],q => q
  | p,[] => p
  | s::p,t::q => add s t::plus p q

theorem val_plus (a h : ℤ) (p q : Block) :
    val a h (plus p q)=val a h p+val a h q := by
  induction p generalizing q with
  | nil => simp [val,plus]
  | cons t p ih =>
    cases q with
    | nil => simp [val,plus]
    | cons z q => rw [plus,val,val,val,ev_add,ih];ring

theorem val_map (a h z : ℤ) (p : Block) (f : Vec → Vec)
    (e : ∀ v, ev a (f v)=z*ev a v) :
    val a h (p.map f)=z*val a h p := by
  induction p with
  | nil => simp [val]
  | cons t p ih => rw [List.map_cons,val,val,e,ih];ring

def top (p : Block) : Block :=
  []::(plus (p.map scalC) ([]::plus (p.map scalB) ([]::plus (p.map scalA) ([]::p.map (mul (-1)))))).map (mul (-2))

theorem val_top (a h : ℤ) (p : Block) :
    val a h (top p)=2*h*R a h*val a h p := by
  rw [top,val,val_map _ _ _ _ _ (ev_mul a (-2))]
  simp only [val,ev,val_plus,val_map _ _ _ _ _ (ev_C a),val_map _ _ _ _ _ (ev_B a),
    val_map _ _ _ _ _ (ev_A a),val_map _ _ _ _ _ (ev_mul a (-1)), R]
  ring

structure Form where
  w : Block
  x : Block
  y : Block
  z : Block

namespace Form

def atPt (p : Form) (a h u : ℤ) :=
  val a h p.w + val a h p.x*u + val a h p.y*u^2 + val a h p.z*u^3
def times (p : Form) : Form :=
  ⟨top p.z,plus p.w (p.z.map scalC),plus p.x (p.z.map scalB),plus p.y (p.z.map scalA)⟩

theorem step {a h u : ℤ} (e : Point a h u) (p : Form) :
    p.times.atPt a h u = u*p.atPt a h u := by
  simp only [atPt,times,val_top,val_plus,val_map _ _ _ _ _ (ev_C a),
    val_map _ _ _ _ _ (ev_B a),val_map _ _ _ _ _ (ev_A a)]
  unfold Point at e
  rw [← e]
  unfold R
  ring
end Form
end A366724.Moving
#print axioms A366724.Moving.Form.step
#print axioms A366724.Moving.translate
