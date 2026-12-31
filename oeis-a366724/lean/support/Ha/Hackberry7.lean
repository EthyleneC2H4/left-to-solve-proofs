import HackberryCore

namespace A366724.Hackberry
set_option maxHeartbeats 12000000
set_option maxRecDepth 9000

theorem row7part0 : block (3125,1019) (1,0)=true := by decide +kernel
theorem row7part1 : block (3125,1019) (29,0)=true := by decide +kernel
theorem row7part2 : block (3125,1019) (841,0)=true := by decide +kernel
theorem row7part3 : block (3125,1019) (24389,1682)=true := by decide +kernel
theorem row7part4 : block (3125,1019) (707281,465073)=true := by decide +kernel
theorem row7part5 : block (3125,1019) (20511149,17439817)=true := by decide +kernel
theorem row7part6 : block (3125,1019) (594823321,17439817)=true := by decide +kernel
theorem row7part7 : block (3125,1019) (17249876309,9534612953)=true := by decide +kernel

theorem row7 : suite (3125,1019)=true := by
  simp only [suite,tab29,List.all_cons,row7part0,row7part1,row7part2,row7part3,row7part4,row7part5,row7part6,row7part7]
  <;> rfl

end A366724.Hackberry
#print axioms A366724.Hackberry.row7

