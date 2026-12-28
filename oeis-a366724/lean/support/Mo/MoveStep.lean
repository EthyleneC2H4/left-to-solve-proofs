import MoveBase
namespace A366724.Moving

def empty : Vec → Bool
  | [] => true
  | c::q => c == 0 && empty q
def clearTo : ℕ → Block → Bool
  | 0,_ => true
  | _+1,[] => true
  | n+1,c::q => empty c && clearTo n q

theorem empty_zero (a : ℤ) {p : Vec} (hp : empty p) : ev a p=0 := by
  induction p with
  | nil => rfl
  | cons c q ih =>
    rw [empty,Bool.and_eq_true,beq_iff_eq] at hp
    rw [ev,hp.1,ih hp.2,mul_zero,add_zero]

theorem clear_dvd (a h : ℤ) {n : ℕ} {p : Block} (ok : clearTo n p) :
    h^n ∣ val a h p := by
  induction n generalizing p with
  | zero => simp
  | succ n ih =>
    cases p with
    | nil => simp [val]
    | cons c q =>
      rw [clearTo,Bool.and_eq_true] at ok
      rw [val,empty_zero a ok.1,zero_add,pow_succ']
      exact mul_dvd_mul dvd_rfl (ih ok.2)

namespace Form

def iterate (p : Form) : ℕ → Form
  | 0 => p
  | n+1 => (iterate p n).times

theorem iterate_at {a h u : ℤ} (e : Point a h u) (p : Form) (n : ℕ) :
    (p.iterate n).atPt a h u=u^n*p.atPt a h u := by
  induction n with
  | zero => simp [iterate]
  | succ n ih => rw [iterate,step e,ih,pow_succ',mul_assoc]

def initial (n : ℕ) (p : Form) : Bool :=
  (clearTo n p.w && clearTo n p.x) && (clearTo n p.y && clearTo n p.z)

theorem initial_dvd (a h u : ℤ) {p : Form} {n : ℕ} (ok : initial n p) :
    h^n ∣ p.atPt a h u := by
  simp only [initial,Bool.and_eq_true] at ok
  exact dvd_add (dvd_add (dvd_add (clear_dvd a h ok.1.1)
    (dvd_mul_of_dvd_left (clear_dvd a h ok.1.2) u))
    (dvd_mul_of_dvd_left (clear_dvd a h ok.2.1) (u^2)))
    (dvd_mul_of_dvd_left (clear_dvd a h ok.2.2) (u^3))

theorem auxiliary {a h u : ℤ} (e : Point a h u) {p : Form} {n : ℕ}
    (ok : initial n (p.iterate n)) : h^n ∣ u^n*p.atPt a h u := by
  rw [← iterate_at e]
  exact initial_dvd _ _ _ ok

end Form
end A366724.Moving
#print axioms A366724.Moving.Form.auxiliary
