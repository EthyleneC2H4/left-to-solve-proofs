import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row0part0 : block (1,0) (1,0)=true := by decide +kernel
theorem row0part1 : block (1,0) (29,0)=true := by decide +kernel
theorem row0part2 : block (1,0) (841,0)=true := by decide +kernel
theorem row0part3 : block (1,0) (24389,1682)=true := by decide +kernel
theorem row0part4 : block (1,0) (707281,465073)=true := by decide +kernel
theorem row0part5 : block (1,0) (20511149,17439817)=true := by decide +kernel
theorem row0part6 : block (1,0) (594823321,17439817)=true := by decide +kernel
theorem row0part7 : block (1,0) (17249876309,9534612953)=true := by decide +kernel

theorem row0 : suite (1,0)=true := by
  simp only [suite,tab29,List.all_cons,row0part0,row0part1,row0part2,row0part3,row0part4,row0part5,row0part6,row0part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row0
