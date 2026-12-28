import LadBase

namespace A366724.Ladder
open Bend
variable {a b c d v x m n K t : ℕ} {u : ℕ → ℕ}

theorem velocity {A B C D : ℕ} (n0 : 11 ≤ n) (mn : n*m ≤ d)
    (a0 : a+3*m=d) (b0 : b+2*m=d) (c0 : c+m=d)
    (aa : root a ≤ half A ∧ half A ≤ root a+1/100)
    (bb : root b ≤ half B ∧ half B ≤ root b+1/100)
    (cc : root c ≤ half C ∧ half C ≤ root c+1/100)
    (dd : root d ≤ half D ∧ half D ≤ root d+1/100)
    (diff : A+3*C+1 ≤ D+3*B) :
    9 ≤ 5*(D+1:ℝ)*(step d m)^3 := by
  let r := step d m
  have rp : 0 ≤ r := zero_step d m
  have cap : (n:ℝ)*r ≤ 1 := climb mn
  have small : 11*r ≤ 1 :=
    (mul_le_mul_of_nonneg_right (by exact_mod_cast n0 : (11:ℝ) ≤ n) rp).trans cap
  have z : a+3*m=d := a0
  have a' := relative z
  have b' := relative b0
  have c' := relative (i:=1) (show c+1*m=d by omega)
  norm_num only [Nat.cast_one,Nat.cast_ofNat,one_mul] at a' b' c'
  have f := cubic rp small a' b' c'
  have h : (A:ℝ)+3*C+1 ≤ D+3*B := by exact_mod_cast diff
  unfold half at aa bb cc dd
  have g : 9 ≤ 5*root d*r^3 := by
    linarith only [f,h,aa.1,bb.2,cc.1,dd.2]
  change 9 ≤ 5*((D:ℝ)+1)*r^3
  linarith only [g,mul_le_mul_of_nonneg_right dd.1 (show 0 ≤ r^3 by positivity),show 0 ≤ r^3 by positivity]

theorem speed (hv : 10 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (l : 2048 ≤ K) (sm : 2*(v+2)^2 < K) :
    9 ≤ 5*(K+1:ℝ)*(step (x+(v+1)*m) m)^3 := by
  let j := v-2
  have jv : j+3=v+1 := by unfold j;omega
  have w := strict hv hm p e sm jv
  have start := floor_phase hv p e l jv
  have h (i : ℕ) (lo : j ≤ i) (hi : i ≤ v+1) :=
    around l sm (by omega : 3 ≤ v)
      (show 4*K ≤ 5*u i by have := Cross.path_mono p lo hi;omega) (p i hi)
  rw [e] at w ⊢
  have y : x+(v+1)*m=x+(j+3)*m := by rw [jv]
  exact velocity (n:=v+1) (m:=m) (d:=x+(v+1)*m) (by omega) (by omega)
    (by rw [y];ring) (by rw [y];ring) (by rw [y];ring)
    (h j le_rfl (by omega)) (h (j+1) (by omega) (by omega))
    (h (j+2) (by omega) (by omega)) (h (v+1) (by omega) le_rfl) w


theorem allowance (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) :
    (1:ℝ) < K*(step (x+(v+1)*m) m)^3 := by
  have b := Step2048.distant (by omega : 2 ≤ v) hm p
  have l := b.2.trans_eq e.symm
  have z := Bend.square (by omega) hm p e l (b.1.trans_eq e.symm)
  have a := speed (by omega) hm p e l z
  let r := step (x+(v+1)*m) m
  have rp : 0 ≤ r := zero_step _ _
  have d : (5:ℝ) ≤ K := by exact_mod_cast (show 5 ≤ K by omega)
  change 9 ≤ 5*((K:ℝ)+1)*r^3 at a
  change 1 < (K:ℝ)*r^3
  linarith only [a,mul_le_mul_of_nonneg_right d (show 0 ≤ r^3 by positivity)]

theorem rate {B : ℕ} (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (budget : (64*B*2^d)^3 ≤ K^2) :
    64*(B:ℝ)*2^d < K*step (x+(v+1)*m) m := by
  have a := allowance hv hm p e
  have kp : (0:ℝ) < K := by
    have l := (Step2048.distant (by omega : 2 ≤ v) hm p).2
    exact_mod_cast (show 0 < K by omega)
  by_contra! bad
  have b := pow_le_pow_left₀
    (mul_nonneg kp.le (zero_step _ _)) bad 3
  have c : (64*(B:ℝ)*2^d)^3 ≤ (K:ℝ)^2 := by exact_mod_cast budget
  linarith only [b,c,mul_lt_mul_of_pos_right a (sq_pos_of_pos kp)]

end A366724.Ladder
#print axioms A366724.Ladder.rate
