import TwoPrime
namespace A366724.Fiber
variable {b c f g t p q i j m n : ℕ}

theorem compress (f0 : 0 < f) (g0 : 0 < g) (m0 : 0 < m)
    (fb : f ∣ b) (gb : g ∣ b) (small : f.gcd g ≤ 82)
    (s : f.gcd (p^i) ≤ 82) (u : g.gcd (p^i) ≤ 82) (h : b ∣ p^i*m) :
    f*g ≤ 10^6*m := by
  have a := absorb (fb.trans h)
  have c := absorb (gb.trans h)
  have e : f ∣ f.gcd (p^i)*g.gcd (p^i)*m := by
    rw [mul_comm (f.gcd _),mul_assoc]
    exact a.trans (dvd_mul_left _ _)
  have d : g ∣ f.gcd (p^i)*g.gcd (p^i)*m := by
    rw [mul_assoc]
    exact c.trans (dvd_mul_left _ _)
  have u1 := Nat.gcd_pos_of_pos_left (p^i) f0
  have u2 := Nat.gcd_pos_of_pos_left (p^i) g0
  have z := Nat.le_of_dvd (by positivity) (Nat.lcm_dvd e d)
  rw [← Nat.gcd_mul_lcm]
  refine (Nat.mul_le_mul small (z.trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul s u)))).trans ?_
  rw [← mul_assoc]
  exact Nat.mul_le_mul_right m (by decide)

theorem two_chunks (high : 10^9990 < b) (mpos : 0 < m) (f0 : 0 < f) (g0 : 0 < g)
    (fb : f ∣ b) (gb : g ∣ b) (low₁ : b^5 < f^22) (low₂ : b^5 < g^22)
    (small : f.gcd g ≤ 82) (s : f.gcd (p^i) ≤ 82) (u : g.gcd (p^i) ≤ 82)
    (h : b ∣ p^i*m) : b^4 < m^9 := by
  have bp : 0 < b := lt_trans (by positivity) high
  have z := compress f0 g0 mpos fb gb small s u h
  have a := Nat.mul_lt_mul_of_pos_right low₁ (pow_pos bp 5)
  have d := Nat.mul_le_mul_left (f^22) low₂.le
  have e := (a.trans_le d).trans_le (show f^22*g^22 ≤ (10^6*m)^22 by
    rw [← mul_pow]; exact Nat.pow_le_pow_left z _)
  by_contra! bad
  rw [← pow_add, mul_pow] at e
  have t := Nat.pow_lt_pow_left e (by decide : 9 ≠ 0)
  rw [mul_pow,← pow_mul b,← pow_mul m,show 22*9=9*22 by decide,pow_mul m] at t
  have cap : (((10:ℕ)^6)^22)^9 < b^2 :=
    (by decide +kernel : (((10:ℕ)^6)^22)^9 ≤ (10^9990)^2).trans_lt
      (Nat.pow_lt_pow_left high (by decide))
  have eq : b^2*(b^4)^22=b^((5+5)*9) := by rw [← pow_mul,← pow_add]
  exact t.not_ge (le_trans (Nat.mul_le_mul cap.le (Nat.pow_le_pow_left bad 22)) eq.le)

theorem Split.one (q0 : Split b f g t) (high : 10^9990 < b)
    (hp : p.Prime) (mpos : 0 < m) (h : b ∣ p^i*m) : b^4 < m^9 := by
  have bp : 1 < b := lt_trans (by decide +kernel : (1:ℕ) < 10^9990) high
  have fp := Nat.pos_of_dvd_of_pos q0.fb (by omega)
  have gp := Nat.pos_of_dvd_of_pos q0.gb (by omega)
  have tp := Nat.pos_of_dvd_of_pos q0.tb (by omega)
  have fg : f.gcd g ≤ 82 := (Nat.le_of_dvd (by decide) q0.fg).trans (by decide)
  have ft : f.gcd t ≤ 82 := (Nat.le_of_dvd (by decide) q0.ft).trans (by decide)
  have gt : g.gcd t ≤ 82 := Nat.le_of_dvd (by decide) q0.gt
  have a := small_share (i:=i) hp fp fg
  have c := small_share (i:=i) hp fp ft
  have d := small_share (i:=i) hp gp gt
  have choices :
      (f.gcd (p^i) ≤ 82 ∧ g.gcd (p^i) ≤ 82) ∨
      (f.gcd (p^i) ≤ 82 ∧ t.gcd (p^i) ≤ 82) ∨
      (g.gcd (p^i) ≤ 82 ∧ t.gcd (p^i) ≤ 82) := by omega
  have th : b^5 < t^22 :=
    (Nat.pow_le_pow_right bp.le (show 5 ≤ 10 by omega)).trans_lt (q0.heavy bp)
  rcases choices with e|e|e
  · exact two_chunks high mpos fp gp q0.fb q0.gb q0.bf.1 q0.bg.1 fg e.1 e.2 h
  · exact two_chunks high mpos fp tp q0.fb q0.tb q0.bf.1 th ft e.1 e.2 h
  exact two_chunks high mpos gp tp q0.gb q0.tb q0.bg.1 th gt e.1 e.2 h

theorem one_large (hb : 10 ≤ b) (odd : Y b%2=1)
    (hp : p.Prime) (mpos : 0 < m) (h : b ∣ p^i*m) (small : m^9 ≤ b^4) :
    24+poly (Y b/2) ≠ 2*poly b := by
  intro bad
  have a := candidate hb odd bad
  exact small.not_gt ((factorization a).one a.large hp mpos h)

end A366724.Fiber
#check @A366724.Fiber.one_large
#print axioms A366724.Fiber.one_large
