import QuadAt

namespace A366724.Planes
variable {D a b c t : ℤ} {n : ℕ}

def drift (D a b c t : ℤ) := (a+b-D)*t+c

def secant (D x z : ℤ) := gradient D x+hessian D x*z+4*x*z^2+z^3

theorem end_row (D a b c t : ℤ) :
    (line D a b c t).e=secant D (D*t) (drift D a b c t)*drift D a b c t := by
  simp only [line,slice,together,along,secant,quartic,gradient,hessian,drift]
  ring

theorem linear_row (D a b c t : ℤ) :
    (line D a b c t).d =
      gradient D (D*t)*(a+D)+drift D a b c t*
        (a*(2*hessian D (D*t)+12*D*t*drift D a b c t+4*drift D a b c t^2)) := by
  simp only [line,slice,together,along,gradient,hessian,drift]
  ring

theorem Near.delta (w : Near n D a b c) (t : ℤ) : P n ∣ drift D a b c t := by
  have h : P n ∣ a+b-D := by
    rw [show a+b-D=a+D+(b-2*D) by ring]
    exact dvd_add w.hd w.hv
  exact dvd_add (dvd_mul_of_dvd_left h _) w.hc

theorem good_at (ht : t=1 ∨ t= -1) :
    (factor t:F)=0 ∧ ((gradient 1 t:ℤ):F)≠0 := by
  rcases ht with rfl|rfl <;> decide +kernel

theorem gunit (dp : (D:F)≠0) (ht : t=1 ∨ t= -1) :
    ((gradient D (D*t):ℤ):F) ≠ 0 := by
  rw [show gradient D (D*t)=D^3*gradient 1 t by unfold gradient;ring,Int.cast_mul,Int.cast_pow]
  exact mul_ne_zero (pow_ne_zero _ dp) (good_at ht).2

theorem raised (p : Splits 1 D a b c) (dp : (D:F)≠0)
    (hn : 1 ≤ n) (w : Near n D a b c) (ht : t=1 ∨ t= -1) :
    P (n+1) ∣ drift D a b c t ∧ P (n+1) ∣ a+D := by
  obtain ⟨l,r⟩ := p.evaluate dp hn w t (good_at ht).1
  have g := gunit dp ht
  have e : (secant D (D*t) (drift D a b c t):F) ≠ 0 := by
    have v := part hn (w.delta t)
    unfold secant
    simp only [Int.cast_add,Int.cast_mul,Int.cast_pow,v,mul_zero,add_zero,
      zero_pow (by decide : (2:ℕ) ≠ 0),zero_pow (by decide : (3:ℕ) ≠ 0)]
    exact g
  rw [end_row] at r
  have y := cancel e r
  rw [linear_row,add_comm (gradient _ _ * _)] at l
  exact ⟨y,cancel g (difference (dvd_mul_of_dvd_left y _) l)⟩

theorem advance (p : Splits 1 D a b c) (dp : (D:F)≠0)
    (hn : 1 ≤ n) (w : Near n D a b c) : Near (n+1) D a b c := by
  obtain ⟨l,f⟩ := raised p dp hn w (Or.inl rfl)
  have g := (raised (t:= -1) p dp hn w (Or.inr rfl)).1
  have u : (↑(2:ℤ):F) ≠ 0 := by decide
  have x : P (n+1) ∣ c := by
    apply cancel u
    rw [show 2*c=drift D a b c 1+drift D a b c (-1) by unfold drift;ring]
    exact dvd_add l g
  refine ⟨f,?_,x⟩
  rw [show b-2*D=drift D a b c 1-c-(a+D) by unfold drift;ring]
  exact dvd_sub (dvd_sub l x) f

end A366724.Planes
#print axioms A366724.Planes.advance
