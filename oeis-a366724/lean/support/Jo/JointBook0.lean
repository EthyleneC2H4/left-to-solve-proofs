import JointCheap
import JointProof0
import JointProof1
namespace A366724.Joint

local instance factq5n1 : Fact (Nat.Prime 5) := ⟨prime5⟩
def q5n1 : List ℕ := [1]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq5n1 : listed 5 q5n1 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq5n1r1 : cells 5 q5n1 1=true := by decide +kernel
theorem killq5n1r1 {n : ℕ} (h : 4 ∣ n*1) : ¬ Model n 1 :=
  test catq5n1 h noq5n1r1
theorem kill2q5n1r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 4*2 ∣ (p-1)*1) : ¬ Model n 1 :=
  test2 catq5n1 noq5n1r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq5n1r6 : cells 5 q5n1 6=true := by decide +kernel
theorem killq5n1r6 {n : ℕ} (h : 4 ∣ n*1) : ¬ Model n 6 :=
  test catq5n1 h noq5n1r6
theorem kill2q5n1r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 4*2 ∣ (p-1)*1) : ¬ Model n 6 :=
  test2 catq5n1 noq5n1r6 h g

local instance factq7n1 : Fact (Nat.Prime 7) := ⟨prime7⟩
def q7n1 : List ℕ := [1]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq7n1 : listed 7 q7n1 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq7n1r1 : cells 7 q7n1 1=true := by decide +kernel
theorem killq7n1r1 {n : ℕ} (h : 6 ∣ n*1) : ¬ Model n 1 :=
  test catq7n1 h noq7n1r1
theorem kill2q7n1r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 6*2 ∣ (p-1)*1) : ¬ Model n 1 :=
  test2 catq7n1 noq7n1r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq7n1r3 : cells 7 q7n1 3=true := by decide +kernel
theorem killq7n1r3 {n : ℕ} (h : 6 ∣ n*1) : ¬ Model n 3 :=
  test catq7n1 h noq7n1r3
theorem kill2q7n1r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 6*2 ∣ (p-1)*1) : ¬ Model n 3 :=
  test2 catq7n1 noq7n1r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq7n1r6 : cells 7 q7n1 6=true := by decide +kernel
theorem killq7n1r6 {n : ℕ} (h : 6 ∣ n*1) : ¬ Model n 6 :=
  test catq7n1 h noq7n1r6
theorem kill2q7n1r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 6*2 ∣ (p-1)*1) : ¬ Model n 6 :=
  test2 catq7n1 noq7n1r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq7n1r12 : cells 7 q7n1 12=true := by decide +kernel
theorem killq7n1r12 {n : ℕ} (h : 6 ∣ n*1) : ¬ Model n 12 :=
  test catq7n1 h noq7n1r12
theorem kill2q7n1r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 6*2 ∣ (p-1)*1) : ¬ Model n 12 :=
  test2 catq7n1 noq7n1r12 h g

local instance factq7n2 : Fact (Nat.Prime 7) := ⟨prime7⟩
def q7n2 : List ℕ := [1,6]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq7n2 : listed 7 q7n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq7n2r1 : cells 7 q7n2 1=true := by decide +kernel
theorem killq7n2r1 {n : ℕ} (h : 6 ∣ n*2) : ¬ Model n 1 :=
  test catq7n2 h noq7n2r1
theorem kill2q7n2r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 6*2 ∣ (p-1)*2) : ¬ Model n 1 :=
  test2 catq7n2 noq7n2r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq7n2r6 : cells 7 q7n2 6=true := by decide +kernel
theorem killq7n2r6 {n : ℕ} (h : 6 ∣ n*2) : ¬ Model n 6 :=
  test catq7n2 h noq7n2r6
theorem kill2q7n2r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 6*2 ∣ (p-1)*2) : ¬ Model n 6 :=
  test2 catq7n2 noq7n2r6 h g

local instance factq7n3 : Fact (Nat.Prime 7) := ⟨prime7⟩
def q7n3 : List ℕ := [1,2,4]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq7n3 : listed 7 q7n3 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq7n3r3 : cells 7 q7n3 3=true := by decide +kernel
theorem killq7n3r3 {n : ℕ} (h : 6 ∣ n*3) : ¬ Model n 3 :=
  test catq7n3 h noq7n3r3
theorem kill2q7n3r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 6*2 ∣ (p-1)*3) : ¬ Model n 3 :=
  test2 catq7n3 noq7n3r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq7n3r6 : cells 7 q7n3 6=true := by decide +kernel
theorem killq7n3r6 {n : ℕ} (h : 6 ∣ n*3) : ¬ Model n 6 :=
  test catq7n3 h noq7n3r6
theorem kill2q7n3r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 6*2 ∣ (p-1)*3) : ¬ Model n 6 :=
  test2 catq7n3 noq7n3r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq7n3r12 : cells 7 q7n3 12=true := by decide +kernel
theorem killq7n3r12 {n : ℕ} (h : 6 ∣ n*3) : ¬ Model n 12 :=
  test catq7n3 h noq7n3r12
theorem kill2q7n3r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 6*2 ∣ (p-1)*3) : ¬ Model n 12 :=
  test2 catq7n3 noq7n3r12 h g

local instance factq11n1 : Fact (Nat.Prime 11) := ⟨prime11⟩
def q11n1 : List ℕ := [1]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq11n1 : listed 11 q11n1 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq11n1r1 : cells 11 q11n1 1=true := by decide +kernel
theorem killq11n1r1 {n : ℕ} (h : 10 ∣ n*1) : ¬ Model n 1 :=
  test catq11n1 h noq11n1r1
theorem kill2q11n1r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 10*2 ∣ (p-1)*1) : ¬ Model n 1 :=
  test2 catq11n1 noq11n1r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq11n1r2 : cells 11 q11n1 2=true := by decide +kernel
