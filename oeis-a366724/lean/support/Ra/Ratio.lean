import Coverage
namespace A366724.RowTest
open Local

variable {K v m P Q : ℕ}

theorem Band.main_bound (a : Band K v m P Q) (high : 500 ≤ K) :
    300*((v:ℤ)+1)*m ≤ 101*(K:ℤ)^3 := by
  have h := a.high
  have l := formula (k:=K) (j:=K+1) le_rfl
  have r := formula (k:=K-1) (j:=K) (by omega)
  rw [Nat.cast_sub (by omega)] at r
  push_cast at r l
  unfold T at l r
  have p : (P:ℤ) ≤ Local.span K (K+1) := by exact_mod_cast a.cp
  have q : (Q:ℤ) ≤ Local.span (K-1) K := by exact_mod_cast a.cq
  have s := congrArg (fun n : ℕ ↦ (n:ℤ)) a.sum
  push_cast at s
  have kp : (500:ℤ) ≤ K := by omega
  have w := mul_le_mul_of_nonneg_right kp (sq_nonneg (K:ℤ))
  linarith only [l,r,p,q,s,w,kp,sq_nonneg (K:ℤ)]

theorem Band.blocked_width (a : Band K v m P Q) (high : 500 ≤ K) :
    19*K ≤ 20*v := by
  have vk := a.vk
  have close := a.close
  have c := a.main_bound high
  have l := formula (k:=K-1) (j:=K-v) (by omega)
  rw [Nat.cast_sub (by omega),Nat.cast_sub (by omega)] at l
  push_cast at l
  unfold T at l
  have g : (3:ℤ)+Local.span (K-1) (K-v) ≤ m := by exact_mod_cast a.gap
  have t : ((K:ℤ)-v)*(K-v-1:ℤ)*(3*K+1-2*((K:ℤ)-v)) ≤ 6*(m:ℤ) := by
    linarith only [l,g]
  have z := mul_le_mul_of_nonneg_left t (by positivity : 0 ≤ (v:ℤ)+1)
  have KP : (0:ℤ) < K := by omega
  have diff : (0:ℤ) < (K:ℤ)-v := by omega
  have diff1 : (0:ℤ) ≤ (K:ℤ)-v-1 := by omega
  have KP3 := pow_pos KP 3
  by_contra! bad
  by_cases h : 10*(K-v) ≥ K
  · have chk : (K:ℤ)*50*K*(3*K) ≤
        (3*((v:ℤ)+1))*(K-v:ℤ)*(11*((K:ℤ)-v-1))*(2*(3*K+1-2*((K:ℤ)-v))) := by
      have a1 : (K:ℤ) ≤ 3*((v:ℤ)+1) := by omega
      have a2 : 50 ≤ (K:ℤ)-v := by omega
      have a3 : (K:ℤ) ≤ 11*((K:ℤ)-v-1) := by omega
      have a4 : 3*(K:ℤ) ≤ 2*(3*K+1-2*((K:ℤ)-v)) := by omega
      exact mul_le_mul (mul_le_mul (mul_le_mul a1 a2 (by decide) (by positivity))
        a3 (by positivity) (by positivity)) a4 (by positivity) (by positivity)
    linarith only [z,c,chk,KP3]
  have chk : (9*(K:ℤ))*25*K*(5*K) ≤
       (10*((v:ℤ)+1))*(K-v:ℤ)*(21*((K:ℤ)-v-1))*(2*(3*K+1-2*((K:ℤ)-v))) := by
    have a1 : 9*(K:ℤ) ≤ 10*((v:ℤ)+1) := by omega
    have a2 : 25 ≤ (K:ℤ)-v := by omega
    have a3 : (K:ℤ) ≤ 21*((K:ℤ)-v-1) := by omega
    have a4 : 5*(K:ℤ) ≤ 2*(3*K+1-2*((K:ℤ)-v)) := by omega
    exact mul_le_mul (mul_le_mul (mul_le_mul a1 a2 (by decide) (by positivity))
      a3 (by positivity) (by positivity)) a4 (by positivity) (by positivity)
  linarith only [z,c,chk,KP3]

theorem Band.step_cap (a : Band K v m P Q) (high : 500 ≤ K) :
    25*m ≤ 9*K^2 := by
  have e := a.main_bound high
  have g := a.blocked_width high
  have q := mul_le_mul_of_nonneg_right (show 19*(K:ℤ) ≤ 20*((v:ℤ)+1) by omega)
    (Nat.cast_nonneg (α:=ℤ) m)
  have KP : (0:ℤ) < K := by omega
  suffices 25*(m:ℤ) ≤ 9*(K:ℤ)^2 by exact_mod_cast this
  apply le_of_mul_le_mul_left _ KP
  linarith only [e,q,pow_pos KP 3]
end A366724.RowTest
#print axioms A366724.RowTest.Band.step_cap
