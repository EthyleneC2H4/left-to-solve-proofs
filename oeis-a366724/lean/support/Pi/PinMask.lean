import PinRun
import PinClip
namespace A366724.Pin
variable {q : Task} {d j y r n z : ℕ}

def Every (q : Task) (y r : ℕ) : Prop :=
  ∀ b : ℤ, |b| ≤ 3 → Occ (stage q b) (y+offset q b-b*r)

theorem mask_hit (h : Point q.k d j y) (lt : r < days q) (u : Every q y r) :
    (mask q d j).testBit (2*r)=true := by
  have a := forward (b:=-1) (by decide) (by decide) (by decide) h lt (u _ (by decide))
  have b := backward (b:=1) (by decide) (by decide) (by decide) h lt (u _ (by decide))
  have c := forward (b:=-2) (by decide) (by decide) (by decide) h lt (u _ (by decide))
  have e := backward (b:=2) (by decide) (by decide) (by decide) h lt (u _ (by decide))
  rw [show 2/(-2:ℤ).natAbs=1 by decide,one_mul] at c
  rw [show 2/(2:ℤ).natAbs=1 by decide,one_mul] at e
  simp only [mask,Nat.testBit_and,Bool.and_eq_true,Nat.testBit_shiftRight]
  refine ⟨⟨⟨a,b⟩,c,e⟩,?_⟩
  rw [Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
  omega

theorem one_bad (h : Every q y r) : one q y r=false := by
  have a := (h 3 (by decide)).bit
  have b := (h (-3) (by decide)).bit
  rw [neg_mul,sub_neg_eq_add] at b
  simp only [one,decide_eq_true a.1,decide_eq_true b.1,a.2,b.2,Bool.and_self,Bool.not_true]

theorem active (h : z.testBit n=true) : z ≠ 0 := by
  intro e
  rw [e,Nat.testBit_lt_two_pow (Nat.two_pow_pos _)] at h
  contradiction

theorem rest_bad (h : Every q y r) (hit : z.testBit (2*r)=true)
    (checked : rest q y n z=true) : False := by
  induction n generalizing z with
  | zero =>
    rw [rest,beq_iff_eq] at checked
    exact active hit checked
  | succ n ih =>
    rw [rest,if_neg (mt beq_iff_eq.mp (active hit)),Bool.and_eq_true] at checked
    by_cases t : locate 23 z=2*r
    · have f := checked.1
      rw [t,Nat.mul_div_cancel_left _ (by decide : 0 < 2),one_bad h] at f
      contradiction
    refine ih ?_ checked.2
    rw [Nat.testBit_xor,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow,decide_eq_false t,hit]
    rfl

theorem no_path (checked : run q=true) (h : Point q.k d j y)
    (a : floorY q ≤ 2400*y) (b : 2400*y ≤ roofY q) (lt : r < days q)
    (p : Every q y r) : False := by
  have t := scan_good.mp checked d h.l (by have := h.h;omega)
  have u := h.bounds
  rw [check,if_neg (by omega),all_good] at t
  have v := t j (by have := h.r;have := h.h;omega)
  have m := mask_hit h lt p
  rw [tryAt,← h.e,if_neg (by omega),if_neg (mt beq_iff_eq.mp (active m))] at v
  exact rest_bad p m v
end A366724.Pin
#print axioms A366724.Pin.no_path
