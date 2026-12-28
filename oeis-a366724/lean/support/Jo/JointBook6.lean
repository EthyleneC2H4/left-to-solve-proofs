import JointCheap
import JointProof0
import JointProof1
namespace A366724.Joint

local instance factq46933n12 : Fact (Nat.Prime 46933) := ⟨prime46933⟩
def q46933n12 : List ℕ := [1,1011,6463,7474,10405,10406,36527,36528,39459,40470,45922,46932]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq46933n12 : listed 46933 q46933n12 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq46933n12r12 : cells 46933 q46933n12 12=true := by decide +kernel
theorem killq46933n12r12 {n : ℕ} (h : 46932 ∣ n*12) : ¬ Model n 12 :=
  test catq46933n12 h noq46933n12r12
theorem kill2q46933n12r12 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 46932*2 ∣ (p-1)*12) : ¬ Model n 12 :=
  test2 catq46933n12 noq46933n12r12 h g

local instance factq23773781n20 : Fact (Nat.Prime 23773781) := ⟨prime23773781⟩
def q23773781n20 : List ℕ := [1,431102,1587476,2032949,8868831,9250245,9288327,10853423,11717014,11755095,12018686,12056767,12920358,14485454,14523536,14904950,21740832,22186305,23342679,23773780]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq23773781n20 : listed 23773781 q23773781n20 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq23773781n20r2 : cells 23773781 q23773781n20 2=true := by decide +kernel
theorem killq23773781n20r2 {n : ℕ} (h : 23773780 ∣ n*20) : ¬ Model n 2 :=
  test catq23773781n20 h noq23773781n20r2
theorem kill2q23773781n20r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 23773780*2 ∣ (p-1)*20) : ¬ Model n 2 :=
  test2 catq23773781n20 noq23773781n20r2 h g

local instance factq141924059n17 : Fact (Nat.Prime 141924059) := ⟨prime141924059⟩
def q141924059n17 : List ℕ := [1,2881899,5003997,15915356,18078663,34160201,35875968,40398521,57880113,87837580,90866086,104559293,110315313,124113543,132989960,133742259,140773719]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq141924059n17 : listed 141924059 q141924059n17 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq141924059n17r2 : cells 141924059 q141924059n17 2=true := by decide +kernel
theorem killq141924059n17r2 {n : ℕ} (h : 141924058 ∣ n*17) : ¬ Model n 2 :=
  test catq141924059n17 h noq141924059n17r2
theorem kill2q141924059n17r2 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 141924058*2 ∣ (p-1)*17) : ¬ Model n 2 :=
  test2 catq141924059n17 noq141924059n17r2 h g

end A366724.Joint
#print axioms A366724.Joint.kill2q141924059n17r2
