import JointCheap
import JointProof0
import JointProof1
namespace A366724.Joint

local instance factq191n10 : Fact (Nat.Prime 191) := ⟨prime191⟩
def q191n10 : List ℕ := [1,7,39,49,82,109,142,152,184,190]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq191n10 : listed 191 q191n10 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq191n10r1 : cells 191 q191n10 1=true := by decide +kernel
theorem killq191n10r1 {n : ℕ} (h : 190 ∣ n*10) : ¬ Model n 1 :=
  test catq191n10 h noq191n10r1
theorem kill2q191n10r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 190*2 ∣ (p-1)*10) : ¬ Model n 1 :=
  test2 catq191n10 noq191n10r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq191n10r3 : cells 191 q191n10 3=true := by decide +kernel
theorem killq191n10r3 {n : ℕ} (h : 190 ∣ n*10) : ¬ Model n 3 :=
  test catq191n10 h noq191n10r3
theorem kill2q191n10r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 190*2 ∣ (p-1)*10) : ¬ Model n 3 :=
  test2 catq191n10 noq191n10r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq191n10r4 : cells 191 q191n10 4=true := by decide +kernel
theorem killq191n10r4 {n : ℕ} (h : 190 ∣ n*10) : ¬ Model n 4 :=
  test catq191n10 h noq191n10r4
theorem kill2q191n10r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 190*2 ∣ (p-1)*10) : ¬ Model n 4 :=
  test2 catq191n10 noq191n10r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq191n10r6 : cells 191 q191n10 6=true := by decide +kernel
theorem killq191n10r6 {n : ℕ} (h : 190 ∣ n*10) : ¬ Model n 6 :=
  test catq191n10 h noq191n10r6
theorem kill2q191n10r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 190*2 ∣ (p-1)*10) : ¬ Model n 6 :=
  test2 catq191n10 noq191n10r6 h g

local instance factq229n12 : Fact (Nat.Prime 229) := ⟨prime229⟩
def q229n12 : List ℕ := [1,18,89,94,95,107,122,134,135,140,211,228]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq229n12 : listed 229 q229n12 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq229n12r2 : cells 229 q229n12 2=true := by decide +kernel
theorem killq229n12r2 {n : ℕ} (h : 228 ∣ n*12) : ¬ Model n 2 :=
  test catq229n12 h noq229n12r2
theorem kill2q229n12r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 228*2 ∣ (p-1)*12) : ¬ Model n 2 :=
  test2 catq229n12 noq229n12r2 h g

local instance factq239n14 : Fact (Nat.Prime 239) := ⟨prime239⟩
def q239n14 : List ℕ := [1,10,24,38,44,98,100,139,141,195,201,215,229,238]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq239n14 : listed 239 q239n14 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq239n14r2 : cells 239 q239n14 2=true := by decide +kernel
theorem killq239n14r2 {n : ℕ} (h : 238 ∣ n*14) : ¬ Model n 2 :=
  test catq239n14 h noq239n14r2
theorem kill2q239n14r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 238*2 ∣ (p-1)*14) : ¬ Model n 2 :=
  test2 catq239n14 noq239n14r2 h g

local instance factq269n4 : Fact (Nat.Prime 269) := ⟨prime269⟩
def q269n4 : List ℕ := [1,82,187,268]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq269n4 : listed 269 q269n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq269n4r1 : cells 269 q269n4 1=true := by decide +kernel
theorem killq269n4r1 {n : ℕ} (h : 268 ∣ n*4) : ¬ Model n 1 :=
  test catq269n4 h noq269n4r1
theorem kill2q269n4r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 268*2 ∣ (p-1)*4) : ¬ Model n 1 :=
  test2 catq269n4 noq269n4r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq269n4r2 : cells 269 q269n4 2=true := by decide +kernel
theorem killq269n4r2 {n : ℕ} (h : 268 ∣ n*4) : ¬ Model n 2 :=
  test catq269n4 h noq269n4r2
theorem kill2q269n4r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 268*2 ∣ (p-1)*4) : ¬ Model n 2 :=
  test2 catq269n4 noq269n4r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq269n4r12 : cells 269 q269n4 12=true := by decide +kernel
