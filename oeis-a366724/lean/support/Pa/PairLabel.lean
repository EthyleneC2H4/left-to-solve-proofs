import PairCancel

namespace A366724.Pair
variable {u v n p q i j : ℕ}

theorem Size.limit (s : Size u v) : 0 < D u v ∧ D u v < 2^24 := by
  have a : 0 < amount u v := by
    have := s.pos
    unfold amount
    positivity
  have b := s.low
  have c := s.comp
  have d : v ≤ 206 := by omega
  have w := Nat.mul_le_mul (Nat.mul_le_mul b (Nat.add_le_add d b))
    (Nat.add_le_add (Nat.mul_le_mul_left 2 b) d)
  have y : amount u v < 2^24 := by
    unfold amount
    rw [add_comm v (2*u)]
    exact w.trans_lt (by decide)
  exact ⟨Nat.div_pos (Nat.le_of_dvd a (Nat.gcd_dvd_left _ _)) (fine_pos s.vp),
    (Nat.div_le_self _ _).trans_lt y⟩

def rest (n : ℕ) := n / n.gcd (n.minFac^24)
def label (n : ℕ) := (n.minFac,(rest n).minFac)

theorem truncate (hp : p.Prime) (_a : 0 < n) (b : n < 2^24)
    (w : n ∣ p^i) : n ∣ p^24 := by
  obtain ⟨k,_,rfl⟩ := (Nat.dvd_prime_pow hp).mp w
  have t : k ≤ 24 := by
    by_contra! l
    exact b.not_ge ((Nat.pow_le_pow_left hp.two_le 24).trans (Nat.pow_le_pow_right hp.pos l.le))
  exact pow_dvd_pow _ t

theorem choose (_hn : n ≠ 1) (b : n < 2^24) (hp : p.Prime) (hq : q.Prime)
    (h : n ∣ p^i*q^j) (e : n.minFac=p) :
    rest n ∣ (rest n).minFac^24 ∧ ((rest n).minFac=1 ∨ (rest n).minFac=q) := by
  have np : 0 < n := Nat.pos_of_dvd_of_pos h
    (Nat.mul_pos (pow_pos hp.pos _) (pow_pos hq.pos _))
  have w : rest n ∣ q^j := by
    have g : n.gcd (p^i) ∣ n.gcd (p^24) :=
      Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
        (truncate hp (Nat.gcd_pos_of_pos_left _ np)
          ((Nat.gcd_le_left _ np).trans_lt b) (Nat.gcd_dvd_right _ _))
    have z : n ∣ n.gcd (p^i)*q^j := dvd_gcd_mul_of_dvd_mul h
    rw [rest,e]
    apply Nat.dvd_of_mul_dvd_mul_left (Nat.gcd_pos_of_pos_left (p^24) np)
    rw [Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)]
    exact z.trans (mul_dvd_mul g (dvd_refl _))
  by_cases r : rest n=1
  · simp [r]
  have k := Nat.minFac_prime r
  have l : (rest n).minFac=q := (Nat.prime_dvd_prime_iff_eq k hq).mp
    (k.dvd_of_dvd_pow ((Nat.minFac_dvd _).trans w))
  refine ⟨?_,.inr l⟩
  rw [l]
  exact truncate hq (Nat.pos_of_dvd_of_pos w (pow_pos hq.pos _))
    ((Nat.div_le_self _ _).trans_lt b) w

theorem classify (hp : p.Prime) (hq : q.Prime) (s : Size u v)
    (w : D u v ∣ p^i*q^j) (h : D u v ≠ 1) :
    rest (D u v) ∣ (rest (D u v)).minFac^24 ∧
      (label (D u v)=(p,1) ∨ label (D u v)=(q,1) ∨
       label (D u v)=(p,q) ∨ label (D u v)=(q,p)) := by
  have k := Nat.minFac_prime h
  rcases k.dvd_mul.mp ((Nat.minFac_dvd _).trans w) with t|t
  · have e := (Nat.prime_dvd_prime_iff_eq k hp).mp (k.dvd_of_dvd_pow t)
    obtain ⟨x,y⟩ := choose h s.limit.2 hp hq w e
    refine ⟨x,?_⟩
    rcases y with z|z
    · exact .inl (Prod.ext e z)
    exact .inr (.inr (.inl (Prod.ext e z)))
  have e := (Nat.prime_dvd_prime_iff_eq k hq).mp (k.dvd_of_dvd_pow t)
  rw [mul_comm] at w
  obtain ⟨x,y⟩ := choose h s.limit.2 hq hp w e
  refine ⟨x,?_⟩
  rcases y with z|z
  · exact .inr (.inl (Prod.ext e z))
  exact .inr (.inr (.inr (Prod.ext e z)))

end A366724.Pair
#print axioms A366724.Pair.classify
