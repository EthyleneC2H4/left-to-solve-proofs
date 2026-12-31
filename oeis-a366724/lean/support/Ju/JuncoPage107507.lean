import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at107507 : batch kept 107507 16 = true := by decide +kernel
theorem tested107507 : Done 107507 107523 := lane at107507
theorem at107523 : batch kept 107523 16 = true := by decide +kernel
theorem tested107523 : Done 107523 107539 := lane at107523
theorem at107539 : batch kept 107539 16 = true := by decide +kernel
theorem tested107539 : Done 107539 107555 := lane at107539
theorem at107555 : batch kept 107555 16 = true := by decide +kernel
theorem tested107555 : Done 107555 107571 := lane at107555
theorem at107571 : batch kept 107571 16 = true := by decide +kernel
theorem tested107571 : Done 107571 107587 := lane at107571
theorem at107587 : batch kept 107587 16 = true := by decide +kernel
theorem tested107587 : Done 107587 107603 := lane at107587
theorem at107603 : batch kept 107603 16 = true := by decide +kernel
theorem tested107603 : Done 107603 107619 := lane at107603
theorem at107619 : batch kept 107619 16 = true := by decide +kernel
theorem tested107619 : Done 107619 107635 := lane at107619
theorem at107635 : batch kept 107635 16 = true := by decide +kernel
theorem tested107635 : Done 107635 107651 := lane at107635
theorem at107651 : batch kept 107651 16 = true := by decide +kernel
theorem tested107651 : Done 107651 107667 := lane at107651
theorem at107667 : batch kept 107667 16 = true := by decide +kernel
theorem tested107667 : Done 107667 107683 := lane at107667
theorem at107683 : batch kept 107683 16 = true := by decide +kernel
theorem tested107683 : Done 107683 107699 := lane at107683
theorem at107699 : batch kept 107699 16 = true := by decide +kernel
theorem tested107699 : Done 107699 107715 := lane at107699
theorem at107715 : batch kept 107715 16 = true := by decide +kernel
theorem tested107715 : Done 107715 107731 := lane at107715
theorem at107731 : batch kept 107731 16 = true := by decide +kernel
theorem tested107731 : Done 107731 107747 := lane at107731
theorem at107747 : batch kept 107747 16 = true := by decide +kernel
theorem tested107747 : Done 107747 107763 := lane at107747
theorem at107763 : batch kept 107763 16 = true := by decide +kernel
theorem tested107763 : Done 107763 107779 := lane at107763
theorem at107779 : batch kept 107779 16 = true := by decide +kernel
theorem tested107779 : Done 107779 107795 := lane at107779
theorem at107795 : batch kept 107795 16 = true := by decide +kernel
theorem tested107795 : Done 107795 107811 := lane at107795
theorem at107811 : batch kept 107811 16 = true := by decide +kernel
theorem tested107811 : Done 107811 107827 := lane at107811
theorem at107827 : batch kept 107827 16 = true := by decide +kernel
theorem tested107827 : Done 107827 107843 := lane at107827
theorem at107843 : batch kept 107843 16 = true := by decide +kernel
theorem tested107843 : Done 107843 107859 := lane at107843
theorem at107859 : batch kept 107859 16 = true := by decide +kernel
theorem tested107859 : Done 107859 107875 := lane at107859
theorem at107875 : batch kept 107875 16 = true := by decide +kernel
theorem tested107875 : Done 107875 107891 := lane at107875
theorem at107891 : batch kept 107891 16 = true := by decide +kernel
theorem tested107891 : Done 107891 107907 := lane at107891
theorem at107907 : batch kept 107907 16 = true := by decide +kernel
theorem tested107907 : Done 107907 107923 := lane at107907
theorem at107923 : batch kept 107923 16 = true := by decide +kernel
theorem tested107923 : Done 107923 107939 := lane at107923
theorem at107939 : batch kept 107939 16 = true := by decide +kernel
theorem tested107939 : Done 107939 107955 := lane at107939
theorem at107955 : batch kept 107955 16 = true := by decide +kernel
theorem tested107955 : Done 107955 107971 := lane at107955
theorem at107971 : batch kept 107971 16 = true := by decide +kernel
theorem tested107971 : Done 107971 107987 := lane at107971

theorem page107507 : Done 107507 107987 :=
  (pair (pair (pair (pair tested107507 (pair tested107523 tested107539)) (pair (pair tested107555 tested107571) (pair tested107587 tested107603))) (pair (pair (pair tested107619 tested107635) (pair tested107651 tested107667)) (pair (pair tested107683 tested107699) (pair tested107715 tested107731)))) (pair (pair (pair tested107747 (pair tested107763 tested107779)) (pair (pair tested107795 tested107811) (pair tested107827 tested107843))) (pair (pair (pair tested107859 tested107875) (pair tested107891 tested107907)) (pair (pair tested107923 tested107939) (pair tested107955 tested107971)))))

end A366724.Junco
#print axioms A366724.Junco.page107507
