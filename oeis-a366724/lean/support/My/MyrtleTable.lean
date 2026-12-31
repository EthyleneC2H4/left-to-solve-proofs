import MyrtleCore

namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

set_option maxHeartbeats 60000000
set_option maxRecDepth 52000
theorem mark0 : passes 3=true := by decide +kernel
theorem mark1 : passes 15=true := by decide +kernel
theorem mark2 : passes 87=true := by decide +kernel
theorem mark3 : passes 435=true := by decide +kernel
theorem mark4 : passes 1977=true := by decide +kernel
theorem mark5 : passes 9885=true := by decide +kernel
theorem mark6 : passes 57333=true := by decide +kernel
theorem mark7 : passes 286665=true := by decide +kernel
theorem mark8 : passes 994659=true := by decide +kernel
theorem mark9 : passes 4973295=true := by decide +kernel
theorem mark10 : passes 28845111=true := by decide +kernel
theorem mark11 : passes 144225555=true := by decide +kernel
theorem mark12 : passes 655480281=true := by decide +kernel
theorem mark13 : passes 3277401405=true := by decide +kernel
theorem mark14 : passes 19008928149=true := by decide +kernel
theorem mark15 : passes 95044640745=true := by decide +kernel

theorem checked (d : ℤ) (w : 3∣d) : passes (mass d)=true := by
  unfold mass part
  rw [sub_zero,if_pos w]
  split_ifs
  · exact mark15
  · exact mark7
  · exact mark11
  · exact mark3
  · exact mark13
  · exact mark5
  · exact mark9
  · exact mark1
  · exact mark14
  · exact mark6
  · exact mark10
  · exact mark2
  · exact mark12
  · exact mark4
  · exact mark8
  · exact mark0

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.mark0
#print axioms A366724.Myrtle.Curve.mark15
#print axioms A366724.Myrtle.Curve.checked