theorem killq269n4r12 {n : ℕ} (h : 268 ∣ n*4) : ¬ Model n 12 :=
  test catq269n4 h noq269n4r12
theorem kill2q269n4r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 268*2 ∣ (p-1)*4) : ¬ Model n 12 :=
  test2 catq269n4 noq269n4r12 h g

local instance factq283n6 : Fact (Nat.Prime 283) := ⟨prime283⟩
def q283n6 : List ℕ := [1,44,45,238,239,282]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq283n6 : listed 283 q283n6 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq283n6r1 : cells 283 q283n6 1=true := by decide +kernel
theorem killq283n6r1 {n : ℕ} (h : 282 ∣ n*6) : ¬ Model n 1 :=
  test catq283n6 h noq283n6r1
theorem kill2q283n6r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 282*2 ∣ (p-1)*6) : ¬ Model n 1 :=
  test2 catq283n6 noq283n6r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq283n6r2 : cells 283 q283n6 2=true := by decide +kernel
theorem killq283n6r2 {n : ℕ} (h : 282 ∣ n*6) : ¬ Model n 2 :=
  test catq283n6 h noq283n6r2
theorem kill2q283n6r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 282*2 ∣ (p-1)*6) : ¬ Model n 2 :=
  test2 catq283n6 noq283n6r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq283n6r3 : cells 283 q283n6 3=true := by decide +kernel
theorem killq283n6r3 {n : ℕ} (h : 282 ∣ n*6) : ¬ Model n 3 :=
  test catq283n6 h noq283n6r3
theorem kill2q283n6r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 282*2 ∣ (p-1)*6) : ¬ Model n 3 :=
  test2 catq283n6 noq283n6r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq283n6r4 : cells 283 q283n6 4=true := by decide +kernel
theorem killq283n6r4 {n : ℕ} (h : 282 ∣ n*6) : ¬ Model n 4 :=
  test catq283n6 h noq283n6r4
theorem kill2q283n6r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 282*2 ∣ (p-1)*6) : ¬ Model n 4 :=
  test2 catq283n6 noq283n6r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq283n6r6 : cells 283 q283n6 6=true := by decide +kernel
theorem killq283n6r6 {n : ℕ} (h : 282 ∣ n*6) : ¬ Model n 6 :=
  test catq283n6 h noq283n6r6
theorem kill2q283n6r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 282*2 ∣ (p-1)*6) : ¬ Model n 6 :=
  test2 catq283n6 noq283n6r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq283n6r12 : cells 283 q283n6 12=true := by decide +kernel
theorem killq283n6r12 {n : ℕ} (h : 282 ∣ n*6) : ¬ Model n 12 :=
  test catq283n6 h noq283n6r12
theorem kill2q283n6r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 282*2 ∣ (p-1)*6) : ¬ Model n 12 :=
  test2 catq283n6 noq283n6r12 h g

local instance factq293n4 : Fact (Nat.Prime 293) := ⟨prime293⟩
def q293n4 : List ℕ := [1,138,155,292]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq293n4 : listed 293 q293n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq293n4r1 : cells 293 q293n4 1=true := by decide +kernel
theorem killq293n4r1 {n : ℕ} (h : 292 ∣ n*4) : ¬ Model n 1 :=
  test catq293n4 h noq293n4r1
theorem kill2q293n4r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 292*2 ∣ (p-1)*4) : ¬ Model n 1 :=
  test2 catq293n4 noq293n4r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq293n4r2 : cells 293 q293n4 2=true := by decide +kernel
theorem killq293n4r2 {n : ℕ} (h : 292 ∣ n*4) : ¬ Model n 2 :=
  test catq293n4 h noq293n4r2
theorem kill2q293n4r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 292*2 ∣ (p-1)*4) : ¬ Model n 2 :=
  test2 catq293n4 noq293n4r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq293n4r4 : cells 293 q293n4 4=true := by decide +kernel
theorem killq293n4r4 {n : ℕ} (h : 292 ∣ n*4) : ¬ Model n 4 :=
  test catq293n4 h noq293n4r4
