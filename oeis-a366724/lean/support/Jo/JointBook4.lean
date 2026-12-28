import JointCheap
import JointProof0
import JointProof1
namespace A366724.Joint

local instance factq1481n40 : Fact (Nat.Prime 1481) := ⟨prime1481⟩
def q1481n40 : List ℕ := [1,98,111,136,220,276,286,300,341,390,443,465,473,507,511,645,655,668,718,724,757,763,813,826,836,970,974,1008,1016,1038,1091,1140,1181,1195,1205,1261,1345,1370,1383,1480]
set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem catq1481n40 : listed 1481 q1481n40 := by decide +kernel

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem noq1481n40r4 : cells 1481 q1481n40 4=true := by decide +kernel
theorem killq1481n40r4 {n : ℕ} (h : 1480 ∣ n*40) : ¬ Model n 4 :=
  test catq1481n40 h noq1481n40r4
theorem kill2q1481n40r4 {p n : ℕ} (h : p-1 ∣ n*2)
    (g : 1480*2 ∣ (p-1)*40) : ¬ Model n 4 :=
  test2 catq1481n40 noq1481n40r4 h g

end A366724.Joint
#print axioms A366724.Joint.kill2q1481n40r4
