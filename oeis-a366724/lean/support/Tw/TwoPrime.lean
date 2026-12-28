import FiberFactors
import FiberRoot

namespace A366724.Fiber
variable {b c f g t p q i j m n : ℕ}

theorem small_share (hp : p.Prime) (fp : 0 < f) (low : f.gcd g ≤ 82) :
    f.gcd (p^i) ≤ 82 ∨ g.gcd (p^i) ≤ 82 := by
  obtain ⟨a,_,h⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right f (p^i))
  obtain ⟨z,_,e⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right g (p^i))
  have u := Nat.gcd_pos_of_pos_left g fp
  rcases le_total a z with l|l
  · left
    apply le_trans _ low
    apply Nat.le_of_dvd u
    have s : f.gcd (p^i) ∣ g.gcd (p^i) := by rw [h,e];exact Nat.pow_dvd_pow p l
    exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _) (s.trans (Nat.gcd_dvd_left _ _))
  right
  apply le_trans _ low
  apply Nat.le_of_dvd u
  have s : g.gcd (p^i) ∣ f.gcd (p^i) := by rw [h,e];exact Nat.pow_dvd_pow p l
  exact Nat.dvd_gcd (s.trans (Nat.gcd_dvd_left _ _)) (Nat.gcd_dvd_left _ _)

theorem cofactor (high : 10^9990 < b) (mpos : 0 < m)
    (fb : f ∣ b) (bound : b^5 < f^22)
    (small1 : f.gcd (p^i) ≤ 82) (small2 : f.gcd (q^j) ≤ 82)
    (h : b ∣ p^i*q^j*m) : b^2 < m^9 := by
  have bp : 0 < b := lt_trans (by positivity) high
  have fp := Nat.pos_of_dvd_of_pos fb bp
  have s := three_factors (fb.trans h)
  have u := Nat.gcd_pos_of_pos_left (p^i) fp
  have v := Nat.gcd_pos_of_pos_left (q^j) fp
  have w := Nat.gcd_pos_of_pos_left m fp
  have le : f ≤ 6724*m :=
    (Nat.le_of_dvd (by positivity) s).trans
      (Nat.mul_le_mul (Nat.mul_le_mul small1 small2) (Nat.gcd_le_right _ mpos))
  have bad := bound.trans_le (Nat.pow_le_pow_left le 22)
  rw [mul_pow] at bad
  by_contra! smaller
  have e := Nat.pow_lt_pow_left bad (by decide : 9 ≠ 0)
  rw [mul_pow,← pow_mul b,← pow_mul m,show 22*9=9*22 by decide,pow_mul m] at e
  have b0 : ((6724:ℕ)^22)^9 < b :=
    (by decide +kernel : ((6724:ℕ)^22)^9 ≤ 10^9990).trans_lt high
  have eq : b*(b^2)^22=b^(5*9) := by rw [← pow_mul,← pow_succ']
  exact e.not_ge (le_trans (Nat.mul_le_mul b0.le (Nat.pow_le_pow_left smaller 22)) eq.le)

theorem Split.powers (q0 : Split b f g t) (high : 10^9990 < b)
    (hp : p.Prime) (hq : q.Prime) (mpos : 0 < m)
    (h : b ∣ p^i*q^j*m) : b^2 < m^9 := by
  have bp : 1 < b := lt_trans (by decide +kernel : (1:ℕ) < 10^9990) high
  have fp := Nat.pos_of_dvd_of_pos q0.fb (by omega)
  have gp := Nat.pos_of_dvd_of_pos q0.gb (by omega)
  have fg : f.gcd g ≤ 82 := (Nat.le_of_dvd (by decide) q0.fg).trans (by decide)
  have ft : f.gcd t ≤ 82 := (Nat.le_of_dvd (by decide) q0.ft).trans (by decide)
  have gt : g.gcd t ≤ 82 := Nat.le_of_dvd (by decide) q0.gt
  have a := small_share (i:=i) hp fp fg
  have c := small_share (i:=i) hp fp ft
  have d := small_share (i:=i) hp gp gt
  have A := small_share (i:=j) hq fp fg
  have C := small_share (i:=j) hq fp ft
  have D := small_share (i:=j) hq gp gt
  have choices :
      (f.gcd (p^i) ≤ 82 ∧ f.gcd (q^j) ≤ 82) ∨
      (g.gcd (p^i) ≤ 82 ∧ g.gcd (q^j) ≤ 82) ∨
      (t.gcd (p^i) ≤ 82 ∧ t.gcd (q^j) ≤ 82) := by omega
  rcases choices with w|w|w
  · exact cofactor high mpos q0.fb q0.bf.1 w.1 w.2 h
  · exact cofactor high mpos q0.gb q0.bg.1 w.1 w.2 h
  have t0 := q0.heavy bp
  exact cofactor high mpos q0.tb
    ((Nat.pow_le_pow_right bp.le (show 5 ≤ 10 by omega)).trans_lt t0) w.1 w.2 h

theorem constrained (hb : 10 ≤ b) (odd : Y b%2=1) (eq : 24+poly (Y b/2)=2*poly b)
    (hp : p.Prime) (hq : q.Prime) (mpos : 0 < m)
    (h : b ∣ p^i*q^j*m) : b^2 < m^9 := by
  have a := candidate hb odd eq
  exact (factorization a).powers a.large hp hq mpos h

theorem large_primary_excluded (hb : 10 ≤ b) (odd : Y b%2=1)
    (hp : p.Prime) (hq : q.Prime)
    (mpos : 0 < m) (h : b ∣ p^i*q^j*m) (small : m^9 ≤ b^2) :
    24+poly (Y b/2) ≠ 2*poly b := by
  intro e
  exact small.not_gt (constrained hb odd e hp hq mpos h)

end A366724.Fiber
#check @A366724.Fiber.constrained
#check @A366724.Fiber.large_primary_excluded
#print axioms A366724.Fiber.constrained
#print axioms A366724.Fiber.large_primary_excluded
