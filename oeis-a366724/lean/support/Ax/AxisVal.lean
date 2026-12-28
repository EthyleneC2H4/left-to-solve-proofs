import AxisPrime
namespace A366724.PellPoint
open A366724.Fiber
variable {p b c n : ℕ} {x y : ℤ}

theorem norm_divides (hp : p.Prime) (ht : inert p)
    (d : (p:ℤ) ∣ y^2-2*x^2) : (p:ℤ) ∣ x ∧ (p:ℤ) ∣ y := by
  let : Fact p.Prime := ⟨hp⟩
  have e := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr d
  push_cast at e
  rw [sub_eq_zero] at e
  have z : (x:ZMod p) = 0 := by
    by_contra hx
    apply ht ((y:ZMod p)/x)
    rw [div_pow, e, mul_div_cancel_right₀ _ (pow_ne_zero _ hx)]
  have g : (y:ZMod p) = 0 := by
    rw [z,show (0:ZMod p)^2=0 by norm_num,mul_zero] at e
    exact by_contra fun hn => pow_ne_zero 2 hn e
  exact ⟨(ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp z,
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp g⟩

theorem common_denom (h : Candidate b c)
    (s : (n:ℤ) ∣ power b) (t : (n:ℤ) ∣ power c) : n ∣ base := by
  have q : (n:ℤ) ∣ axis b c := by
    rw [← ellipse h]
    exact dvd_sub (t.pow (by decide : 2 ≠ 0)) (dvd_mul_of_dvd_right (s.pow (by decide : 2 ≠ 0)) _)
  have u : A (first b) = 9216*power b := by unfold A first center power;ring
  have v : B (first b) = 9216*power c + (axis b c:ℤ)*(2*second c+axis b c) := by
    have w : second c^2-66816=9216*power c := by unfold second center power;ring
    rw [← w,move h]
    unfold B
    ring
  apply Int.ofNat_dvd.mp
  rw [bezout (first b),u,v]
  have s' := dvd_mul_of_dvd_right s (9216:ℤ)
  exact dvd_add (dvd_mul_of_dvd_right
    (dvd_sub (dvd_add (dvd_mul_of_dvd_right t _) (dvd_mul_of_dvd_left q _))
      (dvd_mul_of_dvd_right s' _)) _) (dvd_mul_of_dvd_right s' _)

theorem norm_cube (hp : p.Prime) (ht : inert p)
    (d : (p:ℤ)^3 ∣ y^2-2*x^2) : (p:ℤ)^2 ∣ x ∧ (p:ℤ)^2 ∣ y := by
  obtain ⟨⟨r,hr⟩,⟨s,hs⟩⟩ := norm_divides hp ht ((dvd_pow_self _ (by decide : 3≠0)).trans d)
  rw [hr, hs, pow_succ _ 2,
    show ((p:ℤ)*s)^2-2*((p:ℤ)*r)^2=(p:ℤ)^2*(s^2-2*r^2) by ring,
    mul_dvd_mul_iff_left (pow_ne_zero _ (Int.natCast_ne_zero.mpr hp.ne_zero))] at d
  obtain ⟨f,g⟩ := norm_divides hp ht d
  rw [hr,hs,sq]
  exact ⟨mul_dvd_mul (dvd_refl _) f,mul_dvd_mul (dvd_refl _) g⟩

theorem exceptional_square (h : Candidate b c) (e : p=5 ∨ p=227) (d : p ∣ axis b c) :
    p^2 ∣ axis b c ∧ ¬p^3 ∣ axis b c := by
  have hp : p.Prime := by rcases e with (rfl|rfl) <;> norm_num
  have ht := exceptions e
  constructor
  · have a : (p:ℤ) ∣ axis b c := Nat.cast_dvd_cast d
    rw [← ellipse h] at a
    obtain ⟨s,t⟩ := norm_divides hp ht a
    apply Int.ofNat_dvd.mp
    rw [← ellipse h,Nat.cast_pow]
    exact dvd_sub (pow_dvd_pow_of_dvd t 2) (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd s 2) _)
  intro j
  have q : ((p^3:ℕ):ℤ) ∣ axis b c := Nat.cast_dvd_cast j
  rw [← ellipse h,Nat.cast_pow] at q
  obtain ⟨s,t⟩ := norm_cube hp ht q
  rw [← Nat.cast_pow] at s t
  have g := common_denom h s t
  rcases e with (rfl|rfl) <;> revert g <;> decide

end A366724.PellPoint
#print axioms A366724.PellPoint.common_denom
#print axioms A366724.PellPoint.exceptional_square
