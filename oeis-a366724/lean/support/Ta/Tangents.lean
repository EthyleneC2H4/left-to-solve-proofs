import FiberCriterion
namespace A366724.Fiber
variable {b c s n d u v t : ℕ}

def rawA (b c : ℕ) := 164*b-110*(c+1)
def rawB (b c : ℕ) := 164*b+410*(c+6)
def quadA (b : ℤ) := 13455463*b^2-48626490*b-13252525
def quadB (b : ℤ) := 617*b^2+810*b-16475

theorem rawA_box (h : Candidate b c) : b ≤ rawA b c ∧
    (rawA b c:ℤ) = 164*(b:ℤ)-110*((c:ℤ)+1) := by
  have z := h.cone.cr
  have p := h.growth.1
  unfold rgt denom at z
  norm_num at z p
  unfold rawA
  omega

theorem onsetA (h : Candidate b c) :
    (rawA b c:ℤ)=((c:ℤ)+1)^2*(((c:ℤ)+1)^2-2*((c:ℤ)+1)-13)
          +(b:ℤ)^2*(-2*(b:ℤ)^2-4*b+26) := by
  have e := h.zero
  unfold Equation rhs at e
  rw [(rawA_box h).2]
  linear_combination -e

theorem onsetB (h : Candidate b c) :
    (rawB b c:ℤ)=((c:ℤ)+6)^2*(((c:ℤ)+6)^2-22*((c:ℤ)+6)+167)
          +(b:ℤ)^2*(-2*(b:ℤ)^2-4*b+26) := by
  have e := h.zero
  unfold Equation rhs at e
  unfold rawB
  push_cast
  linear_combination -e

theorem square_of {a q : ℤ}
    (relation : (t:ℤ)=(s:ℤ)^2*a+(b:ℤ)^2*q) :
    (b.gcd s)^2 ∣ t := by
  have m : ((b.gcd s:ℕ):ℤ) ∣ (s:ℤ) := by exact_mod_cast Nat.gcd_dvd_right b s
  have l : ((b.gcd s:ℕ):ℤ) ∣ (b:ℤ) := by exact_mod_cast Nat.gcd_dvd_left b s
  apply Int.natCast_dvd_natCast.mp
  rw [Nat.cast_pow,relation]
  exact dvd_add (dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd m 2) _)
    (dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd l 2) _)

theorem sqA (h : Candidate b c) : (b.gcd (c+1))^2 ∣ rawA b c := by
  have e := onsetA h
  rw [show (c:ℤ)+1=((c+1:ℕ):ℤ) by push_cast;rfl] at e
  exact square_of e

theorem sqB (h : Candidate b c) : (b.gcd (c+6))^2 ∣ rawB b c := by
  have e := onsetB h
  rw [show (c:ℤ)+6=((c+6:ℕ):ℤ) by push_cast;rfl] at e
  exact square_of e

theorem tangentA (h : Candidate b c) : rawA b c ∣ b^2*(4*(quadA b).natAbs) := by
  have e := h.zero
  unfold Equation rhs at e
  let t : ℤ := c+1
  have f : (rawA b c:ℤ) ∣ (b:ℤ)^2*(4*quadA b) := by
    refine ⟨166375*t^3+248050*t^2*b-332750*t^2+369820*t*b^2-496100*t*b-2162875*t+
        551368*(b:ℤ)^3-739640*(b:ℤ)^2-3224650*b+18301250,?_⟩
    rw [(rawA_box h).2]
    unfold t quadA
    linear_combination 18301250*e
  have g := Int.natAbs_dvd_natAbs.mpr f
  simpa only [Int.natAbs_mul,Int.natAbs_pow,Int.natAbs_natCast,
    show (4:ℤ).natAbs=4 by decide] using g

theorem tangentB (h : Candidate b c) : rawB b c ∣ b^2*(164*(quadB b).natAbs) := by
  have e := h.zero
  unfold Equation rhs at e
  let t : ℤ := c+6
  have f : (rawB b c:ℤ) ∣ (b:ℤ)^2*(164*quadB b) := by
    refine ⟨125*t^3-50*t^2*b-2750*t^2+20*t*b^2+1100*t*b+20875*t-
      8*(b:ℤ)^3-440*(b:ℤ)^2-8350*b-51250,?_⟩
    unfold rawB t quadB
    push_cast
    linear_combination -51250*e
  have g := Int.natAbs_dvd_natAbs.mpr f
  simpa only [Int.natAbs_mul,Int.natAbs_pow,Int.natAbs_natCast,
    show (164:ℤ).natAbs=164 by decide] using g

end A366724.Fiber
#print axioms A366724.Fiber.sqA
#print axioms A366724.Fiber.sqB
#print axioms A366724.Fiber.tangentA
#print axioms A366724.Fiber.tangentB
