import FrontRate

namespace A366724.Horizon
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

theorem reach (n : ℕ) (hn : 0 < n) :
    ∃ C : ℕ, 0 < C ∧ ∀ a d m : ℕ, 7 ≤ d →
      inc a (m+d)=inc (a+(m+d)) m →
      let Y := 2*(a+(m+d))+1
      let L := m+d+m
      L^(2*n) ≤ C*d^(3*n+1) ∧ Y^n ≤ C*d^(2*n+1) ∧ Y^(3*n+1) ≤ C*L^(4*n+2) := by
  obtain ⟨B,w,v⟩ := rateAll n hn
  refine ⟨4^(3*n+1)*B,by positivity,?_⟩
  intro a d m h e x k
  have p : d*x ≤ 4*k^2 := (center h e).le
  have z : k^(2*n) ≤ B*d^(3*n+1) := v _ _ _ h e
  have dp : 0 < d := by omega
  refine ⟨z.trans (Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_left B (by positivity))),?_,?_⟩
  · apply Nat.le_of_mul_le_mul_left _ (pow_pos dp n)
    have u := Nat.pow_le_pow_left p n
    rw [mul_pow,mul_pow,← pow_mul] at u
    calc
      _ ≤ 4^n*k^(2*n) := u
      _ ≤ 4^(3*n+1)*(B*d^(3*n+1)) :=
        Nat.mul_le_mul (Nat.pow_le_pow_right (by decide) (by omega)) z
      _ = d^n*(4^(3*n+1)*B*d^(2*n+1)) := by
        rw [show 3*n+1=n+(2*n+1) by omega,pow_add d]
        ac_rfl
  exact eliminate (v:=4*n+2) (show 0 < k by unfold k;omega) (by omega) z p

end A366724.Horizon
#check @A366724.Horizon.reach
#print axioms A366724.Horizon.center
#print axioms A366724.Horizon.reach
