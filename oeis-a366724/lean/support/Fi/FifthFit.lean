import FifthGap
namespace A366724.Fifth
open A366724.Bend A366724.Ladder A366724.Fourth
variable {x m K S i : ℕ} {P : ℕ → ℕ}

def quadratic (P : ℕ → ℕ) := energy (2*(P 0:ℤ)+1) (2*(P 1:ℤ)+1)
  (2*(P 2:ℤ)+1) (2*(P 3:ℤ)+1)

variable (h : Span.Short 2 x m K S P) (s : 2^36*S < K)
include h

theorem old_window (l : 65536*S<K) :
    Fourth.Window (step x m) ((h1 P:ℝ)/root x) ((h2 P:ℝ)/root x) ((h3 P:ℝ)/root x) := by
  have dr := rp h
  have lim : 29/(8*root x^2) ≤ 4*(step x m)^6 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [pow_le_pow_left₀ zero_le_one (cubic h) 2]
  have a := Fourth.term h l (i:=0) (by decide)
  have b := Fourth.term h l (i:=1) (by decide)
  have c := Fourth.term h l (i:=2) (by decide)
  have d := Fourth.term h l (i:=3) (by decide)
  norm_num only [Nat.cast_ofNat,Nat.cast_zero,Nat.cast_one,zero_mul,one_mul] at a b c d
  have t := combine (step_pos _ _ h.hm) (narrow h l) (by positivity) lim a b c d
  convert t using 1 <;> dsimp only [h1,h2,h3,half] <;> push_cast <;> ring

include s

theorem thin : 10^10*step x m ≤ 1 := by
  have g := sharper h
  have p : (2:ℝ)^36*S < K := by exact_mod_cast s
  have r : 10^10*(16*(S:ℝ)/K)<3 := by
    have k := h.big
    rw [← mul_div_assoc,div_lt_iff₀ (by positivity)]
    linarith only [p,Nat.cast_nonneg (α:=ℝ) S]
  linarith only [r,g]

theorem point (hi : i ≤ 3) :
    Fits (err (29/(8*root x^2)) (step x m)) (half (P i)/root x)
      (weighted (29/(8*root x^2)) (i*step x m)) := by
  constructor
  · unfold half
    have g := (h.zone hi).2.2.1
    have a : (P i:ℝ) ≤ K := by exact_mod_cast g
    have u : (6:ℝ)*K ≤ 7*P 0 := by exact_mod_cast (first_range h).1
    have t : (2048:ℝ) ≤ K := by exact_mod_cast h.big
    rw [abs_of_nonneg (div_nonneg (by positivity) (root_nn _)),div_le_iff₀ (rp h)]
    linarith only [t,a,u,(first_range h).2.1]
  have j := h.zone hi
  have e := Span.sharp h.hv j.1 (h.path i hi) j.2.1
  have r := (first_range h).2.2
  have z : (i:ℝ) ≤ 3 := by exact_mod_cast hi
  have f : shifted (x+i*m)^2 = (root x*pure (i*step x m))^2+29/4 := by
    unfold Fourth.pure
    rw [← Span.evaluate, sq (shifted _),shifted_pow]
    unfold root midroot
    rw [Real.sq_sqrt (Real.sqrt_nonneg _)]
  refine fine (step_pos _ _ h.hm) (thin h s) (mul_nonneg (Nat.cast_nonneg _)
    (zero_step _ _)) (mul_le_mul_of_nonneg_right z (zero_step _ _)) (rp h) (cubic h)
    (shifted_pos _).le f ?_
  unfold half
  rw [abs_sub_comm,abs_of_nonneg e.1]
  apply (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (rp h).le r 2) e.1).trans
  exact e.2.trans (by norm_num)

theorem critical : 0 < quadratic P ∧ 1 ≤ 2*root x^2*(step x m)^10 := by
  have r := rp h
  have t := old_window h (by norm_num at s;omega)
  have a := point h s (i:=0) (by decide)
  have b := point h s (i:=1) (by decide)
  have c := point h s (i:=2) (by decide)
  have d := point h s (i:=3) (by decide)
  norm_num only [Nat.cast_ofNat,Nat.cast_zero,Nat.cast_one,zero_mul,one_mul] at a b c d
  refine strict (i:=witness P) (step_pos _ _ h.hm) (thin h s) r (cubic h) a b c d t ?_ ?_
  · unfold witness quad
    push_cast
    field_simp
  unfold quadratic energy half
  push_cast
  field_simp
  ring

end A366724.Fifth
#print axioms A366724.Fifth.point
#print axioms A366724.Fifth.critical
