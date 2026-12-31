import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row6part0 : block (625,69) (1,0)=true := by decide +kernel
theorem row6part1 : block (625,69) (29,0)=true := by decide +kernel
theorem row6part2 : block (625,69) (841,0)=true := by decide +kernel
theorem row6part3 : block (625,69) (24389,1682)=true := by decide +kernel
theorem row6part4 : block (625,69) (707281,465073)=true := by decide +kernel
theorem row6part5 : block (625,69) (20511149,17439817)=true := by decide +kernel
theorem row6part6 : block (625,69) (594823321,17439817)=true := by decide +kernel
theorem row6part7 : block (625,69) (17249876309,9534612953)=true := by decide +kernel

theorem row6 : suite (625,69)=true := by
  simp only [suite,tab29,List.all_cons,row6part0,row6part1,row6part2,row6part3,row6part4,row6part5,row6part6,row6part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row6

