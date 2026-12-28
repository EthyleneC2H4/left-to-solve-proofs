import WeightLimit
namespace A366724.Span
open A366724.Cross
variable {v x m K S i j : ℕ} {u : ℕ → ℕ}

structure Short (v x m K S : ℕ) (u : ℕ → ℕ) : Prop where
  hv : 2 ≤ v
  hm : 1 ≤ m
  path : Cross.path v x m u
  last : K=u (v+1)
  big : 2048 ≤ K
  far : 16*v < K
  size : K+2=u 0+S
  near : 4096*S<K

namespace Short
variable (a : Short v x m K S u)
include a

theorem zone (hi : i ≤ v+1) :
    1500 ≤ u i ∧ K ≤ 2*u i ∧ u i ≤ K ∧
      4*v ≤ u i ∧ 2*(v^2+v-2) < u i ∧ 8*(v*(v+1)) ≤ u i := by
  have h := a.hv
  have r := (Trio.frame a.hv a.hm a.path a.last a.far
    (s:=(v+1)/3) (by omega) (by omega)).2.1
  have l := Cross.path_mono a.path (Nat.zero_le i) hi
  have k := Cross.path_mono a.path hi le_rfl
  have b := a.big
  have e := a.last
  have t := a.size
  have s := a.near
  have f := a.far
  rw [show 20*v*(v+1)=20*(v^2+v) by ring] at r
  rw [show v*(v+1)=v^2+v by ring]
  omega

theorem strict (lt : i < j) (hj : j ≤ v+1) : u i < u j :=
  Cross.all_distinct a.hv a.hm a.path (by have := a.far;have := a.last;omega) lt hj

theorem slowing (hi : i+2 ≤ v+1) : u (i+2)-u (i+1) < u (i+1)-u i := by
  exact Bend.descending a.hv (a.path i (by omega)) (a.path (i+1) (by omega))
    (a.path (i+2) hi) (by ring) (a.strict (by omega) (by omega))
    (a.zone (i:=i+1) (by omega)).2.2.2.2.1

theorem step_size (hi : i < v+1) : u i+(v+1) ≤ u (i+1)+i := by
  have h (j : ℕ) (hj : j ≤ v) :
      u (v-j)+(v+1) ≤ u (v-j+1)+(v-j) := by
    induction j with
    | zero =>
      rw [Nat.sub_zero]
      have w := a.strict (show v < v+1 by omega) le_rfl
      omega
    | succ j ih =>
      specialize ih (by omega)
      have f := a.slowing (i:=v-(j+1)) (by omega)
      rw [show v-(j+1)+1=v-j by omega,show v-(j+1)+2=v-j+1 by omega] at f
      rw [show v-(j+1)+1=v-j by omega]
      omega
  have k := h (v-i) (by omega)
  rwa [show v-(v-i)=i by omega] at k

theorem cost : (v+1)^2 ≤ 2*S := by
  have h (j : ℕ) (hj : j ≤ v+1) :
      2*u 0+j*(2*(v+1)+1) ≤ 2*u j+j^2 := by
    induction j with
    | zero => simp
    | succ j ih =>
      linarith only [ih (by omega),a.step_size hj]
  have t := h (v+1) le_rfl
  rw [← a.last] at t
  linarith only [t,a.size,Nat.zero_le v]

end Short
end A366724.Span
#print axioms A366724.Span.Short.zone
#print axioms A366724.Span.Short.cost
