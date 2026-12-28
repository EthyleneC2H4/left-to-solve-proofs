import ArcSym
namespace A366724.Symmetric
open Local Arc Steep
variable {v K x m A H h r : ℕ}

theorem narrow (huge : 1000000 ≤ K) (prev : r^3 ≤ 400*K^2) : 12*r ≤ K := by
  by_contra! bad
  have w := Nat.pow_lt_pow_left bad (by decide : 3 ≠ 0)
  rw [mul_pow] at w
  linarith only [prev,w,Nat.mul_le_mul_right (K^2) huge,Nat.zero_le (K^2)]

theorem scale (huge : 1000000 ≤ K) (big : 25*K^2 < r^3) :
    10000 ≤ r ∧ ∃ h, 100 ≤ h ∧ 17*h ≤ r ∧ 9*r ≤ 10*h^2 ∧ 5*h*K < r^2 := by
  have rp : 10000 ≤ r := by
    by_contra! small
    have a := Nat.pow_le_pow_left small.le 3
    have b := Nat.pow_le_pow_left huge 2
    norm_num at a b
    omega
  let h := Nat.sqrt r
  have hp : 100 ≤ h := Nat.le_sqrt'.mpr rp
  have u : h^2 ≤ r := Nat.le_sqrt'.mp (show h ≤ Nat.sqrt r from le_rfl)
  have w : r < (h+1)^2 := Nat.sqrt_lt'.mp (Nat.lt_succ_self h)
  have z : 100*h ≤ h^2 := by simpa [sq] using Nat.mul_le_mul_right h hp
  refine ⟨rp,h,hp,by omega,by linarith only [z,w,hp],?_⟩
  by_contra! bad
  have t := Nat.pow_le_pow_left bad 2
  have a := Nat.mul_le_mul_right (K^2) u
  have b := Nat.mul_lt_mul_of_pos_left big (show 0 < r by omega)
  linarith only [t,a,b]

theorem inside (rp : 10000 ≤ r) (vk : 11*K ≤ 12*v) (kp : 0 < K)
    (fix : 5*h*K < r^2) : 102*h*K^2 < 25*(v*(r-4)^2) := by
  have a := Nat.mul_lt_mul_of_pos_right fix kp
  have b := Nat.mul_le_mul_right (r^2) vk
  have w : 99*r^2 ≤ 100*(r-4)^2 := by
    have eq := congrArg (fun t : ℕ ↦ t^2) (show r-4+4=r by omega)
    have u : 9000 ≤ r-4 := by omega
    change (r-4+4)^2=r^2 at eq
    linarith only [eq,Nat.mul_le_mul_right (r-4) u,u]
  linarith only [a,b,Nat.mul_le_mul_left v w,Nat.zero_le (v*r^2)]

theorem space (rp : 10000 ≤ r) (hp : 100 ≤ h) (kp : 0 < K)
    (fix : 5*h*K < r^2) (g : r*(r-1)*K ≤ 3*m)
    (step : 5*m ≤ (K-A+1)*K^2) : 8*h+1 ≤ K-A := by
  have w : 49*r^2 ≤ 50*r*(r-1) := by
    have u := Nat.mul_le_mul_left r (show 49*r ≤ 50*(r-1) by omega)
    linarith only [u]
  have t := Nat.mul_lt_mul_of_pos_right fix kp
  have a : 49*h < 6*(K-A+1) := by
    apply lt_of_mul_lt_mul_right _ (Nat.zero_le (K^2))
    linarith only [t,g,step,Nat.mul_le_mul_right K w]
  omega

theorem bend (rp : 10000 ≤ r) (kp : 0 < K)
    (hs : 23*K ≤ 24*H) (cover : 6*m ≤ (r+2)*K^2) (scale : 9*r ≤ 10*h^2) :
    4*m < h*H^2*h := by
  have t := Nat.mul_le_mul scale (Nat.pow_le_pow_left hs 2)
  have u := Nat.mul_le_mul_right (K^2) rp
  linarith only [cover,t,u,show 0 < K^2 by positivity]

end A366724.Symmetric
#print axioms A366724.Symmetric.inside
#print axioms A366724.Symmetric.space
