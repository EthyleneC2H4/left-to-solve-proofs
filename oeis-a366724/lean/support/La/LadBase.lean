import LadLift
import NormPath
import Prefix2048

namespace A366724.Ladder
open Bend
variable {K v i n k t x m B L : ℕ} {u : ℕ → ℕ}

theorem center (hv : 3 ≤ v) (l : 100 ≤ k)
    (vk : v*(v+1) ≤ k) (p : Cross.located v t k)
    (bk : K ≤ B*(k+2)) :
    0 ≤ (k:ℝ)+1/2-root t ∧ K*((k:ℝ)+1/2-root t) ≤ 4*B := by
  have a := side hv p
  have w := a.1
  have z := a.2
  unfold core err at z
  unfold core at w
  push_cast at z
  have lo : ((k:ℝ)^2+k-7)^2 ≤ stamp t := by exact_mod_cast w
  have hi : (stamp t:ℝ) ≤ ((k:ℝ)^2+k-7)^2+(96+12*(v:ℝ)*(v+1))*k :=
    by exact_mod_cast z
  have kr : (100:ℝ) ≤ k := by exact_mod_cast l
  have size : (v:ℝ)*(v+1) ≤ k := by exact_mod_cast vk
  have kp : 0 < (k:ℝ) := by positivity
  have cost := mul_le_mul_of_nonneg_right size kp.le
  have high := mul_le_mul_of_nonneg_right kr kp.le
  have r : root t ≤ (k:ℝ)+1/2 := by
    apply less4 (by positivity)
    rw [root_pow]
    linarith only [cost,high,kr,hi]
  have a0 : (k:ℝ) ≤ root t := by
    apply less4 (root_nn t)
    rw [root_pow]
    exact_mod_cast (box hv p).1
  have d := Trio.drift (T:=k) (U:=(k:ℝ)+1/2) kp.le (by linarith) a0
  rw [abs_of_nonneg (sub_nonneg.mpr r),
    abs_of_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ (root_nn _) r 4)),root_pow] at d
  have f : 4*(k:ℝ)*((k:ℝ)+1/2-root t) ≤ 15 := by
    apply le_of_mul_le_mul_right _ (sq_pos_of_pos kp)
    linarith only [d,lo,high,kr]
  have g : (K:ℝ) ≤ B*((k:ℝ)+2) := by exact_mod_cast bk
  refine ⟨sub_nonneg.mpr r,?_⟩
  apply le_of_mul_le_mul_left _ kp
  linarith only [mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left g kp.le) (sub_nonneg.mpr r),
    mul_le_mul_of_nonneg_left f (by positivity : (0:ℝ) ≤ B*((k:ℝ)+2)),
    mul_le_mul_of_nonneg_left kr (by positivity : (0:ℝ) ≤ B),show 0 ≤ (B:ℝ) by positivity]

theorem length (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (hi : i ≤ L) (lv : L ≤ v) (lb : v+1 ≤ B^4*(v+1-L)) :
    100 ≤ u (v+1-i) ∧ v*(v+1) ≤ u (v+1-i) ∧ K ≤ B*(u (v+1-i)+2) := by
  have b := Step2048.distant (by omega : 2 ≤ v) hm p
  have t := Bend.full_cubic (by omega) hm p e (b.2.trans_eq e.symm) (b.1.trans_eq e.symm)
  have top := Bend.total (by omega : 3 ≤ v) p e (v+1-i) (by omega)
  have s := Nat.le_mul_of_pos_left K (by omega : 0 < v+1-i)
  have q : v*(v+1) ≤ u (v+1-i) := by
    apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < v+1)
    linarith only [s,t,top,hv,Nat.zero_le (v^2),Nat.zero_le (v^3)]
  have h := Nat.mul_le_mul hv (show 96 ≤ v+1 by omega)
  have z := Nat.mul_le_mul_left (B^4) (show v+1-L ≤ v+1-i by omega)
  have bp : 1 ≤ B^4 := by
    by_contra! bad
    rw [show B^4=0 by omega,zero_mul] at lb
    omega
  have w := Bend.compare (by omega : 3 ≤ v) p e (j:=v+1-i) (by omega)
    (by decide : 1 ≤ 1) bp (by omega)
  rw [one_mul,← mul_pow] at w
  refine ⟨by omega,q,?_⟩
  by_contra! bad
  exact (Nat.pow_le_pow_left bad.le 4).not_gt w

end A366724.Ladder
#print axioms A366724.Ladder.center
#print axioms A366724.Ladder.length
