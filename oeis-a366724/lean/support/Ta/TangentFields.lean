import TangentMass
namespace A366724.Fiber
variable {b c u p v m : ℕ}

def DiscA : ℤ := 3077810968896400
def DiscB : ℤ := 41316400

def NoRoot (u : ℕ) (D : ℤ) :=
  ∀ z : ℤ, u.Coprime ((z^2-D).natAbs)

theorem primaryA (b c : ℕ) :
    ((firstPart b c:ℕ):ℤ) ∣ (26910926*(b:ℤ)-48626490)^2-DiscA := by
  have e : firstPart b c ∣ (quadA b).natAbs := Nat.gcd_dvd_right _ _
  have d : ((firstPart b c:ℕ):ℤ) ∣ quadA b :=
    Int.dvd_natAbs.mp (by exact_mod_cast e)
  rw [show (26910926*(b:ℤ)-48626490)^2-DiscA=53821852*quadA b by
    unfold DiscA quadA;ring]
  exact dvd_mul_of_dvd_right d _

theorem primaryB (b c : ℕ) :
    ((lastPart b c:ℕ):ℤ) ∣ (1234*(b:ℤ)+810)^2-DiscB := by
  have e : lastPart b c ∣ (quadB b).natAbs := Nat.gcd_dvd_right _ _
  have d : ((lastPart b c:ℕ):ℤ) ∣ quadB b :=
    Int.dvd_natAbs.mp (by exact_mod_cast e)
  rw [show (1234*(b:ℤ)+810)^2-DiscB=2468*quadB b by
    unfold DiscB quadB;ring]
  exact dvd_mul_of_dvd_right d _

theorem commonA (b c : ℕ) : (firstPart b c).gcd b ∣ 13252525 := by
  let d := (firstPart b c).gcd b
  have v : d ∣ (quadA b).natAbs := (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_right _ _)
  have k : (d:ℤ) ∣ quadA b := Int.dvd_natAbs.mp (by exact_mod_cast v)
  have w : (d:ℤ) ∣ b := by exact_mod_cast (Nat.gcd_dvd_right (firstPart b c) b)
  have t : (d:ℤ) ∣ 13252525 := by
    rw [show (13252525:ℤ)= b*(13455463*(b:ℤ)-48626490)-quadA b by unfold quadA;ring]
    exact dvd_sub (dvd_mul_of_dvd_left w _) k
  exact_mod_cast t

theorem commonB (b c : ℕ) : (lastPart b c).gcd b ∣ 16475 := by
  let d := (lastPart b c).gcd b
  have v : d ∣ (quadB b).natAbs := (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_right _ _)
  have k : (d:ℤ) ∣ quadB b := Int.dvd_natAbs.mp (by exact_mod_cast v)
  have w : (d:ℤ) ∣ b := by exact_mod_cast (Nat.gcd_dvd_right (lastPart b c) b)
  have t : (d:ℤ) ∣ 16475 := by
    rw [show (16475:ℤ)= b*(617*(b:ℤ)+810)-quadB b by unfold quadB;ring]
    exact dvd_sub (dvd_mul_of_dvd_left w _) k
  exact_mod_cast t

theorem meet (h : Candidate b c) :
    (firstPart b c).gcd (lastPart b c) ∣ 82*154698975 := by
  let d := (firstPart b c).gcd (lastPart b c)
  have l : d ∣ rawA b c := (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_left _ _)
  have r : d ∣ rawB b c := (Nat.gcd_dvd_right _ _).trans (Nat.gcd_dvd_left _ _)
  have v : d ∣ (quadB b).natAbs := (Nat.gcd_dvd_right _ _).trans (Nat.gcd_dvd_right _ _)
  have k : (d:ℤ) ∣ quadB b := Int.dvd_natAbs.mp (by exact_mod_cast v)
  have a : (d:ℤ) ∣ rawA b c := by exact_mod_cast l
  have t : (d:ℤ) ∣ rawB b c := by exact_mod_cast r
  have f : (d:ℤ) ∣ 82*(104*(b:ℤ)+275) := by
    rw [show 82*(104*(b:ℤ)+275)=41*(rawA b c:ℤ)+11*rawB b c by
      rw [(rawA_box h).2];unfold rawB;push_cast;ring]
    exact dvd_add (dvd_mul_of_dvd_right a _) (dvd_mul_of_dvd_right t _)
  have y : (d:ℤ) ∣ 82*154698975 := by
    rw [show (82:ℤ)*154698975 =
        82*(104*(b:ℤ)+275)*(617*(104*(b:ℤ)-275)+810*104)-82*104^2*quadB b by
        unfold quadB;ring]
    exact dvd_sub (dvd_mul_of_dvd_left f _) (dvd_mul_of_dvd_right k _)
  exact_mod_cast y

theorem noA (h : Candidate b c) (hn : NoRoot u DiscA) (mp : 0 < m)
    (size : m^9 ≤ b^4) : ¬rawA b c ∣ u*m := by
  intro dv
  have q : firstPart b c ∣ ((26910926*(b:ℤ)-48626490)^2-DiscA).natAbs := by
    simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr (primaryA b c)
  have t : firstPart b c ∣ u*m := (Nat.gcd_dvd_left _ _).trans dv
  have e := (Nat.Coprime.of_dvd_right q (hn _)).symm.dvd_of_dvd_mul_left t
  exact (masses h).1.not_ge ((Nat.pow_le_pow_left (Nat.le_of_dvd mp e) 9).trans size)

theorem noB (h : Candidate b c) (hn : NoRoot u DiscB) (mp : 0 < m)
    (size : m^9 ≤ b^4) : ¬rawB b c ∣ u*m := by
  intro dv
  have q : lastPart b c ∣ ((1234*(b:ℤ)+810)^2-DiscB).natAbs := by
    simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr (primaryB b c)
  have t : lastPart b c ∣ u*m := (Nat.gcd_dvd_left _ _).trans dv
  have e := (Nat.Coprime.of_dvd_right q (hn _)).symm.dvd_of_dvd_mul_left t
  exact (masses h).2.not_ge ((Nat.pow_le_pow_left (Nat.le_of_dvd mp e) 9).trans size)

end A366724.Fiber
#print axioms A366724.Fiber.primaryA
#print axioms A366724.Fiber.primaryB
#print axioms A366724.Fiber.meet
#print axioms A366724.Fiber.noA
#print axioms A366724.Fiber.noB
