import OpenSound
import ExactRoot

namespace A366724.Opening
open Local Depot Quartic
variable {x y z m v i j k l K b s : ℕ} {u : ℕ → ℕ}

theorem edges (vk : 20*v*(v+1) ≤ K) (bk : 13*K ≤ 20*b) :
    2*(12*K*v*(v+1)) ≤ 3*b^2 := by
  have a := Nat.mul_le_mul_left K vk
  have h := Nat.pow_le_pow_left bk 2
  linarith only [a,h,Nat.zero_le (b^2)]

theorem zone (hv : 2 ≤ v) (e : Cross.located v x i) (hi : i ≤ K) :
    floor24 i ≤ 24*(x+1) ∧ 24*(x+1) ≤ floor24 i+12*K*v*(v+1) := by
  have a := converted hv e
  have p := a.level
  have l := a.hi
  rw [ceil24,width24,if_neg (by omega : v ≠ 1)] at l
  have u := Nat.mul_le_mul_left (4*v*(v+1)) (show 3*i+2-2*v ≤ 3*K by omega)
  exact ⟨a.lo,by linarith only [l,u]⟩

theorem shape (hv : 2 ≤ v) (f : Cross.located v x i)
    (g : Cross.located v y j) (h : Cross.located v z k)
    (i0 : i ≤ K) (j0 : j ≤ K) (k0 : k ≤ K)
    (e : x+z=2*y) (w : 2*(12*K*v*(v+1)) ≤ 3*b^2) :
    floor24 i+floor24 k ≤ 2*floor24 j+3*b^2 ∧
    2*floor24 j ≤ floor24 i+floor24 k+3*b^2 := by
  have a := zone hv f i0
  have c := zone hv g j0
  have t := zone hv h k0
  omega

theorem short (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (far : 16*v < K)
    (w : 3*s ≤ v+1) (q : v+1 ≤ 5*s) (eq : b=u s)
    (le : u 0 ≤ 2048) :
    1350 ≤ b ∧ ¬Free b := by
  obtain ⟨l,cap,h⟩ := Trio.frame hv hm p e far w q
  rw [← eq,Trio.mid] at h
  have budget := edges cap (by omega : 13*K ≤ 20*b)
  have less (j : ℕ) (g : j ≤ v+1) : u j ≤ K :=
    (Cross.path_mono p g le_rfl).trans_eq e.symm
  have inc := Cross.all_distinct hv hm p (by omega) (show s < 2*s by omega) (by omega)
  have c0 := (as_pos (p (2*s) (by omega))).2.1
  have d0 := (as_pos (p (3*s) w)).2.1
  have a0 := (as_pos (p 0 (by omega))).2.1
  have a := shape hv (p 0 (by omega)) (p s (by omega)) (p (2*s) (by omega))
    (less _ (by omega)) (less _ (by omega)) (less _ (by omega)) (by ring) budget
  have c := shape hv (p s (by omega)) (p (2*s) (by omega)) (p (3*s) w)
    (less _ (by omega)) (less _ (by omega)) (less _ w) (by ring) budget
  rw [← eq] at a c
  refine ⟨by omega,fun bad ↦ bad (u 0) (u (2*s)) (u (3*s)) ?_⟩
  exact ⟨le,by omega,⟨by omega,by omega,by omega⟩,⟨by omega,by omega,by omega⟩,by omega⟩

theorem limited (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (far : 16*v < K)
    (w : 3*s ≤ v+1) (q : v+1 ≤ 5*s)
    (le : u 0 ≤ 2048) (size : Trio.mid (u s) ≤ 2^100000) : u s < 1250000 := by
  have z := Trio.cut hv hm p e far w q rfl size
  have a := (Trio.any_box hv (p 0 (by omega))).2
  rw [zero_mul,add_zero] at a
  have c : 8*Trio.date x ≤ 128*2050^4 := by
    have t := Nat.pow_le_pow_left (show u 0+2 ≤ 2050 by omega) 4
    unfold Trio.date
    unfold Bend.stamp at a
    omega
  by_contra! bad
  have l : 2500000 ≤ Trio.mid (u s) := by unfold Trio.mid;omega
  have large := Nat.pow_le_pow_left l 12
  exact large.not_gt (z.trans_le ((Nat.pow_le_pow_left c 5).trans
    (by decide +kernel : (128*2050^4:ℕ)^5 ≤ 2500000^12)))

end A366724.Opening
#print axioms A366724.Opening.short
#print axioms A366724.Opening.limited
