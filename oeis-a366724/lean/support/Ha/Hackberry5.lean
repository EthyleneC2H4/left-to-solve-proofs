import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row5part0 : block (625,394) (1,0)=true := by decide +kernel
theorem row5part1 : block (625,394) (29,0)=true := by decide +kernel
theorem row5part2 : block (625,394) (841,0)=true := by decide +kernel
theorem row5part3 : block (625,394) (24389,1682)=true := by decide +kernel
theorem row5part4 : block (625,394) (707281,465073)=true := by decide +kernel
theorem row5part5 : block (625,394) (20511149,17439817)=true := by decide +kernel
theorem row5part6 : block (625,394) (594823321,17439817)=true := by decide +kernel
theorem row5part7 : block (625,394) (17249876309,9534612953)=true := by decide +kernel

theorem row5 : suite (625,394)=true := by
  simp only [suite,tab29,List.all_cons,row5part0,row5part1,row5part2,row5part3,row5part4,row5part5,row5part6,row5part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row5

