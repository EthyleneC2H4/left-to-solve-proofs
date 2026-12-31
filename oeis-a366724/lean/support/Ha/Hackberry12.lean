import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row12part0 : block (78125,21319) (1,0)=true := by decide +kernel
theorem row12part1 : block (78125,21319) (29,0)=true := by decide +kernel
theorem row12part2 : block (78125,21319) (841,0)=true := by decide +kernel
theorem row12part3 : block (78125,21319) (24389,1682)=true := by decide +kernel
theorem row12part4 : block (78125,21319) (707281,465073)=true := by decide +kernel
theorem row12part5 : block (78125,21319) (20511149,17439817)=true := by decide +kernel
theorem row12part6 : block (78125,21319) (594823321,17439817)=true := by decide +kernel
theorem row12part7 : block (78125,21319) (17249876309,9534612953)=true := by decide +kernel

theorem row12 : suite (78125,21319)=true := by
  simp only [suite,tab29,List.all_cons,row12part0,row12part1,row12part2,row12part3,row12part4,row12part5,row12part6,row12part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row12

