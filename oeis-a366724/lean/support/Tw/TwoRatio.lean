import InsidePhase
namespace A366724.RowTest
open Local

variable {k v m L : ℕ}

theorem rate_form (_h : 2 ≤ k) : 6*(rate k:ℤ)=(k:ℤ)^3+3*(k:ℤ)^2-4*k+18 := by
  rw [rate,area_eq (by omega)]
  have a := formula (k:=k) (j:=k) (by omega)
  unfold T at a
  push_cast
  linarith only [a]

theorem triple_form (h : 3 ≤ k) :
    6*(tripleRate k:ℤ)=3*(k:ℤ)^3+9*(k:ℤ)^2-6*k+60 := by
  have a := rate_form (show 2 ≤ k-1 by omega)
  have b := rate_form (show 2 ≤ k by omega)
  have c := rate_form (show 2 ≤ k+1 by omega)
  rw [Nat.cast_sub (by omega)] at a
  push_cast at a b c
  rw [tripleRate]
  push_cast
  linarith only [a,b,c]

theorem Two.main_bound (a : Two k v m L) (large : 500 ≤ k) :
    500*((v:ℤ)+1)*m ≤ 252*(k:ℤ)^3 := by
  have z := triple_form (by omega : 3 ≤ k)
  have x : ((v:ℤ)+1)*m < (tripleRate k:ℤ) := by exact_mod_cast a.room
  have u : (500:ℤ) ≤ k := by omega
  have w := mul_le_mul_of_nonneg_right u (sq_nonneg (k:ℤ))
  linarith only [x,u,w,z,sq_nonneg (k:ℤ)]

theorem Two.slope (a : Two k v m L) (large : 500 ≤ k) :
    20*m ≤ 11*k^2 := by
  have h := a.main_bound large
  have vk := a.vk
  have close := a.close
  have g := a.gap
  have l := formula (k:=k) (j:=k+1-v) (by omega)
  rw [Nat.cast_sub (by omega)] at l
  push_cast at l
  unfold T at l
  have w : (3:ℤ)+Local.span k (k+1-v) ≤ m := by exact_mod_cast g
  have x : (k+1-v:ℤ)*(k-v:ℤ)*(3*k+4-2*((k:ℤ)+1-v)) ≤ 6*m := by
    linarith only [l,w]
  have y := mul_le_mul_of_nonneg_left x (by positivity : 0 ≤ (v:ℤ)+1)
  have p : (0:ℤ) < k := by omega
  have c : 0 ≤ (k:ℤ)+1-v := by omega
  have d : 0 ≤ (k:ℤ)-v := by omega
  have z := pow_pos p 3
  have lower : 12*k ≤ 13*v := by
    by_contra! bad
    by_cases step : k ≤ 8*(k-v)
    · have chk : (k:ℤ)*62*k*(3*k) ≤
          (3*((v:ℤ)+1))*(k+1-v:ℤ)*(8*((k:ℤ)-v))*(2*(3*k+4-2*((k:ℤ)+1-v))) := by
        have a1 : (k:ℤ) ≤ 3*((v:ℤ)+1) := by omega
        have a2 : 62 ≤ (k:ℤ)+1-v := by omega
        have a3 : (k:ℤ) ≤ 8*((k:ℤ)-v) := by omega
        have a4 : 3*(k:ℤ) ≤ 2*(3*k+4-2*((k:ℤ)+1-v)) := by omega
        exact mul_le_mul (mul_le_mul (mul_le_mul a1 a2 (by decide) (by positivity))
          a3 (by positivity) (by positivity)) a4 (by positivity) (by positivity)
      linarith only [chk,y,z,h]
    have chk : (7*(k:ℤ))*38*k*(2*k) ≤
        (8*((v:ℤ)+1))*(k+1-v:ℤ)*(13*((k:ℤ)-v))*(3*k+4-2*((k:ℤ)+1-v)) := by
      have a1 : 7*(k:ℤ) ≤ 8*((v:ℤ)+1) := by omega
      have a2 : 38 ≤ (k:ℤ)+1-v := by omega
      have a3 : (k:ℤ) ≤ 13*((k:ℤ)-v) := by omega
      have a4 : 2*(k:ℤ) ≤ 3*k+4-2*((k:ℤ)+1-v) := by omega
      exact mul_le_mul (mul_le_mul (mul_le_mul a1 a2 (by decide) (by positivity))
        a3 (by positivity) (by positivity)) a4 (by positivity) (by positivity)
    linarith only [chk,y,z,h]
  have q := mul_le_mul_of_nonneg_right (show 12*(k:ℤ) ≤ 13*((v:ℤ)+1) by omega)
    (Int.natCast_nonneg m)
  suffices 20*(m:ℤ) ≤ 11*(k:ℤ)^2 by exact_mod_cast this
  apply le_of_mul_le_mul_left _ p
  linarith only [h,q,z]
end A366724.RowTest
#print axioms A366724.RowTest.Two.slope
