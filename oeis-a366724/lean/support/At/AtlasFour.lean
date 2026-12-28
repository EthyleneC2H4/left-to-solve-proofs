import AtlasAvoid
namespace A366724.Atlas

def tally (a b c d : ℕ) (i : Fin 4) := if i=0 then a else if i=1 then b else if i=2 then c else d

variable {u h l z p q r i j k w : ℕ}

theorem four (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (wp : 0 < w)
    (up : 0 < u) (h₁ : u ≤ h) (h₂ : h ≤ l) (zp : 0 < z)
    (a : u.Coprime h) (b : u.Coprime l) (c : h.Coprime l)
    (d : u*h*l*z ∣ p^i*q^j*r^k*w) :
    u ≤ u.gcd z*w ∨ u ≤ (h*l).gcd z*w ∨ z ≤ u.gcd z*(h*l).gcd z*w := by
  let f := tally u h l z
  let t := tally (z*(h*l)) (z*(u*l)) (z*(u*h)) (u*(h*l))
  have s : ∀ x, 0 < f x := by
    intro x
    fin_cases x <;> simp [f,tally] <;> omega
  have m : ∀ x y, x ≠ y → f x ∣ t y := by
    intro x y n
    fin_cases x <;> fin_cases y <;> simp [f,tally,t] at n ⊢ <;>
      first | exact dvd_mul_right _ _ | (apply dvd_mul_of_dvd_right; first | exact dvd_mul_right _ _ | exact dvd_mul_left _ _)
  have v : ∀ x, f x ∣ p^i*q^j*r^k*w := by
    intro x
    refine dvd_trans ?_ d
    fin_cases x <;> simp [f,tally]
    · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_right _ _) _) _
    · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_left _ _) _) _
    · exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _
  obtain ⟨x,e⟩ := avoid hp hq hr wp f t s m v
  have sub {n : ℕ} (dt : n ∣ h*l) : n.gcd z ≤ (h*l).gcd z :=
    Nat.le_of_dvd (Nat.gcd_pos_of_pos_right _ zp) (Nat.gcd_dvd_gcd_of_dvd_left z dt)
  fin_cases x
  · change u ≤ u.gcd (z*(h*l))*w at e
    rw [(a.mul_right b).symm.gcd_mul_right_cancel_right] at e
    exact .inl e
  · change h ≤ h.gcd (z*(u*l))*w at e
    rw [(a.symm.mul_right c).symm.gcd_mul_right_cancel_right] at e
    exact .inr (.inl (h₁.trans (e.trans (Nat.mul_le_mul_right _
      (sub (dvd_mul_right _ _))))))
  · change l ≤ l.gcd (z*(u*h))*w at e
    rw [(b.symm.mul_right c.symm).symm.gcd_mul_right_cancel_right] at e
    exact .inr (.inl ((h₁.trans h₂).trans (e.trans (Nat.mul_le_mul_right _
      (sub (dvd_mul_left _ _))))))
  change z ≤ z.gcd (u*(h*l))*w at e
  have g : z.gcd (u*(h*l)) ∣ z.gcd u*z.gcd (h*l) := gcd_mul_dvd_mul_gcd _ _ _
  rw [Nat.gcd_comm z u,Nat.gcd_comm z (h*l)] at g
  exact .inr (.inr (e.trans (Nat.mul_le_mul_right _ (Nat.le_of_dvd
    (Nat.mul_pos (Nat.gcd_pos_of_pos_right _ zp) (Nat.gcd_pos_of_pos_right _ zp)) g))))

end A366724.Atlas
#print axioms A366724.Atlas.four
