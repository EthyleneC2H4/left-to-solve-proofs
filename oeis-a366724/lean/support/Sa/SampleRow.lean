import SampleBridge
namespace A366724.Sample
open A366724.Bend A366724.Ladder
variable {x m K v S i j s : ℕ} {u : ℕ → ℕ}

structure Part (v x m K S j s : ℕ) (u : ℕ → ℕ) : Prop extends Span.Short v x m K S u where
  enough : j+3*s ≤ v+1
  wide : v+1 ≤ 5*s

def row (u : ℕ → ℕ) (j s i : ℕ) := u (j+i*s)

namespace Part
variable (a : Part v x m K S j s u)
include a

theorem sp : 1 ≤ s := by have := a.wide;omega

theorem pj : j ≤ v+1 := by have := a.enough;omega

theorem room (hi : i ≤ 3) : j+i*s ≤ v+1 :=
  (Nat.add_le_add_left (Nat.mul_le_mul_right s hi) j).trans a.enough

theorem point (hi : i ≤ 3) :
    Cross.located v (x+j*m+i*(s*m)) (row u j s i) := by
  unfold row
  rw [show x+j*m+i*(s*m)=x+(j+i*s)*m by ring]
  exact a.path _ (a.room hi)

theorem base : 6*K ≤ 7*u j ∧ (u j:ℝ) ≤ root (x+j*m) ∧ root (x+j*m) ≤ (K:ℝ) := by
  have t := a.size
  have v1 := a.near
  have u1 := Trio.any_box a.hv (a.path j a.pj)
  have w := Cross.path_mono a.path (Nat.zero_le _) a.pj
  have e := a.enough
  have sl := a.sp
  have w1 := a.toShort.strict (show j < j+1 by omega) (by omega)
  have w2 := a.toShort.strict (show j+1 < v+1 by omega) le_rfl
  refine ⟨by omega,less4 (root_nn _) ?_,less4 (by positivity) ?_⟩
  · rw [root_pow]
    exact_mod_cast u1.1
  rw [root_pow]
  exact_mod_cast (u1.2.le.trans (Nat.pow_le_pow_left
    (show u j+2 ≤ K by have := a.last;omega) 4))

theorem rp : 0 < root (x+j*m) :=
  lt_of_lt_of_le (by exact_mod_cast (show 0 < u j from
    lt_of_lt_of_le (by decide) (a.toShort.zone a.pj).1)) a.base.2.1

theorem xpos : 0 < step (x+j*m) (s*m) :=
  Fourth.step_pos _ _ (Nat.mul_le_mul a.sp a.hm)

theorem lower :
    (s:ℝ)*step (x+(v+1)*m) m ≤ step (x+j*m) (s*m) := by
  have l : stamp (x+j*m) ≤ stamp (x+(v+1)*m) := by
    have g := Nat.mul_le_mul_right m a.pj
    unfold stamp
    omega
  unfold step
  rw [← mul_div_assoc,Nat.cast_mul,show (s:ℝ)*(24*m)=24*(s*m:ℝ) by ring]
  exact div_le_div_of_nonneg_left (by positivity) (by unfold stamp;positivity)
    (by exact_mod_cast l)

theorem cubic : (s:ℝ)^3 ≤ root (x+j*m)*(step (x+j*m) (s*m))^3 := by
  obtain ⟨l,t,_⟩ := a.base
  have kp : (2048:ℝ) ≤ K := by exact_mod_cast a.big
  have e : (6:ℝ)*K ≤ 7*u j := by exact_mod_cast l
  have c : 5*((K:ℝ)+1) ≤ 9*root (x+j*m) := by linarith only [e,t,kp]
  have rt := a.rp
  have g := mul_le_mul_of_nonneg_left a.toShort.bend (pow_nonneg (Nat.cast_nonneg (α:=ℝ) s) 3)
  have f := mul_nonneg (Nat.cast_nonneg (α:=ℝ) s) (zero_step (x+(v+1)*m) m)
  have y := pow_le_pow_left₀ f a.lower 3
  have z := mul_le_mul c y (pow_nonneg f 3) (by positivity)
  linarith only [z,g]

theorem velocity : 3*step (x+j*m) (s*m) ≤ 16*(S:ℝ)/K := by
  have h := (Trio.any_box a.hv (a.path j a.pj)).1
  have t := Nat.pow_le_pow_left a.base.1 4
  have r : K^4 ≤ 2*stamp (x+j*m) := by linarith only [h,t,Nat.zero_le (K^4)]
  have w := Nat.mul_le_mul_right (24*m) a.enough
  have y : 3*(24*(s*m))*K ≤ 16*S*stamp (x+j*m) := by
    have l : 3*24*(s*m) ≤ 8*S*K^3 := by
      linarith only [w,a.toShort.length,Nat.zero_le (j*m)]
    linarith only [Nat.mul_le_mul_left (8*S) r,Nat.mul_le_mul_right K l]
  have k := a.big
  rw [step,← mul_div_assoc,div_le_div_iff₀ (by unfold stamp;positivity) (by positivity)]
  exact_mod_cast y

end Part
end A366724.Sample
#print axioms A366724.Sample.Part.cubic
#print axioms A366724.Sample.Part.velocity
