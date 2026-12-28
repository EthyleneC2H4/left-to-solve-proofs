import VineBonus
import CrownPath

/- VineTrack -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open Crown
variable {n v x m K j B : ℕ} {u : ℕ → ℕ}
open Bend Ladder
variable {i : ℕ}

theorem stable (hv : 14 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (lb : v+1 ≤ B^4) (hi : i ≤ v) :
    let y := quarter (Crown.layer (offset x m) (stride m) i)
    100 ≤ y ∧ (K:ℝ) ≤ 2*B*y ∧
    0 ≤ qual (offset x m) (stride m) i - (u (i+1)+1/2:ℝ) ∧
    (K:ℝ)^2*(qual (offset x m) (stride m) i - (u (i+1)+1/2:ℝ)) ≤
      4*((v:ℝ)+1)^2*B^2 := by
  have ix : v+1-(v-i)=i+1 := by omega
  obtain ⟨h,_,w⟩ := extent hv hm p e (i:=v-i) (Nat.sub_le _ _) le_rfl (B:=B) (by simpa using lb)
  rw [ix] at h w
  have s := (full hv hm p e lb).edge (v-i) (by omega)
  unfold smooth points at s
  rw [ix] at s
  let t := x+(i+1)*m
  have y₀ := (Bend.box (by omega : 3 ≤ v) (p (i+1) (by omega))).1
  have y₁ : (u (i+1):ℝ) ≤ root t := by
    apply less4 (root_nn _)
    rw [root_pow]
    exact_mod_cast y₀
  have yl : 100 ≤ root t := (by exact_mod_cast h : (100:ℝ) ≤ u (i+1)).trans y₁
  have yp : (K:ℝ) ≤ 2*B*root t := by
    have hy : (K:ℝ) ≤ B*((u (i+1):ℝ)+2) := by exact_mod_cast w
    rw [mul_comm (2:ℝ),mul_assoc]
    exact hy.trans (mul_le_mul_of_nonneg_left (by linarith only [yl,y₁]) (by positivity))
  have ya : shifted t*shifted t=(root t)^2+29/4 := by
    rw [shifted_pow,root,Real.sq_sqrt (Real.sqrt_nonneg _)]
    rfl
  obtain ⟨a,b⟩ := approx yl (shifted_pos t).le ya (Nat.cast_nonneg K) yp
  have g : 0 < Crown.layer (offset x m) (stride m) i := by
    unfold Crown.layer offset stride stamp
    positivity
  dsimp only
  unfold qual
  rw [inv_quarter _ g,track]
  change 0 ≤ shifted t - (u (i+1)+1/2:ℝ) ∧
    (K:ℝ)^2*(shifted t - (u (i+1)+1/2:ℝ)) ≤ 3*(v+1:ℝ)^2*B^2 at s
  refine ⟨yl,yp,?_,?_⟩
  · exact sub_nonneg.mpr ((sub_nonneg.mp s.1).trans (sub_nonneg.mp a))
  change (K:ℝ)^2*(root t+29/8*(1/root t)-(u (i+1)+1/2:ℝ)) ≤ 4*(v+1:ℝ)^2*B^2
  have y : (1:ℝ) ≤ (v+1:ℝ)^2 := by nlinarith [Nat.cast_nonneg (α:=ℝ) v]
  linarith only [s.2,b,mul_le_mul_of_nonneg_right y (sq_nonneg (B:ℝ))]

end
end A366724.Vine
#print axioms A366724.Vine.stable
end

/- VineOutput -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open Crown
variable {n v x m K j B : ℕ} {u : ℕ → ℕ}
open Bend Ladder
variable {i : ℕ}

theorem close (hv : 14 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (lb : v+1 ≤ B^4) (hi : i < v) :
    (K:ℝ)^2*|increments u i-adjusted (offset x m) (stride m) i| ≤
      4*(v+1:ℝ)^2*B^2 := by
  have b := (stable hv hm p e lb hi.le).2.2
  have c := (stable hv hm p e lb (show i+1 ≤ v from hi)).2.2
  rw [increments,as_gap,← abs_of_nonneg (sq_nonneg (K:ℝ)),← abs_mul,abs_le]
  have t := mul_nonneg (sq_nonneg (K:ℝ)) b.1
  have r := mul_nonneg (sq_nonneg (K:ℝ)) c.1
  constructor <;> linarith only [r,t,b.2,c.2]

theorem space (hv : 14 ≤ v) (p : Cross.path v x m u) (l : 4 ≤ K) (e : K=u (v+1)) :
    2*jump (offset x m) (stride m) 0 ≤ K := by
  have a : root (x+(1+1)*m) ≤ (3/2)*root (x+1*m) := by
    apply less4 (mul_nonneg (by norm_num) (root_nn _))
    rw [mul_pow,root_pow,root_pow]
    unfold stamp
    push_cast
    linarith [Nat.cast_nonneg (α:=ℝ) x,Nat.cast_nonneg (α:=ℝ) m]
  have b : root (x+(1+1)*m) ≤ (K:ℝ)+2 := by
    apply less4 (by positivity)
    rw [root_pow]
    have q := (Bend.box (by omega : 3 ≤ v) (p 2 (by omega))).2
    have r := Cross.path_mono p (show 2 ≤ v+1 by omega) le_rfl
    have y := q.le.trans (Nat.pow_le_pow_left (Nat.add_le_add_right r 2) 4)
    rw [← e] at y
    exact_mod_cast y
  rw [jump,track,track]
  linarith only [a,b,(show (4:ℝ) ≤ K by exact_mod_cast l)]

theorem start_inv (hv : 14 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (lb : v+1 ≤ B^4) :
    (K:ℝ)*inverse (offset x m) ≤ 2*B := by
  obtain ⟨y,z,_⟩ := stable hv hm p e lb (Nat.zero_le v)
  rw [Crown.layer,Nat.cast_zero,zero_mul,add_zero] at y z
  have a : 0 < offset x m := by unfold offset stamp;positivity
  rw [inv_quarter _ a]
  exact inv_drift (by linarith only [y]) z

end
end A366724.Vine
#print axioms A366724.Vine.close
#print axioms A366724.Vine.space
#print axioms A366724.Vine.start_inv
end

/- VineGrow -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open Crown
variable {n v x m K j B : ℕ} {u : ℕ → ℕ}
open Bend Ladder
variable {i : ℕ}

theorem lower_ref (hv : 14 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (lb : v+1 ≤ B^4) (l : width n j+1 ≤ v)
    (fee : 3*(36*B^2*(v+1)^2*2^(5*n+j))^3 ≤ 5*K^5) :
    1 ≤ (ref n j).applyAt (increments u) 0 := by
  let d := 5*n+j
  have b := Step2048.distant (by omega : 2 ≤ v) hm p
  have l₀ := b.2.trans_eq e.symm
  have z := Bend.square (by omega) hm p e l₀ (b.1.trans_eq e.symm)
  have a := speed (by omega) hm p e l₀ z
  let r := step (x+(v+1)*m) m
  have rp : 0 ≤ r := zero_step _ _
  have k : (2048:ℝ) ≤ K := by exact_mod_cast l₀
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
  unfold width at l
  let i := v-(d+d+1)
  rw [ref,(move_eval (f:=increments u) _ _ 0 0).2,rep_apply (v:=v) (t:=i)
    (by unfold i d;omega)]
  exact (full hv hm p e lb).positive (by unfold i d;omega) g

theorem strength (h : 2 ≤ n) (w : j ≤ 4)
    (a : width n j+1 ≤ v) (b : v ≤ width n j+2)
    (hm : 1 ≤ m) (p : Cross.path v x m u) (e : K=u (v+1)) :
    gain n j ≤ K := by
  obtain ⟨hv,vb,lb⟩ := segment h w a b
  have kp := Ladder.exponent (by omega : 2 ≤ v) hm p e
  have k : 2^(width n j) ≤ K :=
    (Nat.pow_le_pow_right (by decide) (show width n j ≤ v-1 by omega)).trans kp
  have y := (limit_one (j:=j) h).trans k
  have z := (limit_two (j:=j) h vb).trans (Nat.pow_le_pow_left k 2)
  have g := (limit_three (j:=j) h vb).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left k 5))
  have l : 4 ≤ K := by
    have u := (Nat.pow_le_pow_right (by decide : 0 < 2) (show 2 ≤ v-1 by omega)).trans kp
    exact u
  have ne := force n j (show 0 < offset x m by unfold offset stamp;positivity)
    (show 0 ≤ stride m by unfold stride;positivity)
    (show (0:ℝ) < K by exact_mod_cast (by omega : 0 < K))
    (B:=4*(v+1:ℝ)^2*(↑(n+1:ℕ):ℝ)^2) (by positivity) (start_inv hv hm p e lb)
    (by exact_mod_cast y) (by exact_mod_cast z)
    (f:=increments u) (fun i t ↦ close hv hm p e lb (by omega)) (Crown.integer u)
    (lower_ref hv hm p e lb a g) (space hv p l e)
  exact_mod_cast ne

end
end A366724.Vine
#print axioms A366724.Vine.lower_ref
#print axioms A366724.Vine.strength
end

/- VineSlope -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open Crown
variable {n v x m K j B : ℕ} {u : ℕ → ℕ}
open Bend Ladder
variable {i : ℕ}

theorem fourth {a b z : ℝ} (l : 0 ≤ z) (p : z ≤ a)
    (q : b^4=a^4+z^4) : b ≤ a+19/100*z := by
  have a₀ := l.trans p
  have u := mul_le_mul_of_nonneg_right p (show 0 ≤ z^3 by positivity)
  have v := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ l p 2) (sq_nonneg z)
  have w := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ l p 3) l
  apply Bend.less4 (by positivity)
  linarith only [q,u,v,w,show 0 ≤ z^4 by positivity]

