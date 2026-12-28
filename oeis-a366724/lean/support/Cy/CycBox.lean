import CycRate
namespace A366724.Rotation
open Local Arc

def S : ℕ := 262144
theorem sp : 0 < S := by decide

structure Cell where
  a : ℕ
  b : ℕ
  l : ℕ
  h : ℕ

structure Fit (q : Cell) (K m : ℕ) : Prop where
  init : 600 ≤ q.a
  low : q.a ≤ K
  high : K ≤ q.b
  s : 2*S ≤ q.l
  left : 6*m*q.l ≤ S*K^3
  right : S*K^3 ≤ 6*m*q.h
  mp : 1 ≤ m

structure Run (K v x m : ℕ) : Prop where
  hv : 2 ≤ v
  lk : K ≤ 2*v
  vk : v ≤ K
  cap : 6*m ≤ (K-v+2)*K^2
  last : start K ≤ x+(v+1)*m
  top : x+(v+1)*m < start (K+1)
  hits : line v x m

def permit (q : Cell) (i : ℕ) : Prop :=
  100*(i+1)*q.h ≤ 48*q.a*S ∧ (i+4)*q.h ≤ q.a*S ∧ 2*(i+1) ≤ q.a

variable {q : Cell} {K v x m i j : ℕ}

theorem past (f : Fit q K m) (p : Run K v x m) (c : permit q i) : x < start (K-i) := by
  have kp : 600 ≤ K := f.init.trans f.low
  have v0 := p.lk
  have i0 := c.2.2.trans f.low
  have s0 := sp
  have rate0 : 600*rate K ≤ 102*K^3 := by
    have e := rate_closed (show 2 ≤ K by omega)
    unfold Quartic.Q at e
    have a := mul_le_mul_of_nonneg_right (show (600:ℤ) ≤ K by omega) (sq_nonneg (K:ℤ))
    exact_mod_cast (show 600*(rate K:ℤ) ≤ 102*(K:ℤ)^3 by
      linarith only [e,a,Int.natCast_nonneg K,show (600:ℤ) ≤ K by omega,
        show (600:ℤ)*K ≤ (K:ℤ)^2 by nlinarith only [show (600:ℤ) ≤ K by omega]])
  have t : (i+1)*rate K ≤ v*m := by
    apply Nat.le_of_mul_le_mul_left _ s0
    have a := Nat.mul_le_mul_right ((i+1)*S) rate0
    have b := Nat.mul_le_mul_left (i+1) f.right
    have d := Nat.mul_le_mul_left m c.1
    have e := Nat.mul_le_mul_right (S*m) (show q.a ≤ 2*v by have := f.low;omega)
    linarith only [a,b,d,e,Nat.zero_le (v*S*m)]
  have u : start (K+1) ≤ start (K-i)+(i+1)*rate K := by
    have g (n : ℕ) (h : n ≤ i+1) :
        start (K-i+n) ≤ start (K-i)+n*rate K := by
      induction n with
      | zero => simp
      | succ n ih =>
        specialize ih (by omega)
        have z := (slope (v:=2) (a:=K-i+n) (K:=K) (b:=K)
          (by decide) (by omega) (by omega) le_rfl).1
        rw [← add_assoc,inc_start (by omega : 2 ≤ K-i+n),Nat.succ_mul]
        omega
    simpa only [show K-i+(i+1)=K+1 by omega] using g (i+1) le_rfl
  have w := p.top
  rw [Nat.succ_mul] at w
  omega

namespace Fit
variable (f : Fit q K m)
include f

theorem nonempty : 2*S ≤ q.h := by
  have t : 0 < 6*m := by have := f.mp;omega
  exact f.s.trans (Nat.le_of_mul_le_mul_left (f.left.trans f.right) t)

theorem hpos : 0 < q.h := by have := f.nonempty;have := sp;omega

theorem budget (p : Run K v x m) : K*S ≤ (K-v+2)*q.h := by
  have kp := f.init.trans f.low
  apply Nat.le_of_mul_le_mul_right _ (show 0 < K^2 by positivity)
  linarith only [f.right,Nat.mul_le_mul_right q.h p.cap]

theorem room (p : Run K v x m) (c : permit q i) : v+2 ≤ K-i := by
  have hp := f.hpos
  have z : i+4 ≤ K-v+2 := Nat.le_of_mul_le_mul_right
    ((c.2.1.trans (Nat.mul_le_mul_right _ f.low)).trans (f.budget p)) hp
  have vk := p.vk
  omega

end Fit
end A366724.Rotation
#print axioms A366724.Rotation.past
#print axioms A366724.Rotation.Fit.room
