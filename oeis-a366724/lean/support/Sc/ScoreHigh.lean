import ScoreLow
namespace A366724.Fiber
variable {b c x y t : ℕ}

theorem merge (h : x.gcd y ≤ t) : x*y ≤ t*x.lcm y := by
  rw [← Nat.gcd_mul_lcm]
  exact Nat.mul_le_mul_right _ h

theorem root_both (h : Candidate b c) : b^2 ≤
    b.gcd (c+1)*b.gcd (c+6)*crossing b c := by
  have e := h.zero
  unfold Equation rhs at e
  have xy : (c+1)*(c+6) ∣ b*(partB b).natAbs := by
    have t : ((c:ℤ)+1)*(c+6:ℤ) ∣ (b:ℤ)*partB b := by
      refine ⟨(c:ℤ)^2-5*c+16,?_⟩
      unfold partB
      linear_combination -e
    rw [← Nat.cast_add_one,← show (((c+6:ℕ):ℤ))=(c:ℤ)+6 by push_cast;rfl] at t
    simpa only [Int.natAbs_natCast,Int.natAbs_mul] using Int.natAbs_dvd_natAbs.mpr t
  have d : (c+1)*(c+6) ∣ (b.gcd (c+1)*b.gcd (c+6))*crossing b c := by
    let a := (c+1)*(c+6)
    have f : a ∣ a.gcd b*crossing b c :=
      (Nat.dvd_gcd (dvd_refl _) xy).trans (gcd_mul_dvd_mul_gcd a b _)
    have g : a.gcd b ∣ b.gcd (c+1)*b.gcd (c+6) := by
      rw [Nat.gcd_comm]
      exact gcd_mul_dvd_mul_gcd _ _ _
    exact f.trans (mul_dvd_mul g (dvd_refl _))
  have q := h.growth
  have b0 : 0 < b := by omega
  have gp := Nat.gcd_pos_of_pos_left (c+1) b0
  have hp := Nat.gcd_pos_of_pos_left (c+6) b0
  have tp : 0 < crossing b c := Nat.gcd_pos_of_pos_left _ (by positivity)
  have low : b*b ≤ (c+1)*(c+6) := Nat.mul_le_mul (by omega) (by omega)
  rw [sq]
  exact low.trans (Nat.le_of_dvd (by positivity) d)

theorem volume (h : Candidate b c) : b^16 < (crossing b c)^11 := by
  have f := (first h).2
  have g := (second h).2
  have u := Nat.pow_le_pow_left (root_both h) 22
  rw [mul_pow,mul_pow,← pow_mul b] at u
  have bp : 0 < b := lt_trans (by positivity) h.large
  have live : 0 < crossing b c := Nat.gcd_pos_of_pos_left _ (by positivity)
  have m := Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_right f
    (pow_pos (Nat.gcd_pos_of_pos_left (c+6) bp) 22)) (pow_pos live 22)
  have q := Nat.mul_le_mul_right (crossing b c ^ 22) (Nat.mul_le_mul_left (b^6) g.le)
  have z := (u.trans_lt m).trans_le q
  rw [← pow_add,show (2:ℕ)*22=(6+6)+(16*2) by decide,pow_add _ (6+6)] at z
  by_contra! bad
  have t := Nat.pow_le_pow_left bad 2
  rw [← pow_mul,← pow_mul b] at t
  exact z.not_ge (Nat.mul_le_mul_left _ t)

theorem compound (h : Candidate b c) : b^2*crossing b c ≤ 10^96*score b c := by
  let A := b.gcd (c+1)
  let B := b.gcd (c+6)
  have bp : 0 < b := lt_trans (by positivity) h.large
  have ap : 0 < A := Nat.gcd_pos_of_pos_left _ bp
  have cp : 0 < B := Nat.gcd_pos_of_pos_left _ bp
  have h1 := (rawA_box h).1
  have h2 : b ≤ rawB b c := by unfold rawB;omega
  have vp := Nat.gcd_pos_of_pos_left (quadA b).natAbs (bp.trans_le h1)
  have wp := Nat.gcd_pos_of_pos_left (quadB b).natAbs (bp.trans_le h2)
  have p1 : b ≤ (110^2*4)*A^2*firstPart b c :=
    h1.trans (Nat.le_of_dvd (by unfold firstPart;positivity)
      (strip_square (tangentA h) (touchA h)))
  have p2 : b ≤ (410^2*164)*B^2*lastPart b c :=
    h2.trans (Nat.le_of_dvd (by unfold lastPart;positivity)
      (strip_square (tangentB h) (touchB b c)))
  have ga : (A^2).gcd (B^2) ∣ (5^2)^2 := by
    have fg : A.gcd B ∣ 5 := (pair h).2.2.2.2
    have t : A.gcd (B^2) ∣ 5^2 :=
      gcd_pow_right_dvd_pow_gcd.trans (pow_dvd_pow_of_dvd fg _)
    exact gcd_pow_left_dvd_pow_gcd.trans (pow_dvd_pow_of_dvd t _)
  have left : A^2*B^2 ≤ (5^2)^2*axis b c := by
    unfold axis sqLeft sqRight
    rw [Nat.gcd_eq_left (sqA h),Nat.gcd_eq_left (sqB h)]
    exact merge (Nat.le_of_dvd (by decide) ga)
  have right : firstPart b c*lastPart b c ≤ 82*154698975*side b c :=
    merge (Nat.le_of_dvd (by decide) (meet h))
  have mid := merge (between_two b c)
  have end0 := merge (outer_gcd b c)
  have t : b^2 ≤ (110^2*4)*(410^2*164)*((5^2)^2*(82*154698975))*(10^24)*
      (axis b c).lcm (side b c) := by
    linarith only [Nat.mul_le_mul p1 p2,Nat.mul_le_mul left right,mid]
  have z := Nat.mul_le_mul_right (crossing b c) t
  unfold score
  change b^2*crossing b c ≤ 10^96*((axis b c).lcm (side b c)).lcm (crossing b c)
  linarith only [z,end0,Nat.zero_le (((axis b c).lcm (side b c)).lcm (crossing b c))]

theorem large_score (h : Candidate b c) : b^10 < (score b c)^3 := by
  have bp : 0 < b := lt_trans (by positivity) h.large
  have t := Nat.pow_le_pow_left (compound h) 11
  rw [mul_pow,mul_pow,← pow_mul b] at t
  have m := (Nat.mul_lt_mul_of_pos_left (volume h) (pow_pos bp (2*11))).trans_le t
  rw [← pow_add] at m
  have q := Nat.pow_lt_pow_left m (by decide : 3 ≠ 0)
  rw [mul_pow,← pow_mul b,swap_power (score b c) 11 3] at q
  by_contra! bad
  have cp : (((10:ℕ)^96)^11)^3 < b := lt_trans
    (by decide +kernel : (((10:ℕ)^96)^11)^3 < 10^9990) h.large
  have w := Nat.mul_le_mul cp.le (Nat.pow_le_pow_left bad 11)
  rw [← pow_mul b,← pow_succ'] at w
  exact q.not_ge (w.trans (Nat.pow_le_pow_right bp (by decide)))

end A366724.Fiber
#print axioms A366724.Fiber.large_score
