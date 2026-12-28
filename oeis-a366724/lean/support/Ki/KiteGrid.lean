import KiteBand

namespace A366724.Kite
open Finset
noncomputable section
variable {Z T M A B : ℕ}
def side (Z A : ℕ) := Z^14*A^2
def chip (Z A B : ℕ) := side Z B*side Z A/2097152
def jets (Z A B : ℕ) := 16*Z^25*(A*B)^2

theorem product (Z A B : ℕ) : side Z B*side Z A=Z^28*(A*B)^2 := by
  unfold side
  ring

theorem Bands.exact (s : Bands Z T M) (A B : ℕ) :
    side Z B*side Z A=2097152*chip Z A B := by
  have d : 2097152 ∣ side Z B*side Z A := by
    rw [product]
    apply dvd_mul_of_dvd_left
    have v : 2^21 ∣ Z^21 := pow_dvd_pow_of_dvd s.even _
    exact v.trans (pow_dvd_pow _ (by decide))
  exact (Nat.mul_div_cancel' d).symm

theorem Bands.area (s : Bands Z T M) (r : T*A*B ≤ 4*M) :
    Z^16*(A*B) ≤ 8*M := by
  rw [← s.half]
  linarith only [r]

theorem Bands.supply (s : Bands Z T M) (p : 0 < A) (q : 0 < B)
    (r : T*A*B ≤ 4*M) :
    Supply Z M (chip Z A B) (side Z B) (side Z A) := by
  refine ⟨s.big,s.scale,s.exact _ _,?_,Nat.le_mul_of_pos_right _ (pow_pos q _),
    Nat.le_mul_of_pos_right _ (pow_pos p _)⟩
  have k : A*B ≤ 8*Z^52 := by
    apply Nat.le_of_mul_le_mul_left _ (pow_pos (show 0 < Z by have := s.one;omega) 16)
    rw [mul_left_comm (Z^16) 8,← pow_add]
    exact (s.area r).trans (Nat.mul_le_mul_left 8 s.scale)
  have b : 8*Z^52 ≤ Z^53 := by
    rw [show 53=52+1 from rfl,pow_succ' Z 52]
    exact Nat.mul_le_mul_right _ (by have := s.big;omega)
  rw [product]
  apply (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (k.trans b) 2)).trans
  rw [← pow_mul,← pow_add]

theorem Bands.ample (s : Bands Z T M) {A : ℕ} (p : 0 < A) :
    Z^3+2 ≤ side Z A := by
  have e : Z^3 ≤ Z^13 := Nat.pow_le_pow_right s.one.le (by decide)
  unfold side
  apply le_trans _ (Nat.le_mul_of_pos_right _ (pow_pos p 2))
  rw [show 14=13+1 from rfl,pow_succ' Z 13]
  have z := Nat.mul_le_mul_right (Z^13) (show 3 ≤ Z by have := s.big;omega)
  have l : 1 ≤ Z^13 := one_le_pow₀ s.one.le
  omega

theorem Bands.total (s : Bands Z T M) (p : 0 < A) (q : 0 < B) :
    12*side Z B*side Z A < Z^3*jets Z A B := by
  rw [mul_assoc,product,jets,mul_assoc 16,mul_left_comm (Z^3) 16,← mul_assoc (Z^3),← pow_add]
  exact Nat.mul_lt_mul_of_pos_right (by decide)
    (mul_pos (pow_pos (by have := s.one;omega) _) (by positivity))

end
end A366724.Kite
#print axioms A366724.Kite.Bands.supply
#print axioms A366724.Kite.Bands.ample
#print axioms A366724.Kite.Bands.total
