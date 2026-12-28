import FourthSlope
namespace A366724.Fourth
open A366724.Bend A366724.Ladder
variable {x m K S i : ℕ} {P : ℕ → ℕ}

def h1 (P : ℕ → ℕ) := (P 2:ℤ)-P 1
def h2 (P : ℕ → ℕ) := (P 1:ℤ)+P 2-P 0-P 3
def h3 (P : ℕ → ℕ) := (P 3:ℤ)-3*P 2+3*P 1-P 0
def witness (P : ℕ → ℕ) := quad (h1 P) (h2 P) (h3 P)

variable (h : Span.Short 2 x m K S P) (s : 65536*S < K)
include h

theorem rp : 0 < root x :=
  lt_of_lt_of_le (by exact_mod_cast (show 0 < P 0 from
    lt_of_lt_of_le (by decide) (h.zone (i:=0) (by omega)).1)) (first_range h).2.1

include s

theorem term (hi : i ≤ 3) :
    |half (P i)/root x-recenter (29/(8*root x^2)) (i*step x m)| ≤ 512*(step x m)^9 := by
  have j := h.zone hi
  have e := Span.sharp h.hv j.1 (h.path i hi) j.2.1
  have r := (first_range h).2.2
  have z : (i:ℝ) ≤ 3 := by exact_mod_cast hi
  have f : shifted (x+i*m)^2 = (root x*pure (i*step x m))^2+29/4 := by
    unfold pure
    rw [← Span.evaluate, sq (shifted _),shifted_pow]
    unfold root midroot
    rw [Real.sq_sqrt (Real.sqrt_nonneg _)]
  refine rescale (step_pos _ _ h.hm) (narrow h s) (mul_nonneg (Nat.cast_nonneg _)
    (zero_step _ _)) (mul_le_mul_of_nonneg_right z (zero_step _ _)) (rp h) (cubic h)
    (shifted_pos _).le f ?_
  unfold half
  rw [abs_sub_comm,abs_of_nonneg e.1]
  apply (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (rp h).le r 2) e.1).trans
  exact e.2.trans (by norm_num)

theorem loss : 1 ≤ 2*(root x)^2*(step x m)^8 ∧ witness P < 0 := by
  have dr := rp h
  have lim : 29/(8*root x^2) ≤ 4*(step x m)^6 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [pow_le_pow_left₀ zero_le_one (cubic h) 2]
  have a := term h s (i:=0) (by decide)
  have b := term h s (i:=1) (by decide)
  have c := term h s (i:=2) (by decide)
  have d := term h s (i:=3) (by decide)
  norm_num only [Nat.cast_ofNat,Nat.cast_zero,Nat.cast_one,zero_mul,one_mul] at a b c d
  have t := combine (step_pos _ _ h.hm) (narrow h s) (by positivity) lim a b c d
  unfold witness
  apply integral_loss (step_pos _ _ h.hm) (narrow h s) dr
  convert t using 1 <;> dsimp only [h1,h2,h3,half] <;> push_cast <;> ring

end A366724.Fourth
#print axioms A366724.Fourth.term
#print axioms A366724.Fourth.loss
