import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row11part0 : block (78125,35394) (1,0)=true := by decide +kernel
theorem row11part1 : block (78125,35394) (29,0)=true := by decide +kernel
theorem row11part2 : block (78125,35394) (841,0)=true := by decide +kernel
theorem row11part3 : block (78125,35394) (24389,1682)=true := by decide +kernel
theorem row11part4 : block (78125,35394) (707281,465073)=true := by decide +kernel
theorem row11part5 : block (78125,35394) (20511149,17439817)=true := by decide +kernel
theorem row11part6 : block (78125,35394) (594823321,17439817)=true := by decide +kernel
theorem row11part7 : block (78125,35394) (17249876309,9534612953)=true := by decide +kernel

theorem row11 : suite (78125,35394)=true := by
  simp only [suite,tab29,List.all_cons,row11part0,row11part1,row11part2,row11part3,row11part4,row11part5,row11part6,row11part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row11

