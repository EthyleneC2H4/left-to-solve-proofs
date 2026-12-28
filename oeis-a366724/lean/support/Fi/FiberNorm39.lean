import Mobile
namespace A366724.Fiber
variable {b c t u p i x m : ℕ}

/-- No prime factor of u can divide a value of X²+39. -/
def Avoid (u : ℕ) := ∀ z : ℕ, u.Coprime (z^2+39)

theorem Avoid.mul {v : ℕ} (a : Avoid u) (d : Avoid v) : Avoid (u*v) :=
  fun z ↦ (a z).mul_left (d z)

theorem Avoid.pow (a : Avoid u) (i : ℕ) : Avoid (u^i) :=
  fun z ↦ (a z).pow_left _

theorem avoid_test (hp : p.Prime)
    (check : ∀ z : Fin p, (z.val^2+39)%p ≠ 0) : Avoid p := by
  intro z
  apply hp.coprime_iff_not_dvd.mpr
  intro hz
  have h := Nat.mod_eq_zero_of_dvd hz
  apply check ⟨z%p,Nat.mod_lt _ hp.pos⟩
  change ((z%p)^2+39)%p=0
  simpa only [Nat.add_mod,Nat.pow_mod,Nat.mod_mod] using h

theorem example_set (n₁ n₂ n₃ n₄ : ℕ) : Avoid (7^n₁*17^n₂*19^n₃*23^n₄) := by
  have a := avoid_test (by decide : Nat.Prime 7) (by decide +kernel)
  have b := avoid_test (by decide : Nat.Prime 17) (by decide +kernel)
  have c := avoid_test (by decide : Nat.Prime 19) (by decide +kernel)
  have d := avoid_test (by decide : Nat.Prime 23) (by decide +kernel)
  exact (((a.pow _).mul (b.pow _)).mul (c.pow _)).mul (d.pow _)

theorem Candidate.growth (q : Candidate b c) : 10^40 < b ∧ b ≤ c := by
  have h : 10^40 < b := (by decide +kernel : (10:ℕ)^40 ≤ 10^9990).trans_lt q.large
  have e := q.cone.cl
  unfold lft denom at e
  norm_num at e
  exact ⟨h,by omega⟩

theorem norm_eq (q : Candidate b c) : (2*c-5)^2+39=4*quad c := by
  have g := q.growth
  have v : 2*c-5+5=2*c := by omega
  have f := congrArg (fun n : ℕ ↦ n^2) v
  change (2*c-5+5)^2=(2*c)^2 at f
  linarith only [f,v,q_formula c]

theorem Candidate.normFactor (h : Candidate b c) :
    ∃ t, t ∣ b ∧ b^10 < t^22 ∧ t ∣ (2*c-5)^2+39 := by
  have p := factorization h
  have z : 1 < b := (by decide +kernel : (1:ℕ)<10^9990).trans h.large
  refine ⟨b.gcd (quad c),p.tb,p.heavy z,?_⟩
  rw [norm_eq h]
  exact dvd_mul_of_dvd_right (Nat.gcd_dvd_right _ _) _

theorem Candidate.outside (h : Candidate b c)
    (a : Avoid u) (mp : 0 < m) (div : b ∣ u*m) : b^5 < m^11 := by
  obtain ⟨t,d,l,w⟩ := h.normFactor
  have cop := (Nat.Coprime.of_dvd_right w (a _)).symm
  have e := Nat.le_of_dvd mp (cop.dvd_of_dvd_mul_left (d.trans div))
  by_contra! bad
  have v := (Nat.pow_le_pow_left e 22).trans
    (show m^22 ≤ b^10 by
      have r := Nat.pow_le_pow_left bad 2
      rwa [← pow_mul, ← pow_mul] at r)
  exact l.not_ge v

theorem Candidate.inert_power (h : Candidate b c) (hp : Nat.Prime p)
    (absent : ¬p ∣ quad c) (p5 : ¬p ∣ 5) (div : p^i ∣ b) : (p^i)^11 < b^3 := by
  let f := b.gcd (c+1)
  let g := b.gcd (c+6)
  let t := b.gcd (quad c)
  have z := factorization h
  have bp : 0 < b := lt_trans (by positivity) h.large
  have f0 : 0 < f := Nat.gcd_pos_of_pos_left _ bp
  have g0 : 0 < g := Nat.gcd_pos_of_pos_left _ bp
  have fr : ¬p ∣ f ∨ ¬p ∣ g := by
    by_contra! bad
    exact p5 ((Nat.dvd_gcd bad.1 bad.2).trans z.fg)
  have tp : p.Coprime t := hp.coprime_iff_not_dvd.mpr
    (fun e ↦ absent (e.trans (Nat.gcd_dvd_right _ _)))
  have preg : p^i ∣ f*g := (tp.pow_left i).dvd_of_dvd_mul_right (div.trans z.div)
  have e : (p^i)^22 < b^6 := by
    rcases fr with a|a
    · have d := ((hp.coprime_iff_not_dvd.mpr a).pow_left i).dvd_of_dvd_mul_left preg
      exact (Nat.pow_le_pow_left (Nat.le_of_dvd g0 d) 22).trans_lt z.bg.2
    have d := ((hp.coprime_iff_not_dvd.mpr a).pow_left i).dvd_of_dvd_mul_right preg
    exact (Nat.pow_le_pow_left (Nat.le_of_dvd f0 d) 22).trans_lt z.bf.2
  by_contra! bad
  have v := Nat.pow_le_pow_left bad 2
  rw [← pow_mul,← pow_mul (p^i)] at v
  exact e.not_ge v

theorem forbidden_index (hb : 10 ≤ b) (odd : Y b%2=1)
    (a : Avoid u) (mp : 0 < m) (div : b ∣ u*m) (small : m^11 ≤ b^5) :
    24+poly (Y b/2) ≠ 2*poly b :=
  fun eq ↦ small.not_gt ((candidate hb odd eq).outside a mp div)

end A366724.Fiber
#check @A366724.Fiber.forbidden_index
#print axioms A366724.Fiber.forbidden_index
#print axioms A366724.Fiber.Candidate.inert_power
#print axioms A366724.Fiber.example_set
