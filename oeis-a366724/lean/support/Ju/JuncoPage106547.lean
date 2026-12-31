import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at106547 : batch kept 106547 14 = true := by decide +kernel
theorem tested106547 : Done 106547 106561 := lane at106547
theorem at106561 : batch kept 106561 9 = true := by decide +kernel
theorem tested106561 : Done 106561 106570 := lane at106561
theorem at106570 : batch kept 106570 14 = true := by decide +kernel
theorem tested106570 : Done 106570 106584 := lane at106570
theorem at106584 : batch kept 106584 12 = true := by decide +kernel
theorem tested106584 : Done 106584 106596 := lane at106584
theorem at106596 : batch kept 106596 13 = true := by decide +kernel
theorem tested106596 : Done 106596 106609 := lane at106596
theorem at106609 : batch kept 106609 9 = true := by decide +kernel
theorem tested106609 : Done 106609 106618 := lane at106609
theorem at106618 : batch kept 106618 15 = true := by decide +kernel
theorem tested106618 : Done 106618 106633 := lane at106618
theorem at106633 : batch kept 106633 12 = true := by decide +kernel
theorem tested106633 : Done 106633 106645 := lane at106633
theorem at106645 : batch kept 106645 15 = true := by decide +kernel
theorem tested106645 : Done 106645 106660 := lane at106645
theorem at106660 : batch kept 106660 12 = true := by decide +kernel
theorem tested106660 : Done 106660 106672 := lane at106660
theorem at106672 : batch kept 106672 11 = true := by decide +kernel
theorem tested106672 : Done 106672 106683 := lane at106672
theorem at106683 : batch kept 106683 13 = true := by decide +kernel
theorem tested106683 : Done 106683 106696 := lane at106683
theorem at106696 : batch kept 106696 13 = true := by decide +kernel
theorem tested106696 : Done 106696 106709 := lane at106696
theorem at106709 : batch kept 106709 15 = true := by decide +kernel
theorem tested106709 : Done 106709 106724 := lane at106709
theorem at106724 : batch kept 106724 14 = true := by decide +kernel
theorem tested106724 : Done 106724 106738 := lane at106724
theorem at106738 : batch kept 106738 15 = true := by decide +kernel
theorem tested106738 : Done 106738 106753 := lane at106738
theorem at106753 : batch kept 106753 12 = true := by decide +kernel
theorem tested106753 : Done 106753 106765 := lane at106753
theorem at106765 : batch kept 106765 15 = true := by decide +kernel
theorem tested106765 : Done 106765 106780 := lane at106765
theorem at106780 : batch kept 106780 14 = true := by decide +kernel
theorem tested106780 : Done 106780 106794 := lane at106780
theorem at106794 : batch kept 106794 10 = true := by decide +kernel
theorem tested106794 : Done 106794 106804 := lane at106794
theorem at106804 : batch kept 106804 15 = true := by decide +kernel
theorem tested106804 : Done 106804 106819 := lane at106804
theorem at106819 : batch kept 106819 15 = true := by decide +kernel
theorem tested106819 : Done 106819 106834 := lane at106819
theorem at106834 : batch kept 106834 15 = true := by decide +kernel
theorem tested106834 : Done 106834 106849 := lane at106834
theorem at106849 : batch kept 106849 12 = true := by decide +kernel
theorem tested106849 : Done 106849 106861 := lane at106849
theorem at106861 : batch kept 106861 15 = true := by decide +kernel
theorem tested106861 : Done 106861 106876 := lane at106861
theorem at106876 : batch kept 106876 14 = true := by decide +kernel
theorem tested106876 : Done 106876 106890 := lane at106876
theorem at106890 : batch kept 106890 15 = true := by decide +kernel
theorem tested106890 : Done 106890 106905 := lane at106890
theorem at106905 : batch kept 106905 16 = true := by decide +kernel
theorem tested106905 : Done 106905 106921 := lane at106905
theorem at106921 : batch kept 106921 12 = true := by decide +kernel
theorem tested106921 : Done 106921 106933 := lane at106921
theorem at106933 : batch kept 106933 15 = true := by decide +kernel
theorem tested106933 : Done 106933 106948 := lane at106933
theorem at106948 : batch kept 106948 16 = true := by decide +kernel
theorem tested106948 : Done 106948 106964 := lane at106948
theorem at106964 : batch kept 106964 13 = true := by decide +kernel
theorem tested106964 : Done 106964 106977 := lane at106964
theorem at106977 : batch kept 106977 16 = true := by decide +kernel
theorem tested106977 : Done 106977 106993 := lane at106977
theorem at106993 : batch kept 106993 12 = true := by decide +kernel
theorem tested106993 : Done 106993 107005 := lane at106993
theorem at107005 : batch kept 107005 16 = true := by decide +kernel
theorem tested107005 : Done 107005 107021 := lane at107005
theorem at107021 : batch kept 107021 6 = true := by decide +kernel
theorem tested107021 : Done 107021 107027 := lane at107021

theorem page106547 : Done 106547 107027 :=
  (pair (pair (pair (pair (pair tested106547 tested106561) (pair tested106570 tested106584)) (pair (pair tested106596 tested106609) (pair tested106618 (pair tested106633 tested106645)))) (pair (pair (pair tested106660 tested106672) (pair tested106683 tested106696)) (pair (pair tested106709 tested106724) (pair tested106738 (pair tested106753 tested106765))))) (pair (pair (pair (pair tested106780 tested106794) (pair tested106804 tested106819)) (pair (pair tested106834 tested106849) (pair tested106861 (pair tested106876 tested106890)))) (pair (pair (pair tested106905 tested106921) (pair tested106933 tested106948)) (pair (pair tested106964 tested106977) (pair tested106993 (pair tested107005 tested107021))))))

end A366724.Junco
#print axioms A366724.Junco.page106547
