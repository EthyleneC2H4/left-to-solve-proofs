import WeightedBoost
import Terminal18

namespace A366724.Fast
open A366724.Cross Local

variable {v x m : ℕ} {u : ℕ → ℕ}

theorem mass (hm : 1 ≤ m) (p : Cross.path v x m u) (late : 16*v ≤ u (v+1))
    (high : 2^56 ≤ u (v+1)) : 8*(v^2+v) ≤ u (v+1) := by
  rcases le_or_gt 1500 v with big|small
  · have c := Cross.cubic_end big hm p late
    nlinarith [Nat.mul_le_mul_right (v^2) big]
  have t := Nat.pow_le_pow_left small.le 2
  norm_num at t high
  omega

theorem tall (hv : 116 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (late : 16*v ≤ u (v+1)) (high : 2^56 ≤ u (v+1))
    (j : ℕ) (lo : 1 ≤ j) (hi : j+1 ≤ (v+1)/2) :
    (2:ℝ)^27 ≤ Differences.drop (back u v) 0 j := by
  let i := v+1-(j+1)
  have ei : v+1-j=i+1 := by unfold i;omega
  have room : i+2 ≤ v+1 := by unfold i;omega
  have half := last_half p (show i ≤ v+1 by omega) (by unfold i;omega)
  have mono : u i ≤ u (i+1) := path_mono p (Nat.le_succ i) (by omega)
  have v2 : 2 ≤ v := by omega
  have ab := all_distinct v2 hm p (by omega) (show i < i+1 by omega) (by omega)
  have bc := all_distinct v2 hm p (by omega) (show i+1 < i+2 by omega) room
  have large := mass hm p late high
  have strict := path_jump v2 hm p (i:=i) room (by omega) (by omega)
  have leap : u (i+1) < 8*(u (i+1)-u i)^2 := by
    by_contra! small
    have t : delta u (i+1) = delta u i := small_step v2 (p i (by omega))
      (p (i+1) (by omega)) (p (i+2) room) (by ring) ab bc (by omega) small
    exact strict.ne t
  have low : 2^26 ≤ u (i+1)-u i := by
    by_contra! bad
    have b := Nat.pow_le_pow_left bad.le 2
    norm_num at high b
    omega
  rw [Differences.drop_zero]
  unfold back centered
  rw [ei]
  change (2:ℝ)^27 ≤ 2*(u (i+1):ℝ)+1-(2*(u i:ℝ)+1)
  have k : (2:ℝ)^26 + u i ≤ u (i+1) := by
    exact_mod_cast (show 2^26 + u i ≤ u (i+1) by omega)
  linarith only [k]

theorem far (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (late : 16*v ≤ u (v+1)) (high : 2^56 ≤ u (v+1)) :
    2^(v/8+11) ≤ u (v+1) := by
  rcases le_or_gt 116 v with b|s
  · have a := approx_tail hv p (mass hm p late high) (by omega)
    let n := (v-4)/8
    have f := a.growth (n:=n) (b:=1) (tall b hm p late high)
      (by unfold n;omega) (by unfold n;omega)
    have k : (2:ℕ)^(n+14) ≤ 3*u (v+1) := by exact_mod_cast f
    have e := Nat.pow_le_pow_right (by decide : 0 < 2)
      (show v/8+11+2 ≤ n+14 by unfold n;omega)
    rw [pow_add _ _ 2] at e
    norm_num at e
    omega
  exact (Nat.pow_le_pow_right (by decide : 0 < 2) (show v/8+11 ≤ 56 by omega)).trans high

theorem above (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (high : 10^18 ≤ u (v+1)) :
    16*v < u (v+1) ∧ 2^(v/8+11) ≤ u (v+1) := by
  have t : 16*v < u (v+1) := by
    by_contra! early
    exact high.not_gt (Seven.terminal hv hm p early)
  exact ⟨t,far hv hm p t.le (by norm_num;omega)⟩

theorem confined18 : Local.confined (10^18) := by
  intro v x m u hv hm p lo
  have bound : u (v+1) < 10^18 := by
    by_contra! high
    obtain ⟨a,b⟩ := above hv hm p high
    have t := Nat.pow_le_pow_right (by decide : 0 < 2) (show v/76 ≤ v/8+11 by omega)
    exact lo.elim a.not_ge (t.trans b).not_gt
  exact (as_pos (p (v+1) le_rfl)).2.2.2.trans_le (start_mono bound)
end A366724.Fast
#check @A366724.Fast.above
#print axioms A366724.Fast.far
#print axioms A366724.Fast.above
#print axioms A366724.Fast.confined18
