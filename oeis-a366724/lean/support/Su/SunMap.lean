import SunPair
namespace A366724.Sun
noncomputable section
variable {x y : Signal} {r : ℝ}

def By (r : ℝ) (x y : Signal) := ∀ i, x i=r*y i
theorem By.delay (h : By r x y) : By r (turn x) (turn y) := fun i ↦ h (i+1)
theorem By.invert (h : By r x y) : By r (decay x) (decay y) := by
  intro i
  rw [decay,decay,h,h,mul_sub]
theorem By.twist (h : By r x y) : By r (left x) (left y) := by
  intro i
  rw [left,left,h,h]
  ring
theorem By.high (h : By r x y) (n : ℕ) : By r (block^[n] x) (block^[n] y) := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    exact ih.delay.delay.delay.delay.invert.invert.invert.invert.twist.twist
theorem By.reg (h : By r x y) (n : ℕ) : By r (base^[n] x) (base^[n] y) := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    exact ih.delay.delay.delay.delay.delay.delay.invert.invert.invert.invert

theorem double (h : ∀ j, x (2*j+1)=r*x j) (s m : ℕ) :
    By r (signal x (2*s+1) (2*m)) (signal x s m) := by
  intro i
  unfold signal
  rw [show 2*s+1+(i+1)*(2*m)=2*(s+(i+1)*m)+1 by ring,
    show 2*s+1+i*(2*m)=2*(s+i*m)+1 by ring,h,h,mul_sub]

theorem compare (a : positive (wave x)) (h : ∀ j, x (2*j+1)=r*x j) (rp : 1 ≤ r)
    (s m n : ℕ) (l : 1 ≤ 2*plain (signal x s m) n) :
    (3:ℝ)^n ≤ 6*16^n*pick (signal x s m) n := by
  have t := lower a s m n
  have h₁ : plain (signal x (2*s+1) (2*m)) n=r*plain (signal x s m) n :=
    (double h s m).reg n 0
  have h₂ : pick (signal x (2*s+1) (2*m)) n=r*pick (signal x s m) n :=
    (double h s m).high n 0
  rw [h₁,h₂] at t
  have w : 0 ≤ r := by linarith
  have b : 0 ≤ pick (signal x s m) n := by
    have g : 0 ≤ 3^n*(r*plain (signal x s m) n) :=
      mul_nonneg (by positivity) (mul_nonneg w (by linarith))
    have y := nonneg_of_mul_nonneg_right (g.trans t) (by positivity : (0:ℝ) < 16^n)
    exact nonneg_of_mul_nonneg_right (by linarith only [y] :
      0 ≤ (r+2)*pick (signal x s m) n) (by linarith)
  apply le_of_mul_le_mul_left _ (show 0 < r by linarith)
  have t₁ := mul_le_mul_of_nonneg_left l (show 0 ≤ (3:ℝ)^n*r by positivity)
  have t₂ := mul_le_mul_of_nonneg_right rp (show 0 ≤ 16^n*pick (signal x s m) n by positivity)
  linarith only [t,t₁,t₂]

def Whole (x : Signal) := ∀ i, ∃ z : ℤ, x i=z
theorem Whole.delay (h : Whole x) : Whole (turn x) := fun i ↦ h (i+1)
theorem Whole.invert (h : Whole x) : Whole (decay x) := by
  intro i
  obtain ⟨u,p⟩ := h i
  obtain ⟨v,q⟩ := h (i+1)
  exact ⟨u-v,by rw [decay,p,q,Int.cast_sub]⟩
theorem Whole.twist (h : Whole x) : Whole (left x) := by
  intro i
  obtain ⟨u,p⟩ := h i
  obtain ⟨v,q⟩ := h (i+1)
  exact ⟨2*v-u,by rw [left,p,q];push_cast;rfl⟩

theorem Whole.estimate (h : Whole x) (n : ℕ) : Whole (block^[n] x) := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact ih.delay.delay.delay.delay.invert.invert.invert.invert.twist.twist

end
end A366724.Sun
#print axioms A366724.Sun.compare
#print axioms A366724.Sun.Whole.estimate
