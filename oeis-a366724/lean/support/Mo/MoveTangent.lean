import MoveBase
namespace A366724.Moving
variable {a h u d g k w : ℕ}

theorem slope_size (ha : 1 ≤ a) : 0 < C a ∧ (C a).natAbs ≤ 82*a^3 := by
  have p : (1:ℤ) ≤ a := by omega
  have t : 0 < C a := by
    unfold C
    nlinarith only [p,mul_nonneg (sq_nonneg ((a:ℤ)-2)) (show 0 ≤ 4*(a:ℤ)+22 by omega)]
  refine ⟨t,?_⟩
  apply Int.ofNat_le.mp
  rw [Int.natAbs_of_nonneg t.le]
  push_cast
  unfold C
  nlinarith only [p, show (1:ℤ) ≤ (a:ℤ)^2 by nlinarith only [p],
    mul_nonneg (sq_nonneg (a:ℤ)) (sub_nonneg.mpr p)]

theorem tangent (e : Point a h u) (split : u+d=2*h)
    (gh : g ∣ h) (gu : g ∣ u) : g^2 ∣ d * (C a).natAbs := by
  have s : (u:ℤ)+d=2*h := by exact_mod_cast split
  have b : (g:ℤ)^2 ∣ (d:ℤ)*C a := by
    have l : (g:ℤ)^2 ∣ (u:ℤ)^2 := by exact_mod_cast pow_dvd_pow_of_dvd gu 2
    have r : (g:ℤ)^2 ∣ (h:ℤ)^2 := by exact_mod_cast pow_dvd_pow_of_dvd gh 2
    have v : (d:ℤ)*C a =
        (u:ℤ)^2*((u:ℤ)^2+A a*u+B a) - (h:ℤ)^2*(2*((h:ℤ)^2+A a*h+B a)) := by
      unfold Point R at e
      linear_combination C a*s - e
    rw [v]
    exact dvd_sub (dvd_mul_of_dvd_left l _) (dvd_mul_of_dvd_left r _)
  simpa only [Int.natAbs_pow,Int.natAbs_mul,Int.natAbs_natCast] using
    (Int.natAbs_dvd_natAbs.mpr b)

theorem upper (ha : 1 ≤ a) (hd : 1 ≤ d) (dh : d ≤ h) (e : Point a h u)
    (split : u+d=2*h) : (h.gcd u)^2 ≤ 82*a^3*h := by
  obtain ⟨p,t⟩ := slope_size ha
  have s := tangent e split (Nat.gcd_dvd_left h u) (Nat.gcd_dvd_right h u)
  exact (Nat.le_of_dvd (mul_pos hd (Int.natAbs_pos.mpr p.ne')) s).trans
    ((Nat.mul_le_mul dh t).trans_eq (mul_comm _ _))

theorem line_div {r s : ℤ} (e : Point a h u) (split : u+d=2*h)
    (gp : 0 < g) (ge : g=h.gcd u) (gw : g ∣ w)
    (line : (w:ℤ)=r*h+s*u) :
    g.gcd (w/g) ∣ ((r+2*s)*C a).natAbs := by
  let k := g.gcd (w/g)
  have kg : k ∣ g := Nat.gcd_dvd_left _ _
  have kw : g*k ∣ w := by
    have t := mul_dvd_mul (dvd_refl g) (Nat.gcd_dvd_right g (w/g))
    rwa [Nat.mul_div_cancel' gw] at t
  have t := tangent (g:=g) e split (ge ▸ Nat.gcd_dvd_left h u) (ge ▸ Nat.gcd_dvd_right h u)
  have z : g*k ∣ d*(C a).natAbs :=
    dvd_trans (by rw [sq]; exact mul_dvd_mul dvd_rfl kg : g*k ∣ g^2) t
  have z1 : ((g*k:ℕ):ℤ) ∣ (d:ℤ)*C a := Int.natAbs_dvd_natAbs.mp
    (by simpa only [Int.natAbs_natCast,Int.natAbs_mul] using z)
  have kw1 : ((g*k:ℕ):ℤ) ∣ (w:ℤ) := by exact_mod_cast kw
  have eq : (u:ℤ)+d=2*h := by exact_mod_cast split
  let T := (r+2*s)*C a
  have i : T*h=(w:ℤ)*C a + d*C a*s := by
    unfold T
    rw [line]
    linear_combination -s*C a*eq
  have j : T*u=(w:ℤ)*(2*C a) - d*C a*r := by
    unfold T
    rw [line]
    linear_combination r*C a*eq
  have v : g*k ∣ T.natAbs*h := by
    have e1 : ((g*k:ℕ):ℤ) ∣ T*h := i.symm ▸
      dvd_add (dvd_mul_of_dvd_left kw1 _) (dvd_mul_of_dvd_left z1 _)
    simpa only [Int.natAbs_mul,Int.natAbs_natCast] using (Int.natAbs_dvd_natAbs.mpr e1)
  have y : g*k ∣ T.natAbs*u := by
    have e2 : ((g*k:ℕ):ℤ) ∣ T*u := j.symm ▸
      dvd_sub (dvd_mul_of_dvd_left kw1 _) (dvd_mul_of_dvd_left z1 _)
    simpa only [Int.natAbs_mul,Int.natAbs_natCast] using (Int.natAbs_dvd_natAbs.mpr e2)
  have q := Nat.dvd_gcd v y
  rw [Nat.gcd_mul_left,← ge,mul_comm T.natAbs] at q
  exact Nat.dvd_of_mul_dvd_mul_left gp q

end A366724.Moving
#print axioms A366724.Moving.tangent
#print axioms A366724.Moving.line_div
