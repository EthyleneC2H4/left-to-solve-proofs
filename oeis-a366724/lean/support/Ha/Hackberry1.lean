import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row1part0 : block (5,4) (1,0)=true := by decide +kernel
theorem row1part1 : block (5,4) (29,0)=true := by decide +kernel
theorem row1part2 : block (5,4) (841,0)=true := by decide +kernel
theorem row1part3 : block (5,4) (24389,1682)=true := by decide +kernel
theorem row1part4 : block (5,4) (707281,465073)=true := by decide +kernel
theorem row1part5 : block (5,4) (20511149,17439817)=true := by decide +kernel
theorem row1part6 : block (5,4) (594823321,17439817)=true := by decide +kernel
theorem row1part7 : block (5,4) (17249876309,9534612953)=true := by decide +kernel

theorem row1 : suite (5,4)=true := by
  simp only [suite,tab29,List.all_cons,row1part0,row1part1,row1part2,row1part3,row1part4,row1part5,row1part6,row1part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row1