theorem first_jump (hv : 15 ≤ v) (p : Cross.path v x m u)
    (k : 190 ≤ K) (e : K=u (v+1)) :
    125*jump (offset x m) (stride m) 0 ≤ 12*K := by
  let z := Real.sqrt (Real.sqrt (24*(m:ℝ)))
  have l : 0 ≤ z := Real.sqrt_nonneg _
  have q : z^4=24*(m:ℝ) := by
    rw [show 4=2*2 by rfl,pow_mul,Real.sq_sqrt (Real.sqrt_nonneg _),
      Real.sq_sqrt (by positivity)]
  have h : z ≤ root (x+1*m) := by
    apply less4 (root_nn _)
    rw [root_pow,q]
    unfold stamp
    push_cast
    linarith [Nat.cast_nonneg (α:=ℝ) x]
  have a : root (x+(1+1)*m) ≤ root (x+1*m)+19/100*z := by
    apply fourth l h
    rw [root_pow,root_pow,q]
    unfold stamp
    push_cast
    ring
  have y : 2*z ≤ (K:ℝ)+2 := by
    apply less4 (by positivity)
    rw [mul_pow,q]
    have v₁ := (Bend.box (by omega : 3 ≤ v) (p _ le_rfl)).2
    rw [← e] at v₁
    unfold stamp at v₁
    have v₂ : 16*m ≤ (v+1)*m := Nat.mul_le_mul_right m (by omega)
    have g : 16*(24*m) ≤ (K+2)^4 := by omega
    norm_num
    exact_mod_cast g
  rw [jump,track,track]
  linarith only [a,y,(show (190:ℝ) ≤ K by exact_mod_cast k)]

