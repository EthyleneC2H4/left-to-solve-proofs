import PinRow
namespace A366724.Pin
variable {k t d a b j x y w z m n : ℕ} {rev : Bool}

theorem shl (h : x.testBit y=true) (e : z=w+y) : (x <<< w).testBit z=true := by
  rw [e,Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq,Nat.add_sub_cancel_left]
  exact ⟨by omega,h⟩

structure Point (k d j y : ℕ) : Prop where
  l : 1 ≤ d
  h : d ≤ k
  r : j ≤ k-d
  e : y=arc k (d-1)+j*d

namespace Point
variable (p : Point k d j y)
include p

theorem bounds : arc k (d-1) ≤ y ∧ y < arc k d := by
  have z := Nat.mul_le_mul_left d p.r
  have b := arc_pred p.l p.h
  rw [show k+1-d=k-d+1 by have := p.h;omega,Nat.mul_succ] at b
  rw [p.e,mul_comm j]
  have := p.l
  omega

theorem field (a0 : a < d) (b0 : d ≤ b) (cap : b ≤ k) :
    arc k a ≤ y ∧ y < arc k b :=
  ⟨(arc_mono (by omega : a ≤ d-1) (by omega)).trans p.bounds.1,
    p.bounds.2.trans_le (arc_mono b0 cap)⟩

theorem back : arc k d-1-y=(d-1)+d*(k-d-j) := by
  have z := Nat.mul_le_mul_left d p.r
  have h := p.l
  have b := arc_pred p.l p.h
  rw [show k+1-d=k-d+1 by have := p.h;omega,Nat.mul_succ] at b
  rw [p.e,mul_comm j,Nat.mul_sub_left_distrib]
  omega

theorem leaf (ht : 0 < t) (rev : Bool) :
    (segment k t rev 0 (d-1) 1).testBit
      (if rev then t*(arc k d-1-y) else t*(y-arc k (d-1)))=true := by
  have pd := p.l
  have dk := p.h
  have jm := p.r
  have u : 0 < t*d := by positivity
  cases rev with
  | false =>
    simp only [segment,show d-1+1=d by omega, Bool.false_eq_true,if_false]
    refine shl (row_ok (n:=k-(d-1)) u (j:=j) (by omega)) ?_
    rw [p.e,Nat.add_sub_cancel_left];ring
  | true =>
    simp only [segment,show d-1+1=d by omega,if_true]
    refine shl (row_ok (n:=k-(d-1)) u (j:=k-d-j) (by omega)) ?_
    rw [p.back,Nat.mul_add,Nat.mul_assoc]

theorem in_segment (ht : 0 < t) (rev : Bool) (size : n ≤ 2^z)
    (ad : a < d) (be : d ≤ a+n) (cap : a+n ≤ k) :
    (segment k t rev z a n).testBit
      (if rev then t*(arc k (a+n)-1-y) else t*(y-arc k a))=true := by
  induction z generalizing a n with
  | zero =>
    rw [pow_zero] at size
    have g := p.leaf ht rev
    rw [show n=1 by omega,show a+1=d by omega]
    rwa [show d-1=a by omega] at g
  | succ z ih =>
    rw [pow_succ] at size
    cases n with
    | zero => omega
    | succ m =>
      let h := (m+1)/2
      have le : h ≤ 2^z := by unfold h;omega
      have re : m+1-h ≤ 2^z := by unfold h;omega
      have endpt : a+h+(m+1-h)=a+(m+1) := by unfold h;omega
      have step : a+h ≤ a+(m+1) := by omega
      have w := arc_mono step cap
      have v := arc_mono (Nat.le_add_right a h) (step.trans cap)
      rw [segment]
      change ((if rev then segment k t rev z (a+h) (m+1-h) |||
        (segment k t rev z a h <<< (t*(arc k (a+m+1)-arc k (a+h))))
        else segment k t rev z a h |||
        (segment k t rev z (a+h) (m+1-h) <<< (t*(arc k (a+h)-arc k a)))) : ℕ).testBit _=true
      rw [Nat.add_assoc a m 1]
      rcases le_or_gt d (a+h) with l|l
      · have r := ih le ad l (by omega)
        have f := p.field ad l (by omega)
        cases rev <;> simp only [Bool.false_eq_true,if_false,if_true,Nat.testBit_or,
          Bool.or_eq_true] at r ⊢
        · exact Or.inl r
        exact Or.inr (shl r (by rw [← Nat.mul_add];congr 1;omega))
      have r := ih re l (by omega) (by omega)
      rw [endpt] at r
      have f := p.field l be cap
      cases rev <;> simp only [Bool.false_eq_true,if_false,if_true,Nat.testBit_or,
        Bool.or_eq_true] at r ⊢
      · exact Or.inr (shl r (by rw [← Nat.mul_add];congr 1;omega))
      exact Or.inl r

theorem bit (ht : 0 < t) (rev : Bool) :
    (grid k t rev).testBit (if rev then t*(len k-1-y) else t*y)=true := by
  have h := p.in_segment ht rev (Nat.lt_log2_self (n:=k)).le (a:=0) p.l
    (by have := p.h;omega) (by omega)
  simpa only [Nat.zero_add,show arc k 0=0 by simp [arc],Nat.sub_zero,len,grid] using h

end Point
end A366724.Pin
#print axioms A366724.Pin.Point.bit
