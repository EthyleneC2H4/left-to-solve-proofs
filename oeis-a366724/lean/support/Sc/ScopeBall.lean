import MeasureCurve

namespace A366724.Bay.Scope

def scale : ℤ := 10^110
theorem spos : 0 < scale := by decide
theorem scale_pos : 0 < (scale:ℚ) := by exact_mod_cast spos

structure Box where
  c : ℤ
  e : ℤ

namespace Box

def whole (n : ℤ) : Box := ⟨n*scale,0⟩
def flip (a : Box) : Box := ⟨-a.c,a.e⟩
def add (a b : Box) : Box := ⟨a.c+b.c,a.e+b.e⟩
def sub (a b : Box) : Box := a.add b.flip
def mul (a b : Box) : Box :=
  ⟨a.c*b.c/scale,((|a.c| + a.e)*b.e+a.e* |b.c|)/scale+2⟩
def free (a : Box) : Bool := decide (a.e < |a.c|)
def div (a b : Box) : Box :=
  let v := a.c*scale/b.c
  ⟨v,(a.e*scale+|v| * b.e+|b.c|)/(|b.c| -b.e)+1⟩

def Has (a : Box) (x : ℚ) := |(scale:ℚ)*x-a.c| ≤ a.e

variable {x y : ℚ} {a b : Box}

theorem holds (n : ℤ) : (whole n).Has n := by
  simp [Has,whole,mul_comm]

theorem Has.flip (u : a.Has x) : a.flip.Has (-x) := by
  unfold Has at *
  simp only [Box.flip,Int.cast_neg]
  rwa [show (scale:ℚ)*(-x)- -a.c= -((scale:ℚ)*x-a.c) by ring,abs_neg]

theorem Has.add (u : a.Has x) (v : b.Has y) : (a.add b).Has (x+y) := by
  unfold Has at *
  simp only [Box.add,Int.cast_add]
  rw [show (scale:ℚ)*(x+y)-(a.c+b.c)=(scale*x-a.c)+(scale*y-b.c) by ring]
  exact (abs_add_le _ _).trans (add_le_add u v)

theorem Has.sub (u : a.Has x) (v : b.Has y) : (a.sub b).Has (x-y) := by
  rw [sub_eq_add_neg]
  exact u.add v.flip

theorem Has.pos (u : a.Has x) : 0 ≤ a.e := by
  have h : 0 ≤ (a.e:ℚ) := (abs_nonneg _).trans u
  exact_mod_cast h

theorem Has.bound (u : a.Has x) : |(scale:ℚ)*x| ≤ |(a.c:ℚ)| + a.e := by
  calc
    _ = |(a.c:ℚ)+((scale:ℚ)*x-a.c)| := by rw [add_sub_cancel]
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add le_rfl u)

theorem Has.ne (v : a.Has x) (s : a.free=true) : x ≠ 0 := by
  intro e
  rw [free,decide_eq_true_eq] at s
  have t : (a.e:ℚ) < |(a.c:ℚ)| := by exact_mod_cast s
  apply t.not_ge
  simpa [Has,e] using v

end Box
end A366724.Bay.Scope
#print axioms A366724.Bay.Scope.Box.Has.ne