end
end A366724.Vine
#print axioms A366724.Vine.fourth
#print axioms A366724.Vine.first_jump
end

/- VineFull -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open Crown
variable {n v x m K j B : ℕ} {u : ℕ → ℕ}
open Bend Ladder
variable {i : ℕ}

theorem main (h : 1 ≤ n) (w : j ≤ 4) (a : width n j+1 ≤ v)
    (b : v ≤ width n j+2) (hv : 17 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (e : K=u (v+1))
    (k : 190 ≤ K) (lb : v+1 ≤ B^4)
    (y : 192*loss n j*B ≤ K)
    (z : 24*loss n j*cost n j*(4*(v+1)^2*B^2) ≤ K^2)
    (g : 3*(36*B^2*(v+1)^2*2^(5*n+j))^3 ≤ 5*K^5) :
    5^((v+1)/2) ≤ K := by
  have t : 14 ≤ v := by omega
  have l := strong n j h w (show 0 < offset x m by unfold offset stamp;positivity)
    (show 0 ≤ stride m by unfold stride;positivity)
    (show (0:ℝ) < K by exact_mod_cast (by omega : 0 < K))
    (B:=4*(v+1:ℝ)^2*(B:ℝ)^2) (by positivity) (start_inv t hm p e lb)
    (by exact_mod_cast y) (by exact_mod_cast z)
    (f:=increments u) (fun i l ↦ close t hm p e lb (by omega)) (Crown.integer u)
    (lower_ref t hm p e lb a g) (first_jump (by omega) p k e)
  unfold width at a b
  rw [show (v+1)/2=5*n+j+1 by omega]
  exact_mod_cast l

theorem for_all (h : 2 ≤ n) (w : j ≤ 4)
    (a : width n j+1 ≤ v) (b : v ≤ width n j+2)
    (hm : 1 ≤ m) (p : Cross.path v x m u) (e : K=u (v+1)) :
    5^((v+1)/2) ≤ K := by
  obtain ⟨_,vb,lb⟩ := segment h w a b
  have hv : 18 ≤ v := by unfold width at a;omega
  have kp := Ladder.exponent (by omega : 2 ≤ v) hm p e
  have k : 2^(width n j) ≤ K :=
    (Nat.pow_le_pow_right (by decide) (show width n j ≤ v-1 by omega)).trans kp
  have l : 190 ≤ K :=
    le_trans (by decide : 190 ≤ 2^8) ((Nat.pow_le_pow_right (by decide) (by omega)).trans kp)
  exact main (by omega) w a b (by omega) hm p e l lb ((limit_one (j:=j) h).trans k)
    ((limit_two (j:=j) h vb).trans (Nat.pow_le_pow_left k 2))
    ((limit_three (j:=j) h vb).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left k 5)))

