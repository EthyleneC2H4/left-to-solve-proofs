import CubicPolys
namespace A366724.Jet
open Series

/-- Integer leading coefficients in the variable z/8.
    The linear form also incorporates a factor 2 to clear the half. -/
structure Sheet where
  form : Coeff
  step : ℕ
  high : ℤ
  low : ℤ
  constant : Vec ℤ
  first : Vec ℤ
  second : Vec ℤ

def list4 (a b c d : ℤ) (i : Index) : ℤ :=
  match i.val with
  | 0 => a
  | 1 => b
  | 2 => c
  | _ => d

namespace Sheet

def small (w : Sheet) : Prop :=
  cost w.form.c + cost w.form.l ≤ 10^16

def top (w : Sheet) := bound (18+w.step) (10^105)
    (leadingForm w.form +ₚ mon (16+w.step) (-w.high))
def bottom (w : Sheet) := bound (8+w.step) (10^105)
    (lower w.form +ₚ mon (6+w.step) (-w.low))
def shiftTest (w : Sheet) (i : Index) := bound (2+w.step) (10^105)
    (disp w.form i +ₚ [-w.constant i,-w.first i,-w.second i])

structure Good (w : Sheet) : Prop where
  norm : small w
  principal : top w=true
  correction : bottom w=true
  shift : ∀ i, shiftTest w i=true

end Sheet
end A366724.Jet
