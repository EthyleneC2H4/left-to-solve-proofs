import JointCheap
import JointProof0
import JointProof1
namespace A366724.Joint

local instance factq389n4 : Fact (Nat.Prime 389) := ⟨prime389⟩
def q389n4 : List ℕ := [1,115,274,388]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq389n4 : listed 389 q389n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq389n4r1 : cells 389 q389n4 1=true := by decide +kernel
theorem killq389n4r1 {n : ℕ} (h : 388 ∣ n*4) : ¬ Model n 1 :=
  test catq389n4 h noq389n4r1
theorem kill2q389n4r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 388*2 ∣ (p-1)*4) : ¬ Model n 1 :=
  test2 catq389n4 noq389n4r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq389n4r2 : cells 389 q389n4 2=true := by decide +kernel
theorem killq389n4r2 {n : ℕ} (h : 388 ∣ n*4) : ¬ Model n 2 :=
  test catq389n4 h noq389n4r2
theorem kill2q389n4r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 388*2 ∣ (p-1)*4) : ¬ Model n 2 :=
  test2 catq389n4 noq389n4r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq389n4r3 : cells 389 q389n4 3=true := by decide +kernel
theorem killq389n4r3 {n : ℕ} (h : 388 ∣ n*4) : ¬ Model n 3 :=
  test catq389n4 h noq389n4r3
theorem kill2q389n4r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 388*2 ∣ (p-1)*4) : ¬ Model n 3 :=
  test2 catq389n4 noq389n4r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq389n4r4 : cells 389 q389n4 4=true := by decide +kernel
theorem killq389n4r4 {n : ℕ} (h : 388 ∣ n*4) : ¬ Model n 4 :=
  test catq389n4 h noq389n4r4
theorem kill2q389n4r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 388*2 ∣ (p-1)*4) : ¬ Model n 4 :=
  test2 catq389n4 noq389n4r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq389n4r6 : cells 389 q389n4 6=true := by decide +kernel
theorem killq389n4r6 {n : ℕ} (h : 388 ∣ n*4) : ¬ Model n 6 :=
  test catq389n4 h noq389n4r6
theorem kill2q389n4r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 388*2 ∣ (p-1)*4) : ¬ Model n 6 :=
  test2 catq389n4 noq389n4r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq389n4r12 : cells 389 q389n4 12=true := by decide +kernel
theorem killq389n4r12 {n : ℕ} (h : 388 ∣ n*4) : ¬ Model n 12 :=
  test catq389n4 h noq389n4r12
theorem kill2q389n4r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 388*2 ∣ (p-1)*4) : ¬ Model n 12 :=
  test2 catq389n4 noq389n4r12 h g

local instance factq431n10 : Fact (Nat.Prime 431) := ⟨prime431⟩
def q431n10 : List ℕ := [1,26,95,116,186,245,315,336,405,430]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq431n10 : listed 431 q431n10 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq431n10r2 : cells 431 q431n10 2=true := by decide +kernel
theorem killq431n10r2 {n : ℕ} (h : 430 ∣ n*10) : ¬ Model n 2 :=
  test catq431n10 h noq431n10r2
theorem kill2q431n10r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 430*2 ∣ (p-1)*10) : ¬ Model n 2 :=
  test2 catq431n10 noq431n10r2 h g

local instance factq439n6 : Fact (Nat.Prime 439) := ⟨prime439⟩
def q439n6 : List ℕ := [1,171,172,267,268,438]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq439n6 : listed 439 q439n6 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq439n6r3 : cells 439 q439n6 3=true := by decide +kernel
theorem killq439n6r3 {n : ℕ} (h : 438 ∣ n*6) : ¬ Model n 3 :=
  test catq439n6 h noq439n6r3
theorem kill2q439n6r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 438*2 ∣ (p-1)*6) : ¬ Model n 3 :=
  test2 catq439n6 noq439n6r3 h g

local instance factq569n8 : Fact (Nat.Prime 569) := ⟨prime569⟩
def q569n8 : List ℕ := [1,76,86,277,292,483,493,568]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq569n8 : listed 569 q569n8 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq569n8r1 : cells 569 q569n8 1=true := by decide +kernel
theorem killq569n8r1 {n : ℕ} (h : 568 ∣ n*8) : ¬ Model n 1 :=
  test catq569n8 h noq569n8r1
theorem kill2q569n8r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 568*2 ∣ (p-1)*8) : ¬ Model n 1 :=
  test2 catq569n8 noq569n8r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq569n8r3 : cells 569 q569n8 3=true := by decide +kernel
