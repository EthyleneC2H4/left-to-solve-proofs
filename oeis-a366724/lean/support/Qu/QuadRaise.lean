import QuadResidual

namespace A366724.Planes
variable {n : ℕ} {i : Fin 5} {t l r u v : ℤ} {h : Fourth ℤ}

theorem Products.switch (z : Products h l r u v) : Products h r l v u := by
  refine ⟨by rw [add_comm,z.b],?_,?_,by rw [mul_comm v,z.e]⟩
  · rw [add_comm v,mul_comm r,z.c]
  rw [add_comm (r*u),z.d]

theorem forced (hn : 1 ≤ n) (z : Products h l r u v) (p : Good n (support i) h) :
    (u:F) ≠ 0 ∨ (v:F) ≠ 0 := by
  by_contra! bad
  have a := part hn p.small
  rw [← z.b,Int.cast_add,add_comm,add_eq_zero_iff_eq_neg] at a
  have b := congrArg (fun x : ℤ ↦ (x:F)) z.c
  push_cast at b
  rw [p.middle,bad.1,bad.2,a] at b
  apply units (q:=(l:F)) p.unit i
  linear_combination b

theorem split_at (z : Products h l r u v) (p : Good n t h) (f : (u:F) ≠ 0) :
    P n ∣ l ∧ P n ∣ r ∧ P n ∣ v := by
  have y : P n ∣ v := cancel f (by rw [← z.e];exact dvd_mul_of_dvd_right p.base _)
  have w : P n ∣ h.a*h.d := dvd_mul_of_dvd_right p.low _
  rw [z.d] at w
  have g := difference (dvd_mul_of_dvd_right y l) w
  have a : P n ∣ r := cancel f (by rwa [mul_comm])
  have b := p.small
  rw [← z.b,add_comm] at b
  exact ⟨difference a b,a,y⟩

theorem divisors (hn : 1 ≤ n) (z : Products h l r u v) (p : Good n (support i) h) :
    P n ∣ l ∧ P n ∣ r ∧ (P n ∣ u ∨ P n ∣ v) := by
  rcases forced hn z p with w|w
  · obtain ⟨a,b,c⟩ := split_at z p w
    exact ⟨a,b,.inr c⟩
  obtain ⟨a,b,c⟩ := split_at z.switch p w
  exact ⟨b,a,.inl c⟩

theorem improve (hn : 1 ≤ n) (z : Products h l r u v) (p : Good n t h)
    (f : (factor t:F)=0) (a : P n ∣ l) (b : P n ∣ r) (c : P n ∣ u ∨ P n ∣ v) :
    P (n+1) ∣ h.d ∧ P (n+1) ∣ h.e := by
  have y := congrArg (fun x : ℤ ↦ (x:F)) z.c
  push_cast at y
  rw [p.middle,f,part hn a] at y
  have x : (u:F)+v=0 := by
    apply (mul_eq_zero.mp (show (h.a:F)*(u+v)=0 by linear_combination -y)).resolve_left p.unit
  have w : (u:F)=0 ∧ (v:F)=0 := by
    rcases c with d|d
    · rw [part hn d,zero_add] at x
      exact ⟨part hn d,x⟩
    rw [part hn d,add_zero] at x
    exact ⟨x,part hn d⟩
  constructor
  · apply cancel p.unit
    rw [z.d]
    exact dvd_add (step_up a w.2) (step_up b w.1)
  apply cancel p.unit
  rw [z.e]
  exact c.elim (fun g ↦ step_up g w.2) (fun g ↦ by rw [mul_comm];exact step_up g w.1)

end A366724.Planes
#print axioms A366724.Planes.divisors
#print axioms A366724.Planes.improve
