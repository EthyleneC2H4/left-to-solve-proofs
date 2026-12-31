import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at108467 : batch kept 108467 16 = true := by decide +kernel
theorem tested108467 : Done 108467 108483 := lane at108467
theorem at108483 : batch kept 108483 16 = true := by decide +kernel
theorem tested108483 : Done 108483 108499 := lane at108483
theorem at108499 : batch kept 108499 16 = true := by decide +kernel
theorem tested108499 : Done 108499 108515 := lane at108499
theorem at108515 : batch kept 108515 16 = true := by decide +kernel
theorem tested108515 : Done 108515 108531 := lane at108515
theorem at108531 : batch kept 108531 16 = true := by decide +kernel
theorem tested108531 : Done 108531 108547 := lane at108531
theorem at108547 : batch kept 108547 16 = true := by decide +kernel
theorem tested108547 : Done 108547 108563 := lane at108547
theorem at108563 : batch kept 108563 16 = true := by decide +kernel
theorem tested108563 : Done 108563 108579 := lane at108563
theorem at108579 : batch kept 108579 16 = true := by decide +kernel
theorem tested108579 : Done 108579 108595 := lane at108579
theorem at108595 : batch kept 108595 16 = true := by decide +kernel
theorem tested108595 : Done 108595 108611 := lane at108595
theorem at108611 : batch kept 108611 16 = true := by decide +kernel
theorem tested108611 : Done 108611 108627 := lane at108611
theorem at108627 : batch kept 108627 16 = true := by decide +kernel
theorem tested108627 : Done 108627 108643 := lane at108627
theorem at108643 : batch kept 108643 16 = true := by decide +kernel
theorem tested108643 : Done 108643 108659 := lane at108643
theorem at108659 : batch kept 108659 16 = true := by decide +kernel
theorem tested108659 : Done 108659 108675 := lane at108659
theorem at108675 : batch kept 108675 16 = true := by decide +kernel
theorem tested108675 : Done 108675 108691 := lane at108675
theorem at108691 : batch kept 108691 16 = true := by decide +kernel
theorem tested108691 : Done 108691 108707 := lane at108691
theorem at108707 : batch kept 108707 16 = true := by decide +kernel
theorem tested108707 : Done 108707 108723 := lane at108707
theorem at108723 : batch kept 108723 16 = true := by decide +kernel
theorem tested108723 : Done 108723 108739 := lane at108723
theorem at108739 : batch kept 108739 16 = true := by decide +kernel
theorem tested108739 : Done 108739 108755 := lane at108739
theorem at108755 : batch kept 108755 16 = true := by decide +kernel
theorem tested108755 : Done 108755 108771 := lane at108755
theorem at108771 : batch kept 108771 16 = true := by decide +kernel
theorem tested108771 : Done 108771 108787 := lane at108771
theorem at108787 : batch kept 108787 16 = true := by decide +kernel
theorem tested108787 : Done 108787 108803 := lane at108787
theorem at108803 : batch kept 108803 16 = true := by decide +kernel
theorem tested108803 : Done 108803 108819 := lane at108803
theorem at108819 : batch kept 108819 16 = true := by decide +kernel
theorem tested108819 : Done 108819 108835 := lane at108819
theorem at108835 : batch kept 108835 16 = true := by decide +kernel
theorem tested108835 : Done 108835 108851 := lane at108835
theorem at108851 : batch kept 108851 16 = true := by decide +kernel
theorem tested108851 : Done 108851 108867 := lane at108851
theorem at108867 : batch kept 108867 16 = true := by decide +kernel
theorem tested108867 : Done 108867 108883 := lane at108867
theorem at108883 : batch kept 108883 16 = true := by decide +kernel
theorem tested108883 : Done 108883 108899 := lane at108883
theorem at108899 : batch kept 108899 16 = true := by decide +kernel
theorem tested108899 : Done 108899 108915 := lane at108899
theorem at108915 : batch kept 108915 16 = true := by decide +kernel
theorem tested108915 : Done 108915 108931 := lane at108915
theorem at108931 : batch kept 108931 16 = true := by decide +kernel
theorem tested108931 : Done 108931 108947 := lane at108931

theorem page108467 : Done 108467 108947 :=
  (pair (pair (pair (pair tested108467 (pair tested108483 tested108499)) (pair (pair tested108515 tested108531) (pair tested108547 tested108563))) (pair (pair (pair tested108579 tested108595) (pair tested108611 tested108627)) (pair (pair tested108643 tested108659) (pair tested108675 tested108691)))) (pair (pair (pair tested108707 (pair tested108723 tested108739)) (pair (pair tested108755 tested108771) (pair tested108787 tested108803))) (pair (pair (pair tested108819 tested108835) (pair tested108851 tested108867)) (pair (pair tested108883 tested108899) (pair tested108915 tested108931)))))

end A366724.Junco
#print axioms A366724.Junco.page108467
