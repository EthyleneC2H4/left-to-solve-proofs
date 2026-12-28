import FiberPair
namespace A366724.Fiber
variable {a b c d f g t u : ℕ}

def quad (c : ℕ) := c^2+16-5*c

theorem q_formula (c : ℕ) : quad c+5*c=c^2+16 := by
  apply Nat.sub_add_cancel
  nlinarith [sq_nonneg ((c:ℤ)-3)]

theorem divided (h : Candidate b c) : b ∣ (c+1)*(c+6)*quad c := by
  have e := h.zero
  unfold Equation rhs at e
  have v : (quad c:ℤ)=(c:ℤ)^2+16-5*c := by
    have t := Int.ofNat_inj.mpr (q_formula c)
    push_cast at t
    linarith only [t]
  have s : (b:ℤ) ∣ (c+1:ℤ)*(c+6:ℤ)*quad c := by
    refine ⟨2*((b:ℤ)^3+2*(b:ℤ)^2-13*b+82),?_⟩
    rw [v]
    linear_combination e
  exact_mod_cast s

theorem absorb (h : b ∣ f*g) : b ∣ b.gcd f*g := dvd_gcd_mul_of_dvd_mul h

theorem three_factors (h : b ∣ f*g*t) : b ∣ b.gcd f*b.gcd g*b.gcd t := by
  rw [mul_assoc] at h
  have a := absorb h
  rw [← mul_assoc,mul_comm (b.gcd f),mul_assoc] at a
  have x := absorb a
  rw [← mul_assoc,mul_comm _ t] at x
  have z := absorb x
  rw [show b.gcd t*(b.gcd g*b.gcd f)=b.gcd f*b.gcd g*b.gcd t by ring] at z
  exact z

theorem intersection (h : d ∣ c+a) (k : d ∣ quad c) :
    d ∣ a^2+5*a+16 := by
  have t : quad c + (c+a)*(a+5) = (c+a)*c+(a^2+5*a+16) := by
    linarith only [q_formula c]
  have f := dvd_add k (dvd_mul_of_dvd_left h (a+5))
  rw [t] at f
  exact (Nat.dvd_add_right (dvd_mul_of_dvd_left h c)).mp f

theorem joined (fb : f ∣ b) (gb : g ∣ b) (tb : t ∣ b)
    (s : f.gcd g ∣ 5) (u : f.gcd t ∣ 22) (v : g.gcd t ∣ 82) :
    f*g*t ∣ 9020*b := by
  have fg : f*g ∣ 5*b := by
    rw [← Nat.gcd_mul_lcm]
    exact mul_dvd_mul s (Nat.lcm_dvd fb gb)
  have z : (f*g).gcd t ∣ 22*82 := by
    rw [Nat.gcd_comm]
    rw [Nat.gcd_comm] at u v
    exact dvd_trans (show Nat.gcd t (f*g) ∣ t.gcd f*t.gcd g from gcd_mul_dvd_mul_gcd _ _ _)
      (mul_dvd_mul u v)
  have p := mul_dvd_mul z (Nat.lcm_dvd fg (dvd_mul_of_dvd_right tb 5))
  rwa [Nat.gcd_mul_lcm,← mul_assoc (22*82) 5,show (22:ℕ)*82*5=9020 by decide] at p

structure Split (b f g t : ℕ) : Prop where
  fb : f ∣ b
  gb : g ∣ b
  tb : t ∣ b
  div : b ∣ f*g*t
  mult : f*g*t ∣ 9020*b
  fg : f.gcd g ∣ 5
  ft : f.gcd t ∣ 22
  gt : g.gcd t ∣ 82
  bf : Balanced b f
  bg : Balanced b g

theorem factorization (h : Candidate b c) :
    Split b (b.gcd (c+1)) (b.gcd (c+6)) (b.gcd (quad c)) := by
  let f := b.gcd (c+1)
  let g := b.gcd (c+6)
  let t := b.gcd (quad c)
  have fb : f ∣ b := Nat.gcd_dvd_left _ _
  have gb : g ∣ b := Nat.gcd_dvd_left _ _
  have tb : t ∣ b := Nat.gcd_dvd_left _ _
  have fg : f.gcd g ∣ 5 := (pair h).2.2.2.2
  have ft : f.gcd t ∣ 22 := intersection (a:=1) (c:=c)
    ((Nat.gcd_dvd_left f t).trans (Nat.gcd_dvd_right _ _))
    ((Nat.gcd_dvd_right f t).trans (Nat.gcd_dvd_right _ _))
  have gt : g.gcd t ∣ 82 := intersection (a:=6) (c:=c)
    ((Nat.gcd_dvd_left g t).trans (Nat.gcd_dvd_right _ _))
    ((Nat.gcd_dvd_right g t).trans (Nat.gcd_dvd_right _ _))
  exact ⟨fb,gb,tb,three_factors (divided h),joined fb gb tb fg ft gt,fg,ft,gt,first h,second h⟩

theorem Split.heavy (q : Split b f g t) (bp : 1 < b) :
    b^10 < t^22 := by
  have b0 : 0 < b := by omega
  have f0 : 0 < f := Nat.pos_of_dvd_of_pos q.fb b0
  have g0 : 0 < g := Nat.pos_of_dvd_of_pos q.gb b0
  have t0 : 0 < t := Nat.pos_of_dvd_of_pos q.tb b0
  by_contra! bad
  have m := Nat.pow_le_pow_left (Nat.le_of_dvd (by positivity) q.div) 22
  rw [mul_pow,mul_pow] at m
  have lt := Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_right q.bf.2
    (pow_pos g0 22)) (pow_pos t0 22)
  have tail := Nat.mul_le_mul (Nat.mul_le_mul_left (b^6) q.bg.2.le) bad
  have r := lt_of_le_of_lt m (lt.trans_le tail)
  rw [← pow_add,← pow_add] at r
  exact (lt_irrefl _) r

end A366724.Fiber
#print axioms A366724.Fiber.factorization
#print axioms A366724.Fiber.Split.heavy