theorem killq11n1r2 {n : ℕ} (h : 10 ∣ n*1) : ¬ Model n 2 :=
  test catq11n1 h noq11n1r2
theorem kill2q11n1r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 10*2 ∣ (p-1)*1) : ¬ Model n 2 :=
  test2 catq11n1 noq11n1r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq11n1r3 : cells 11 q11n1 3=true := by decide +kernel
theorem killq11n1r3 {n : ℕ} (h : 10 ∣ n*1) : ¬ Model n 3 :=
  test catq11n1 h noq11n1r3
theorem kill2q11n1r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 10*2 ∣ (p-1)*1) : ¬ Model n 3 :=
  test2 catq11n1 noq11n1r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq11n1r4 : cells 11 q11n1 4=true := by decide +kernel
theorem killq11n1r4 {n : ℕ} (h : 10 ∣ n*1) : ¬ Model n 4 :=
  test catq11n1 h noq11n1r4
theorem kill2q11n1r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 10*2 ∣ (p-1)*1) : ¬ Model n 4 :=
  test2 catq11n1 noq11n1r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq11n1r12 : cells 11 q11n1 12=true := by decide +kernel
theorem killq11n1r12 {n : ℕ} (h : 10 ∣ n*1) : ¬ Model n 12 :=
  test catq11n1 h noq11n1r12
theorem kill2q11n1r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 10*2 ∣ (p-1)*1) : ¬ Model n 12 :=
  test2 catq11n1 noq11n1r12 h g

local instance factq11n2 : Fact (Nat.Prime 11) := ⟨prime11⟩
def q11n2 : List ℕ := [1,10]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq11n2 : listed 11 q11n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq11n2r1 : cells 11 q11n2 1=true := by decide +kernel
theorem killq11n2r1 {n : ℕ} (h : 10 ∣ n*2) : ¬ Model n 1 :=
  test catq11n2 h noq11n2r1
theorem kill2q11n2r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 10*2 ∣ (p-1)*2) : ¬ Model n 1 :=
  test2 catq11n2 noq11n2r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq11n2r2 : cells 11 q11n2 2=true := by decide +kernel
theorem killq11n2r2 {n : ℕ} (h : 10 ∣ n*2) : ¬ Model n 2 :=
  test catq11n2 h noq11n2r2
theorem kill2q11n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 10*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq11n2 noq11n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq11n2r4 : cells 11 q11n2 4=true := by decide +kernel
theorem killq11n2r4 {n : ℕ} (h : 10 ∣ n*2) : ¬ Model n 4 :=
  test catq11n2 h noq11n2r4
theorem kill2q11n2r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 10*2 ∣ (p-1)*2) : ¬ Model n 4 :=
  test2 catq11n2 noq11n2r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq11n2r12 : cells 11 q11n2 12=true := by decide +kernel
theorem killq11n2r12 {n : ℕ} (h : 10 ∣ n*2) : ¬ Model n 12 :=
  test catq11n2 h noq11n2r12
theorem kill2q11n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 10*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq11n2 noq11n2r12 h g

local instance factq13n1 : Fact (Nat.Prime 13) := ⟨prime13⟩
def q13n1 : List ℕ := [1]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq13n1 : listed 13 q13n1 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq13n1r2 : cells 13 q13n1 2=true := by decide +kernel
theorem killq13n1r2 {n : ℕ} (h : 12 ∣ n*1) : ¬ Model n 2 :=
  test catq13n1 h noq13n1r2
theorem kill2q13n1r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 12*2 ∣ (p-1)*1) : ¬ Model n 2 :=
  test2 catq13n1 noq13n1r2 h g

local instance factq13n2 : Fact (Nat.Prime 13) := ⟨prime13⟩
def q13n2 : List ℕ := [1,12]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq13n2 : listed 13 q13n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq13n2r2 : cells 13 q13n2 2=true := by decide +kernel
theorem killq13n2r2 {n : ℕ} (h : 12 ∣ n*2) : ¬ Model n 2 :=
  test catq13n2 h noq13n2r2
theorem kill2q13n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 12*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq13n2 noq13n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq13n2r4 : cells 13 q13n2 4=true := by decide +kernel
theorem killq13n2r4 {n : ℕ} (h : 12 ∣ n*2) : ¬ Model n 4 :=
  test catq13n2 h noq13n2r4
theorem kill2q13n2r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 12*2 ∣ (p-1)*2) : ¬ Model n 4 :=
  test2 catq13n2 noq13n2r4 h g

local instance factq13n3 : Fact (Nat.Prime 13) := ⟨prime13⟩
def q13n3 : List ℕ := [1,3,9]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq13n3 : listed 13 q13n3 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq13n3r2 : cells 13 q13n3 2=true := by decide +kernel
theorem killq13n3r2 {n : ℕ} (h : 12 ∣ n*3) : ¬ Model n 2 :=
  test catq13n3 h noq13n3r2
theorem kill2q13n3r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 12*2 ∣ (p-1)*3) : ¬ Model n 2 :=
  test2 catq13n3 noq13n3r2 h g

local instance factq13n4 : Fact (Nat.Prime 13) := ⟨prime13⟩
def q13n4 : List ℕ := [1,5,8,12]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq13n4 : listed 13 q13n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq13n4r12 : cells 13 q13n4 12=true := by decide +kernel
theorem killq13n4r12 {n : ℕ} (h : 12 ∣ n*4) : ¬ Model n 12 :=
  test catq13n4 h noq13n4r12
theorem kill2q13n4r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 12*2 ∣ (p-1)*4) : ¬ Model n 12 :=
  test2 catq13n4 noq13n4r12 h g

local instance factq17n2 : Fact (Nat.Prime 17) := ⟨prime17⟩
def q17n2 : List ℕ := [1,16]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq17n2 : listed 17 q17n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq17n2r3 : cells 17 q17n2 3=true := by decide +kernel
theorem killq17n2r3 {n : ℕ} (h : 16 ∣ n*2) : ¬ Model n 3 :=
  test catq17n2 h noq17n2r3
