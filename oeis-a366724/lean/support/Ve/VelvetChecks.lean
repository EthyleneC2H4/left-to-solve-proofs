import VelvetHeightCore

namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

set_option maxHeartbeats 60000000
set_option maxRecDepth 52000
theorem check0 : checked 1=true := by decide +kernel
theorem check1 : checked 5=true := by decide +kernel
theorem check2 : checked 29=true := by decide +kernel
theorem check3 : checked 145=true := by decide +kernel
theorem check4 : checked 659=true := by decide +kernel
theorem check5 : checked 3295=true := by decide +kernel
theorem check6 : checked 19111=true := by decide +kernel
theorem check7 : checked 95555=true := by decide +kernel
theorem check8 : checked 331553=true := by decide +kernel
theorem check9 : checked 1657765=true := by decide +kernel
theorem check10 : checked 9615037=true := by decide +kernel
theorem check11 : checked 48075185=true := by decide +kernel
theorem check12 : checked 218493427=true := by decide +kernel
theorem check13 : checked 1092467135=true := by decide +kernel
theorem check14 : checked 6336309383=true := by decide +kernel
theorem check15 : checked 31681546915=true := by decide +kernel

theorem certificate (d : ℤ) (w : ¬3∣d) : checked (mass d)=true := by
  unfold mass part
  rw [sub_zero,if_neg w]
  split_ifs
  · exact check15
  · exact check7
  · exact check11
  · exact check3
  · exact check13
  · exact check5
  · exact check9
  · exact check1
  · exact check14
  · exact check6
  · exact check10
  · exact check2
  · exact check12
  · exact check4
  · exact check8
  · exact check0

end
end A366724.Velvet
#print axioms A366724.Velvet.check0
#print axioms A366724.Velvet.check15
#print axioms A366724.Velvet.certificate
