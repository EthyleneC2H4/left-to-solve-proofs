import BendSmooth
import BendUse
namespace A366724.Bend
variable {x v m K n i j r : ℕ} {u : ℕ → ℕ}

theorem height (hv : 3 ≤ v) (p : Cross.path v x m u) (e : K=u (v+1))
    (l : 2048 ≤ K) (lo : 5*(v+1) ≤ 6*i) (hi : i ≤ v+1) :
    4*K ≤ 5*u i := by
  have w := total hv p e i hi
  have q := Nat.mul_le_mul_right K lo
  have z : 5*K ≤ 6*(u i+2) := by
    apply Nat.le_of_mul_le_mul_left _ (Nat.succ_pos v)
    linarith only [w,q]
  omega

theorem stable (hv : 30 ≤ v) (p : Cross.path v x m u) (e : K=u (v+1))
    (l : 2048 ≤ K) (late : 16*v < K) (sm : K ≤ 2*(v+2)^2)
    (lo : 5*(v+1) ≤ 6*i) (hi : i+2 ≤ v+1) : 2*u (i+1) ≤ u i+u (i+2) := by
  have w (j : ℕ) (a : i ≤ j) (b : j ≤ v+1) :=
    either_side l late (by omega : 3 ≤ v)
      (height (by omega : 3 ≤ v) p e l (by omega : 5*(v+1) ≤ 6*j) b) (p j b)
  have c := Cross.path_mono p hi le_rfl
  have h : 5*(u (i+2)+1) ≤ 16*(i+2)^2 := by
    have t := Nat.pow_le_pow_left (show 5*(v+1) ≤ 6*(i+2) by omega) 2
    rw [← e] at c
    linarith only [t,c,sm,Nat.mul_le_mul_left v hv,hv]
  exact flat (m:=m) (c:=x+(i+2)*m) (by omega) (by omega) h
    (by ring) (by ring) (w i le_rfl (by omega)) (w (i+1) (by omega) (by omega))
    (w (i+2) (by omega) hi)

theorem compare_steps (f : ∀ s, i ≤ s → s+2 ≤ n → 2*u (s+1) ≤ u s+u (s+2))
    (ij : i ≤ j) (cap : j+1 ≤ n) : u (i+1)+u j ≤ u i+u (j+1) := by
  induction j,ij using Nat.le_induction with
  | base => omega
  | succ j h ih =>
    have a := f j h (by omega)
    have b := ih (by omega)
    change u (i+1)+u (j+1) ≤ u i+u (j+2)
    omega

theorem twice (f : ∀ s, i ≤ s → s+2 ≤ i+2*r → 2*u (s+1) ≤ u s+u (s+2)) :
    2*u (i+r) ≤ u i+u (i+2*r) := by
  have g (k : ℕ) (hk : k ≤ r) : u (i+k)+u (i+r) ≤ u i+u (i+r+k) := by
    induction k with
    | zero => simp
    | succ k ih =>
      have h := ih (by omega)
      have a := compare_steps (u:=u) (i:=i+k) (n:=i+2*r) (j:=i+r+k)
        (fun s l b ↦ f s (by omega) b) (by omega) (by omega)
      change u (i+k+1)+u (i+r) ≤ u i+u (i+r+k+1)
      omega
  have h := g r le_rfl
  rw [show i+r+r=i+2*r by omega] at h
  omega

theorem square (hv : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (l : 2048 ≤ K) (late : 16*v < K) : 2*(v+2)^2 < K := by
  by_contra! sm
  have big : 30 ≤ v := by
    by_contra! small
    have := Nat.pow_le_pow_left (show v+2 ≤ 31 by omega) 2
    norm_num at this
    omega
  let r := (v+1)/12
  let i := v+1-2*r
  have a : i+2*r=v+1 := by unfold i r;omega
  have z : v ≤ 18*r := by unfold r;omega
  have b : 5*(v+1) ≤ 6*i := by unfold i r;omega
  have t := twice (u:=u) (i:=i) (r:=r) (fun j lo hi ↦ stable big p e l late sm (by omega) (by omega))
  have q := Cross.all_distinct (by omega : 2 ≤ v) hm p (by omega)
    (show i < i+r by omega) (by omega)
  have w := Cross.gap_ceiling (by omega : 2 ≤ v) (p i (by omega)) (p (i+r) (by omega))
    (p (i+2*r) a.le) (by ring) q (by omega)
  have s : r ≤ u (i+r)-u i := by
    have inc (j : ℕ) (h : j ≤ r) : u i+j ≤ u (i+j) := by
      induction j with
      | zero => simp
      | succ j ih =>
        have t0 := ih (by omega)
        have t1 := Cross.all_distinct (by omega : 2 ≤ v) hm p (by omega)
          (show i+j < i+j.succ by omega) (by omega)
        exact (Nat.succ_le_succ t0).trans t1
    have := inc r le_rfl
    omega
  have m0 := height hv p e l (by omega : 5*(v+1) ≤ 6*(i+r)) (by omega)
  have p1 := Nat.mul_le_mul (show 1500 ≤ u (i+r) by omega) (Nat.pow_le_pow_left s 2)
  have p2 := Nat.pow_le_pow_left z 2
  have t0 : 2*(v^2+v-2) ≤ 2*(v^2+v) := by omega
  linarith only [w,t0,p1,p2,Nat.mul_le_mul_left v big,big]

end A366724.Bend
#print axioms A366724.Bend.stable
#print axioms A366724.Bend.square
