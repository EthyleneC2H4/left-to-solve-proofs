import ArcBudget
namespace A366724.Steep
open Local Arc
variable {r K v H h D m : ℕ}

theorem scale_choice (vk : 2*r ≤ K) (big : 400*K^2 < r^3) :
    1600 ≤ r ∧ ∃ h, 46 ≤ h ∧ 5*r ≤ 4*h^2 ∧ 17*h*K < r*(r-1) := by
  have rp : 1600 ≤ r := by
    by_contra! small
    have t := Nat.mul_le_mul_right (r^2) small
    linarith only [t,big,Nat.pow_le_pow_left vk 2,Nat.zero_le (r^2)]
  let h := Nat.sqrt (4*r/3)
  have p : 46 ≤ h := Nat.le_sqrt'.mpr (by norm_num;omega)
  have a : h^2 ≤ 4*r/3 := Nat.le_sqrt'.mp (show h ≤ Nat.sqrt _ from le_rfl)
  have b : 4*r/3 < (h+1)^2 := Nat.sqrt_lt'.mp (show Nat.sqrt _ < h+1 from Nat.lt_succ_self h)
  refine ⟨rp,h,p,?_,?_⟩
  · linarith only [show 4*r < 3*(h+1)^2 by omega,Nat.mul_le_mul_right h p,p]
  by_contra! bad
  have u := Nat.pow_le_pow_left bad 2
  have v := Nat.mul_le_mul_left (K^2) (show 3*h^2 ≤ 4*r by omega)
  have z := Nat.mul_lt_mul_of_pos_left big (by omega : 0 < r)
  have small := Nat.mul_le_mul_left (r^2)
    (Nat.pow_le_pow_left (show 99*r ≤ 100*(r-1) by omega) 2)
  linarith only [u,v,z,small,Nat.zero_le (r^4)]

theorem tight (large : 1600 ≤ r) (near : K ≤ 2*v) (pos : 0 < K)
    (fix : 17*h*K < r*(r-1)) :
    204*h*K^2 < 25*(v*(r-4)^2) := by
  have t : 24*r*(r-1) ≤ 25*(r-4)^2 := by
    have h : r-4+4=r := by omega
    have e := congrArg (fun z : ℕ ↦ z^2) h
    have b := congrArg (fun z : ℕ ↦ z*r) (show r-1+1=r by omega)
    change (r-4+4)^2 = r^2 at e
    change (r-1+1)*r=r*r at b
    linarith only [e,b,Nat.mul_le_mul_right r large,h,large]
  have a := Nat.mul_lt_mul_of_pos_right fix pos
  have b := Nat.mul_le_mul_left (r*(r-1)) near
  linarith only [a,b,Nat.mul_le_mul_left v t]

theorem bent (large : 1600 ≤ r) (pos : 0 < K)
    (hs : 3*K ≤ 4*H) (cover : 6*m ≤ (r+2)*K^2) (scale : 5*r ≤ 4*h^2) :
    4*m < h*H^2*h := by
  have t := Nat.mul_le_mul scale (Nat.pow_le_pow_left hs 2)
  have u := Nat.mul_le_mul_right (K^2) large
  linarith only [cover,t,u,show 0 < K^2 by positivity]

theorem long_enough (pos : 0 < K) (_h0 : 46 ≤ h)
    (fix : 17*h*K < r*(r-1)) (g : r*(r-1)*K ≤ 3*m)
    (step : 100*m ≤ 34*(D+2)*K^2) : 2*h ≤ D := by
  have t := Nat.mul_lt_mul_of_pos_right fix pos
  have e : 1700*h < 102*(D+2) := by
    exact Nat.lt_of_mul_lt_mul_right (show 1700*h*K^2 < 102*(D+2)*K^2 by linarith only [step,g,t])
  omega

end A366724.Steep
#print axioms A366724.Steep.scale_choice
#print axioms A366724.Steep.tight
#print axioms A366724.Steep.bent
#print axioms A366724.Steep.long_enough