theorem kill2q17n2r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 16*2 ∣ (p-1)*2) : ¬ Model n 3 :=
  test2 catq17n2 noq17n2r3 h g

local instance factq19n2 : Fact (Nat.Prime 19) := ⟨prime19⟩
def q19n2 : List ℕ := [1,18]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq19n2 : listed 19 q19n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq19n2r2 : cells 19 q19n2 2=true := by decide +kernel
theorem killq19n2r2 {n : ℕ} (h : 18 ∣ n*2) : ¬ Model n 2 :=
  test catq19n2 h noq19n2r2
theorem kill2q19n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 18*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq19n2 noq19n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq19n2r12 : cells 19 q19n2 12=true := by decide +kernel
theorem killq19n2r12 {n : ℕ} (h : 18 ∣ n*2) : ¬ Model n 12 :=
  test catq19n2 h noq19n2r12
theorem kill2q19n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 18*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq19n2 noq19n2r12 h g

local instance factq23n2 : Fact (Nat.Prime 23) := ⟨prime23⟩
def q23n2 : List ℕ := [1,22]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq23n2 : listed 23 q23n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq23n2r1 : cells 23 q23n2 1=true := by decide +kernel
theorem killq23n2r1 {n : ℕ} (h : 22 ∣ n*2) : ¬ Model n 1 :=
  test catq23n2 h noq23n2r1
theorem kill2q23n2r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 22*2 ∣ (p-1)*2) : ¬ Model n 1 :=
  test2 catq23n2 noq23n2r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq23n2r2 : cells 23 q23n2 2=true := by decide +kernel
theorem killq23n2r2 {n : ℕ} (h : 22 ∣ n*2) : ¬ Model n 2 :=
  test catq23n2 h noq23n2r2
theorem kill2q23n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 22*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq23n2 noq23n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq23n2r3 : cells 23 q23n2 3=true := by decide +kernel
theorem killq23n2r3 {n : ℕ} (h : 22 ∣ n*2) : ¬ Model n 3 :=
  test catq23n2 h noq23n2r3
theorem kill2q23n2r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 22*2 ∣ (p-1)*2) : ¬ Model n 3 :=
  test2 catq23n2 noq23n2r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq23n2r6 : cells 23 q23n2 6=true := by decide +kernel
theorem killq23n2r6 {n : ℕ} (h : 22 ∣ n*2) : ¬ Model n 6 :=
  test catq23n2 h noq23n2r6
theorem kill2q23n2r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 22*2 ∣ (p-1)*2) : ¬ Model n 6 :=
  test2 catq23n2 noq23n2r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq23n2r12 : cells 23 q23n2 12=true := by decide +kernel
theorem killq23n2r12 {n : ℕ} (h : 22 ∣ n*2) : ¬ Model n 12 :=
  test catq23n2 h noq23n2r12
theorem kill2q23n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 22*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq23n2 noq23n2r12 h g

local instance factq29n2 : Fact (Nat.Prime 29) := ⟨prime29⟩
def q29n2 : List ℕ := [1,28]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq29n2 : listed 29 q29n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq29n2r12 : cells 29 q29n2 12=true := by decide +kernel
theorem killq29n2r12 {n : ℕ} (h : 28 ∣ n*2) : ¬ Model n 12 :=
  test catq29n2 h noq29n2r12
theorem kill2q29n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 28*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq29n2 noq29n2r12 h g

local instance factq29n4 : Fact (Nat.Prime 29) := ⟨prime29⟩
def q29n4 : List ℕ := [1,12,17,28]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq29n4 : listed 29 q29n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq29n4r2 : cells 29 q29n4 2=true := by decide +kernel
theorem killq29n4r2 {n : ℕ} (h : 28 ∣ n*4) : ¬ Model n 2 :=
  test catq29n4 h noq29n4r2
theorem kill2q29n4r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 28*2 ∣ (p-1)*4) : ¬ Model n 2 :=
  test2 catq29n4 noq29n4r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq29n4r4 : cells 29 q29n4 4=true := by decide +kernel
theorem killq29n4r4 {n : ℕ} (h : 28 ∣ n*4) : ¬ Model n 4 :=
  test catq29n4 h noq29n4r4
theorem kill2q29n4r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 28*2 ∣ (p-1)*4) : ¬ Model n 4 :=
  test2 catq29n4 noq29n4r4 h g

local instance factq37n4 : Fact (Nat.Prime 37) := ⟨prime37⟩
def q37n4 : List ℕ := [1,6,31,36]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq37n4 : listed 37 q37n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq37n4r3 : cells 37 q37n4 3=true := by decide +kernel
theorem killq37n4r3 {n : ℕ} (h : 36 ∣ n*4) : ¬ Model n 3 :=
  test catq37n4 h noq37n4r3
theorem kill2q37n4r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 36*2 ∣ (p-1)*4) : ¬ Model n 3 :=
  test2 catq37n4 noq37n4r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq37n4r4 : cells 37 q37n4 4=true := by decide +kernel
theorem killq37n4r4 {n : ℕ} (h : 36 ∣ n*4) : ¬ Model n 4 :=
  test catq37n4 h noq37n4r4
theorem kill2q37n4r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 36*2 ∣ (p-1)*4) : ¬ Model n 4 :=
  test2 catq37n4 noq37n4r4 h g

local instance factq43n2 : Fact (Nat.Prime 43) := ⟨prime43⟩
def q43n2 : List ℕ := [1,42]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq43n2 : listed 43 q43n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq43n2r4 : cells 43 q43n2 4=true := by decide +kernel
theorem killq43n2r4 {n : ℕ} (h : 42 ∣ n*2) : ¬ Model n 4 :=
  test catq43n2 h noq43n2r4
