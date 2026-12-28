import FreshBands

namespace A366724.Fresh
open Contact Secant

def Shape (m d f : ℕ) :=
  f=U m d ∨ f=V m d+U m d ∨ f=V m d+2*U m d

variable {a m d f : ℕ}

theorem ratio (e : Hit a m d) : 10*V m d < 43*U m d := by
  apply Nat.lt_of_mul_lt_mul_left
  exact (show common m d*(10*V m d) < common m d*(43*U m d) by
    rw [mul_left_comm,mul_left_comm (common m d) 43,(decomp m d).2.1,(decomp m d).1]
    exact e.right)

theorem part (e : Hit a m d) (h : Shape m d f) : f ∣ pack m d ∧ 0 < f := by
  have u := e.up
  unfold pack factor
  rw [one_mul]
  rcases h with rfl|rfl|rfl
  · exact ⟨(dvd_mul_right _ _).trans (dvd_mul_right _ _),u⟩
  · exact ⟨(dvd_mul_left _ _).trans (dvd_mul_right _ _),by omega⟩
  exact ⟨dvd_mul_left _ _,by omega⟩

theorem complete (c : Covers 1 10081) (e : Hit a m d) (h : Shape m d f)
    (df : f ∣ 10080) : ¬common m d*f ∣ 24*210*V m d := by
  intro y
  have up := e.up
  have vp := Solution.vp e
  have b := ratio e
  have fp := (part e h).2
  have f0 := Nat.le_of_dvd (by decide : 0 < 10080) df
  have q := c f fp (by omega) df
  apply banned e (by decide : 0 < 210) fp y
  rcases h with rfl|rfl|rfl
  · exact q.1 (V m d) vp (by omega)
  · have r := q.2.1 (U m d) up (by omega)
    simpa only [row,if_neg (by decide : ¬(1:ℕ)=0),mul_one,Nat.add_sub_cancel] using r
  have r := q.2.2 (U m d) up (by omega)
  simpa only [row,if_neg (by decide : ¬(2:ℕ)=0),mul_comm (U m d) 2,Nat.add_sub_cancel] using r

theorem new_factor (c : Covers 1 10081) (e : Hit a m d)
    (h : Shape m d f ∨ f=Z a m d) {n : ℕ}
    (s : Squarefree n) (u : total a m d ∣ 210*n) : ¬f.Coprime n := by
  intro t
  rcases h with v|rfl
  · obtain ⟨r,p⟩ := part e v
    obtain ⟨w,y⟩ := force e r p u s t
    exact complete c e v y w
  have g : Z a m d ∣ (24*210)*n := by
    rw [mul_assoc]
    have k := secant_div a m d
    rw [relate] at k
    exact k.trans (mul_dvd_mul (dvd_refl _) u)
  have l := Nat.le_of_dvd (by decide : 0 < 24*210) (t.dvd_of_dvd_mul_right g)
  have p := Nat.le_mul_of_pos_right (3*(a+(m+d))) e.cp
  have b := Solution.large e
  have y := Filters.beyond e
  omega

end A366724.Fresh
#print axioms A366724.Fresh.new_factor
