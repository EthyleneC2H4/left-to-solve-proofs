import AxisLift
namespace A366724.PellPoint
variable {p m n : ℕ}

theorem integer_test : support n ↔ ∃ z w : ℤ, (n:ℤ) ∣ z^2-2 ∧ (n:ℤ) ∣ w^2-delta z := by
  constructor
  · rintro ⟨a,b,e,t⟩
    obtain ⟨z,rfl⟩ := ZMod.intCast_surjective a
    obtain ⟨w,rfl⟩ := ZMod.intCast_surjective b
    refine ⟨z,w,?_,?_⟩ <;> rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
    · push_cast
      exact sub_eq_zero.mpr e
    unfold delta
    push_cast
    exact sub_eq_zero.mpr t
  rintro ⟨z,w,e,t⟩
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd] at e t
  unfold delta at t
  push_cast at e t
  exact ⟨z,w,sub_eq_zero.mp e,sub_eq_zero.mp t⟩

theorem project (s : support n) (d : m ∣ n) : support m := by
  obtain ⟨z,w,e,t⟩ := integer_test.mp s
  have a : (m:ℤ) ∣ n := Nat.cast_dvd_cast d
  exact integer_test.mpr ⟨z,w,a.trans e,a.trans t⟩

theorem extend (hp : p.Prime) (h : p=7 ∨ p=71 ∨ p=29567) (r : p ∣ m) (s : support m) :
    support (p*m) := by
  obtain ⟨z,w,e,t⟩ := integer_test.mp s
  have a : (p:ℤ) ∣ m := Nat.cast_dvd_cast r
  have b := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (a.trans e)
  have c := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (a.trans t)
  unfold delta at c
  push_cast at b c
  have ok := smooth hp h (z:=(z:ZMod p)) (w:=(w:ZMod p)) (sub_eq_zero.mp b) (sub_eq_zero.mp c)
  obtain ⟨k,g⟩ := corr hp r e ok.1
  have q : (m:ℤ) ∣ w^2-delta (z+(m:ℤ)*k) := by
    rw [show w^2-delta (z+(m:ℤ)*k)=w^2-delta z+(m:ℤ)*(296831*k) by unfold delta;ring]
    exact dvd_add t (dvd_mul_right _ _)
  obtain ⟨l,u⟩ := corr hp r q ok.2
  exact integer_test.mpr ⟨z+m*k,w+m*l,g,u⟩

end A366724.PellPoint
#print axioms A366724.PellPoint.extend
#print axioms A366724.PellPoint.project