theorem kill2q43n2r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 42*2 ∣ (p-1)*2) : ¬ Model n 4 :=
  test2 catq43n2 noq43n2r4 h g

local instance factq43n3 : Fact (Nat.Prime 43) := ⟨prime43⟩
def q43n3 : List ℕ := [1,6,36]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq43n3 : listed 43 q43n3 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq43n3r1 : cells 43 q43n3 1=true := by decide +kernel
theorem killq43n3r1 {n : ℕ} (h : 42 ∣ n*3) : ¬ Model n 1 :=
  test catq43n3 h noq43n3r1
theorem kill2q43n3r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 42*2 ∣ (p-1)*3) : ¬ Model n 1 :=
  test2 catq43n3 noq43n3r1 h g

local instance factq43n6 : Fact (Nat.Prime 43) := ⟨prime43⟩
def q43n6 : List ℕ := [1,6,7,36,37,42]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq43n6 : listed 43 q43n6 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq43n6r1 : cells 43 q43n6 1=true := by decide +kernel
theorem killq43n6r1 {n : ℕ} (h : 42 ∣ n*6) : ¬ Model n 1 :=
  test catq43n6 h noq43n6r1
theorem kill2q43n6r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 42*2 ∣ (p-1)*6) : ¬ Model n 1 :=
  test2 catq43n6 noq43n6r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq43n6r6 : cells 43 q43n6 6=true := by decide +kernel
theorem killq43n6r6 {n : ℕ} (h : 42 ∣ n*6) : ¬ Model n 6 :=
  test catq43n6 h noq43n6r6
theorem kill2q43n6r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 42*2 ∣ (p-1)*6) : ¬ Model n 6 :=
  test2 catq43n6 noq43n6r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq43n6r12 : cells 43 q43n6 12=true := by decide +kernel
theorem killq43n6r12 {n : ℕ} (h : 42 ∣ n*6) : ¬ Model n 12 :=
  test catq43n6 h noq43n6r12
theorem kill2q43n6r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 42*2 ∣ (p-1)*6) : ¬ Model n 12 :=
  test2 catq43n6 noq43n6r12 h g

local instance factq47n2 : Fact (Nat.Prime 47) := ⟨prime47⟩
def q47n2 : List ℕ := [1,46]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq47n2 : listed 47 q47n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq47n2r1 : cells 47 q47n2 1=true := by decide +kernel
theorem killq47n2r1 {n : ℕ} (h : 46 ∣ n*2) : ¬ Model n 1 :=
  test catq47n2 h noq47n2r1
theorem kill2q47n2r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 46*2 ∣ (p-1)*2) : ¬ Model n 1 :=
  test2 catq47n2 noq47n2r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq47n2r2 : cells 47 q47n2 2=true := by decide +kernel
theorem killq47n2r2 {n : ℕ} (h : 46 ∣ n*2) : ¬ Model n 2 :=
  test catq47n2 h noq47n2r2
theorem kill2q47n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 46*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq47n2 noq47n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq47n2r3 : cells 47 q47n2 3=true := by decide +kernel
theorem killq47n2r3 {n : ℕ} (h : 46 ∣ n*2) : ¬ Model n 3 :=
  test catq47n2 h noq47n2r3
theorem kill2q47n2r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 46*2 ∣ (p-1)*2) : ¬ Model n 3 :=
  test2 catq47n2 noq47n2r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq47n2r4 : cells 47 q47n2 4=true := by decide +kernel
theorem killq47n2r4 {n : ℕ} (h : 46 ∣ n*2) : ¬ Model n 4 :=
  test catq47n2 h noq47n2r4
theorem kill2q47n2r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 46*2 ∣ (p-1)*2) : ¬ Model n 4 :=
  test2 catq47n2 noq47n2r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq47n2r6 : cells 47 q47n2 6=true := by decide +kernel
theorem killq47n2r6 {n : ℕ} (h : 46 ∣ n*2) : ¬ Model n 6 :=
  test catq47n2 h noq47n2r6
theorem kill2q47n2r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 46*2 ∣ (p-1)*2) : ¬ Model n 6 :=
  test2 catq47n2 noq47n2r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq47n2r12 : cells 47 q47n2 12=true := by decide +kernel
theorem killq47n2r12 {n : ℕ} (h : 46 ∣ n*2) : ¬ Model n 12 :=
  test catq47n2 h noq47n2r12
theorem kill2q47n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 46*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq47n2 noq47n2r12 h g

local instance factq53n4 : Fact (Nat.Prime 53) := ⟨prime53⟩
def q53n4 : List ℕ := [1,23,30,52]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq53n4 : listed 53 q53n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq53n4r1 : cells 53 q53n4 1=true := by decide +kernel
theorem killq53n4r1 {n : ℕ} (h : 52 ∣ n*4) : ¬ Model n 1 :=
  test catq53n4 h noq53n4r1
theorem kill2q53n4r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 52*2 ∣ (p-1)*4) : ¬ Model n 1 :=
  test2 catq53n4 noq53n4r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq53n4r2 : cells 53 q53n4 2=true := by decide +kernel
theorem killq53n4r2 {n : ℕ} (h : 52 ∣ n*4) : ¬ Model n 2 :=
  test catq53n4 h noq53n4r2
theorem kill2q53n4r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 52*2 ∣ (p-1)*4) : ¬ Model n 2 :=
  test2 catq53n4 noq53n4r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq53n4r3 : cells 53 q53n4 3=true := by decide +kernel
theorem killq53n4r3 {n : ℕ} (h : 52 ∣ n*4) : ¬ Model n 3 :=
  test catq53n4 h noq53n4r3
theorem kill2q53n4r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 52*2 ∣ (p-1)*4) : ¬ Model n 3 :=
  test2 catq53n4 noq53n4r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq53n4r6 : cells 53 q53n4 6=true := by decide +kernel
