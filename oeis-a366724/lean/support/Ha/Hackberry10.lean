import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row10part0 : block (15625,5694) (1,0)=true := by decide +kernel
theorem row10part1 : block (15625,5694) (29,0)=true := by decide +kernel
theorem row10part2 : block (15625,5694) (841,0)=true := by decide +kernel
theorem row10part3 : block (15625,5694) (24389,1682)=true := by decide +kernel
theorem row10part4 : block (15625,5694) (707281,465073)=true := by decide +kernel
theorem row10part5 : block (15625,5694) (20511149,17439817)=true := by decide +kernel
theorem row10part6 : block (15625,5694) (594823321,17439817)=true := by decide +kernel
theorem row10part7 : block (15625,5694) (17249876309,9534612953)=true := by decide +kernel

theorem row10 : suite (15625,5694)=true := by
  simp only [suite,tab29,List.all_cons,row10part0,row10part1,row10part2,row10part3,row10part4,row10part5,row10part6,row10part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row10

