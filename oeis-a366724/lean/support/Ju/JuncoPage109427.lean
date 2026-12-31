import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at109427 : batch kept 109427 16 = true := by decide +kernel
theorem tested109427 : Done 109427 109443 := lane at109427
theorem at109443 : batch kept 109443 16 = true := by decide +kernel
theorem tested109443 : Done 109443 109459 := lane at109443
theorem at109459 : batch kept 109459 16 = true := by decide +kernel
theorem tested109459 : Done 109459 109475 := lane at109459
theorem at109475 : batch kept 109475 16 = true := by decide +kernel
theorem tested109475 : Done 109475 109491 := lane at109475
theorem at109491 : batch kept 109491 16 = true := by decide +kernel
theorem tested109491 : Done 109491 109507 := lane at109491
theorem at109507 : batch kept 109507 16 = true := by decide +kernel
theorem tested109507 : Done 109507 109523 := lane at109507
theorem at109523 : batch kept 109523 16 = true := by decide +kernel
theorem tested109523 : Done 109523 109539 := lane at109523
theorem at109539 : batch kept 109539 16 = true := by decide +kernel
theorem tested109539 : Done 109539 109555 := lane at109539
theorem at109555 : batch kept 109555 16 = true := by decide +kernel
theorem tested109555 : Done 109555 109571 := lane at109555
theorem at109571 : batch kept 109571 16 = true := by decide +kernel
theorem tested109571 : Done 109571 109587 := lane at109571
theorem at109587 : batch kept 109587 16 = true := by decide +kernel
theorem tested109587 : Done 109587 109603 := lane at109587
theorem at109603 : batch kept 109603 16 = true := by decide +kernel
theorem tested109603 : Done 109603 109619 := lane at109603
theorem at109619 : batch kept 109619 16 = true := by decide +kernel
theorem tested109619 : Done 109619 109635 := lane at109619
theorem at109635 : batch kept 109635 16 = true := by decide +kernel
theorem tested109635 : Done 109635 109651 := lane at109635
theorem at109651 : batch kept 109651 16 = true := by decide +kernel
theorem tested109651 : Done 109651 109667 := lane at109651
theorem at109667 : batch kept 109667 16 = true := by decide +kernel
theorem tested109667 : Done 109667 109683 := lane at109667
theorem at109683 : batch kept 109683 16 = true := by decide +kernel
theorem tested109683 : Done 109683 109699 := lane at109683
theorem at109699 : batch kept 109699 16 = true := by decide +kernel
theorem tested109699 : Done 109699 109715 := lane at109699
theorem at109715 : batch kept 109715 16 = true := by decide +kernel
theorem tested109715 : Done 109715 109731 := lane at109715
theorem at109731 : batch kept 109731 16 = true := by decide +kernel
theorem tested109731 : Done 109731 109747 := lane at109731
theorem at109747 : batch kept 109747 16 = true := by decide +kernel
theorem tested109747 : Done 109747 109763 := lane at109747
theorem at109763 : batch kept 109763 16 = true := by decide +kernel
theorem tested109763 : Done 109763 109779 := lane at109763
theorem at109779 : batch kept 109779 16 = true := by decide +kernel
theorem tested109779 : Done 109779 109795 := lane at109779
theorem at109795 : batch kept 109795 16 = true := by decide +kernel
theorem tested109795 : Done 109795 109811 := lane at109795
theorem at109811 : batch kept 109811 16 = true := by decide +kernel
theorem tested109811 : Done 109811 109827 := lane at109811
theorem at109827 : batch kept 109827 16 = true := by decide +kernel
theorem tested109827 : Done 109827 109843 := lane at109827
theorem at109843 : batch kept 109843 16 = true := by decide +kernel
theorem tested109843 : Done 109843 109859 := lane at109843
theorem at109859 : batch kept 109859 16 = true := by decide +kernel
theorem tested109859 : Done 109859 109875 := lane at109859
theorem at109875 : batch kept 109875 16 = true := by decide +kernel
theorem tested109875 : Done 109875 109891 := lane at109875
theorem at109891 : batch kept 109891 16 = true := by decide +kernel
theorem tested109891 : Done 109891 109907 := lane at109891

theorem page109427 : Done 109427 109907 :=
  (pair (pair (pair (pair tested109427 (pair tested109443 tested109459)) (pair (pair tested109475 tested109491) (pair tested109507 tested109523))) (pair (pair (pair tested109539 tested109555) (pair tested109571 tested109587)) (pair (pair tested109603 tested109619) (pair tested109635 tested109651)))) (pair (pair (pair tested109667 (pair tested109683 tested109699)) (pair (pair tested109715 tested109731) (pair tested109747 tested109763))) (pair (pair (pair tested109779 tested109795) (pair tested109811 tested109827)) (pair (pair tested109843 tested109859) (pair tested109875 tested109891)))))

end A366724.Junco
#print axioms A366724.Junco.page109427
