import RetOnly
namespace A366724.Return
open Local RowTest Orbit
variable {K k v x m H z : ℕ} {s : ℕ → ℕ} {R : ℕ → ℕ → ℕ}

theorem border (c : Crossing s K v x m z) (b : 2048 ≤ K) (high : K ≤ 16*v^2) :
    Old K v x m :=
  ⟨b,high,c.step,c.low,c.vk,c.first,c.last.trans_eq c.endEq.symm,c.endEq.trans_lt c.top,
    fun _ h ↦ c.prior h⟩

structure Single (k v x m : ℕ) : Prop extends Wall (k+1) v k x m where
  close : 97*(k+1) ≤ 100*v
  cap : 25*m ≤ 9*(k+1)^2

theorem fit_single (p : Old (k+1) v x m) : Single k v x m := by
  have w := prior_stage p
  let K := k+1
  have lo : 2048 ≤ K := p.big
  have room : v+2 ≤ K := p.room
  have close : 3*K ≤ 4*v := w.mass
  have d : K-k+1=2 := by unfold K;omega
  have t := Narrowing.total (by omega : 600 ≤ K) close w.va (show k < K by unfold K;omega)
    w.lo p.top
  rw [d] at t
  have kp : 0 < K := by omega
  have e : 5*((K-v)*(K-v-1))*K ≤ 12*(m+K) := by
    have edge : Rigid.distance K v ≤ 24*((m:ℤ)+K) := p.ends
    unfold Rigid.distance at edge
    have v1 := mul_le_mul_of_nonneg_left (show 5*(K:ℤ) ≤ 2*((K:ℤ)+1+2*v) by omega)
      (show 0 ≤ ((K:ℤ)-v)*(K-v-1:ℤ) by exact mul_nonneg (by omega) (by omega))
    apply Int.ofNat_le.mp
    push_cast [Nat.cast_sub (show v ≤ K by omega),Nat.cast_sub (show 1 ≤ K-v by omega)]
    linarith only [v1,edge]
  have g : 100*m ≤ 45*K^2 := by
    apply Nat.le_of_mul_le_mul_right _ kp
    linarith only [t,Nat.mul_le_mul_right m close,Nat.zero_le (K^3)]
  have h : 97*K ≤ 100*v := by
    by_contra! bad
    have z := Nat.mul_le_mul (show 30*K ≤ 1000*(K-v) by omega)
      (show 29*K ≤ 1000*(K-v-1) by omega)
    linarith only [e,g,Nat.mul_le_mul_right K z,Nat.mul_le_mul_right K lo,
      Nat.mul_le_mul_right (K^2) lo,kp]
  refine ⟨w,h,?_⟩
  change 25*m ≤ 9*K^2
  apply Nat.le_of_mul_le_mul_right _ kp
  linarith only [t,Nat.mul_le_mul_right m h,Nat.zero_le (K^3)]

theorem grade_small (b : 2048 ≤ K) (h : 16*H^2 < K) : 100*(H+4) ≤ K := by
  have t : 16*H ≤ H^2+64 := by nlinarith [sq_nonneg ((H:ℤ)-8)]
  omega

end A366724.Return
#print axioms A366724.Return.fit_single
#print axioms A366724.Return.grade_small
