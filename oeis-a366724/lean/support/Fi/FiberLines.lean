import OnePower
namespace A366724.Fiber
variable {a b c s m u x g p n i : ℕ} {r : ℤ}

def partB (x : ℤ) := 2*(x^3+2*x^2-13*x+82)
def partC (a : ℕ) := other a (-(a:ℤ))

theorem product (hit : Candidate b c) (ha : a=1 ∨ a=6) :
    ((c:ℤ)+a)*other a c=(b:ℤ)*partB b := by
  have e := hit.zero
  unfold Equation rhs at e
  unfold other partB
  rcases ha with rfl|rfl <;> push_cast <;> linear_combination e

/-- A line through either rational point at b=0. The possible
overlap of the two factors is controlled by one fixed integer. -/
theorem line_common (hit : Candidate b c) (ha : a=1 ∨ a=6)
    (line : (x:ℤ)=(c:ℤ)+a+r*b) :
    let h := b.gcd (c+a)
    h ∣ x ∧ (h.gcd (x/h):ℤ) ∣ 164+r*partC a := by
  let h := b.gcd (c+a)
  have hp : 0 < h := Nat.gcd_pos_of_pos_left _ (lt_trans (by positivity) hit.large)
  have ha1 : h ∣ b := Nat.gcd_dvd_left _ _
  have ha2 : h ∣ c+a := Nat.gcd_dvd_right _ _
  have v : (h:ℤ) ∣ b := by exact_mod_cast ha1
  have w : (h:ℤ) ∣ (c:ℤ)+a := by exact_mod_cast ha2
  have t : h ∣ x := by
    apply Int.natCast_dvd_natCast.mp
    rw [line]
    exact dvd_add w (dvd_mul_of_dvd_right v _)
  refine ⟨t,?_⟩
  let d := h.gcd (x/h)
  have eq := Nat.gcd_eq_gcd_ab b (c+a)
  let A : ℤ := b.gcdA (c+a)
  let B : ℤ := b.gcdB (c+a)
  have be : (h:ℤ)=(b:ℤ)*A+((c:ℤ)+a)*B := by
    unfold h A B
    rw [Nat.cast_add] at eq
    exact eq
  have mul : (x:ℤ)=(h:ℤ)*(x/h:ℕ) := by exact_mod_cast (Nat.mul_div_cancel' t).symm
  have rel := product hit ha
  have exact_line : partB b+r*other a c = ((x/h:ℕ):ℤ)*(other a c*A+partB b*B) := by
    apply mul_left_cancel₀ (show (h:ℤ) ≠ 0 by omega)
    rw [← mul_assoc,← mul,line,be]
    linear_combination (r*B-A)*rel
  have dv : (d:ℤ) ∣ (x/h:ℕ) := by exact_mod_cast (Nat.gcd_dvd_right h (x/h))
  have dz : (d:ℤ) ∣ (h:ℤ) := by exact_mod_cast (Nat.gcd_dvd_left h (x/h))
  have z : (d:ℤ) ∣ partB b+r*other a c := by
    rw [exact_line];exact dvd_mul_of_dvd_left dv _
  have l : (d:ℤ) ∣ (b:ℤ)*(2*((b:ℤ)^2+2*b-13)) := dvd_mul_of_dvd_left (dz.trans v) _
  have q : (d:ℤ) ∣ r*(((c:ℤ)+a)*((c:ℤ)^2-5*c+16+(7-2*(a:ℤ))*(c-a-5:ℤ))) :=
    dvd_mul_of_dvd_right (dvd_mul_of_dvd_left (dz.trans w) _) _
  change (d:ℤ) ∣ 164+r*partC a
  rw [show 164+r*partC a=partB b+r*other a c
      - (b:ℤ)*(2*((b:ℤ)^2+2*b-13))
      - r*(((c:ℤ)+a)*((c:ℤ)^2-5*c+16+(7-2*(a:ℤ))*(c-a-5:ℤ))) by
        unfold partB partC other;ring]
  exact dvd_sub (dvd_sub z l) q

end A366724.Fiber
#print axioms A366724.Fiber.line_common
