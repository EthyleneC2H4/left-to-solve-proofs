import AtlasDisc
namespace A366724.Atlas
variable {a g u v h l z : ℕ} {j k : ℤ}

theorem nat_abs {x : ℕ} {b : ℤ} (t : (x:ℤ) ∣ b) : x ∣ b.natAbs := by
  simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr t

theorem brace
    (g1 : g*u+g*v=h) (g2 : h+g*u=l) (c : v.Coprime u)
    (f : (v:ℤ)*k=g*(2*(u:ℤ)^2-(v:ℤ)^2)*j)
    (b : j=(h:ℤ)^2+h*l+(l:ℤ)^2+(4*(a:ℤ)+2)*(h+l)+(6*(a:ℤ)^2+6*a-13))
    (r : k=value a-(h:ℤ)*l*(4*a+2+h+l)) (p : (z:ℤ) ∣ j) :
    (u.gcd z)^2 ∣ (delta a).natAbs := by
  apply nat_abs
  rw [Nat.cast_pow]
  have w : IsCoprime (v:ℤ) u := by rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_natCast_natCast];exact c
  exact overlap_square (by exact_mod_cast g1) (by exact_mod_cast g2) w f b r
    (Int.ofNat_dvd.mpr (Nat.gcd_dvd_left _ _)) ((Int.ofNat_dvd.mpr (Nat.gcd_dvd_right _ _)).trans p)

theorem cross (g1 : g*u+g*v=h) (g2 : h+g*u=l)
    (f : (v:ℤ)*k=g*(2*(u:ℤ)^2-(v:ℤ)^2)*j)
    (r : k=value a-(h:ℤ)*l*(4*a+2+h+l)) (q : (z:ℤ) ∣ k) :
    g ∣ v*(value a).natAbs ∧ ((v+u)*(v+2*u)).gcd z ∣ (value a).natAbs := by
  have y : (g:ℤ)*((v:ℤ)+u)=h := by exact_mod_cast (by linarith only [g1] : g*(v+u)=h)
  have x : (g:ℤ)*((v:ℤ)+2*u)=l := by exact_mod_cast (by linarith only [g1,g2] : g*(v+2*u)=l)
  have a1 : (g:ℤ) ∣ (v:ℤ)*value a := by
    rw [show value a=k+(h:ℤ)*l*(4*a+2+h+l) by linarith only [r],mul_add,f]
    exact dvd_add (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
      (dvd_mul_of_dvd_right (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left ⟨_,y.symm⟩ _) _) _)
  have a2 := nat_abs a1
  rw [Int.natAbs_mul,Int.natAbs_natCast] at a2
  refine ⟨a2,nat_abs ?_⟩
  rw [show value a=k+(h:ℤ)*l*(4*a+2+h+l) by linarith only [r]]
  apply dvd_add ((Int.ofNat_dvd.mpr (Nat.gcd_dvd_right _ _)).trans q)
  apply dvd_mul_of_dvd_left
  apply dvd_trans (Int.ofNat_dvd.mpr (Nat.gcd_dvd_left _ _))
  refine ⟨(g:ℤ)^2,?_⟩
  push_cast
  rw [← x,← y]
  ring

theorem bounds (ha : 1 ≤ a) {s t : ℕ} (h : s ∣ (value a).natAbs)
    (b : t^2 ∣ (delta a).natAbs) :
    0 < (value a).natAbs ∧ (value a).natAbs ≤ 66*a^3 ∧ s ≤ 66*a^3 ∧ t ≤ 427*a^3 := by
  obtain ⟨f,g,c,d⟩ := positive a ha
  have e : 0 < (value a).natAbs := Int.natAbs_pos.mpr f.ne'
  have m : (value a).natAbs ≤ 66*a^3 := by
    apply Int.ofNat_le.mp
    rw [Int.natCast_natAbs,abs_of_pos f]
    exact_mod_cast c
  refine ⟨e,m,(Nat.le_of_dvd e h).trans m,?_⟩
  have r : (delta a).natAbs ≤ (427*a^3)^2 := by
    apply Int.ofNat_le.mp
    rw [Int.natCast_natAbs,abs_of_pos g]
    exact_mod_cast d
  by_contra! no
  exact (Nat.pow_lt_pow_left no (by decide : 2 ≠ 0)).not_ge
    ((Nat.le_of_dvd (Int.natAbs_pos.mpr g.ne') b).trans r)

end A366724.Atlas
#print axioms A366724.Atlas.brace
#print axioms A366724.Atlas.cross
#print axioms A366724.Atlas.bounds
