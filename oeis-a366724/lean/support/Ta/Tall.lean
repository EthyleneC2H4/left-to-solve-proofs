import LadUniform
import NormSharp
import OpenLimit
namespace A366724.Tall
variable {v K x m j : ℕ} {u : ℕ → ℕ}

theorem scale (hv : 21 ≤ v) : 16*(v^3+6)^3 ≤ 27*(2^(v-1))^2 := by
  induction v,hv using Nat.le_induction with
  | base => decide +kernel
  | succ v hv ih =>
    have c : 2*((v+1)^3+6) ≤ 3*(v^3+6) := by
      have a := Nat.mul_le_mul_right (v^2) hv
      have b := Nat.mul_le_mul_left v hv
      linarith only [a,b,hv]
    have d := Nat.pow_le_pow_left c 3
    rw [show v+1-1=v-1+1 by omega,pow_succ (2:ℕ) (v-1)]
    linarith only [d,ih,Nat.zero_le ((2^(v-1))^2)]

theorem few (hv : 19 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : 100000 ≤ K ∧ 16*(v^3+6)^3 ≤ 27*K^2 := by
  have z := Ladder.exponent (by omega) hm p e
  have t := Nat.pow_le_pow_right (by decide : 0 < 2) (show 18 ≤ v-1 by omega)
  refine ⟨le_trans (by decide : 100000 ≤ 2^18) (t.trans z),?_⟩
  rcases lt_or_ge v 21 with l|l
  · have r := Ladder.increment (by omega) hm p e (B:=3)
      (by norm_num;omega) (le_refl v)
    apply le_trans _ (Nat.mul_le_mul_left 27 (Nat.pow_le_pow_left r 2))
    interval_cases v <;> decide +kernel
  exact (scale l).trans (Nat.mul_le_mul_left 27 (Nat.pow_le_pow_left z 2))

theorem main_bound (hv : 19 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    v^3 < 3*u 0 := by
  obtain ⟨l,w⟩ := few hv hm p rfl
  have t := Radical.reach2 (by omega) hm p rfl (Step2048.distant (by omega) hm p).1 l
  by_contra! bad
  have a := Nat.pow_le_pow_left (show 3*(u 0+2) ≤ v^3+6 by omega) 3
  linarith only [w,t,a]

theorem uniform (cert : Opening.RangeOK 1350 1250000)
    (hv : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (jv : j ≤ v+1) : 2048 < u j ∧ v^3 < 3*u j := by
  have large := Opening.origin cert hv hm p
  have z := Cross.path_mono p (Nat.zero_le j) jv
  refine ⟨large.trans_le z,?_⟩
  rcases lt_or_ge v 19 with e|e
  · exact lt_of_le_of_lt (Nat.pow_le_pow_left (by omega : v ≤ 18) 3)
      (by norm_num;omega)
  exact (main_bound e hm p).trans_le (Nat.mul_le_mul_left _ z)

end A366724.Tall
#print axioms A366724.Tall.main_bound
#print axioms A366724.Tall.uniform