theorem killq53n4r6 {n : ℕ} (h : 52 ∣ n*4) : ¬ Model n 6 :=
  test catq53n4 h noq53n4r6
theorem kill2q53n4r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 52*2 ∣ (p-1)*4) : ¬ Model n 6 :=
  test2 catq53n4 noq53n4r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq53n4r12 : cells 53 q53n4 12=true := by decide +kernel
theorem killq53n4r12 {n : ℕ} (h : 52 ∣ n*4) : ¬ Model n 12 :=
  test catq53n4 h noq53n4r12
theorem kill2q53n4r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 52*2 ∣ (p-1)*4) : ¬ Model n 12 :=
  test2 catq53n4 noq53n4r12 h g

local instance factq59n2 : Fact (Nat.Prime 59) := ⟨prime59⟩
def q59n2 : List ℕ := [1,58]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq59n2 : listed 59 q59n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq59n2r1 : cells 59 q59n2 1=true := by decide +kernel
theorem killq59n2r1 {n : ℕ} (h : 58 ∣ n*2) : ¬ Model n 1 :=
  test catq59n2 h noq59n2r1
theorem kill2q59n2r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 58*2 ∣ (p-1)*2) : ¬ Model n 1 :=
  test2 catq59n2 noq59n2r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq59n2r2 : cells 59 q59n2 2=true := by decide +kernel
theorem killq59n2r2 {n : ℕ} (h : 58 ∣ n*2) : ¬ Model n 2 :=
  test catq59n2 h noq59n2r2
theorem kill2q59n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 58*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq59n2 noq59n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq59n2r3 : cells 59 q59n2 3=true := by decide +kernel
theorem killq59n2r3 {n : ℕ} (h : 58 ∣ n*2) : ¬ Model n 3 :=
  test catq59n2 h noq59n2r3
theorem kill2q59n2r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 58*2 ∣ (p-1)*2) : ¬ Model n 3 :=
  test2 catq59n2 noq59n2r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq59n2r4 : cells 59 q59n2 4=true := by decide +kernel
theorem killq59n2r4 {n : ℕ} (h : 58 ∣ n*2) : ¬ Model n 4 :=
  test catq59n2 h noq59n2r4
theorem kill2q59n2r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 58*2 ∣ (p-1)*2) : ¬ Model n 4 :=
  test2 catq59n2 noq59n2r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq59n2r6 : cells 59 q59n2 6=true := by decide +kernel
theorem killq59n2r6 {n : ℕ} (h : 58 ∣ n*2) : ¬ Model n 6 :=
  test catq59n2 h noq59n2r6
theorem kill2q59n2r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 58*2 ∣ (p-1)*2) : ¬ Model n 6 :=
  test2 catq59n2 noq59n2r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq59n2r12 : cells 59 q59n2 12=true := by decide +kernel
theorem killq59n2r12 {n : ℕ} (h : 58 ∣ n*2) : ¬ Model n 12 :=
  test catq59n2 h noq59n2r12
theorem kill2q59n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 58*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq59n2 noq59n2r12 h g

local instance factq67n6 : Fact (Nat.Prime 67) := ⟨prime67⟩
def q67n6 : List ℕ := [1,29,30,37,38,66]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq67n6 : listed 67 q67n6 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq67n6r4 : cells 67 q67n6 4=true := by decide +kernel
theorem killq67n6r4 {n : ℕ} (h : 66 ∣ n*6) : ¬ Model n 4 :=
  test catq67n6 h noq67n6r4
theorem kill2q67n6r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 66*2 ∣ (p-1)*6) : ¬ Model n 4 :=
  test2 catq67n6 noq67n6r4 h g

local instance factq71n10 : Fact (Nat.Prime 71) := ⟨prime71⟩
def q71n10 : List ℕ := [1,5,14,17,25,46,54,57,66,70]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq71n10 : listed 71 q71n10 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq71n10r3 : cells 71 q71n10 3=true := by decide +kernel
theorem killq71n10r3 {n : ℕ} (h : 70 ∣ n*10) : ¬ Model n 3 :=
  test catq71n10 h noq71n10r3
theorem kill2q71n10r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 70*2 ∣ (p-1)*10) : ¬ Model n 3 :=
  test2 catq71n10 noq71n10r3 h g

local instance factq83n2 : Fact (Nat.Prime 83) := ⟨prime83⟩
def q83n2 : List ℕ := [1,82]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq83n2 : listed 83 q83n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq83n2r1 : cells 83 q83n2 1=true := by decide +kernel
theorem killq83n2r1 {n : ℕ} (h : 82 ∣ n*2) : ¬ Model n 1 :=
  test catq83n2 h noq83n2r1
theorem kill2q83n2r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 82*2 ∣ (p-1)*2) : ¬ Model n 1 :=
  test2 catq83n2 noq83n2r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq83n2r2 : cells 83 q83n2 2=true := by decide +kernel
theorem killq83n2r2 {n : ℕ} (h : 82 ∣ n*2) : ¬ Model n 2 :=
  test catq83n2 h noq83n2r2
theorem kill2q83n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 82*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq83n2 noq83n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq83n2r3 : cells 83 q83n2 3=true := by decide +kernel
theorem killq83n2r3 {n : ℕ} (h : 82 ∣ n*2) : ¬ Model n 3 :=
  test catq83n2 h noq83n2r3
theorem kill2q83n2r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 82*2 ∣ (p-1)*2) : ¬ Model n 3 :=
  test2 catq83n2 noq83n2r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq83n2r4 : cells 83 q83n2 4=true := by decide +kernel
theorem killq83n2r4 {n : ℕ} (h : 82 ∣ n*2) : ¬ Model n 4 :=
  test catq83n2 h noq83n2r4
theorem kill2q83n2r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 82*2 ∣ (p-1)*2) : ¬ Model n 4 :=
  test2 catq83n2 noq83n2r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq83n2r6 : cells 83 q83n2 6=true := by decide +kernel
