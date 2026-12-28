import LastJump
namespace A366724.Rigid
open Quartic
variable {v b d a x y z : ℕ}

def Easy (v b d : ℕ) : Prop :=
  (d=1 ∧ 5*v ≤ 2*b) ∨ (d=2 ∧ 5*v ≤ b) ∨ (d=3 ∧ 5*v ≤ b) ∨
   (d=4 ∧ 11*v ≤ b ∧ 65 ≤ b)

theorem error_one (hb : 58 ≤ b) (r : 5*v ≤ 2*b) :
    6*W v b ≤ 10*(b:ℤ)^3 := by
  have b0 : (0:ℤ) ≤ b := Int.natCast_nonneg b
  rcases le_or_gt (3*v) b with u|u
  · have a : 3*(v:ℤ) ≤ b := by omega
    have c : 20*((v:ℤ)+1) ≤ 8*b := by omega
    have t := mul_le_mul_of_nonneg_right (mul_le_mul a c (by positivity) b0) b0
    linarith only [t,upper_W v b,pow_nonneg b0 3]
  have a : 5*(v:ℤ) ≤ 2*b := by omega
  have c : 7*((v:ℤ)+1) ≤ 3*b := by omega
  have e : 5*(3*(b:ℤ)+2-2*v) ≤ 12*b := by omega
  have f : 0 ≤ 5*(3*(b:ℤ)+2-2*v) := by omega
  have t := mul_le_mul (mul_le_mul a c (by positivity) (by positivity)) e f (by positivity)
  unfold W
  linarith only [t,pow_nonneg b0 3]

theorem error_mid (hb : 58 ≤ b) (r : 5*v ≤ b) :
    10*W v b ≤ 6*(b:ℤ)^3 := by
  have u : 5*(v:ℤ) ≤ b := by omega
  have h : 4*((v:ℤ)+1) ≤ b := by omega
  have z := mul_le_mul_of_nonneg_right (mul_le_mul u h (by positivity)
    (Int.natCast_nonneg b)) (Int.natCast_nonneg b)
  linarith only [z,upper_W v b]

theorem error_last (hb : 65 ≤ b) (r : 11*v ≤ b) :
    8*W v b ≤ (b:ℤ)^3 := by
  have u : 11*(v:ℤ) ≤ b := by omega
  have h : 9*((v:ℤ)+1) ≤ b := by omega
  have z := mul_le_mul_of_nonneg_right (mul_le_mul u h (by positivity)
    (Int.natCast_nonneg b)) (Int.natCast_nonneg b)
  linarith only [z,upper_W v b,pow_nonneg (Int.natCast_nonneg b) 3]

theorem exclude_right (hb : 58 ≤ b) (e : Easy v b d) :
    2*(P b+W v b) < P (b+1-d)+P (b+d) := by
  have t : 5*v ≤ 2*b := by unfold Easy at e; omega
  have bound := error_one hb t
  have h : (58:ℤ) ≤ b := by omega
  have x := mul_le_mul_of_nonneg_right h (sq_nonneg (b:ℤ))
  have y := mul_le_mul_of_nonneg_right h (Int.natCast_nonneg b)
  unfold P
  rcases e with ⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_,_⟩ <;>
    rw [Nat.cast_sub (by omega)] <;> push_cast <;> linarith only [bound,h,x,y]

theorem exclude_left (hb : 58 ≤ b) (e : Easy v b d) :
    P (b-(d+1))+P (b+d)+2*W v b < 2*P b := by
  have h : (58:ℤ) ≤ b := by omega
  have x := mul_le_mul_of_nonneg_right h (sq_nonneg (b:ℤ))
  have y := mul_le_mul_of_nonneg_right h (Int.natCast_nonneg b)
  unfold P
  rcases e with ⟨rfl,h1⟩|⟨rfl,h2⟩|⟨rfl,h3⟩|⟨rfl,h4,b4⟩
  · rw [Nat.cast_sub (by omega)]; push_cast; linarith only [error_one hb h1,h,x,y]
  · rw [Nat.cast_sub (by omega)]; push_cast; linarith only [error_mid hb h2,h,x,y]
  · rw [Nat.cast_sub (by omega)]; push_cast; linarith only [error_mid hb h3,h,x,y]
  have z := mul_le_mul_of_nonneg_right (show (65:ℤ) ≤ b by omega) (sq_nonneg (b:ℤ))
  rw [Nat.cast_sub (by omega)]
  push_cast
  linarith only [error_last b4 h4,h,z,y]

theorem transport (hv : 2 ≤ v) (hb : 58 ≤ b) (e : Easy v b d)
    (l : Cross.located v x a) (m : Cross.located v y b) (r : Cross.located v z (b+d))
    (eq : x+z=2*y) : a+d=b := by
  obtain ⟨x₁,x₂⟩ := slot_cap hv l
  obtain ⟨y₁,y₂⟩ := slot_cap hv m
  obtain ⟨z₁,z₂⟩ := slot_cap hv r
  have eb : (x:ℤ)+z=2*y := by exact_mod_cast eq
  rcases lt_trichotomy (a+d) b with small|same|big
  · have z := p_strict.monotone (show a ≤ b-(d+1) by omega)
    have w : W v a + W v (b+d) ≤ 2*W v b := by
      unfold W
      push_cast
      have t := mul_le_mul_of_nonneg_left (show (a:ℤ)+d ≤ b by omega)
        (by positivity : 0 ≤ 12*(v:ℤ)*(v+1:ℤ))
      linarith only [t]
    linarith only [x₂,y₁,z₂,eb,z,w,exclude_left hb e]
  · exact same
  have g := p_strict.monotone (show b+1-d ≤ a by omega)
  linarith only [x₁,y₂,z₁,eb,g,exclude_right hb e]

end A366724.Rigid
#print axioms A366724.Rigid.transport
