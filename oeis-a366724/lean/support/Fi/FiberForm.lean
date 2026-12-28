import OMAReductions.R_oeis_a366724_R2

/-! Integral auxiliary polynomials on the exceptional curve of A366724. -/
namespace A366724.Fiber
def rhs (b : ℤ) := -96+164*b-26*b^2+4*b^3+2*b^4
def Equation (b c : ℤ) : Prop :=
  c^4+2*c^3-13*c^2+82*c = rhs b

def ev (x : ℤ) : List ℤ → ℤ
  | [] => 0
  | a::p => a+x*ev x p

def add : List ℤ → List ℤ → List ℤ
  | [],q => q
  | p,[] => p
  | a::p,b::q => (a+b)::add p q

def mul (v : ℤ) (p : List ℤ) := p.map (fun t ↦ v*t)
def expand (p : List ℤ) :=
  add (mul (-96) p) (0::add (mul 164 p) (0::add (mul (-26) p)
    (0::add (mul 4 p) (0::mul 2 p))))

theorem ev_add (x : ℤ) (p q : List ℤ) : ev x (add p q) = ev x p + ev x q := by
  induction p generalizing q with
  | nil => simp [ev,add]
  | cons a p ih =>
    cases q with
    | nil => simp [ev,add]
    | cons b q => rw [add,ev,ev,ev,ih];ring

theorem ev_mul (x v : ℤ) (p : List ℤ) : ev x (mul v p) = v*ev x p := by
  unfold mul
  induction p with
  | nil => simp [ev]
  | cons a p ih => rw [List.map_cons,ev,ev,ih];ring

theorem ev_expand (x : ℤ) (p : List ℤ) : ev x (expand p) = rhs x * ev x p := by
  simp only [expand,ev_add,ev_mul,ev,rhs]
  ring

def vanishes : ℕ → List ℤ → Bool
  | 0,_ => true
  | _+1,[] => true
  | n+1,a::p => a == 0 && vanishes n p

theorem vanishes_dvd {n : ℕ} {p : List ℤ} (h : vanishes n p) (x : ℤ) :
    x^n ∣ ev x p := by
  induction n generalizing p with
  | zero => simp
  | succ n ih =>
    cases p with
    | nil => simp [ev]
    | cons a p =>
      rw [vanishes,Bool.and_eq_true,beq_iff_eq] at h
      rw [ev,h.1,zero_add,pow_succ',mul_comm x (x^n),mul_comm x (ev x p)]
      exact mul_dvd_mul (ih h.2) dvd_rfl

structure Form where
  a : List ℤ
  b : List ℤ
  c : List ℤ
  d : List ℤ

namespace Form
def val (p : Form) (b c : ℤ) :=
  ev b p.a + ev b p.b*c + ev b p.c*c^2 + ev b p.d*c^3
def plus (p q : Form) : Form := ⟨add p.a q.a, add p.b q.b, add p.c q.c, add p.d q.d⟩
def scale (z : ℤ) (p : Form) : Form := ⟨mul z p.a,mul z p.b,mul z p.c,mul z p.d⟩
def timesC (p : Form) : Form :=
  ⟨expand p.d,add p.a (mul (-82) p.d),add p.b (mul 13 p.d),add p.c (mul (-2) p.d)⟩

variable {b c : ℤ}
theorem val_plus (p q : Form) : (p.plus q).val b c = p.val b c + q.val b c := by
  simp only [val,plus,ev_add]
  ring
theorem val_scale (z : ℤ) (p : Form) : (scale z p).val b c = z*p.val b c := by
  simp only [val,scale,ev_mul]
  ring
theorem val_timesC (p : Form) (h : Equation b c) : p.timesC.val b c = c*p.val b c := by
  simp only [val,timesC,ev_expand,ev_add,ev_mul]
  unfold Equation at h
  linear_combination -ev b p.d*h

def checked (n : ℕ) (p : Form) : Bool :=
  (vanishes n p.a && vanishes n p.b) && (vanishes n p.c && vanishes n p.d)
theorem checked_dvd {n : ℕ} {p : Form} (h : checked n p) : b^n ∣ p.val b c := by
  simp only [checked,Bool.and_eq_true] at h
  unfold val
  exact dvd_add (dvd_add (dvd_add (vanishes_dvd h.1.1 _)
    (dvd_mul_of_dvd_left (vanishes_dvd h.1.2 _) _))
    (dvd_mul_of_dvd_left (vanishes_dvd h.2.1 _) _))
    (dvd_mul_of_dvd_left (vanishes_dvd h.2.2 _) _)

end Form
end A366724.Fiber
#print axioms A366724.Fiber.Form.val_timesC
#print axioms A366724.Fiber.Form.checked_dvd