theorem killq83n2r6 {n : ℕ} (h : 82 ∣ n*2) : ¬ Model n 6 :=
  test catq83n2 h noq83n2r6
theorem kill2q83n2r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 82*2 ∣ (p-1)*2) : ¬ Model n 6 :=
  test2 catq83n2 noq83n2r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq83n2r12 : cells 83 q83n2 12=true := by decide +kernel
theorem killq83n2r12 {n : ℕ} (h : 82 ∣ n*2) : ¬ Model n 12 :=
  test catq83n2 h noq83n2r12
theorem kill2q83n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 82*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq83n2 noq83n2r12 h g

local instance factq97n12 : Fact (Nat.Prime 97) := ⟨prime97⟩
def q97n12 : List ℕ := [1,6,16,22,35,36,61,62,75,81,91,96]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq97n12 : listed 97 q97n12 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq97n12r4 : cells 97 q97n12 4=true := by decide +kernel
theorem killq97n12r4 {n : ℕ} (h : 96 ∣ n*12) : ¬ Model n 4 :=
  test catq97n12 h noq97n12r4
theorem kill2q97n12r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 96*2 ∣ (p-1)*12) : ¬ Model n 4 :=
  test2 catq97n12 noq97n12r4 h g

local instance factq101n4 : Fact (Nat.Prime 101) := ⟨prime101⟩
def q101n4 : List ℕ := [1,10,91,100]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq101n4 : listed 101 q101n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq101n4r3 : cells 101 q101n4 3=true := by decide +kernel
theorem killq101n4r3 {n : ℕ} (h : 100 ∣ n*4) : ¬ Model n 3 :=
  test catq101n4 h noq101n4r3
theorem kill2q101n4r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 100*2 ∣ (p-1)*4) : ¬ Model n 3 :=
  test2 catq101n4 noq101n4r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq101n4r6 : cells 101 q101n4 6=true := by decide +kernel
theorem killq101n4r6 {n : ℕ} (h : 100 ∣ n*4) : ¬ Model n 6 :=
  test catq101n4 h noq101n4r6
theorem kill2q101n4r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 100*2 ∣ (p-1)*4) : ¬ Model n 6 :=
  test2 catq101n4 noq101n4r6 h g

local instance factq103n6 : Fact (Nat.Prime 103) := ⟨prime103⟩
def q103n6 : List ℕ := [1,46,47,56,57,102]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq103n6 : listed 103 q103n6 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq103n6r1 : cells 103 q103n6 1=true := by decide +kernel
theorem killq103n6r1 {n : ℕ} (h : 102 ∣ n*6) : ¬ Model n 1 :=
  test catq103n6 h noq103n6r1
theorem kill2q103n6r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 102*2 ∣ (p-1)*6) : ¬ Model n 1 :=
  test2 catq103n6 noq103n6r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq103n6r3 : cells 103 q103n6 3=true := by decide +kernel
theorem killq103n6r3 {n : ℕ} (h : 102 ∣ n*6) : ¬ Model n 3 :=
  test catq103n6 h noq103n6r3
theorem kill2q103n6r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 102*2 ∣ (p-1)*6) : ¬ Model n 3 :=
  test2 catq103n6 noq103n6r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq103n6r4 : cells 103 q103n6 4=true := by decide +kernel
theorem killq103n6r4 {n : ℕ} (h : 102 ∣ n*6) : ¬ Model n 4 :=
  test catq103n6 h noq103n6r4
theorem kill2q103n6r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 102*2 ∣ (p-1)*6) : ¬ Model n 4 :=
  test2 catq103n6 noq103n6r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq103n6r6 : cells 103 q103n6 6=true := by decide +kernel
theorem killq103n6r6 {n : ℕ} (h : 102 ∣ n*6) : ¬ Model n 6 :=
  test catq103n6 h noq103n6r6
theorem kill2q103n6r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 102*2 ∣ (p-1)*6) : ¬ Model n 6 :=
  test2 catq103n6 noq103n6r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq103n6r12 : cells 103 q103n6 12=true := by decide +kernel
theorem killq103n6r12 {n : ℕ} (h : 102 ∣ n*6) : ¬ Model n 12 :=
  test catq103n6 h noq103n6r12
theorem kill2q103n6r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 102*2 ∣ (p-1)*6) : ¬ Model n 12 :=
  test2 catq103n6 noq103n6r12 h g

local instance factq107n2 : Fact (Nat.Prime 107) := ⟨prime107⟩
def q107n2 : List ℕ := [1,106]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq107n2 : listed 107 q107n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq107n2r1 : cells 107 q107n2 1=true := by decide +kernel
theorem killq107n2r1 {n : ℕ} (h : 106 ∣ n*2) : ¬ Model n 1 :=
  test catq107n2 h noq107n2r1
theorem kill2q107n2r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 106*2 ∣ (p-1)*2) : ¬ Model n 1 :=
  test2 catq107n2 noq107n2r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq107n2r2 : cells 107 q107n2 2=true := by decide +kernel
theorem killq107n2r2 {n : ℕ} (h : 106 ∣ n*2) : ¬ Model n 2 :=
  test catq107n2 h noq107n2r2
theorem kill2q107n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 106*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq107n2 noq107n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq107n2r3 : cells 107 q107n2 3=true := by decide +kernel
theorem killq107n2r3 {n : ℕ} (h : 106 ∣ n*2) : ¬ Model n 3 :=
  test catq107n2 h noq107n2r3
theorem kill2q107n2r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 106*2 ∣ (p-1)*2) : ¬ Model n 3 :=
  test2 catq107n2 noq107n2r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq107n2r4 : cells 107 q107n2 4=true := by decide +kernel
theorem killq107n2r4 {n : ℕ} (h : 106 ∣ n*2) : ¬ Model n 4 :=
  test catq107n2 h noq107n2r4
