import RetBig
import HorizFinish
namespace A366724.Return.Wall
open Local Narrowing
open Seven (heading)
variable {v K A x m : ℕ} (p : Wall K v A x m)
include p

theorem tight (u0 : A+2 ≤ K) : Brief K A m := by
  have big := p.big
  have lo : 600 ≤ K := by omega
  have len := p.short
  have hm := p.step
  have va := p.va
  have vk := va.trans p.ak.le
  have e := p.room
  have l := p.lo
  have en := p.top
  have edge := p.ends
  have close := p.mass
  have q := total lo close va (by omega) l en
  let r := K-v
  have r0 : 2 ≤ r := by unfold r;omega
  have t : 5*r*(r-1)*K ≤ 12*(m+K) := by
    unfold Rigid.distance at edge
    have v1 := mul_le_mul_of_nonneg_left (show 5*(K:ℤ) ≤ 2*((K:ℤ)+1+2*v) by omega)
      (show 0 ≤ ((K:ℤ)-v)*(K-v-1:ℤ) by exact mul_nonneg (by omega) (by omega))
    apply Int.ofNat_le.mp
    unfold r
    push_cast [Nat.cast_sub vk,Nat.cast_sub (show 1 ≤ K-v by omega)] 
    linarith only [v1,edge]
  have kp : 0 < K := by omega
  have rr : 5*r*(r-1) ≤ 50*K := by
    apply Nat.le_of_mul_le_mul_right _ kp
    have h := Rotation.budget lo close va (by omega) l en
    have s := Nat.mul_le_mul_right (K^2) (show K-A+1 ≤ 18 by omega)
    linarith only [h,s,t,Nat.mul_le_mul_right K big,Nat.zero_le (K^2)]
  have c : 43*K ≤ 50*v := by
    by_contra! bad
    have a : 13*K ≤ 100*(r-1) := by unfold r;omega
    have b := Nat.mul_le_mul a (show 13*K ≤ 100*r by omega)
    linarith only [b,rr,Nat.mul_le_mul_right K lo,kp]
  have cost : 5*m ≤ (K-A+1)*K^2 := by
    apply Nat.le_of_mul_le_mul_right _ kp
    linarith only [q,Nat.mul_le_mul_right m c,Nat.zero_le ((K-A+1)*K^3)]
  refine ⟨lo,len,u0,hm,cost,?_⟩
  intro short
  have c1 : 9*K ≤ 10*v := by
    by_contra! h
    have y := Nat.mul_le_mul_right (K^2) (show K-A+1 ≤ 11 by omega)
    have d : 98*K ≤ 1000*(r-1) := by unfold r;omega
    have e0 := Nat.mul_le_mul d (show 100*K ≤ 1000*r by unfold r;omega)
    have a := Nat.mul_le_mul_right K e0
    have b := Nat.mul_le_mul_right (K^2) lo
    linarith only [t,cost,y,a,b,Nat.mul_le_mul_right K big,show 0 < K^2 by positivity]
  apply Nat.le_of_mul_le_mul_right _ kp
  linarith only [Nat.mul_le_mul_right m c1,q,Nat.zero_le ((K-A+1)*K^3)]


theorem shorter (u0 : A+2 ≤ K) : K ≤ A+8 := by
  have d := p.tight u0
  by_contra! many
  obtain ⟨k,n,a,c,h,j,f,g⟩ := d.bar (by omega)
  have top := d.short
  have lo := p.big
  have hm := p.step
  have vk : v+3 ≤ k := by have := p.va;omega
  have l : x < Local.start (k-3) := p.left.trans_le (Local.start_mono (by omega))
  have pts := p.prior
  rcases lt_or_ge (heading k n m) 0 with z|z
  · have w := g z
    refine Bias.stop (g:=false) (n:=n) (by omega) vk ?_ ?_ ?_ l (by omega) hm pts
    · norm_num [Bias.bottom]
      exact_mod_cast d.lower a w
    · change (-140:ℤ)*(k:ℤ)^2 ≤ _
      exact h
    · norm_num [Bias.high]
      linarith only [z]
  rcases le_or_gt (10*heading k n m) (121*(k:ℤ)^2) with y|y
  · have v0 : Chord.headingOK k (heading k n m) := ⟨z,y⟩
    exact Chord.stop (by omega) v0
      (Chord.feasible (by omega) vk (d.mid a) v0 l (by omega) hm pts)
  have w := f y
  refine Bias.stop (g:=true) (n:=n) (by omega) vk ?_ y.le j l (by omega) hm pts
  norm_num [Bias.bottom]
  exact_mod_cast d.upper a w

end A366724.Return.Wall
#print axioms A366724.Return.Wall.tight
#print axioms A366724.Return.Wall.shorter
