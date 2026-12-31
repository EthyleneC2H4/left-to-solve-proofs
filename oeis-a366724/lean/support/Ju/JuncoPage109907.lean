import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at109907 : batch kept 109907 16 = true := by decide +kernel
theorem tested109907 : Done 109907 109923 := lane at109907
theorem at109923 : batch kept 109923 16 = true := by decide +kernel
theorem tested109923 : Done 109923 109939 := lane at109923
theorem at109939 : batch kept 109939 16 = true := by decide +kernel
theorem tested109939 : Done 109939 109955 := lane at109939
theorem at109955 : batch kept 109955 16 = true := by decide +kernel
theorem tested109955 : Done 109955 109971 := lane at109955
theorem at109971 : batch kept 109971 16 = true := by decide +kernel
theorem tested109971 : Done 109971 109987 := lane at109971
theorem at109987 : batch kept 109987 16 = true := by decide +kernel
theorem tested109987 : Done 109987 110003 := lane at109987
theorem at110003 : batch kept 110003 16 = true := by decide +kernel
theorem tested110003 : Done 110003 110019 := lane at110003
theorem at110019 : batch kept 110019 16 = true := by decide +kernel
theorem tested110019 : Done 110019 110035 := lane at110019
theorem at110035 : batch kept 110035 16 = true := by decide +kernel
theorem tested110035 : Done 110035 110051 := lane at110035
theorem at110051 : batch kept 110051 13 = true := by decide +kernel
theorem tested110051 : Done 110051 110064 := lane at110051

theorem page109907 : Done 109907 110064 :=
  (pair (pair (pair tested109907 tested109923) (pair tested109939 (pair tested109955 tested109971))) (pair (pair tested109987 tested110003) (pair tested110019 (pair tested110035 tested110051))))

end A366724.Junco
#print axioms A366724.Junco.page109907
