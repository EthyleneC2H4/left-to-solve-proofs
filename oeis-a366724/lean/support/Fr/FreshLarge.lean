import FreshSym

namespace A366724.Fresh
open Contact Secant

variable {a m d p : ℕ}

theorem collision_of_small (h : Few p) (u : p.Prime) (w : p ∣ Z a m d) :
    p ∣ (m+d)*m*(m+d+m) := by
  let b := a+(m+d)
  let c := a+(m+d)+m
  obtain ⟨x,y⟩ := sym w
  have v := joins (x:=a+b+1) (y:=a+c+1) (z:=b+c+1) h u.pos x y
  rcases v with v|v|v
  · have k : p ∣ m := by
      have g := (Nat.modEq_iff_dvd' (show a+b+1 ≤ a+c+1 by unfold b c;omega)).mp v
      rwa [show a+c+1-(a+b+1)=m by unfold b c;omega] at g
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right k _) _
  · have k : p ∣ m+d := by
      have g := (Nat.modEq_iff_dvd' (show a+c+1 ≤ b+c+1 by unfold b;omega)).mp v
      rwa [show b+c+1-(a+c+1)=m+d by unfold b;omega] at g
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left k _) _
  have k := (Nat.modEq_iff_dvd' (show a+b+1 ≤ b+c+1 by unfold c;omega)).mp v
  rw [show b+c+1-(a+b+1)=m+d+m by unfold c;omega] at k
  exact dvd_mul_of_dvd_right k _

theorem strange (e : Hit a m d) (s : Squarefree (total a m d))
    (hp : p.Prime) (u : p ∣ Z a m d) : p ≠ 7 ∧ p ≠ 17 ∧ p ≠ 23 := by
  refine ⟨?_,?_,?_⟩
  · rintro rfl
    exact isolated e s hp (by decide) u (collision_of_small seven hp u)
  · rintro rfl
    exact isolated e s hp (by decide) u (collision_of_small seventeen hp u)
  rintro rfl
  exact isolated e s hp (by decide) u (collision_of_small twenty_three hp u)

theorem extra (e : Hit a m d) (s : Squarefree (total a m d)) :
    ∃ p : ℕ, p.Prime ∧ 19 ≤ p ∧ p ≠ 23 ∧ p ∣ Z a m d := by
  let k := (total a m d).gcd 4290
  let t := total a m d/k
  have g : k*t=total a m d := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have y : Squarefree (k*t) := by rwa [g]
  have z := secant_div a m d
  rw [relate,← g,← mul_assoc] at z
  have u : ¬ (Z a m d).Coprime t := by
    intro h
    have r : Z a m d ∣ 24*4290 := (h.dvd_of_dvd_mul_right z).trans
      (mul_dvd_mul (dvd_refl 24) (Nat.gcd_dvd_right _ _))
    have v := Nat.le_of_dvd (by decide) r
    have f := Solution.large e
    have b := Nat.le_mul_of_pos_right (3*(a+(m+d))) e.cp
    have c := Filters.beyond e
    omega
  obtain ⟨p,hp,v⟩ := Nat.exists_prime_and_dvd (show (Z a m d).gcd t ≠ 1 by
    exact fun l ↦ u (Nat.coprime_iff_gcd_eq_one.mpr l))
  have i := v.trans (Nat.gcd_dvd_left _ _)
  have j := v.trans (Nat.gcd_dvd_right _ _)
  obtain ⟨a7,a17,a23⟩ := strange e s hp i
  refine ⟨p,hp,?_,a23,i⟩
  by_contra! bad
  have test : ∀ n : Fin 19, n.val.Prime → n.val ≠ 7 → n.val ≠ 17 → n.val ∣ 4290 :=
    by decide +kernel
  have r : p ∣ k := Nat.dvd_gcd (j.trans ((dvd_mul_left _ _).trans (dvd_of_eq g)))
    (test ⟨_,bad⟩ hp a7 a17)
  exact unique y hp (mul_dvd_mul r j)

end A366724.Fresh
#print axioms A366724.Fresh.extra
