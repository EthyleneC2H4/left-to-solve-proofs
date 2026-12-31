import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row3part0 : block (125,19) (1,0)=true := by decide +kernel
theorem row3part1 : block (125,19) (29,0)=true := by decide +kernel
theorem row3part2 : block (125,19) (841,0)=true := by decide +kernel
theorem row3part3 : block (125,19) (24389,1682)=true := by decide +kernel
theorem row3part4 : block (125,19) (707281,465073)=true := by decide +kernel
theorem row3part5 : block (125,19) (20511149,17439817)=true := by decide +kernel
theorem row3part6 : block (125,19) (594823321,17439817)=true := by decide +kernel
theorem row3part7 : block (125,19) (17249876309,9534612953)=true := by decide +kernel

theorem row3 : suite (125,19)=true := by
  simp only [suite,tab29,List.all_cons,row3part0,row3part1,row3part2,row3part3,row3part4,row3part5,row3part6,row3part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row3

