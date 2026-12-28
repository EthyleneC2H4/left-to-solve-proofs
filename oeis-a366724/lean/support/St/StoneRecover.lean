import StonePrime
namespace A366724.Stone

variable {g x y z : ℤ}

theorem lift_bad (r : g ∣ 224443*(y-x)) (gx : g ∣ d x)
    (u : 224443 ∣ H x y) (v : 224443 ∣ V x y) : g ∣ y-x := by
  obtain ⟨w,t⟩ := diff u v
  by_cases q : (224443:ℤ) ∣ g
  · obtain ⟨k,rfl⟩ := q
    have s : ¬ (224443:ℤ) ∣ k := fun j ↦ once gx t
      (by rw [pow_two];exact mul_dvd_mul (dvd_refl _) j)
    have h : k ∣ y-x := (mul_dvd_mul_iff_left (by decide : (224443:ℤ) ≠ 0)).mp r
    exact (co pbig (k:=k) s).mul_dvd w h
  exact (co pbig (k:=g) q).symm.dvd_of_dvd_mul_left r

theorem remove (r : g ∣ 172372224*(y-x)) (gx : g ∣ d x)
    (u : g ∣ (y-x)*H x y) (v : g ∣ (y-x)*V x y) (odd : IsCoprime g (2:ℤ)) :
    g ∣ y-x := by
  have r₁ : g ∣ 3*(224443*(y-x)) := by
    apply (odd.pow_right (n:=8)).dvd_of_dvd_mul_left
    rwa [← mul_assoc (3:ℤ),← mul_assoc,show (2:ℤ)^8*(3*224443)=172372224 by decide]
  have r₂ : g ∣ 224443*(y-x) := by
    rcases p3 x y with i|i
    · exact drop r₁ (by rw [mul_assoc];exact dvd_mul_of_dvd_right u _) (co (by decide : Nat.Prime 3) i)
    exact drop r₁ (by rw [mul_assoc];exact dvd_mul_of_dvd_right v _) (co (by decide : Nat.Prime 3) i)
  by_cases b : (224443:ℤ) ∣ H x y
  · by_cases c : (224443:ℤ) ∣ V x y
    · exact lift_bad r₂ gx b c
    exact drop r₂ v (co pbig c)
  exact drop r₂ u (co pbig b)

theorem recover (gx : g ∣ d x) (gy : g ∣ d y) (w : g ∣ f y-f x)
    (odd : IsCoprime g (2:ℤ)) : g ∣ y-x := by
  have u : g ∣ (y-x)*H x y := by rw [H,← (split_formula x y).1];exact dvd_sub gy gx
  have v : g ∣ (y-x)*V x y := by
    rw [V,← (split_formula x y).2,show f y-y*d y-(f x-x*d x)=(f y-f x)-(y*d y-x*d x) by ring]
    exact dvd_sub w (dvd_sub (dvd_mul_of_dvd_right gy _) (dvd_mul_of_dvd_right gx _))
  apply remove _ gx u v odd
  let t := 29*(f x-x*d x+(f y-y*d y))+356165
  have eq : 172372224*(y-x)=((y-x)*V x y)*t-
      ((24389*y-968832)*d y-(24389*x-968832)*d x) := by
    rw [V,← (split_formula x y).2]
    unfold t
    have a := inverse x
    have b := inverse y
    dsimp only at a b
    linear_combination a-b
  rw [eq]
  exact dvd_sub (dvd_mul_of_dvd_left v _)
    (dvd_sub (dvd_mul_of_dvd_right gy _) (dvd_mul_of_dvd_right gx _))

theorem down (e : f x+f z=2*f y) (odd : IsCoprime g (2:ℤ))
    (a : g ∣ d x) (b : g ∣ d y) (c : g ∣ d z) : g ∣ y-x ∧ g ∣ z-y := by
  obtain ⟨v,w⟩ := critPair e a b c odd
  exact ⟨recover a b v odd,recover b c w odd⟩

end A366724.Stone
#print axioms A366724.Stone.down
