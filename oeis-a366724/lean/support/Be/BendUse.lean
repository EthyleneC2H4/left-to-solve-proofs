import BendOdd
import BendThree
import BendRise
namespace A366724.Bend
variable {x v m K i : ℕ} {u : ℕ → ℕ}

theorem third_bound (hv : 10 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (l : 2048 ≤ K) (sm : 2*(v+2)^2 < K) :
    9*(v+1)^3 < 5*(K+1) := by
  let j := v-2
  have jv : j+3=v+1 := by unfold j;omega
  have w := strict hv hm p e sm jv
  have start := floor_phase hv p e l jv
  have h (i : ℕ) (lo : j ≤ i) (hi : i ≤ v+1) :=
    around l sm (by omega : 3 ≤ v)
      (show 4*K ≤ 5*u i by have := Cross.path_mono p lo hi;omega) (p i hi)
  rw [e] at w ⊢
  have y : x+(v+1)*m=x+(j+3)*m := by rw [jv]
  exact growth (n:=v+1) (m:=m) (d:=x+(v+1)*m) (by omega) (by omega)
    (by rw [y];ring) (by rw [y];ring) (by rw [y];ring)
    (h j le_rfl (by omega)) (h (j+1) (by omega) (by omega))
    (h (j+2) (by omega) (by omega)) (h (v+1) (by omega) le_rfl) w

theorem far_size (l : 2048 ≤ K) (small : 3*K ≤ 5*err v) : 10 ≤ v := by
  by_contra! bad
  have h := Nat.mul_le_mul (Nat.mul_le_mul_left 12 (show v ≤ 9 by omega))
    (show v+1 ≤ 10 by omega)
  unfold err at small
  omega

theorem clash (hv : 10 ≤ v) (g : 9*(v+1)^3 < 5*(K+1)) (h : 3*K ≤ 5*err v) : False := by
  obtain ⟨z,rfl⟩ := Nat.exists_eq_add_of_le hv
  unfold err at h
  linarith only [g,h,Nat.zero_le z,Nat.zero_le (z^2),Nat.zero_le (z^3)]

theorem start_bound (hv : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (l : 2048 ≤ K) :
    K ≤ 2*(u 0+2)^2 := by
  by_contra! sm
  have r := square_or_small hv p e l sm
  have z := far_size l r
  have u0 := (Local.as_pos (p 0 (by omega))).2.1
  have y := Nat.pow_le_pow_left (Nat.add_le_add_right u0 2) 2
  exact clash z (third_bound z hm p e l (by omega)) r

end A366724.Bend
#check @A366724.Bend.start_bound
#print axioms A366724.Bend.third_bound
#print axioms A366724.Bend.start_bound
