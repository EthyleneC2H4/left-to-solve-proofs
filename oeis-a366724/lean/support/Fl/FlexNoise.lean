import FlexJump
import FlexGap

namespace A366724.Flex
open Seven Nine
variable {k i b d s t r : ℤ} {q : Part}

theorem noise (kp : 22000 ≤ k) (ip : |i| ≤ 4) (sp : |s| ≤ 30)
    (dc : Span k d) (c : Token (k+i) (d+s) t) :
    -(3200*k) ≤ delta k d i s t ∧ delta k d i s t ≤ 8600*k := by
  obtain ⟨dl,du⟩ := dc
  have i0 := abs_le.mp ip
  have s0 := abs_le.mp sp
  obtain ⟨t0,t1⟩ := c.2.2
  have a := I.times (show |18*k-1| ≤ 18*k by rw [abs_le];omega) (I.power 2 ip)
  have h := I.times (show |4*k+6| ≤ 4*k+6 by rw [abs_le];omega) (I.power 3 ip)
  have h2 := I.times (show |12*d| ≤ 9*k by rw [abs_le];omega) ip
  have ab : |rest0 k d i| ≤ 600*k :=
    (I.minus (I.plus (I.plus a h) (I.power 4 ip)) h2).trans (by linarith only [kp])
  have z := I.times (show |24*d+12| ≤ 18*k+12 by rw [abs_le];omega) ip
  have f : |rest1 k d i t| ≤ 85*k :=
    (I.plus z (show |12*k-24*t+8| ≤ 12*k+8 by rw [abs_le];omega)).trans (by omega)
  have g := I.plus (I.minus ab (I.times f sp)) (I.scale 8 (I.power 3 sp))
  push_cast at g
  obtain ⟨gl,gr⟩ := abs_le.mp g
  have w := mul_nonneg (show 0 ≤ 24*d-12*i-12*k by omega) (sq_nonneg s)
  have v := mul_le_mul (show 24*d-12*i-12*k ≤ 6*k+48 by omega)
    (show s^2 ≤ 900 by nlinarith only [s0.1,s0.2]) (sq_nonneg s) (by omega)
  unfold delta
  constructor <;> linarith only [gl,gr,kp,v,w]

theorem speed (kp : 22000 ≤ k) (dc : Span k d)
    (bp : 0 ≤ b ∧ 10*b ≤ 121*k^2) :
    ∃ a : ℤ, -15000 ≤ a ∧ a ≤ 13000 ∧
      0 ≤ 10000*vel b d - width k d*a ∧ 10000*vel b d - width k d*a < width k d := by
  have wp : 0 < width k d := by
    linarith only [wide dc,show 0 < k^2 by positivity]
  obtain ⟨dl,du⟩ := dc
  have w : -15000*width k d ≤ 10000*vel b d := by
    have t := mul_le_mul_of_nonneg_right du (show 0 ≤ d by omega)
    unfold width vel
    linarith only [bp.1,t]
  have z : 10000*vel b d ≤ 13000*width k d := by
    have t := mul_nonneg (show 0 ≤ 100*d-66*k by omega) (show 0 ≤ 96*k-100*d by omega)
    have h := mul_le_mul_of_nonneg_left dl (show 0 ≤ k by omega)
    unfold width vel
    linarith only [bp.2,t,h,sq_nonneg k]
  let a := (10000*vel b d)/width k d
  have l := Int.emod_nonneg (10000*vel b d) wp.ne'
  have u := Int.emod_lt_of_pos (10000*vel b d) wp
  rw [Int.emod_def] at l u
  refine ⟨a,(Int.le_ediv_iff_mul_le wp).mpr w,?_,l,u⟩
  apply le_of_mul_le_mul_left _ wp
  unfold a
  linarith only [l,z]

theorem accel (p : Spot q k d) :
    q.bot*width k d ≤ 60000*k^2 ∧ 60000*k^2 ≤ q.top*width k d := by
  obtain ⟨⟨l,h,u,r,s,t,z⟩,kp,a,b⟩ := p
  have k0 : 0 ≤ k := by omega
  have x := mul_le_mul_of_nonneg_right l k0
  have y := mul_le_mul_of_nonneg_right h.le k0
  have m := mul_nonneg (sub_nonneg.mpr a) (show 0 ≤ 100*d+q.lo*k-100*k by omega)
  have n := mul_nonneg (sub_nonneg.mpr b) (show 0 ≤ 100*d+q.hi*k-100*k by omega)
  unfold width
  constructor
  · linarith only [mul_nonneg r m,mul_le_mul_of_nonneg_right t (sq_nonneg k)]
  · linarith only [mul_nonneg s n,mul_le_mul_of_nonneg_right z (sq_nonneg k)]

theorem hi_approx (p : Spot q k d) (x : ℤ) :
    60000*k^2*x ≤ width k d*Flex.high q x := by
  obtain ⟨a,b⟩ := accel p
  have wp : 0 ≤ width k d := by linarith only [wide (range_period p),sq_nonneg k]
  rcases le_total 0 x with z|z
  · exact (mul_le_mul_of_nonneg_right b z).trans ((by ring :
      q.top*width k d*x=width k d*(q.top*x)).le.trans (mul_le_mul_of_nonneg_left
        (le_max_right _ _) wp))
  exact (mul_le_mul_of_nonpos_right a z).trans ((by ring :
    q.bot*width k d*x=width k d*(q.bot*x)).le.trans (mul_le_mul_of_nonneg_left
      (le_max_left _ _) wp))
end A366724.Flex
#print axioms A366724.Flex.noise
#print axioms A366724.Flex.accel