theorem kill2q293n4r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 292*2 ∣ (p-1)*4) : ¬ Model n 4 :=
  test2 catq293n4 noq293n4r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq293n4r6 : cells 293 q293n4 6=true := by decide +kernel
theorem killq293n4r6 {n : ℕ} (h : 292 ∣ n*4) : ¬ Model n 6 :=
  test catq293n4 h noq293n4r6
theorem kill2q293n4r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 292*2 ∣ (p-1)*4) : ¬ Model n 6 :=
  test2 catq293n4 noq293n4r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq293n4r12 : cells 293 q293n4 12=true := by decide +kernel
theorem killq293n4r12 {n : ℕ} (h : 292 ∣ n*4) : ¬ Model n 12 :=
  test catq293n4 h noq293n4r12
theorem kill2q293n4r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 292*2 ∣ (p-1)*4) : ¬ Model n 12 :=
  test2 catq293n4 noq293n4r12 h g

local instance factq311n10 : Fact (Nat.Prime 311) := ⟨prime311⟩
def q311n10 : List ℕ := [1,6,36,52,95,216,259,275,305,310]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq311n10 : listed 311 q311n10 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq311n10r2 : cells 311 q311n10 2=true := by decide +kernel
theorem killq311n10r2 {n : ℕ} (h : 310 ∣ n*10) : ¬ Model n 2 :=
  test catq311n10 h noq311n10r2
theorem kill2q311n10r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 310*2 ∣ (p-1)*10) : ¬ Model n 2 :=
  test2 catq311n10 noq311n10r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq311n10r3 : cells 311 q311n10 3=true := by decide +kernel
theorem killq311n10r3 {n : ℕ} (h : 310 ∣ n*10) : ¬ Model n 3 :=
  test catq311n10 h noq311n10r3
theorem kill2q311n10r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 310*2 ∣ (p-1)*10) : ¬ Model n 3 :=
  test2 catq311n10 noq311n10r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq311n10r4 : cells 311 q311n10 4=true := by decide +kernel
theorem killq311n10r4 {n : ℕ} (h : 310 ∣ n*10) : ¬ Model n 4 :=
  test catq311n10 h noq311n10r4
theorem kill2q311n10r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 310*2 ∣ (p-1)*10) : ¬ Model n 4 :=
  test2 catq311n10 noq311n10r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq311n10r12 : cells 311 q311n10 12=true := by decide +kernel
theorem killq311n10r12 {n : ℕ} (h : 310 ∣ n*10) : ¬ Model n 12 :=
  test catq311n10 h noq311n10r12
theorem kill2q311n10r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 310*2 ∣ (p-1)*10) : ¬ Model n 12 :=
  test2 catq311n10 noq311n10r12 h g

local instance factq317n4 : Fact (Nat.Prime 317) := ⟨prime317⟩
def q317n4 : List ℕ := [1,114,203,316]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq317n4 : listed 317 q317n4 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq317n4r1 : cells 317 q317n4 1=true := by decide +kernel
theorem killq317n4r1 {n : ℕ} (h : 316 ∣ n*4) : ¬ Model n 1 :=
  test catq317n4 h noq317n4r1
theorem kill2q317n4r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 316*2 ∣ (p-1)*4) : ¬ Model n 1 :=
  test2 catq317n4 noq317n4r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq317n4r2 : cells 317 q317n4 2=true := by decide +kernel
theorem killq317n4r2 {n : ℕ} (h : 316 ∣ n*4) : ¬ Model n 2 :=
  test catq317n4 h noq317n4r2
theorem kill2q317n4r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 316*2 ∣ (p-1)*4) : ¬ Model n 2 :=
  test2 catq317n4 noq317n4r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq317n4r3 : cells 317 q317n4 3=true := by decide +kernel
theorem killq317n4r3 {n : ℕ} (h : 316 ∣ n*4) : ¬ Model n 3 :=
  test catq317n4 h noq317n4r3
theorem kill2q317n4r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 316*2 ∣ (p-1)*4) : ¬ Model n 3 :=
  test2 catq317n4 noq317n4r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq317n4r4 : cells 317 q317n4 4=true := by decide +kernel
