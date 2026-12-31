import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row4part0 : block (125,69) (1,0)=true := by decide +kernel
theorem row4part1 : block (125,69) (29,0)=true := by decide +kernel
theorem row4part2 : block (125,69) (841,0)=true := by decide +kernel
theorem row4part3 : block (125,69) (24389,1682)=true := by decide +kernel
theorem row4part4 : block (125,69) (707281,465073)=true := by decide +kernel
theorem row4part5 : block (125,69) (20511149,17439817)=true := by decide +kernel
theorem row4part6 : block (125,69) (594823321,17439817)=true := by decide +kernel
theorem row4part7 : block (125,69) (17249876309,9534612953)=true := by decide +kernel

theorem row4 : suite (125,69)=true := by
  simp only [suite,tab29,List.all_cons,row4part0,row4part1,row4part2,row4part3,row4part4,row4part5,row4part6,row4part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row4

