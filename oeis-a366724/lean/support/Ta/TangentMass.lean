import Tangents
namespace A366724.Fiber
variable {b c t n j q g d : ℕ}

theorem touchA (h : Candidate b c) :
    (rawA b c).gcd b ∣ 110*b.gcd (c+1) := by
  let u := rawA b c
  have gb : u.gcd b ∣ b := Nat.gcd_dvd_right _ _
  have gu : u.gcd b ∣ u := Nat.gcd_dvd_left _ _
  have a : u.gcd b ∣ 164*b-u := Nat.dvd_sub (dvd_mul_of_dvd_right gb _) gu
  have s := (rawA_box h).2
  change (u:ℤ)=_ at s
  rw [show 164*b-u=110*(c+1) by omega] at a
  rw [← Nat.gcd_mul_left]
  exact Nat.dvd_gcd (dvd_mul_of_dvd_right gb _) a

theorem touchB (b c : ℕ) :
    (rawB b c).gcd b ∣ 410*b.gcd (c+6) := by
  have gb := Nat.gcd_dvd_right (rawB b c) b
  have gu := Nat.gcd_dvd_left (rawB b c) b
  have a := (Nat.dvd_add_right (dvd_mul_of_dvd_right gb 164)).mp gu
  rw [← Nat.gcd_mul_left]
  exact Nat.dvd_gcd (dvd_mul_of_dvd_right gb _) a

theorem strip_square (h : t ∣ b^2*(n*q)) (w : t.gcd b ∣ j*g) :
    t ∣ (j^2*n)*g^2*t.gcd q := by
  have u := absorb h
  have v : t.gcd (b^2) ∣ (t.gcd b)^2 := gcd_pow_right_dvd_pow_gcd
  have r := u.trans (mul_dvd_mul (v.trans (pow_dvd_pow_of_dvd w 2)) (dvd_refl (n*q)))
  rw [show (j*g)^2*(n*q)=q*((j^2*n)*g^2) by ring] at r
  rw [mul_comm]
  exact absorb r

theorem tangent_size (high : 10^9990 < b) (bt : b ≤ t) (up : g^22 < b^6)
    (cap : n ≤ 10^8) (h : t ∣ n*g^2*d) (pos : 0 < n) (gp : 0 < g) (dp : 0 < d) :
    b^4 < d^9 := by
  have bp : 0 < b := lt_trans (by positivity) high
  have le : b ≤ n*d*g^2 := by
    rw [mul_right_comm]
    exact bt.trans (Nat.le_of_dvd (by positivity) h)
  have low : b^5 < (n*d)^11 := by
    by_contra! bad
    have m := Nat.pow_le_pow_left le 11
    rw [mul_pow,← pow_mul g] at m
    have p := Nat.mul_lt_mul_of_pos_left up (pow_pos bp 5)
    rw [← pow_add] at p
    exact p.not_ge (m.trans (Nat.mul_le_mul_right _ bad))
  by_contra! bad
  rw [mul_pow] at low
  have z := Nat.pow_lt_pow_left low (by decide : 9 ≠ 0)
  rw [mul_pow,← pow_mul b,← pow_mul n,swap_power d 11 9] at z
  have y : n^(11*9) < b := (Nat.pow_le_pow_left cap (11*9)).trans_lt
    (lt_trans (by decide +kernel : ((10:ℕ)^8)^(11*9)<10^9990) high)
  have m := Nat.mul_le_mul y.le (Nat.pow_le_pow_left bad 11)
  rw [← pow_mul b,← pow_succ'] at m
  exact z.not_ge m

def firstPart (b c : ℕ) := (rawA b c).gcd (quadA b).natAbs
def lastPart (b c : ℕ) := (rawB b c).gcd (quadB b).natAbs

theorem masses (h : Candidate b c) :
    b^4 < (firstPart b c)^9 ∧ b^4 < (lastPart b c)^9 := by
  have bp := lt_trans (by positivity : 0 < (10:ℕ)^9990) h.large
  have l := (rawA_box h).1
  have r : b ≤ rawB b c := by unfold rawB;omega
  exact ⟨tangent_size h.large l (first h).2 (by decide : 110^2*4 ≤ 10^8)
      (strip_square (tangentA h) (touchA h)) (by decide)
      (Nat.gcd_pos_of_pos_left _ bp) (Nat.gcd_pos_of_pos_left _ (bp.trans_le l)),
    tangent_size h.large r (second h).2 (by decide : 410^2*164 ≤ 10^8)
      (strip_square (tangentB h) (touchB b c)) (by decide)
      (Nat.gcd_pos_of_pos_left _ bp) (Nat.gcd_pos_of_pos_left _ (bp.trans_le r))⟩
end A366724.Fiber
#print axioms A366724.Fiber.masses
