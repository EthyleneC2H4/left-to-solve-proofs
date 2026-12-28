import FiberLines
namespace A366724.Fiber
variable {a b c f g z x m p i : ℕ} {r : ℤ}

theorem share (hp : p.Prime) (fp : 0 < f) (low : f.gcd g ≤ z) :
    f.gcd (p^i) ≤ z ∨ g.gcd (p^i) ≤ z := by
  obtain ⟨j,_,u⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right f (p^i))
  obtain ⟨k,_,v⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right g (p^i))
  have w := Nat.gcd_pos_of_pos_left g fp
  rcases le_total j k with l|l
  · left
    have s : f.gcd (p^i) ∣ g.gcd (p^i) := by rw [u,v];exact Nat.pow_dvd_pow p l
    exact (Nat.le_of_dvd w (Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
      (s.trans (Nat.gcd_dvd_left _ _)))).trans low
  right
  have s : g.gcd (p^i) ∣ f.gcd (p^i) := by rw [u,v];exact Nat.pow_dvd_pow p l
  exact (Nat.le_of_dvd w (Nat.dvd_gcd (s.trans (Nat.gcd_dvd_left _ _))
    (Nat.gcd_dvd_left _ _))).trans low

theorem cofactor_line (_bp : 0 < b) (_zp : 0 < z) (mp : 0 < m) (cap : z^198 ≤ b)
    (big : b^5 < f^22) (d : f ∣ p^i*m) (small : f.gcd (p^i) ≤ z) :
    b^2 < m^9 := by
  have t : f ≤ z*m := Nat.le_of_dvd
    (show 0 < f.gcd (p^i)*m by
      have pos : 0 < f := by
        by_contra! h
        rw [show f=0 by omega,zero_pow (by decide : 22 ≠ 0)] at big
        omega
      exact Nat.mul_pos (Nat.gcd_pos_of_pos_left _ pos) mp) (absorb d)
    |>.trans (Nat.mul_le_mul_right m small)
  have e := Nat.pow_lt_pow_left (big.trans_le (Nat.pow_le_pow_left t 22))
    (by decide : 9 ≠ 0)
  rw [mul_pow,mul_pow,← pow_mul b,← pow_mul z,swap_power m 22 9] at e
  by_contra! bad
  have u := Nat.mul_le_mul cap (Nat.pow_le_pow_left bad 22)
  rw [← pow_mul b,← pow_succ'] at u
  exact e.not_ge u

theorem line_part (h : Candidate b c) (ha : a=1 ∨ a=6)
    (line : (x:ℤ)=c+a+r*b) (lo : -1 ≤ r) :
    let g := b.gcd (c+a)
    g ∣ x ∧ b^5 < (x/g)^22 ∧
      (g.gcd (x/g):ℤ) ∣ 164+r*partC a := by
  have s := h.large
  have b0 : 10^40 < b := (by decide +kernel : (10:ℕ)^40 ≤ 10^9990).trans_lt s
  have grow : b ≤ 6*x := by
    have low := h.cone.cl
    unfold lft denom at low
    have v := mul_le_mul_of_nonneg_right lo (Int.natCast_nonneg b)
    norm_num at low
    omega
  have g := line_common h ha line
  have top : (b.gcd (c+a))^22 < b^6 := by
    rcases ha with rfl|rfl
    · exact (first h).2
    exact (second h).2
  refine ⟨g.1,?_,g.2⟩
  by_contra! bad
  have z := Nat.mul_le_mul top.le bad
  rw [← mul_pow,Nat.mul_div_cancel' g.1,← pow_add] at z
  have narrow : 6^22 < b^11 := by
    have p : 6^22 ≤ (10:ℕ)^40 := by decide
    exact (p.trans_lt b0).trans_le
      (Nat.le_self_pow (by decide : 11 ≠ 0) _)
  have t := Nat.pow_le_pow_left grow 22
  rw [mul_pow] at t
  have m := Nat.mul_lt_mul_of_pos_right narrow (pow_pos (by omega : 0 < b) (6+5))
  rw [← pow_add] at m
  exact m.not_ge (t.trans (Nat.mul_le_mul_left _ z))

theorem line_residue (h : Candidate b c) (ha : a=1 ∨ a=6)
    (line : (x:ℤ)=c+a+r*b) (lo : -1 ≤ r)
    (size : (164+r*partC a).natAbs^198 ≤ b) (hp : p.Prime) (mp : 0 < m)
    (d : x ∣ p^i*m) : b^2 < m^9 := by
  let z := (164+r*partC a).natAbs
  have pp : 0 < z := by
    unfold z
    rcases ha with rfl|rfl <;> norm_num [partC,other] <;> omega
  have bp : 0 < b := lt_trans (by positivity) h.large
  let f := b.gcd (c+a)
  have fp : 0 < f := Nat.gcd_pos_of_pos_left _ bp
  have low : b^5 < f^22 := by
    rcases ha with rfl|rfl
    · exact (first h).1
    exact (second h).1
  obtain ⟨w,l,div⟩ := line_part h ha line lo
  have s : f.gcd (x/f) ∣ z := by
    simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr div
  rcases share (i:=i) hp fp (Nat.le_of_dvd pp s) with left|right
  · exact cofactor_line bp pp mp size low (w.trans d) left
  exact cofactor_line bp pp mp size l ((Nat.div_dvd_of_dvd w).trans d) right

end A366724.Fiber
#print axioms A366724.Fiber.line_residue
