import JointCheap
import JointProof0
import JointProof1
namespace A366724.Joint

local instance factq709n12 : Fact (Nat.Prime 709) := ⟨prime709⟩
def q709n12 : List ℕ := [1,91,96,187,227,228,481,482,522,613,618,708]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq709n12 : listed 709 q709n12 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq709n12r1 : cells 709 q709n12 1=true := by decide +kernel
theorem killq709n12r1 {n : ℕ} (h : 708 ∣ n*12) : ¬ Model n 1 :=
  test catq709n12 h noq709n12r1
theorem kill2q709n12r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 708*2 ∣ (p-1)*12) : ¬ Model n 1 :=
  test2 catq709n12 noq709n12r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq709n12r2 : cells 709 q709n12 2=true := by decide +kernel
theorem killq709n12r2 {n : ℕ} (h : 708 ∣ n*12) : ¬ Model n 2 :=
  test catq709n12 h noq709n12r2
theorem kill2q709n12r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 708*2 ∣ (p-1)*12) : ¬ Model n 2 :=
  test2 catq709n12 noq709n12r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq709n12r3 : cells 709 q709n12 3=true := by decide +kernel
theorem killq709n12r3 {n : ℕ} (h : 708 ∣ n*12) : ¬ Model n 3 :=
  test catq709n12 h noq709n12r3
theorem kill2q709n12r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 708*2 ∣ (p-1)*12) : ¬ Model n 3 :=
  test2 catq709n12 noq709n12r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq709n12r4 : cells 709 q709n12 4=true := by decide +kernel
theorem killq709n12r4 {n : ℕ} (h : 708 ∣ n*12) : ¬ Model n 4 :=
  test catq709n12 h noq709n12r4
theorem kill2q709n12r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 708*2 ∣ (p-1)*12) : ¬ Model n 4 :=
  test2 catq709n12 noq709n12r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq709n12r6 : cells 709 q709n12 6=true := by decide +kernel
theorem killq709n12r6 {n : ℕ} (h : 708 ∣ n*12) : ¬ Model n 6 :=
  test catq709n12 h noq709n12r6
theorem kill2q709n12r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 708*2 ∣ (p-1)*12) : ¬ Model n 6 :=
  test2 catq709n12 noq709n12r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq709n12r12 : cells 709 q709n12 12=true := by decide +kernel
theorem killq709n12r12 {n : ℕ} (h : 708 ∣ n*12) : ¬ Model n 12 :=
  test catq709n12 h noq709n12r12
theorem kill2q709n12r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 708*2 ∣ (p-1)*12) : ¬ Model n 12 :=
  test2 catq709n12 noq709n12r12 h g

local instance factq809n8 : Fact (Nat.Prime 809) := ⟨prime809⟩
def q809n8 : List ℕ := [1,44,239,318,491,570,765,808]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq809n8 : listed 809 q809n8 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq809n8r12 : cells 809 q809n8 12=true := by decide +kernel
theorem killq809n8r12 {n : ℕ} (h : 808 ∣ n*8) : ¬ Model n 12 :=
  test catq809n8 h noq809n8r12
theorem kill2q809n8r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 808*2 ∣ (p-1)*8) : ¬ Model n 12 :=
  test2 catq809n8 noq809n8r12 h g

local instance factq853n12 : Fact (Nat.Prime 853) := ⟨prime853⟩
def q853n12 : List ℕ := [1,98,220,221,235,333,520,618,632,633,755,852]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq853n12 : listed 853 q853n12 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq853n12r2 : cells 853 q853n12 2=true := by decide +kernel
theorem killq853n12r2 {n : ℕ} (h : 852 ∣ n*12) : ¬ Model n 2 :=
  test catq853n12 h noq853n12r2
theorem kill2q853n12r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 852*2 ∣ (p-1)*12) : ¬ Model n 2 :=
  test2 catq853n12 noq853n12r2 h g

local instance factq1237n4 : Fact (Nat.Prime 1237) := ⟨prime1237⟩
def q1237n4 : List ℕ := [1,546,691,1236]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq1237n4 : listed 1237 q1237n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq1237n4r2 : cells 1237 q1237n4 2=true := by decide +kernel
theorem killq1237n4r2 {n : ℕ} (h : 1236 ∣ n*4) : ¬ Model n 2 :=
  test catq1237n4 h noq1237n4r2
theorem kill2q1237n4r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 1236*2 ∣ (p-1)*4) : ¬ Model n 2 :=
  test2 catq1237n4 noq1237n4r2 h g

local instance factq1423n18 : Fact (Nat.Prime 1423) := ⟨prime1423⟩
def q1423n18 : List ℕ := [1,17,289,297,436,453,586,643,644,779,780,837,970,987,1126,1134,1406,1422]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq1423n18 : listed 1423 q1423n18 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq1423n18r6 : cells 1423 q1423n18 6=true := by decide +kernel
theorem killq1423n18r6 {n : ℕ} (h : 1422 ∣ n*18) : ¬ Model n 6 :=
  test catq1423n18 h noq1423n18r6
theorem kill2q1423n18r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 1422*2 ∣ (p-1)*18) : ¬ Model n 6 :=
  test2 catq1423n18 noq1423n18r6 h g

end A366724.Joint
#print axioms A366724.Joint.kill2q1423n18r6
