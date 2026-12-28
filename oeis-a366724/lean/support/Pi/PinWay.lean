import PinSites
import PinLink

namespace A366724.Pin
variable {k j K v x m n z A : ℕ} {i w : ℤ}

def up (k : ℕ) : Task := ⟨k,true⟩

def fits (k : ℕ) (i : ℤ) : Bool :=
  let q := up k
  let a := walk q 0 (lower q) i
  let b := walk q 0 (upper q) i
  let j := stage q i
  decide (50*(j:ℤ)^3 ≤ floorY q+100*min a b ∧ roofY q+100*max a b ≤ 390*(j:ℤ)^3)

def route (k : ℕ) : Bool :=
  decide (stepLo (k+1) ≤ stepHi k ∧
    100*stepHi k+trips k*floorY (up k) ≤ trips k*roofY (up k)) &&
  all (fun a ↦ fits k ((a:ℤ)-3)) 7

set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem partZ0 : all (fun a ↦ route (82+a)) 65 = true := by decide +kernel
theorem partZ1 : all (fun a ↦ route (147+a)) 65 = true := by decide +kernel
theorem partZ2 : all (fun a ↦ route (212+a)) 65 = true := by decide +kernel
theorem partZ3 : all (fun a ↦ route (277+a)) 65 = true := by decide +kernel
theorem partZ4 : all (fun a ↦ route (342+a)) 65 = true := by decide +kernel
theorem partZ5 : all (fun a ↦ route (407+a)) 65 = true := by decide +kernel
theorem partZ6 : all (fun a ↦ route (472+a)) 65 = true := by decide +kernel
theorem partZ7 : all (fun a ↦ route (537+a)) 59 = true := by decide +kernel

theorem routes (l : 82 ≤ k) (h : k < 596) : route k=true := by
  by_cases z0 : k < 147
  · have e := all_good.mp partZ0 (k-82) (by omega)
    rwa [Nat.add_sub_of_le (by omega : 82 ≤ k)] at e
  by_cases z1 : k < 212
  · have e := all_good.mp partZ1 (k-147) (by omega)
    rwa [Nat.add_sub_of_le (by omega : 147 ≤ k)] at e
  by_cases z2 : k < 277
  · have e := all_good.mp partZ2 (k-212) (by omega)
    rwa [Nat.add_sub_of_le (by omega : 212 ≤ k)] at e
  by_cases z3 : k < 342
  · have e := all_good.mp partZ3 (k-277) (by omega)
    rwa [Nat.add_sub_of_le (by omega : 277 ≤ k)] at e
  by_cases z4 : k < 407
  · have e := all_good.mp partZ4 (k-342) (by omega)
    rwa [Nat.add_sub_of_le (by omega : 342 ≤ k)] at e
  by_cases z5 : k < 472
  · have e := all_good.mp partZ5 (k-407) (by omega)
    rwa [Nat.add_sub_of_le (by omega : 407 ≤ k)] at e
  by_cases z6 : k < 537
  · have e := all_good.mp partZ6 (k-472) (by omega)
    rwa [Nat.add_sub_of_le (by omega : 472 ≤ k)] at e
  have e := all_good.mp partZ7 (k-537) (by omega)
  rwa [Nat.add_sub_of_le (by omega : 537 ≤ k)] at e

theorem route_data (l : 82 ≤ k) (h : k < 596) :
    (stepLo (k+1) ≤ stepHi k ∧
      100*stepHi k+trips k*floorY (up k) ≤ trips k*roofY (up k)) ∧
    ∀ i : ℤ, |i| ≤ 3 → fits k i=true := by
  have e := routes l h
  rw [route,Bool.and_eq_true,decide_eq_true_eq,all_good] at e
  refine ⟨e.1,fun i hi ↦ ?_⟩
  have z := abs_le.mp hi
  have t := e.2 (i+3).toNat (by omega)
  rwa [show ((i+3).toNat:ℤ)-3=i by omega] at t

end A366724.Pin
#print axioms A366724.Pin.route_data
