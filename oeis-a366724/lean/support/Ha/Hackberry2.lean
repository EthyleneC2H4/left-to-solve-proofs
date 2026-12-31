import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row2part0 : block (25,19) (1,0)=true := by decide +kernel
theorem row2part1 : block (25,19) (29,0)=true := by decide +kernel
theorem row2part2 : block (25,19) (841,0)=true := by decide +kernel
theorem row2part3 : block (25,19) (24389,1682)=true := by decide +kernel
theorem row2part4 : block (25,19) (707281,465073)=true := by decide +kernel
theorem row2part5 : block (25,19) (20511149,17439817)=true := by decide +kernel
theorem row2part6 : block (25,19) (594823321,17439817)=true := by decide +kernel
theorem row2part7 : block (25,19) (17249876309,9534612953)=true := by decide +kernel

theorem row2 : suite (25,19)=true := by
  simp only [suite,tab29,List.all_cons,row2part0,row2part1,row2part2,row2part3,row2part4,row2part5,row2part6,row2part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row2

