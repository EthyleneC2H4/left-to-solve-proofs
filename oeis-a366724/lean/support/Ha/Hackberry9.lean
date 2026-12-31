import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row9part0 : block (15625,4144) (1,0)=true := by decide +kernel
theorem row9part1 : block (15625,4144) (29,0)=true := by decide +kernel
theorem row9part2 : block (15625,4144) (841,0)=true := by decide +kernel
theorem row9part3 : block (15625,4144) (24389,1682)=true := by decide +kernel
theorem row9part4 : block (15625,4144) (707281,465073)=true := by decide +kernel
theorem row9part5 : block (15625,4144) (20511149,17439817)=true := by decide +kernel
theorem row9part6 : block (15625,4144) (594823321,17439817)=true := by decide +kernel
theorem row9part7 : block (15625,4144) (17249876309,9534612953)=true := by decide +kernel

theorem row9 : suite (15625,4144)=true := by
  simp only [suite,tab29,List.all_cons,row9part0,row9part1,row9part2,row9part3,row9part4,row9part5,row9part6,row9part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row9