theorem killq569n8r3 {n : ℕ} (h : 568 ∣ n*8) : ¬ Model n 3 :=
  test catq569n8 h noq569n8r3
theorem kill2q569n8r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 568*2 ∣ (p-1)*8) : ¬ Model n 3 :=
  test2 catq569n8 noq569n8r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq569n8r4 : cells 569 q569n8 4=true := by decide +kernel
theorem killq569n8r4 {n : ℕ} (h : 568 ∣ n*8) : ¬ Model n 4 :=
  test catq569n8 h noq569n8r4
theorem kill2q569n8r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 568*2 ∣ (p-1)*8) : ¬ Model n 4 :=
  test2 catq569n8 noq569n8r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq569n8r6 : cells 569 q569n8 6=true := by decide +kernel
theorem killq569n8r6 {n : ℕ} (h : 568 ∣ n*8) : ¬ Model n 6 :=
  test catq569n8 h noq569n8r6
theorem kill2q569n8r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 568*2 ∣ (p-1)*8) : ¬ Model n 6 :=
  test2 catq569n8 noq569n8r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq569n8r12 : cells 569 q569n8 12=true := by decide +kernel
theorem killq569n8r12 {n : ℕ} (h : 568 ∣ n*8) : ¬ Model n 12 :=
  test catq569n8 h noq569n8r12
theorem kill2q569n8r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 568*2 ∣ (p-1)*8) : ¬ Model n 12 :=
  test2 catq569n8 noq569n8r12 h g

local instance factq571n30 : Fact (Nat.Prime 571) := ⟨prime571⟩
def q571n30 : List ℕ := [1,69,71,90,98,103,106,109,110,134,167,184,193,240,255,316,331,378,387,404,437,461,462,465,468,473,481,500,502,570]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq571n30 : listed 571 q571n30 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq571n30r12 : cells 571 q571n30 12=true := by decide +kernel
theorem killq571n30r12 {n : ℕ} (h : 570 ∣ n*30) : ¬ Model n 12 :=
  test catq571n30 h noq571n30r12
theorem kill2q571n30r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 570*2 ∣ (p-1)*30) : ¬ Model n 12 :=
  test2 catq571n30 noq571n30r12 h g

local instance factq607n6 : Fact (Nat.Prime 607) := ⟨prime607⟩
def q607n6 : List ℕ := [1,210,211,396,397,606]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq607n6 : listed 607 q607n6 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq607n6r1 : cells 607 q607n6 1=true := by decide +kernel
theorem killq607n6r1 {n : ℕ} (h : 606 ∣ n*6) : ¬ Model n 1 :=
  test catq607n6 h noq607n6r1
theorem kill2q607n6r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 606*2 ∣ (p-1)*6) : ¬ Model n 1 :=
  test2 catq607n6 noq607n6r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq607n6r2 : cells 607 q607n6 2=true := by decide +kernel
theorem killq607n6r2 {n : ℕ} (h : 606 ∣ n*6) : ¬ Model n 2 :=
  test catq607n6 h noq607n6r2
theorem kill2q607n6r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 606*2 ∣ (p-1)*6) : ¬ Model n 2 :=
  test2 catq607n6 noq607n6r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq607n6r3 : cells 607 q607n6 3=true := by decide +kernel
theorem killq607n6r3 {n : ℕ} (h : 606 ∣ n*6) : ¬ Model n 3 :=
  test catq607n6 h noq607n6r3
theorem kill2q607n6r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 606*2 ∣ (p-1)*6) : ¬ Model n 3 :=
  test2 catq607n6 noq607n6r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq607n6r4 : cells 607 q607n6 4=true := by decide +kernel
theorem killq607n6r4 {n : ℕ} (h : 606 ∣ n*6) : ¬ Model n 4 :=
  test catq607n6 h noq607n6r4
theorem kill2q607n6r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 606*2 ∣ (p-1)*6) : ¬ Model n 4 :=
  test2 catq607n6 noq607n6r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq607n6r6 : cells 607 q607n6 6=true := by decide +kernel
theorem killq607n6r6 {n : ℕ} (h : 606 ∣ n*6) : ¬ Model n 6 :=
  test catq607n6 h noq607n6r6
theorem kill2q607n6r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 606*2 ∣ (p-1)*6) : ¬ Model n 6 :=
  test2 catq607n6 noq607n6r6 h g

end A366724.Joint
#print axioms A366724.Joint.kill2q607n6r6
