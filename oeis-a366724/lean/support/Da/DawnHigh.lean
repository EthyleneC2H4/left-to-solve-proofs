import DawnPower
import Dawn64Done

namespace A366724.Dawn
open Quartic
variable {a d m : ℕ}

theorem diameter {Y D L : ℤ} (hd : 7 ≤ D) (dl : D ≤ L) (ly : L ≤ Y)
    (h : balance Y D L=0) : D*Y < 4*L^2 := by
  have k : 0 < 4*Y^2*(4*L^2-D*Y) - balance Y D L := by
    obtain ⟨u,p,rfl⟩ := exists_nonneg_add_of_le ly
    obtain ⟨v,q,rfl⟩ := exists_nonneg_add_of_le dl
    obtain ⟨w,z,rfl⟩ := exists_nonneg_add_of_le hd
    unfold balance
    ring_nf
    positivity
  rw [h,sub_zero] at k
  exact sub_pos.mp (pos_of_mul_pos_right k (by positivity))

theorem center (hd : 7 ≤ d) (eq : inc a (m+d)=inc (a+(m+d)) m) :
    d*(2*(a+(m+d))+1) < 4*(m+d+m)^2 := by
  have h := balance_eq a (m+d) m
  rw [eq,sub_self,mul_zero] at h
  push_cast at h
  rw [add_sub_cancel_left] at h
  have s := diameter (by omega) (by omega) (by omega) h
  exact_mod_cast s

theorem rate64 :
    ∃ L : ℕ, 0 < L ∧ ∀ a d m : ℕ, 7 ≤ d →
      inc a (m+d)=inc (a+(m+d)) m → (m+d+m)^128 ≤ L*d^193 :=
  rate (n:=63) Code.verified64

theorem eliminate {n u v k x A : ℕ} (kp : 0 < k) (eq : u+v=2*n)
    (b : k^u ≤ A*d^n) (y : d*x ≤ 4*k^2) :
    x^n ≤ 4^n*A*k^v := by
  have r := Nat.pow_le_pow_left y n
  rw [mul_pow,mul_pow,← pow_mul,← eq,pow_add] at r
  apply Nat.le_of_mul_le_mul_left _ (pow_pos kp u)
  calc
    k^u*x^n ≤ A*d^n*x^n := Nat.mul_le_mul_right _ b
    _ = A*(d^n*x^n) := mul_assoc _ _ _
    _ ≤ A*(4^n*(k^u*k^v)) := Nat.mul_le_mul_left _ r
    _ = k^u*(4^n*A*k^v) := by ac_rfl

theorem reach64 :
    ∃ C : ℕ, 0 < C ∧ ∀ a d m : ℕ, 7 ≤ d →
      inc a (m+d)=inc (a+(m+d)) m →
        (2*(a+(m+d))+1)^64 ≤ C*d^129 ∧
        (2*(a+(m+d))+1)^193 ≤ C*(m+d+m)^258 := by
  obtain ⟨L,w,v⟩ := rate64
  refine ⟨4^193*L,by positivity,?_⟩
  intro a d m h e
  let x := 2*(a+(m+d))+1
  let k := m+d+m
  have p : d*x ≤ 4*k^2 := (center h e).le
  have z : k^128 ≤ L*d^193 := v _ _ _ h e
  have dp : 0 < d := by omega
  constructor
  · apply Nat.le_of_mul_le_mul_left _ (pow_pos dp 64)
    have u := Nat.pow_le_pow_left p 64
    rw [mul_pow,mul_pow,← pow_mul] at u
    change d^64*x^64 ≤ _
    calc
      _ ≤ 4^64*k^128 := u
      _ ≤ 4^193*(L*d^193) := Nat.mul_le_mul (Nat.pow_le_pow_right (by decide) (by decide)) z
      _ = d^64*(4^193*L*d^129) := by ring
  exact eliminate (v:=258) (show 0 < k by unfold k;omega) (by decide) z p

end A366724.Dawn
#check @A366724.Dawn.reach64
#print axioms A366724.Dawn.rate64
#print axioms A366724.Dawn.reach64
