import FiberNorm
namespace A366724.Fiber.Form

def bound (u : Form) : ℤ :=
  weight u.a + 2*weight u.b + 4*weight u.c + 8*weight u.d

def lower (u : Form) : ℤ :=
  leading u.a 0*denom^3 + leading u.b 1*denom^2 + leading u.c 2*denom + leading u.d 3

def tight (u : Form) (d : ℕ) (C : ℤ) : Bool :=
  decide (3 ≤ d ∧ u.a.length=d+1 ∧ u.b.length=d ∧ u.c.length=d-1 ∧
    u.d.length=d-2 ∧ u.bound ≤ C ∧ 0 < u.lower)

variable {p : Form} {d : ℕ} {x y C : ℤ}

theorem in_range (ok : p.tight d C) (h : Cone x y) :
    0 < p.val x y ∧ p.val x y ≤ C*x^d := by
  unfold tight at ok
  rw [decide_eq_true_eq] at ok
  obtain ⟨dp,t,u,v,w,cap,lo⟩ := ok
  have p0 := term (p:=p.a) (n:=d) (j:=0) (l:=3) (d:=d) h t rfl rfl
  have p1 := term (p:=p.b) (n:=d-1) (j:=1) (l:=2) (d:=d) h (by omega) (by omega) rfl
  have p2 := term (p:=p.c) (n:=d-2) (j:=2) (l:=1) (d:=d) h (by omega) (by omega) rfl
  have p3 := term (p:=p.d) (n:=d-3) (j:=3) (l:=0) (d:=d) h (by omega) (by omega) rfl
  have xp : 0 < x := by have := h.limits.1;omega
  have pos := pow_pos xp d
  constructor
  · apply pos_of_mul_pos_right _ (show 0 ≤ M*denom^3 by have := M1;have := Q1; positivity)
    have m := mul_pos lo pos
    unfold lower at m
    unfold val
    linarith only [m,p0.2,p1.2,p2.2,p3.2]
  have b := mul_le_mul_of_nonneg_right cap pos.le
  unfold bound at b
  unfold val
  linarith only [b,(le_abs_self _).trans p0.1,(le_abs_self _).trans p1.1,
    (le_abs_self _).trans p2.1,(le_abs_self _).trans p3.1]

def good (u : Form) (flip : Bool) (a : ℤ) (n d : ℕ) (C : ℤ) : Bool :=
  u.tight d C && test flip a n u

theorem certificate {flip : Bool} {a : ℤ} {n : ℕ}
    (ok : p.good flip a n d C) (h : Cone x y) (e : Equation x y) :
    ∃ z : ℤ, 0 < z ∧ z ≤ C*x^d ∧ x^n ∣ piece flip a y ^ n * z := by
  rw [good,Bool.and_eq_true] at ok
  have t := in_range ok.1 h
  exact ⟨p.val x y,t.1,t.2,test_sound e ok.2⟩
end A366724.Fiber.Form
#print axioms A366724.Fiber.Form.certificate
