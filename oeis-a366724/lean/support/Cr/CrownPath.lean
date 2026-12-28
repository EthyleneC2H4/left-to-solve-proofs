import CrownAnalysis
import LadUniform

/- CrownLink -/
section
namespace A366724.Crown
open Finset 
noncomputable section

variable {n v x m K : ℕ} {u : ℕ → ℕ}

open Bend Ladder

def increments (u : ℕ → ℕ) (i : ℕ) := (u (i+2):ℝ)-u (i+1)

theorem integer (u : ℕ → ℕ) (i : ℕ) : ∃ z : ℤ, increments u i=z :=
  ⟨(u (i+2):ℤ)-u (i+1),by unfold increments;push_cast;rfl⟩

theorem rep_apply {t i : ℕ} (a : t+i+n+1=v) :
    (rep n).applyAt (increments u) i=Differences.drop (points v u) n t := by
  induction n generalizing t i with
  | zero =>
    rw [Differences.drop_zero,rep,Word.applyAt,increments]
    unfold points
    rw [show v+1-t=i+2 by omega,show v+1-(t+1)=i+1 by omega]
  | succ n ih =>
    rw [rep,Word.applyAt,Nat.cast_one,one_mul,Differences.drop_succ,ih (t:=t+1) (by omega),
      ih (t:=t) (by omega)]

theorem ref_lower (h : 10*n+1 ≤ v) (p : Route (points v u) (view v x m)
    K n (step (x+(v+1)*m) m) v)
    (b : 64*(n:ℝ)*2^(5*n) < (K:ℝ)*step (x+(v+1)*m) m) :
    1 ≤ (refWord n).applyAt (increments u) 0 := by
  let t := v-(10*n+1)
  rw [refWord,(move_eval (f:=increments u) _ _ 0 0).2,rep_apply (v:=v) (t:=t) (by unfold t;omega)]
  exact p.positive (by unfold t;omega) b

def offset (x m : ℕ) : ℝ := stamp (x+m)
def stride (m : ℕ) : ℝ := 24*m

theorem track (x m i : ℕ) :
    quarter (layer (offset x m) (stride m) i) = root (x+(i+1)*m) := by
  have y : layer (offset x m) (stride m) i=(stamp (x+(i+1)*m):ℝ) := by
    unfold layer offset stride stamp
    push_cast
    ring
  rw [y,root,Real.sqrt_eq_rpow,Real.sqrt_eq_rpow,
    ← Real.rpow_mul (Nat.cast_nonneg _)]
  unfold quarter
  norm_num

end
end A366724.Crown
#print axioms A366724.Crown.integer
#print axioms A366724.Crown.rep_apply
#print axioms A366724.Crown.ref_lower
#print axioms A366724.Crown.track
end

/- CrownGaps -/
section
namespace A366724.Crown
open Finset 
noncomputable section

variable {n v x m K : ℕ} {u : ℕ → ℕ}

open Bend Ladder

theorem window (i : ℕ) (a : i ≤ v) :
    quarter (layer (offset x m) (stride m) i)=view v x m (v-i) := by
  rw [track,view,show v+1-(v-i)=i+1 by omega]

theorem fits (h : 10*n+1 ≤ v) (p : Route (points v u) (view v x m)
    K n (step (x+(v+1)*m) m) v) :
    ∀ i ≤ 10*n, (K:ℝ)*|increments u i-jump (offset x m) (stride m) i| ≤ 4*n := by
  intro i w
  have b := p.close (n:=0) (i:=v-(i+1)) (by omega)
  rw [Differences.drop_zero,Differences.drop_zero,pow_zero,mul_one] at b
  unfold increments jump
  rw [window _ (by omega : i+1 ≤ v),window _ (by omega : i ≤ v),
    show v-i=v-(i+1)+1 by omega]
  unfold points at b
  rwa [show v+1-(v-(i+1))=i+2 by omega,show v+1-(v-(i+1)+1)=i+1 by omega] at b

