import FiberForm
namespace A366724.Fiber
def other (a c : ℤ) := (c+(7-a))*(c^2-5*c+16)
def piece (flip : Bool) (a c : ℤ) :=
  if flip then other a c else c+a

namespace Form
variable {b c : ℤ}

def byLine (a : ℤ) (p : Form) := p.timesC.plus (scale a p)
def bySecond (p : Form) := ((byLine (-5) p).timesC).plus (scale 16 p)
def advance (flip : Bool) (a : ℤ) (p : Form) :=
  if flip then byLine (7-a) (bySecond p) else byLine a p

theorem val_byLine (h : Equation b c) (a : ℤ) (p : Form) :
    (byLine a p).val b c = (c+a)*p.val b c := by
  rw [byLine,val_plus,val_timesC p h,val_scale]
  ring

theorem val_advance (h : Equation b c) (g : Bool) (a : ℤ) (p : Form) :
    (advance g a p).val b c = piece g a c * p.val b c := by
  cases g
  · exact val_byLine h a p
  simp only [advance,piece,↓reduceIte,other,val_byLine h,bySecond,val_plus,
    val_timesC _ h,val_scale]
  ring

def times (flip : Bool) (a : ℤ) (p : Form) : ℕ → Form
  | 0 => p
  | n+1 => advance flip a (times flip a p n)

theorem val_times (h : Equation b c) (g : Bool) (a : ℤ) (p : Form) (n : ℕ) :
    (times g a p n).val b c = piece g a c ^ n * p.val b c := by
  induction n with
  | zero => simp [times]
  | succ n ih => rw [times,val_advance h,ih,pow_succ',mul_assoc]

def test (flip : Bool) (a : ℤ) (n : ℕ) (p : Form) : Bool := checked n (times flip a p n)

theorem test_sound (h : Equation b c) {g : Bool} {a : ℤ} {n : ℕ} {p : Form}
    (ok : test g a n p) : b^n ∣ piece g a c ^ n * p.val b c := by
  rw [← val_times h]
  exact checked_dvd ok

end Form
end A366724.Fiber
#print axioms A366724.Fiber.Form.test_sound
