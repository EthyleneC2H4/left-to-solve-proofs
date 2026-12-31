import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row8part0 : block (3125,2569) (1,0)=true := by decide +kernel
theorem row8part1 : block (3125,2569) (29,0)=true := by decide +kernel
theorem row8part2 : block (3125,2569) (841,0)=true := by decide +kernel
theorem row8part3 : block (3125,2569) (24389,1682)=true := by decide +kernel
theorem row8part4 : block (3125,2569) (707281,465073)=true := by decide +kernel
theorem row8part5 : block (3125,2569) (20511149,17439817)=true := by decide +kernel
theorem row8part6 : block (3125,2569) (594823321,17439817)=true := by decide +kernel
theorem row8part7 : block (3125,2569) (17249876309,9534612953)=true := by decide +kernel

theorem row8 : suite (3125,2569)=true := by
  simp only [suite,tab29,List.all_cons,row8part0,row8part1,row8part2,row8part3,row8part4,row8part5,row8part6,row8part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row8

