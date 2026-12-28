import MirrorFork
namespace A366724.Mirror
open A366724.Fiber
variable {b q t m : ℕ}

theorem transfer (s : Balanced b (b.gcd (b+q))) (e : t=q+2*b) :
    b^5 < (q.gcd t)^22 ∧ b^8 < (t/(q.gcd t))^11 := by
  let g := b.gcd (b+q)
  let d := q.gcd t
  have bp : 0 < b := by
    by_contra! a
    have h := s.2
    rw [show b=0 by omega,zero_pow (by decide : 6 ≠ 0)] at h
    omega
  have p : g ∣ b := Nat.gcd_dvd_left _ _
  have u : g ∣ b+q := Nat.gcd_dvd_right _ _
  have k : g ∣ q := (Nat.dvd_add_iff_right p).mpr u
  have gd : g ∣ d := Nat.dvd_gcd k (e.symm ▸ dvd_add k (dvd_mul_of_dvd_right p _))
  have f : d ∣ q := Nat.gcd_dvd_left _ _
  have a : d ∣ t := Nat.gcd_dvd_right _ _
  have l : d ∣ 2*b := (Nat.dvd_add_iff_right f).mpr (e ▸ a)
  have r : d ∣ 2*g := by
    unfold g
    rw [← Nat.gcd_mul_left,mul_add 2 b q]
    exact Nat.dvd_gcd l (dvd_add l (dvd_mul_of_dvd_right f _))
  have dp : 0 < d := Nat.gcd_pos_of_pos_right q (by omega)
  have gp : 0 < g := Nat.gcd_pos_of_pos_left _ bp
  refine ⟨s.1.trans_le (Nat.pow_le_pow_left (Nat.le_of_dvd dp gd) _),?_⟩
  have j := Nat.mul_le_mul_right (t/d) (Nat.le_of_dvd (by positivity) r)
  rw [Nat.mul_div_cancel' a,mul_assoc] at j
  have w : b ≤ g*(t/d) := by omega
  have z : 0 < t/d := Nat.pos_of_ne_zero fun h ↦ by rw [h,mul_zero] at w;omega
  have c := Nat.pow_le_pow_left w 22
  rw [mul_pow] at c
  have x := c.trans_lt (Nat.mul_lt_mul_of_pos_right s.2 (pow_pos z _))
  by_contra! h
  have n := Nat.mul_le_mul_left (b^6) (Nat.pow_le_pow_left h 2)
  rw [← pow_mul,← pow_mul,← pow_add] at n
  exact x.not_ge n

theorem sizes (h : Candidate b (b+m)) (e : t=m+2*b+1) :
    b^5 < (overlap1 m t)^22 ∧ b^8 < (piece1 m t)^11 ∧
    b^5 < (overlap6 m t)^22 ∧ b^8 < (piece6 m t)^11 := by
  have f := Fiber.first h
  have g := Fiber.second h
  rw [Nat.add_assoc] at f g
  have p := transfer f (show t=m+1+2*b by omega)
  exact ⟨p.1,p.2,transfer g (show t+5=m+6+2*b by omega)⟩

end A366724.Mirror
#print axioms A366724.Mirror.sizes
