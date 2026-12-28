import LadEdge
import LadFinal
namespace A366724.Ladder
open Bend
variable {K v i k t x m B L d : ℕ} {u : ℕ → ℕ}

noncomputable def smooth (v x m i : ℕ) := shifted (x+(v+1-i)*m)
noncomputable def inner (v x m i : ℕ) := midroot (x+(v+1-i)*m)

theorem full (hv : 14 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (lb : v+1 ≤ B^4) :
    Smooth (points v u) (smooth v x m) (inner v x m)
      ((K:ℝ)^2) (3*(v+1:ℝ)^2*B^2) (step (x+(v+1)*m) m) v := by
  have a := Step2048.distant (by omega : 2 ≤ v) hm p
  let t := x+(v+1)*m
  have h : 0 < (stamp t:ℝ) := by unfold stamp;positivity
  have w (i : ℕ) (hi : i ≤ v) := extent hv hm p e hi le_rfl (B:=B) (by simpa using lb)
  have kp : 0 < K := by omega
  refine ⟨by positivity,by positivity,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · change 0 < 24*(m:ℝ)/stamp t
    positivity
  · have u1 := climb (show 1*m ≤ x+(v+1)*m by rw [Nat.succ_mul v];omega)
    simpa only [Nat.cast_one,one_mul] using u1
  · intro i hi
    have z := (w i hi).1
    unfold points
    exact_mod_cast (show 1 ≤ u (v+1-i) by omega)
  · intro i
    use (u (v+1-i) : ℤ)
    simp [points]
  · intro i hi
    have z := Cross.all_distinct (by omega : 2 ≤ v) hm p (by omega)
      (show v+1-(i+1) < v+1-i by omega) (by omega)
    unfold points
    rw [le_sub_iff_add_le]
    exact_mod_cast (show 1+u (v+1-(i+1)) ≤ u (v+1-i) by omega)
  · exact fun _ _ ↦ shifted_pos _
  · intro i hi
    obtain ⟨l,w,h⟩ := w i hi
    exact edge_sharp hv l w (p _ (by omega)) h
  · exact fun _ _ ↦ shifted_pow _
  · intro i hi
    have z := (w i hi).1
    have sq := Nat.pow_le_pow_left z 4
    have lo := (box (by omega : 3 ≤ v) (p (v+1-i) (by omega))).1
    have big : 100^2 ≤ stamp (x+(v+1-i)*m) := by norm_num at sq ⊢;omega
    unfold inner midroot
    exact (Real.le_sqrt (by norm_num) (by positivity)).mpr (by exact_mod_cast big)
  intro i hi
  unfold inner
  rw [mid_pow,mid_pow,Nat.sub_zero,sq,mid_pow]
  change _=24*(m:ℝ)/stamp t*stamp t
  rw [div_mul_cancel₀ _ h.ne']
  rw [show v+1-i=v+1-(i+1)+1 by omega,Nat.succ_mul]
  unfold stamp
  push_cast
  ring

theorem cost_bound (hv : 14 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (lb : v+1 ≤ B^4)
    (fee : 3*(36*B^2*(v+1)^2*2^d)^3 ≤ 5*K^5) : pile v (d+1) ≤ K := by
  have b := Step2048.distant (by omega : 2 ≤ v) hm p
  have l := b.2.trans_eq e.symm
  have z := Bend.square (by omega) hm p e l (b.1.trans_eq e.symm)
  have a := speed (by omega) hm p e l z
  let r := step (x+(v+1)*m) m
  have rp : 0 ≤ r := zero_step _ _
  have k : (2048:ℝ) ≤ K := by exact_mod_cast l
  change 9 ≤ 5*((K:ℝ)+1)*r^3 at a
  have radius : (5:ℝ) < 3*K*r^3 := by
    linarith only [a,mul_le_mul_of_nonneg_right k (show 0 ≤ r^3 by positivity)]
  have g : 12*(3*(v+1:ℝ)^2*B^2)*2^d < (K:ℝ)^2*r := by
    by_contra! bad
    have h := pow_le_pow_left₀ (by positivity) bad 3
    have t : 3*(36*(B:ℝ)^2*(v+1:ℝ)^2*2^d)^3 ≤ 5*(K:ℝ)^5 :=
      by exact_mod_cast fee
    have kp : 0 < (K:ℝ) := by linarith only [k]
    linarith only [h,t,mul_lt_mul_of_pos_right radius (show 0 < (K:ℝ)^5 by positivity)]
  have hit := (full hv hm p e lb).force g
  rw [points,Nat.sub_zero,← e] at hit
  exact_mod_cast hit

end A366724.Ladder
#print axioms A366724.Ladder.full
#print axioms A366724.Ladder.cost_bound
