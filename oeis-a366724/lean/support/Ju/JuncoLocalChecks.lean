import JuncoLocal

namespace A366724.Junco
open Finset 
noncomputable section

set_option maxRecDepth 12000
set_option maxHeartbeats 28000000
theorem local5ok0 : checkAll 5 5 local5 0=true := by decide +kernel
theorem local5ok1 : checkAll 5 5 local5 1=true := by decide +kernel
theorem local5ok2 : checkAll 5 5 local5 2=true := by decide +kernel
theorem local5ok3 : checkAll 5 5 local5 3=true := by decide +kernel
theorem local5ok4 : checkAll 5 5 local5 4=true := by decide +kernel

theorem local5_ok (a : ℕ) (h : a < 5) : checkAll 5 5 local5 a=true := by
  interval_cases a
  · exact local5ok0
  · exact local5ok1
  · exact local5ok2
  · exact local5ok3
  · exact local5ok4

theorem local9ok0 : checkAll 3 9 local9 0=true := by decide +kernel
theorem local9ok1 : checkAll 3 9 local9 1=true := by decide +kernel
theorem local9ok2 : checkAll 3 9 local9 2=true := by decide +kernel
theorem local9ok3 : checkAll 3 9 local9 3=true := by decide +kernel
theorem local9ok4 : checkAll 3 9 local9 4=true := by decide +kernel
theorem local9ok5 : checkAll 3 9 local9 5=true := by decide +kernel
theorem local9ok6 : checkAll 3 9 local9 6=true := by decide +kernel
theorem local9ok7 : checkAll 3 9 local9 7=true := by decide +kernel
theorem local9ok8 : checkAll 3 9 local9 8=true := by decide +kernel

theorem local9_ok (a : ℕ) (h : a < 9) : checkAll 3 9 local9 a=true := by
  interval_cases a
  · exact local9ok0
  · exact local9ok1
  · exact local9ok2
  · exact local9ok3
  · exact local9ok4
  · exact local9ok5
  · exact local9ok6
  · exact local9ok7
  · exact local9ok8

theorem local16ok0 : checkAll 2 16 local16 0=true := by decide +kernel
theorem local16ok1 : checkAll 2 16 local16 1=true := by decide +kernel
theorem local16ok2 : checkAll 2 16 local16 2=true := by decide +kernel
theorem local16ok3 : checkAll 2 16 local16 3=true := by decide +kernel
theorem local16ok4 : checkAll 2 16 local16 4=true := by decide +kernel
theorem local16ok5 : checkAll 2 16 local16 5=true := by decide +kernel
theorem local16ok6 : checkAll 2 16 local16 6=true := by decide +kernel
theorem local16ok7 : checkAll 2 16 local16 7=true := by decide +kernel
theorem local16ok8 : checkAll 2 16 local16 8=true := by decide +kernel
theorem local16ok9 : checkAll 2 16 local16 9=true := by decide +kernel
theorem local16ok10 : checkAll 2 16 local16 10=true := by decide +kernel
theorem local16ok11 : checkAll 2 16 local16 11=true := by decide +kernel
theorem local16ok12 : checkAll 2 16 local16 12=true := by decide +kernel
theorem local16ok13 : checkAll 2 16 local16 13=true := by decide +kernel
theorem local16ok14 : checkAll 2 16 local16 14=true := by decide +kernel
theorem local16ok15 : checkAll 2 16 local16 15=true := by decide +kernel

theorem local16_ok (a : ℕ) (h : a < 16) : checkAll 2 16 local16 a=true := by
  interval_cases a
  · exact local16ok0
  · exact local16ok1
  · exact local16ok2
  · exact local16ok3
  · exact local16ok4
  · exact local16ok5
  · exact local16ok6
  · exact local16ok7
  · exact local16ok8
  · exact local16ok9
  · exact local16ok10
  · exact local16ok11
  · exact local16ok12
  · exact local16ok13
  · exact local16ok14
  · exact local16ok15

end
end A366724.Junco
#print axioms A366724.Junco.local5_ok
#print axioms A366724.Junco.local9_ok
#print axioms A366724.Junco.local16_ok

