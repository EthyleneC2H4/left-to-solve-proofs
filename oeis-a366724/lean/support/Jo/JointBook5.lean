import JointCheap
import JointProof0
import JointProof1
namespace A366724.Joint

local instance factq1609n24 : Fact (Nat.Prime 1609) := ⟨prime1609⟩
def q1609n24 : List ℕ := [1,182,250,251,255,355,421,448,523,610,630,665,944,979,999,1086,1161,1188,1254,1354,1358,1359,1427,1608]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq1609n24 : listed 1609 q1609n24 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq1609n24r3 : cells 1609 q1609n24 3=true := by decide +kernel
theorem killq1609n24r3 {n : ℕ} (h : 1608 ∣ n*24) : ¬ Model n 3 :=
  test catq1609n24 h noq1609n24r3
theorem kill2q1609n24r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 1608*2 ∣ (p-1)*24) : ¬ Model n 3 :=
  test2 catq1609n24 noq1609n24r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq1609n24r4 : cells 1609 q1609n24 4=true := by decide +kernel
theorem killq1609n24r4 {n : ℕ} (h : 1608 ∣ n*24) : ¬ Model n 4 :=
  test catq1609n24 h noq1609n24r4
theorem kill2q1609n24r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 1608*2 ∣ (p-1)*24) : ¬ Model n 4 :=
  test2 catq1609n24 noq1609n24r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq1609n24r6 : cells 1609 q1609n24 6=true := by decide +kernel
theorem killq1609n24r6 {n : ℕ} (h : 1608 ∣ n*24) : ¬ Model n 6 :=
  test catq1609n24 h noq1609n24r6
theorem kill2q1609n24r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 1608*2 ∣ (p-1)*24) : ¬ Model n 6 :=
  test2 catq1609n24 noq1609n24r6 h g

local instance factq1777n16 : Fact (Nat.Prime 1777) := ⟨prime1777⟩
def q1777n16 : List ℕ := [1,108,181,189,446,761,775,865,912,1002,1016,1331,1588,1596,1669,1776]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq1777n16 : listed 1777 q1777n16 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq1777n16r4 : cells 1777 q1777n16 4=true := by decide +kernel
theorem killq1777n16r4 {n : ℕ} (h : 1776 ∣ n*16) : ¬ Model n 4 :=
  test catq1777n16 h noq1777n16r4
theorem kill2q1777n16r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 1776*2 ∣ (p-1)*16) : ¬ Model n 4 :=
  test2 catq1777n16 noq1777n16r4 h g

local instance factq8629n12 : Fact (Nat.Prime 8629) := ⟨prime8629⟩
def q8629n12 : List ℕ := [1,941,3182,3306,3307,4123,4506,5322,5323,5447,7688,8628]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq8629n12 : listed 8629 q8629n12 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq8629n12r4 : cells 8629 q8629n12 4=true := by decide +kernel
theorem killq8629n12r4 {n : ℕ} (h : 8628 ∣ n*12) : ¬ Model n 4 :=
  test catq8629n12 h noq8629n12r4
theorem kill2q8629n12r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 8628*2 ∣ (p-1)*12) : ¬ Model n 4 :=
  test2 catq8629n12 noq8629n12r4 h g

end A366724.Joint
#print axioms A366724.Joint.kill2q8629n12r4
