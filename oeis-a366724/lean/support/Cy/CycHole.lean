import CycBox
namespace A366724.Rotation
open Local Arc

def scale (q : Cell) := q.a^2*S*q.h^2
def radius (q : Cell) (i : ℕ) := 3*(q.h-S)*(q.a*S-(i+4)*q.h)^2
def last (K x m i : ℕ) := (start (K-i)-1-x)/m
def remain (K x m i : ℕ) := start (K-i)-(x+last K x m i*m)

variable {q : Cell} {K v x m i : ℕ}

theorem base_ratio (f : Fit q K m) (p : Run K v x m) :
    K^2*S*(q.h-S) ≤ v*(K-v+2)*q.h^2 := by
  have a : K*S ≤ v*q.h := by
    linarith only [Nat.mul_le_mul_right S p.lk,Nat.mul_le_mul_left v f.nonempty]
  have b := f.budget p
  have t : S ≤ q.h := by have := f.nonempty;omega
  have w : v+(K-v+2)=K+2 := by have := p.vk;omega
  have a' := Int.ofNat_le.mpr a
  have b' := Int.ofNat_le.mpr b
  have w' := Int.ofNat_inj.mpr w
  apply Int.ofNat_le.mp
  rw [Nat.cast_mul,Nat.cast_sub t]
  push_cast only [Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat] at a' b' w' ⊢
  have z := mul_nonneg (sub_nonneg.mpr a') (sub_nonneg.mpr b')
  have e := congrArg (fun y : ℤ ↦ y*((K:ℤ)*S*q.h)) w'
  linarith only [z,e,show 0 ≤ (K:ℤ)*S*q.h by positivity]

theorem edge_ratio (f : Fit q K m) (p : Run K v x m) (c : permit q i) :
    (K-v+2)*(q.a*S-(i+4)*q.h) ≤ (K-i-v-2)*(q.a*S) := by
  have r := f.room p c
  have t := c.2.1
  have d : q.a*S ≤ (K-v+2)*q.h := (Nat.mul_le_mul_right S f.low).trans (f.budget p)
  have w := Nat.mul_le_mul_left (i+4) d
  have z := Nat.mul_le_mul_right (q.a*S)
    (show K-v+2 ≤ K-i-v-2+(i+4) by omega)
  have e := Nat.mul_le_mul_left (K-v+2) (Nat.sub_add_cancel t).le
  linarith only [w,z,e]

theorem compare (f : Fit q K m) (p : Run K v x m) (c : permit q i) {r : ℕ}
    (lo : v*(K-i-v-2)^2 ≤ 2*r) : m*radius q i ≤ r*scale q := by
  let w := K-v+2
  let g := q.a*S-(i+4)*q.h
  have s0 := sp
  have a : K^2*S*(q.h-S) ≤ v*w*q.h^2 := base_ratio f p
  have b : (w*g)^2 ≤ ((K-i-v-2)*(q.a*S))^2 := Nat.pow_le_pow_left (edge_ratio f p c) 2
  have u := Nat.mul_le_mul_left (w*g^2) a
  have t := Nat.mul_le_mul_left (v*q.h^2) b
  have d := Nat.mul_le_mul_right ((q.a*S)^2*q.h^2) lo
  have e := Nat.mul_le_mul_right (S*(q.h-S)*g^2) (show 6*m ≤ w*K^2 from p.cap)
  apply Nat.le_of_mul_le_mul_left _ s0
  change S*(m*(3*(q.h-S)*g^2)) ≤ S*(r*(q.a^2*S*q.h^2))
  linarith only [u,t,d,e]

theorem sample (f : Fit q K m) (p : Run K v x m) (c : permit q i) :
    start (K-i)=x+last K x m i*m+remain K x m i ∧
    remain K x m i ≤ m ∧ m*radius q i ≤ remain K x m i*scale q := by
  have h := past f p c
  have r : start (K-i) ≤ x+(v+1)*m := (start_mono (Nat.sub_le _ _)).trans p.last
  have l : last K x m i*m ≤ start (K-i)-1-x := Nat.div_mul_le_self _ _
  have u : start (K-i)-1-x < (last K x m i+1)*m :=
    (Nat.div_lt_iff_lt_mul f.mp).mp (Nat.lt_succ_self _)
  have w : last K x m i < v+1 :=
    Nat.lt_of_mul_lt_mul_right (show last K x m i*m < (v+1)*m by omega)
  have b : x+last K x m i*m < start (K-i) := by omega
  rw [Nat.succ_mul] at u
  refine ⟨by unfold remain;omega,by unfold remain;omega,compare f p c ?_⟩
  have z := empty_tail (k:=K-i) p.hv (f.room p c)
    (le_refl (2*(K-i-v-2))) (p.hits _ w.le) b
  unfold remain
  linarith only [z]

end A366724.Rotation
#print axioms A366724.Rotation.base_ratio
#print axioms A366724.Rotation.sample