theorem big (hv : 21 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    5^((v+1)/2) ≤ u (v+1) :=
  for_all (n:=(v-1)/10) (j:=((v-1)%10)/2) (by omega) (by omega)
    (by unfold width;omega) (by unfold width;omega) hm p rfl

end
end A366724.Vine
#print axioms A366724.Vine.main
#print axioms A366724.Vine.for_all
#print axioms A366724.Vine.big
end

/- VineUniversal -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open Crown
variable {n v x m K j B : ℕ} {u : ℕ → ℕ}
open Bend Ladder
variable {i : ℕ}

theorem small (l : 17 ≤ v) (h : v ≤ 20)
    (hm : 1 ≤ m) (p : Cross.path v x m u) (e : K=u (v+1))
    (k : 1000000 ≤ K) : 5^((v+1)/2) ≤ K := by
  let r := (v-1)%10/2
  have q : r ≤ 4 := by unfold r;omega
  have b : v+1 ≤ 21 := by omega
  have xl : loss 1 r ≤ loss 1 4 := by unfold loss;gcongr;norm_num
  have xc : cost 1 r ≤ cost 1 4 := by unfold cost;gcongr;norm_num
  apply main (n:=1) (j:=r) (B:=3) (by decide) q (by unfold width r;omega)
    (by unfold width r;omega) l hm p e (by omega) (by omega)
  · apply le_trans _ k
    exact le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ xl)) (by decide)
  · apply le_trans _ (Nat.pow_le_pow_left k 2)
    apply le_trans (b:=24*loss 1 4*cost 1 4*(4*21^2*3^2)) _ (by decide +kernel)
    gcongr
  apply le_trans _ (Nat.mul_le_mul_left 5 (Nat.pow_le_pow_left k 5))
  apply le_trans (b:=3*(36*3^2*21^2*2^(5*1+4))^3) _ (by decide +kernel)
  gcongr
  norm_num

theorem fifth (hm : 1 ≤ m) (p : Cross.path v x m u) (k : 1000000 ≤ u (v+1)) :
    5^((v+1)/2) ≤ u (v+1) := by
  rcases lt_or_ge v 17 with h|h
  · have t := Nat.pow_le_pow_right (by decide : 0 < 5) (show (v+1)/2 ≤ 8 by omega)
    exact t.trans ((by decide : 5^8 ≤ 1000000).trans k)
  rcases le_or_gt v 20 with l|l
  · exact small h l hm p rfl k
  exact big l hm p

theorem square (hm : 1 ≤ m) (p : Cross.path v x m u) (k : 1000000 ≤ u (v+1)) :
    5^v ≤ u (v+1)^2 := by
  have a := Nat.pow_le_pow_left (fifth hm p k) 2
  rw [← pow_mul] at a
  exact (Nat.pow_le_pow_right (by decide) (by omega)).trans a

end
end A366724.Vine
#print axioms A366724.Vine.small
#print axioms A366724.Vine.fifth
#print axioms A366724.Vine.square
end