theorem kill2q107n2r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 106*2 ∣ (p-1)*2) : ¬ Model n 4 :=
  test2 catq107n2 noq107n2r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq107n2r6 : cells 107 q107n2 6=true := by decide +kernel
theorem killq107n2r6 {n : ℕ} (h : 106 ∣ n*2) : ¬ Model n 6 :=
  test catq107n2 h noq107n2r6
theorem kill2q107n2r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 106*2 ∣ (p-1)*2) : ¬ Model n 6 :=
  test2 catq107n2 noq107n2r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq107n2r12 : cells 107 q107n2 12=true := by decide +kernel
theorem killq107n2r12 {n : ℕ} (h : 106 ∣ n*2) : ¬ Model n 12 :=
  test catq107n2 h noq107n2r12
theorem kill2q107n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 106*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq107n2 noq107n2r12 h g

local instance factq127n6 : Fact (Nat.Prime 127) := ⟨prime127⟩
def q127n6 : List ℕ := [1,19,20,107,108,126]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq127n6 : listed 127 q127n6 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq127n6r3 : cells 127 q127n6 3=true := by decide +kernel
theorem killq127n6r3 {n : ℕ} (h : 126 ∣ n*6) : ¬ Model n 3 :=
  test catq127n6 h noq127n6r3
theorem kill2q127n6r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 126*2 ∣ (p-1)*6) : ¬ Model n 3 :=
  test2 catq127n6 noq127n6r3 h g

local instance factq131n5 : Fact (Nat.Prime 131) := ⟨prime131⟩
def q131n5 : List ℕ := [1,53,58,61,89]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq131n5 : listed 131 q131n5 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq131n5r4 : cells 131 q131n5 4=true := by decide +kernel
theorem killq131n5r4 {n : ℕ} (h : 130 ∣ n*5) : ¬ Model n 4 :=
  test catq131n5 h noq131n5r4
theorem kill2q131n5r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 130*2 ∣ (p-1)*5) : ¬ Model n 4 :=
  test2 catq131n5 noq131n5r4 h g

local instance factq131n10 : Fact (Nat.Prime 131) := ⟨prime131⟩
def q131n10 : List ℕ := [1,42,53,58,61,70,73,78,89,130]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq131n10 : listed 131 q131n10 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq131n10r4 : cells 131 q131n10 4=true := by decide +kernel
theorem killq131n10r4 {n : ℕ} (h : 130 ∣ n*10) : ¬ Model n 4 :=
  test catq131n10 h noq131n10r4
theorem kill2q131n10r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 130*2 ∣ (p-1)*10) : ¬ Model n 4 :=
  test2 catq131n10 noq131n10r4 h g

local instance factq149n4 : Fact (Nat.Prime 149) := ⟨prime149⟩
def q149n4 : List ℕ := [1,44,105,148]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq149n4 : listed 149 q149n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq149n4r1 : cells 149 q149n4 1=true := by decide +kernel
theorem killq149n4r1 {n : ℕ} (h : 148 ∣ n*4) : ¬ Model n 1 :=
  test catq149n4 h noq149n4r1
theorem kill2q149n4r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 148*2 ∣ (p-1)*4) : ¬ Model n 1 :=
  test2 catq149n4 noq149n4r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq149n4r2 : cells 149 q149n4 2=true := by decide +kernel
theorem killq149n4r2 {n : ℕ} (h : 148 ∣ n*4) : ¬ Model n 2 :=
  test catq149n4 h noq149n4r2
theorem kill2q149n4r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 148*2 ∣ (p-1)*4) : ¬ Model n 2 :=
  test2 catq149n4 noq149n4r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq149n4r3 : cells 149 q149n4 3=true := by decide +kernel
theorem killq149n4r3 {n : ℕ} (h : 148 ∣ n*4) : ¬ Model n 3 :=
  test catq149n4 h noq149n4r3
theorem kill2q149n4r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 148*2 ∣ (p-1)*4) : ¬ Model n 3 :=
  test2 catq149n4 noq149n4r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq149n4r6 : cells 149 q149n4 6=true := by decide +kernel
theorem killq149n4r6 {n : ℕ} (h : 148 ∣ n*4) : ¬ Model n 6 :=
  test catq149n4 h noq149n4r6
theorem kill2q149n4r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 148*2 ∣ (p-1)*4) : ¬ Model n 6 :=
  test2 catq149n4 noq149n4r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq149n4r12 : cells 149 q149n4 12=true := by decide +kernel
theorem killq149n4r12 {n : ℕ} (h : 148 ∣ n*4) : ¬ Model n 12 :=
  test catq149n4 h noq149n4r12
theorem kill2q149n4r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 148*2 ∣ (p-1)*4) : ¬ Model n 12 :=
  test2 catq149n4 noq149n4r12 h g

local instance factq167n2 : Fact (Nat.Prime 167) := ⟨prime167⟩
def q167n2 : List ℕ := [1,166]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq167n2 : listed 167 q167n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq167n2r1 : cells 167 q167n2 1=true := by decide +kernel
theorem killq167n2r1 {n : ℕ} (h : 166 ∣ n*2) : ¬ Model n 1 :=
  test catq167n2 h noq167n2r1
theorem kill2q167n2r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 166*2 ∣ (p-1)*2) : ¬ Model n 1 :=
  test2 catq167n2 noq167n2r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq167n2r2 : cells 167 q167n2 2=true := by decide +kernel
theorem killq167n2r2 {n : ℕ} (h : 166 ∣ n*2) : ¬ Model n 2 :=
  test catq167n2 h noq167n2r2
theorem kill2q167n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 166*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq167n2 noq167n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq167n2r3 : cells 167 q167n2 3=true := by decide +kernel
theorem killq167n2r3 {n : ℕ} (h : 166 ∣ n*2) : ¬ Model n 3 :=
  test catq167n2 h noq167n2r3
