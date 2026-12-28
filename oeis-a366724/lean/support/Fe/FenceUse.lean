import Fence
namespace A366724.Fence
open Depot
variable {v K b x y i j n w k z a c : ℕ}

theorem bound (hv : 1 ≤ v) (f : Occ v k z) (hk : k ≤ K) :
    z ≤ floor24 k+cost K v := by
  have h := f.hi
  have t := f.level
  unfold ceil24 width24 at h
  unfold cost
  split
  · rename_i e
    rw [if_pos e] at h
    split at h <;> omega
  rename_i e
  rw [if_neg e] at h
  have a := Nat.mul_le_mul_left (4*v*(v+1)) (show 3*k+2-2*v ≤ 3*K by omega)
  linarith only [h,a]

theorem pay (hv : 1 ≤ v) (f : 16*v < K) : cost K v ≤ wide K := by
  have v0 : v ≤ (K-1)/16 := by omega
  have a := Nat.mul_le_mul (Nat.mul_le_mul_left (12*K) v0) (Nat.succ_le_succ v0)
  unfold wide cost
  split_ifs with h e e
  · exact le_refl _
  · have u := Nat.mul_le_mul
        (Nat.mul_le_mul (show 12*2 ≤ 12*K by omega) (show 1 ≤ (K-1)/16 by omega))
        (show 1 ≤ (K-1)/16+1 by omega)
    omega
  · omega
  exact a

theorem missed (hv : 1 ≤ v) (e : Endpoints v K b x y) (bk : b < K)
    (l : 1 ≤ i) (h : i ≤ v) (cw : cost K v ≤ w) (g : miss K b i w=true) : False := by
  obtain ⟨z,s,r,eq⟩ := e.older i h l
  have z0 := Nat.mul_le_mul_left i e.final.lo
  have z1 := Nat.mul_le_mul_left i
    ((bound hv e.final le_rfl).trans (Nat.add_le_add_left cw _))
  have y0 := Nat.mul_le_mul_left (i+1) e.prev.lo
  have y1 := Nat.mul_le_mul_left (i+1)
    ((bound hv e.prev bk.le).trans (Nat.add_le_add_left cw _))
  unfold miss at g
  dsimp only at g
  split at g
  · omega
  rw [decide_eq_true_eq] at g
  obtain ⟨u,t,w0⟩ := g
  generalize seek _ _ _ _=j at u t w0
  rcases lt_or_ge j s with q|q
  · have := (floor_order (by omega : 1 ≤ j+1) q).trans r.lo
    omega
  have jk : j ≤ K := by
    by_contra! c
    have := floor_order (show 1 ≤ b by have := e.prev.level;omega) (show b ≤ j by omega)
    have g := Nat.mul_le_mul_left i ((floor_order (show 1 ≤ b by have := e.prev.level;omega)
      bk.le).trans (Nat.le_add_right (floor24 K) w))
    rw [Nat.succ_mul] at t
    omega
  have a := bound hv r (q.trans jk)
  have z2 := floor_order (hv.trans r.level) q
  omega

theorem fixed (hv : 1 ≤ v) (e : Endpoints v K b x y) (bk : b < K) (nv : n ≤ v)
    (g : fix K b v n=true) : False := by
  induction n with
  | zero => simp [fix] at g
  | succ n ih =>
    rw [fix,Bool.or_eq_true] at g
    exact g.elim (missed hv e bk (by omega) nv le_rfl) (ih (by omega))

theorem impossible (hv : 1 ≤ v) (e : Endpoints v K b x y) (bk : b < K)
    (f : 16*v < K) (l : 1 ≤ i) (h : i ≤ v) (g : march K b n i=true) : False := by
  induction n generalizing i with
  | zero => exact missed hv e bk l h (pay hv f) g
  | succ n ih =>
    rw [march,Bool.or_eq_true,Bool.and_eq_true] at g
    rcases g with g|⟨t,u⟩
    · exact missed hv e bk l h (pay hv f) g
    rcases eq_or_lt_of_le h with e0|h'
    · rw [e0] at t
      exact fixed hv e bk le_rfl t
    exact ih (by omega) h' u

theorem exclude (hv : 1 ≤ v) (e : Endpoints v K b x y) (bk : b < K)
    (f : 16*v < K) (g : check K=true) : False := by
  let a := 4*K/5
  simp only [check,Bool.and_eq_true,decide_eq_true_eq,Pin.all_good] at g
  rcases le_or_gt b a with s|s
  · have j := floor_order (hv.trans e.prev.level) s
    have z := bound hv e.prev bk.le
    have v0 := pay hv f
    have y0 := e.final.lo
    obtain ⟨w,p,h,eq⟩ := e.older 1 hv le_rfl
    unfold a at j
    omega
  have h := g.2 (b-a-1) (by unfold a at *;omega)
  change march K (a+1+(b-a-1)) 17 1 = true at h
  rw [show a+1+(b-a-1)=b by omega] at h
  exact impossible hv e bk f le_rfl hv h

def Safe (a c : ℕ) : Prop := ∀ K, a ≤ K → K < c → check K = true

theorem bridge (h : row a n=true) : Safe a (a+n) := by
  intro k l u
  have t := Pin.all_good.mp h (k-a) (by omega)
  rwa [Nat.add_sub_of_le l] at t

theorem chain (u : Safe a b) (w : Safe b c) : Safe a c := by
  intro K l h
  exact (lt_or_ge K b).elim (u K l) (fun t ↦ w K t h)
end A366724.Fence
#print axioms A366724.Fence.exclude
#print axioms A366724.Fence.bridge
#print axioms A366724.Fence.chain
