import PinGrid
namespace A366724.Pin
variable {q : Task} {d j y k r i z n g s : ℕ} {p : ℤ}

theorem clip_has (h : g.testBit r = true) (eq : (r:ℤ)=p+s) (lt : s < n) :
    (clip g p n).testBit s=true := by
  rw [clip,Nat.testBit_and,Bool.and_eq_true,show (1:ℕ) <<< n=2^n by simp [Nat.shiftLeft_eq],
    Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
  refine ⟨?_,lt⟩
  rw [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq,Nat.testBit_shiftRight]
  exact ⟨by omega,by rwa [show p.toNat + (s-(-p).toNat)=r by omega]⟩

def Occ (k : ℕ) (w : ℤ) : Prop :=
  ∃ d j y, Point k d j y ∧ (y:ℤ)=w

theorem Occ.bit {w : ℤ} (h : Occ k w) :
    0 ≤ w ∧ (grid k 1 false).testBit w.toNat = true := by
  obtain ⟨d,j,y,e,rfl⟩ := h
  exact ⟨by omega,by simpa using e.bit (by decide : 0 < 1) false⟩

theorem Point.finish (h : Point k d j y) :
    arc k d=y+d+d*(k-d-j) := by
  have t := h.r
  have cap := h.h
  have a := h.e
  rw [arc_pred h.l cap,show k+1-d=k-d+1 by omega,Nat.mul_succ,
    show d*(k-d-j)=d*(k-d)-d*j by exact Nat.mul_sub_left_distrib _ _ _,a,mul_comm j]
  have u := Nat.mul_le_mul_left d t
  omega

theorem forward {b : ℤ} (bb : b < 0) (f : 0 < 2/b.natAbs)
    (v : ((2/b.natAbs:ℕ):ℤ)*b = -2)
    (h : Point q.k d j y) (lt : r < days q)
    (hit : Occ (stage q b) (y+offset q b-b*r)) :
    (sectionW q d b).testBit ((2/b.natAbs)*(d*j)+2*r)=true := by
  obtain ⟨d',j',s',t,ts⟩ := hit
  let a := 2/b.natAbs
  have u := t.bit f false
  rw [if_neg (by decide : ¬(false=true))] at u
  simp only [sectionW,if_neg (not_lt.mpr bb.le)]
  apply clip_has u
  · have z := congrArg (fun z : ℕ ↦ (z:ℤ)) h.e
    push_cast only [Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat] at z ⊢
    linarith only [congrArg (fun t : ℤ ↦ ((2/b.natAbs:ℕ):ℤ)*t) ts,
      congrArg (fun t : ℤ ↦ ((2/b.natAbs:ℕ):ℤ)*t) z, congrArg (fun w : ℤ ↦ w*(r:ℤ)) v]
  rw [← mul_assoc]
  have m := Nat.mul_le_mul_left (a*d) h.r
  change a*d*j+2*r < 2*days q+a*d*(q.k-d)
  omega

theorem backward {b : ℤ} (bb : 0 < b) (f : 0 < 2/b.natAbs)
    (v : ((2/b.natAbs:ℕ):ℤ)*b = 2)
    (h : Point q.k d j y) (lt : r < days q)
    (hit : Occ (stage q b) (y+offset q b-b*r)) :
    (sectionW q d b).testBit ((2/b.natAbs)*(d*(q.k-d-j))+2*r)=true := by
  obtain ⟨d',j',s',t,ts⟩ := hit
  let a := 2/b.natAbs
  have u := t.bit f true
  rw [if_pos rfl] at u
  simp only [sectionW,if_pos bb]
  apply clip_has u
  · have z := congrArg (fun z : ℕ ↦ (z:ℤ)) h.finish
    have l : s' < len (stage q b) := (t.field t.l t.h le_rfl).2
    push_cast only [Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_one,Nat.cast_sub (by omega : 1 ≤ len (stage q b)),
      Nat.cast_sub (by omega : s' ≤ len (stage q b)-1)] at z ⊢
    linarith only [congrArg (fun t : ℤ ↦ ((2/b.natAbs:ℕ):ℤ)*t) ts,
      congrArg (fun t : ℤ ↦ ((2/b.natAbs:ℕ):ℤ)*t) z,congrArg (fun w : ℤ ↦ w*(r:ℤ)) v]
  rw [← mul_assoc]
  have m := Nat.mul_le_mul_left (a*d) (Nat.sub_le (q.k-d) j)
  change a*d*(q.k-d-j)+2*r < 2*days q+a*d*(q.k-d)
  omega
end A366724.Pin
#print axioms A366724.Pin.forward
#print axioms A366724.Pin.backward