theorem room (h : 1 ≤ v) (k : 1 ≤ K) (e : K=u (v+1))
    (p : Route (points v u) (view v x m) K n (step (x+(v+1)*m) m) v) :
    2*jump (offset x m) (stride m) 0 ≤ K := by
  have g := (p.edge 0 (Nat.zero_le _)).1
  rw [points,view,Nat.sub_zero,← e] at g
  have v₁ : root (x+(1+1)*m) ≤ (3/2)*root (x+1*m) := by
    apply less4 (mul_nonneg (by norm_num) (root_nn _))
    rw [mul_pow,root_pow,root_pow]
    unfold stamp
    push_cast
    linarith [Nat.cast_nonneg (α:=ℝ) x,Nat.cast_nonneg (α:=ℝ) m]
  have v₂ : root (x+(1+1)*m) ≤ root (x+(v+1)*m) := by
    apply less4 (root_nn _)
    rw [root_pow,root_pow]
    unfold stamp
    exact_mod_cast Nat.mul_le_mul_left 24 (Nat.add_le_add_right
      (Nat.add_le_add_left (Nat.mul_le_mul_right m (Nat.add_le_add_right h 1)) x) 1)
  rw [jump,track,track]
  linarith only [v₁,v₂,g, (show (1:ℝ) ≤ K by exact_mod_cast k)]

end
end A366724.Crown
#print axioms A366724.Crown.window
#print axioms A366724.Crown.fits
#print axioms A366724.Crown.room
end

/- CrownFinal -/
section
namespace A366724.Crown
open Finset 
noncomputable section

variable {n v x m K : ℕ} {u : ℕ → ℕ}

open Bend Ladder

theorem ratio (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (y : (64*n*2^(5*n))^3 ≤ K^2) :
    64*(n:ℝ)*2^(5*n) < (K:ℝ)*step (x+(v+1)*m) m := by
  have b := Step2048.distant (by omega : 2 ≤ v) hm p
  have l := b.2.trans_eq e.symm
  have z := Bend.square (by omega) hm p e l (b.1.trans_eq e.symm)
  have a := Ladder.speed (by omega) hm p e l z
  let r := step (x+(v+1)*m) m
  have rp : 0 ≤ r := zero_step _ _
  have k : (2048:ℝ) ≤ K := by exact_mod_cast l
  change 9 ≤ 5*((K:ℝ)+1)*r^3 at a
  have radius : (1:ℝ) < K*r^3 := by
    linarith only [a,mul_le_mul_of_nonneg_right k (show 0 ≤ r^3 by positivity)]
  have kp : 0 < (K:ℝ) := by linarith only [k]
  by_contra! bad
  have h := pow_le_pow_left₀ (show (0:ℝ) ≤ K*r by positivity) bad 3
  have t : (64*(n:ℝ)*2^(5*n))^3 ≤ (K:ℝ)^2 := by exact_mod_cast y
  linarith only [h,t,mul_lt_mul_of_pos_right radius (show 0 < (K:ℝ)^2 by positivity)]

theorem amplify (l : 18 ≤ n) (a : 10*n+1 ≤ v) (b : v ≤ 10*n+10)
    (hm : 1 ≤ m) (p : Cross.path v x m u) (e : K=u (v+1)) :
    3125^n ≤ K := by
  obtain ⟨hv,bb⟩ := size_floor l a b
  have k := large hv hm p e
  have kp : 1 ≤ K := (Nat.one_le_pow _ _ (by decide : 0 < 2)).trans k
  obtain ⟨u₁,u₂⟩ := allowance l a k
  have t := built hv hm p e le_rfl (B:=n) (by simpa using bb)
  have r := ratio hv hm p e u₂
  have z := estimate n (show 0 < offset x m by unfold offset stamp;positivity)
    (show 0 ≤ stride m by unfold stride;positivity)
    (show (0:ℝ) < K by exact_mod_cast kp) (Nat.cast_nonneg n)
    (by exact_mod_cast u₁) (room (by omega) kp e t)
    (fits a t) (integer _) (ref_lower a t r)
  exact_mod_cast z

theorem three (a : 181 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    3125^((v-1)/10) ≤ u (v+1) :=
  amplify (by omega) (by omega) (by omega) hm p rfl

end
end A366724.Crown
#print axioms A366724.Crown.ratio
#print axioms A366724.Crown.amplify
#print axioms A366724.Crown.three
end