theorem kill2q167n2r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 166*2 ∣ (p-1)*2) : ¬ Model n 3 :=
  test2 catq167n2 noq167n2r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq167n2r4 : cells 167 q167n2 4=true := by decide +kernel
theorem killq167n2r4 {n : ℕ} (h : 166 ∣ n*2) : ¬ Model n 4 :=
  test catq167n2 h noq167n2r4
theorem kill2q167n2r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 166*2 ∣ (p-1)*2) : ¬ Model n 4 :=
  test2 catq167n2 noq167n2r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq167n2r6 : cells 167 q167n2 6=true := by decide +kernel
theorem killq167n2r6 {n : ℕ} (h : 166 ∣ n*2) : ¬ Model n 6 :=
  test catq167n2 h noq167n2r6
theorem kill2q167n2r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 166*2 ∣ (p-1)*2) : ¬ Model n 6 :=
  test2 catq167n2 noq167n2r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq167n2r12 : cells 167 q167n2 12=true := by decide +kernel
theorem killq167n2r12 {n : ℕ} (h : 166 ∣ n*2) : ¬ Model n 12 :=
  test catq167n2 h noq167n2r12
theorem kill2q167n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 166*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq167n2 noq167n2r12 h g

local instance factq173n4 : Fact (Nat.Prime 173) := ⟨prime173⟩
def q173n4 : List ℕ := [1,80,93,172]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq173n4 : listed 173 q173n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq173n4r1 : cells 173 q173n4 1=true := by decide +kernel
theorem killq173n4r1 {n : ℕ} (h : 172 ∣ n*4) : ¬ Model n 1 :=
  test catq173n4 h noq173n4r1
theorem kill2q173n4r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 172*2 ∣ (p-1)*4) : ¬ Model n 1 :=
  test2 catq173n4 noq173n4r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq173n4r3 : cells 173 q173n4 3=true := by decide +kernel
theorem killq173n4r3 {n : ℕ} (h : 172 ∣ n*4) : ¬ Model n 3 :=
  test catq173n4 h noq173n4r3
theorem kill2q173n4r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 172*2 ∣ (p-1)*4) : ¬ Model n 3 :=
  test2 catq173n4 noq173n4r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq173n4r4 : cells 173 q173n4 4=true := by decide +kernel
theorem killq173n4r4 {n : ℕ} (h : 172 ∣ n*4) : ¬ Model n 4 :=
  test catq173n4 h noq173n4r4
theorem kill2q173n4r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 172*2 ∣ (p-1)*4) : ¬ Model n 4 :=
  test2 catq173n4 noq173n4r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq173n4r6 : cells 173 q173n4 6=true := by decide +kernel
theorem killq173n4r6 {n : ℕ} (h : 172 ∣ n*4) : ¬ Model n 6 :=
  test catq173n4 h noq173n4r6
theorem kill2q173n4r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 172*2 ∣ (p-1)*4) : ¬ Model n 6 :=
  test2 catq173n4 noq173n4r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq173n4r12 : cells 173 q173n4 12=true := by decide +kernel
theorem killq173n4r12 {n : ℕ} (h : 172 ∣ n*4) : ¬ Model n 12 :=
  test catq173n4 h noq173n4r12
theorem kill2q173n4r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 172*2 ∣ (p-1)*4) : ¬ Model n 12 :=
  test2 catq173n4 noq173n4r12 h g

local instance factq179n2 : Fact (Nat.Prime 179) := ⟨prime179⟩
def q179n2 : List ℕ := [1,178]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq179n2 : listed 179 q179n2 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq179n2r1 : cells 179 q179n2 1=true := by decide +kernel
theorem killq179n2r1 {n : ℕ} (h : 178 ∣ n*2) : ¬ Model n 1 :=
  test catq179n2 h noq179n2r1
theorem kill2q179n2r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 178*2 ∣ (p-1)*2) : ¬ Model n 1 :=
  test2 catq179n2 noq179n2r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq179n2r2 : cells 179 q179n2 2=true := by decide +kernel
theorem killq179n2r2 {n : ℕ} (h : 178 ∣ n*2) : ¬ Model n 2 :=
  test catq179n2 h noq179n2r2
theorem kill2q179n2r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 178*2 ∣ (p-1)*2) : ¬ Model n 2 :=
  test2 catq179n2 noq179n2r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq179n2r3 : cells 179 q179n2 3=true := by decide +kernel
theorem killq179n2r3 {n : ℕ} (h : 178 ∣ n*2) : ¬ Model n 3 :=
  test catq179n2 h noq179n2r3
theorem kill2q179n2r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 178*2 ∣ (p-1)*2) : ¬ Model n 3 :=
  test2 catq179n2 noq179n2r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq179n2r4 : cells 179 q179n2 4=true := by decide +kernel
theorem killq179n2r4 {n : ℕ} (h : 178 ∣ n*2) : ¬ Model n 4 :=
  test catq179n2 h noq179n2r4
theorem kill2q179n2r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 178*2 ∣ (p-1)*2) : ¬ Model n 4 :=
  test2 catq179n2 noq179n2r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq179n2r6 : cells 179 q179n2 6=true := by decide +kernel
theorem killq179n2r6 {n : ℕ} (h : 178 ∣ n*2) : ¬ Model n 6 :=
  test catq179n2 h noq179n2r6
theorem kill2q179n2r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 178*2 ∣ (p-1)*2) : ¬ Model n 6 :=
  test2 catq179n2 noq179n2r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq179n2r12 : cells 179 q179n2 12=true := by decide +kernel
theorem killq179n2r12 {n : ℕ} (h : 178 ∣ n*2) : ¬ Model n 12 :=
  test catq179n2 h noq179n2r12
theorem kill2q179n2r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 178*2 ∣ (p-1)*2) : ¬ Model n 12 :=
  test2 catq179n2 noq179n2r12 h g

end A366724.Joint
#print axioms A366724.Joint.kill2q179n2r12