theorem killq317n4r4 {n : ℕ} (h : 316 ∣ n*4) : ¬ Model n 4 :=
  test catq317n4 h noq317n4r4
theorem kill2q317n4r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 316*2 ∣ (p-1)*4) : ¬ Model n 4 :=
  test2 catq317n4 noq317n4r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq317n4r12 : cells 317 q317n4 12=true := by decide +kernel
theorem killq317n4r12 {n : ℕ} (h : 316 ∣ n*4) : ¬ Model n 12 :=
  test catq317n4 h noq317n4r12
theorem kill2q317n4r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 316*2 ∣ (p-1)*4) : ¬ Model n 12 :=
  test2 catq317n4 noq317n4r12 h g

local instance factq367n6 : Fact (Nat.Prime 367) := ⟨prime367⟩
def q367n6 : List ℕ := [1,83,84,283,284,366]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq367n6 : listed 367 q367n6 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq367n6r1 : cells 367 q367n6 1=true := by decide +kernel
theorem killq367n6r1 {n : ℕ} (h : 366 ∣ n*6) : ¬ Model n 1 :=
  test catq367n6 h noq367n6r1
theorem kill2q367n6r1 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 366*2 ∣ (p-1)*6) : ¬ Model n 1 :=
  test2 catq367n6 noq367n6r1 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq367n6r2 : cells 367 q367n6 2=true := by decide +kernel
theorem killq367n6r2 {n : ℕ} (h : 366 ∣ n*6) : ¬ Model n 2 :=
  test catq367n6 h noq367n6r2
theorem kill2q367n6r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 366*2 ∣ (p-1)*6) : ¬ Model n 2 :=
  test2 catq367n6 noq367n6r2 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq367n6r3 : cells 367 q367n6 3=true := by decide +kernel
theorem killq367n6r3 {n : ℕ} (h : 366 ∣ n*6) : ¬ Model n 3 :=
  test catq367n6 h noq367n6r3
theorem kill2q367n6r3 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 366*2 ∣ (p-1)*6) : ¬ Model n 3 :=
  test2 catq367n6 noq367n6r3 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq367n6r4 : cells 367 q367n6 4=true := by decide +kernel
theorem killq367n6r4 {n : ℕ} (h : 366 ∣ n*6) : ¬ Model n 4 :=
  test catq367n6 h noq367n6r4
theorem kill2q367n6r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 366*2 ∣ (p-1)*6) : ¬ Model n 4 :=
  test2 catq367n6 noq367n6r4 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq367n6r6 : cells 367 q367n6 6=true := by decide +kernel
theorem killq367n6r6 {n : ℕ} (h : 366 ∣ n*6) : ¬ Model n 6 :=
  test catq367n6 h noq367n6r6
theorem kill2q367n6r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 366*2 ∣ (p-1)*6) : ¬ Model n 6 :=
  test2 catq367n6 noq367n6r6 h g

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq367n6r12 : cells 367 q367n6 12=true := by decide +kernel
theorem killq367n6r12 {n : ℕ} (h : 366 ∣ n*6) : ¬ Model n 12 :=
  test catq367n6 h noq367n6r12
theorem kill2q367n6r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 366*2 ∣ (p-1)*6) : ¬ Model n 12 :=
  test2 catq367n6 noq367n6r12 h g

local instance factq373n12 : Fact (Nat.Prime 373) := ⟨prime373⟩
def q373n12 : List ℕ := [1,69,88,89,104,173,200,269,284,285,304,372]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq373n12 : listed 373 q373n12 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq373n12r6 : cells 373 q373n12 6=true := by decide +kernel
theorem killq373n12r6 {n : ℕ} (h : 372 ∣ n*12) : ¬ Model n 6 :=
  test catq373n12 h noq373n12r6
theorem kill2q373n12r6 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 372*2 ∣ (p-1)*12) : ¬ Model n 6 :=
  test2 catq373n12 noq373n12r6 h g

end A366724.Joint
#print axioms A366724.Joint.kill2q373n12r6
