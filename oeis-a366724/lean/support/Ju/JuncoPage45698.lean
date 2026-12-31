import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at45698 : batch kept 45698 2 = true := by decide +kernel
theorem tested45698 : Done 45698 45700 := lane at45698
theorem at45700p0 : part 45700 0 = true := by decide +kernel
theorem at45700p1 : part 45700 1 = true := by decide +kernel
theorem at45700p2 : part 45700 2 = true := by decide +kernel
theorem at45700p3 : part 45700 3 = true := by decide +kernel
theorem tested45700 : Done 45700 45701 := one (join at45700p0 at45700p1 at45700p2 at45700p3)
theorem at45701 : batch kept 45701 2 = true := by decide +kernel
theorem tested45701 : Done 45701 45703 := lane at45701
theorem at45703 : job kept 45703 = true := by decide +kernel
theorem tested45703 : Done 45703 45704 := one at45703
theorem at45704 : job kept 45704 = true := by decide +kernel
theorem tested45704 : Done 45704 45705 := one at45704
theorem at45705p0 : part 45705 0 = true := by decide +kernel
theorem at45705p1 : part 45705 1 = true := by decide +kernel
theorem at45705p2 : part 45705 2 = true := by decide +kernel
theorem at45705p3 : part 45705 3 = true := by decide +kernel
theorem tested45705 : Done 45705 45706 := one (join at45705p0 at45705p1 at45705p2 at45705p3)
theorem at45706 : job kept 45706 = true := by decide +kernel
theorem tested45706 : Done 45706 45707 := one at45706
theorem at45707 : job kept 45707 = true := by decide +kernel
theorem tested45707 : Done 45707 45708 := one at45707
theorem at45708 : job kept 45708 = true := by decide +kernel
theorem tested45708 : Done 45708 45709 := one at45708
theorem at45709 : job kept 45709 = true := by decide +kernel
theorem tested45709 : Done 45709 45710 := one at45709
theorem at45710 : job kept 45710 = true := by decide +kernel
theorem tested45710 : Done 45710 45711 := one at45710
theorem at45711 : job kept 45711 = true := by decide +kernel
theorem tested45711 : Done 45711 45712 := one at45711
theorem at45712p0 : part 45712 0 = true := by decide +kernel
theorem at45712p1 : part 45712 1 = true := by decide +kernel
theorem at45712p2 : part 45712 2 = true := by decide +kernel
theorem at45712p3 : part 45712 3 = true := by decide +kernel
theorem tested45712 : Done 45712 45713 := one (join at45712p0 at45712p1 at45712p2 at45712p3)
theorem at45713 : job kept 45713 = true := by decide +kernel
theorem tested45713 : Done 45713 45714 := one at45713
theorem at45714 : job kept 45714 = true := by decide +kernel
theorem tested45714 : Done 45714 45715 := one at45714
theorem at45715 : job kept 45715 = true := by decide +kernel
theorem tested45715 : Done 45715 45716 := one at45715
theorem at45716 : job kept 45716 = true := by decide +kernel
theorem tested45716 : Done 45716 45717 := one at45716
theorem at45717 : job kept 45717 = true := by decide +kernel
theorem tested45717 : Done 45717 45718 := one at45717
theorem at45718 : job kept 45718 = true := by decide +kernel
theorem tested45718 : Done 45718 45719 := one at45718
theorem at45719 : job kept 45719 = true := by decide +kernel
theorem tested45719 : Done 45719 45720 := one at45719
theorem at45720 : job kept 45720 = true := by decide +kernel
theorem tested45720 : Done 45720 45721 := one at45720
theorem at45721p0 : part 45721 0 = true := by decide +kernel
theorem at45721p1 : part 45721 1 = true := by decide +kernel
theorem at45721p2 : part 45721 2 = true := by decide +kernel
theorem at45721p3 : part 45721 3 = true := by decide +kernel
theorem tested45721 : Done 45721 45722 := one (join at45721p0 at45721p1 at45721p2 at45721p3)
theorem at45722 : batch kept 45722 2 = true := by decide +kernel
theorem tested45722 : Done 45722 45724 := lane at45722
theorem at45724p0 : part 45724 0 = true := by decide +kernel
theorem at45724p1 : part 45724 1 = true := by decide +kernel
theorem at45724p2 : part 45724 2 = true := by decide +kernel
theorem at45724p3 : part 45724 3 = true := by decide +kernel
theorem tested45724 : Done 45724 45725 := one (join at45724p0 at45724p1 at45724p2 at45724p3)
theorem at45725 : job kept 45725 = true := by decide +kernel
theorem tested45725 : Done 45725 45726 := one at45725
theorem at45726p0 : part 45726 0 = true := by decide +kernel
theorem at45726p1 : part 45726 1 = true := by decide +kernel
theorem at45726p2 : part 45726 2 = true := by decide +kernel
theorem at45726p3 : part 45726 3 = true := by decide +kernel
theorem tested45726 : Done 45726 45727 := one (join at45726p0 at45726p1 at45726p2 at45726p3)
theorem at45727 : batch kept 45727 2 = true := by decide +kernel
theorem tested45727 : Done 45727 45729 := lane at45727
theorem at45729p0 : part 45729 0 = true := by decide +kernel
theorem at45729p1 : part 45729 1 = true := by decide +kernel
theorem at45729p2 : part 45729 2 = true := by decide +kernel
theorem at45729p3 : part 45729 3 = true := by decide +kernel
theorem tested45729 : Done 45729 45730 := one (join at45729p0 at45729p1 at45729p2 at45729p3)
theorem at45730p0 : part 45730 0 = true := by decide +kernel
theorem at45730p1 : part 45730 1 = true := by decide +kernel
theorem at45730p2 : part 45730 2 = true := by decide +kernel
theorem at45730p3 : part 45730 3 = true := by decide +kernel
theorem tested45730 : Done 45730 45731 := one (join at45730p0 at45730p1 at45730p2 at45730p3)
theorem at45731 : job kept 45731 = true := by decide +kernel
theorem tested45731 : Done 45731 45732 := one at45731
theorem at45732 : job kept 45732 = true := by decide +kernel
theorem tested45732 : Done 45732 45733 := one at45732
theorem at45733 : job kept 45733 = true := by decide +kernel
theorem tested45733 : Done 45733 45734 := one at45733
theorem at45734 : batch kept 45734 2 = true := by decide +kernel
theorem tested45734 : Done 45734 45736 := lane at45734
theorem at45736p0 : part 45736 0 = true := by decide +kernel
theorem at45736p1 : part 45736 1 = true := by decide +kernel
theorem at45736p2 : part 45736 2 = true := by decide +kernel
theorem at45736p3 : part 45736 3 = true := by decide +kernel
theorem tested45736 : Done 45736 45737 := one (join at45736p0 at45736p1 at45736p2 at45736p3)
theorem at45737 : job kept 45737 = true := by decide +kernel
theorem tested45737 : Done 45737 45738 := one at45737
theorem at45738 : job kept 45738 = true := by decide +kernel
theorem tested45738 : Done 45738 45739 := one at45738
theorem at45739 : job kept 45739 = true := by decide +kernel
theorem tested45739 : Done 45739 45740 := one at45739
theorem at45740 : job kept 45740 = true := by decide +kernel
theorem tested45740 : Done 45740 45741 := one at45740
theorem at45741 : job kept 45741 = true := by decide +kernel
theorem tested45741 : Done 45741 45742 := one at45741
theorem at45742 : job kept 45742 = true := by decide +kernel
theorem tested45742 : Done 45742 45743 := one at45742
theorem at45743 : job kept 45743 = true := by decide +kernel
theorem tested45743 : Done 45743 45744 := one at45743
theorem at45744p0 : part 45744 0 = true := by decide +kernel
theorem at45744p1 : part 45744 1 = true := by decide +kernel
theorem at45744p2 : part 45744 2 = true := by decide +kernel
theorem at45744p3 : part 45744 3 = true := by decide +kernel
theorem tested45744 : Done 45744 45745 := one (join at45744p0 at45744p1 at45744p2 at45744p3)
theorem at45745p0 : part 45745 0 = true := by decide +kernel
theorem at45745p1 : part 45745 1 = true := by decide +kernel
theorem at45745p2 : part 45745 2 = true := by decide +kernel
theorem at45745p3 : part 45745 3 = true := by decide +kernel
theorem tested45745 : Done 45745 45746 := one (join at45745p0 at45745p1 at45745p2 at45745p3)
theorem at45746 : batch kept 45746 2 = true := by decide +kernel
theorem tested45746 : Done 45746 45748 := lane at45746
theorem at45748 : job kept 45748 = true := by decide +kernel
theorem tested45748 : Done 45748 45749 := one at45748
theorem at45749 : batch kept 45749 2 = true := by decide +kernel
theorem tested45749 : Done 45749 45751 := lane at45749
theorem at45751 : job kept 45751 = true := by decide +kernel
theorem tested45751 : Done 45751 45752 := one at45751
theorem at45752 : job kept 45752 = true := by decide +kernel
theorem tested45752 : Done 45752 45753 := one at45752
theorem at45753p0 : part 45753 0 = true := by decide +kernel
theorem at45753p1 : part 45753 1 = true := by decide +kernel
theorem at45753p2 : part 45753 2 = true := by decide +kernel
theorem at45753p3 : part 45753 3 = true := by decide +kernel
theorem tested45753 : Done 45753 45754 := one (join at45753p0 at45753p1 at45753p2 at45753p3)
theorem at45754p0 : part 45754 0 = true := by decide +kernel
theorem at45754p1 : part 45754 1 = true := by decide +kernel
theorem at45754p2 : part 45754 2 = true := by decide +kernel
theorem at45754p3 : part 45754 3 = true := by decide +kernel
theorem tested45754 : Done 45754 45755 := one (join at45754p0 at45754p1 at45754p2 at45754p3)
theorem at45755 : job kept 45755 = true := by decide +kernel
theorem tested45755 : Done 45755 45756 := one at45755
theorem at45756 : job kept 45756 = true := by decide +kernel
theorem tested45756 : Done 45756 45757 := one at45756
theorem at45757 : batch kept 45757 2 = true := by decide +kernel
theorem tested45757 : Done 45757 45759 := lane at45757
theorem at45759 : job kept 45759 = true := by decide +kernel
theorem tested45759 : Done 45759 45760 := one at45759
theorem at45760p0 : part 45760 0 = true := by decide +kernel
theorem at45760p1 : part 45760 1 = true := by decide +kernel
theorem at45760p2 : part 45760 2 = true := by decide +kernel
theorem at45760p3 : part 45760 3 = true := by decide +kernel
theorem tested45760 : Done 45760 45761 := one (join at45760p0 at45760p1 at45760p2 at45760p3)
theorem at45761 : job kept 45761 = true := by decide +kernel
theorem tested45761 : Done 45761 45762 := one at45761
theorem at45762 : job kept 45762 = true := by decide +kernel
theorem tested45762 : Done 45762 45763 := one at45762
theorem at45763 : job kept 45763 = true := by decide +kernel
theorem tested45763 : Done 45763 45764 := one at45763
theorem at45764 : job kept 45764 = true := by decide +kernel
theorem tested45764 : Done 45764 45765 := one at45764
theorem at45765 : job kept 45765 = true := by decide +kernel
theorem tested45765 : Done 45765 45766 := one at45765
theorem at45766 : job kept 45766 = true := by decide +kernel
theorem tested45766 : Done 45766 45767 := one at45766
theorem at45767 : job kept 45767 = true := by decide +kernel
theorem tested45767 : Done 45767 45768 := one at45767
theorem at45768 : job kept 45768 = true := by decide +kernel
theorem tested45768 : Done 45768 45769 := one at45768
theorem at45769p0 : part 45769 0 = true := by decide +kernel
theorem at45769p1 : part 45769 1 = true := by decide +kernel
theorem at45769p2 : part 45769 2 = true := by decide +kernel
theorem at45769p3 : part 45769 3 = true := by decide +kernel
theorem tested45769 : Done 45769 45770 := one (join at45769p0 at45769p1 at45769p2 at45769p3)
theorem at45770 : batch kept 45770 2 = true := by decide +kernel
theorem tested45770 : Done 45770 45772 := lane at45770
theorem at45772p0 : part 45772 0 = true := by decide +kernel
theorem at45772p1 : part 45772 1 = true := by decide +kernel
theorem at45772p2 : part 45772 2 = true := by decide +kernel
theorem at45772p3 : part 45772 3 = true := by decide +kernel
theorem tested45772 : Done 45772 45773 := one (join at45772p0 at45772p1 at45772p2 at45772p3)
theorem at45773 : job kept 45773 = true := by decide +kernel
theorem tested45773 : Done 45773 45774 := one at45773
theorem at45774 : job kept 45774 = true := by decide +kernel
theorem tested45774 : Done 45774 45775 := one at45774
theorem at45775 : job kept 45775 = true := by decide +kernel
theorem tested45775 : Done 45775 45776 := one at45775
theorem at45776 : job kept 45776 = true := by decide +kernel
theorem tested45776 : Done 45776 45777 := one at45776
theorem at45777 : job kept 45777 = true := by decide +kernel
theorem tested45777 : Done 45777 45778 := one at45777
theorem at45778 : job kept 45778 = true := by decide +kernel
theorem tested45778 : Done 45778 45779 := one at45778
theorem at45779 : job kept 45779 = true := by decide +kernel
theorem tested45779 : Done 45779 45780 := one at45779
theorem at45780 : job kept 45780 = true := by decide +kernel
theorem tested45780 : Done 45780 45781 := one at45780
theorem at45781 : job kept 45781 = true := by decide +kernel
theorem tested45781 : Done 45781 45782 := one at45781
theorem at45782 : batch kept 45782 2 = true := by decide +kernel
theorem tested45782 : Done 45782 45784 := lane at45782
theorem at45784p0 : part 45784 0 = true := by decide +kernel
theorem at45784p1 : part 45784 1 = true := by decide +kernel
theorem at45784p2 : part 45784 2 = true := by decide +kernel
theorem at45784p3 : part 45784 3 = true := by decide +kernel
theorem tested45784 : Done 45784 45785 := one (join at45784p0 at45784p1 at45784p2 at45784p3)
theorem at45785 : job kept 45785 = true := by decide +kernel
theorem tested45785 : Done 45785 45786 := one at45785
theorem at45786 : job kept 45786 = true := by decide +kernel
theorem tested45786 : Done 45786 45787 := one at45786
theorem at45787 : batch kept 45787 2 = true := by decide +kernel
theorem tested45787 : Done 45787 45789 := lane at45787
theorem at45789 : job kept 45789 = true := by decide +kernel
theorem tested45789 : Done 45789 45790 := one at45789
theorem at45790 : job kept 45790 = true := by decide +kernel
theorem tested45790 : Done 45790 45791 := one at45790
theorem at45791 : batch kept 45791 2 = true := by decide +kernel
theorem tested45791 : Done 45791 45793 := lane at45791
theorem at45793p0 : part 45793 0 = true := by decide +kernel
theorem at45793p1 : part 45793 1 = true := by decide +kernel
theorem at45793p2 : part 45793 2 = true := by decide +kernel
theorem at45793p3 : part 45793 3 = true := by decide +kernel
theorem tested45793 : Done 45793 45794 := one (join at45793p0 at45793p1 at45793p2 at45793p3)
theorem at45794 : batch kept 45794 2 = true := by decide +kernel
theorem tested45794 : Done 45794 45796 := lane at45794
theorem at45796p0 : part 45796 0 = true := by decide +kernel
theorem at45796p1 : part 45796 1 = true := by decide +kernel
theorem at45796p2 : part 45796 2 = true := by decide +kernel
theorem at45796p3 : part 45796 3 = true := by decide +kernel
theorem tested45796 : Done 45796 45797 := one (join at45796p0 at45796p1 at45796p2 at45796p3)
theorem at45797 : batch kept 45797 2 = true := by decide +kernel
theorem tested45797 : Done 45797 45799 := lane at45797
theorem at45799 : job kept 45799 = true := by decide +kernel
theorem tested45799 : Done 45799 45800 := one at45799
theorem at45800 : job kept 45800 = true := by decide +kernel
theorem tested45800 : Done 45800 45801 := one at45800
theorem at45801p0 : part 45801 0 = true := by decide +kernel
theorem at45801p1 : part 45801 1 = true := by decide +kernel
theorem at45801p2 : part 45801 2 = true := by decide +kernel
theorem at45801p3 : part 45801 3 = true := by decide +kernel
theorem tested45801 : Done 45801 45802 := one (join at45801p0 at45801p1 at45801p2 at45801p3)
theorem at45802 : job kept 45802 = true := by decide +kernel
theorem tested45802 : Done 45802 45803 := one at45802
theorem at45803 : job kept 45803 = true := by decide +kernel
theorem tested45803 : Done 45803 45804 := one at45803
theorem at45804 : job kept 45804 = true := by decide +kernel
theorem tested45804 : Done 45804 45805 := one at45804
theorem at45805 : job kept 45805 = true := by decide +kernel
theorem tested45805 : Done 45805 45806 := one at45805
theorem at45806 : batch kept 45806 2 = true := by decide +kernel
theorem tested45806 : Done 45806 45808 := lane at45806
theorem at45808 : job kept 45808 = true := by decide +kernel
theorem tested45808 : Done 45808 45809 := one at45808
theorem at45809 : job kept 45809 = true := by decide +kernel
theorem tested45809 : Done 45809 45810 := one at45809
theorem at45810 : job kept 45810 = true := by decide +kernel
theorem tested45810 : Done 45810 45811 := one at45810
theorem at45811 : job kept 45811 = true := by decide +kernel
theorem tested45811 : Done 45811 45812 := one at45811
theorem at45812 : batch kept 45812 2 = true := by decide +kernel
theorem tested45812 : Done 45812 45814 := lane at45812
theorem at45814p0 : part 45814 0 = true := by decide +kernel
theorem at45814p1 : part 45814 1 = true := by decide +kernel
theorem at45814p2 : part 45814 2 = true := by decide +kernel
theorem at45814p3 : part 45814 3 = true := by decide +kernel
theorem tested45814 : Done 45814 45815 := one (join at45814p0 at45814p1 at45814p2 at45814p3)
theorem at45815 : job kept 45815 = true := by decide +kernel
theorem tested45815 : Done 45815 45816 := one at45815
theorem at45816p0 : part 45816 0 = true := by decide +kernel
theorem at45816p1 : part 45816 1 = true := by decide +kernel
theorem at45816p2 : part 45816 2 = true := by decide +kernel
theorem at45816p3 : part 45816 3 = true := by decide +kernel
theorem tested45816 : Done 45816 45817 := one (join at45816p0 at45816p1 at45816p2 at45816p3)
theorem at45817p0 : part 45817 0 = true := by decide +kernel
theorem at45817p1 : part 45817 1 = true := by decide +kernel
theorem at45817p2 : part 45817 2 = true := by decide +kernel
theorem at45817p3 : part 45817 3 = true := by decide +kernel
theorem tested45817 : Done 45817 45818 := one (join at45817p0 at45817p1 at45817p2 at45817p3)
theorem at45818 : batch kept 45818 2 = true := by decide +kernel
theorem tested45818 : Done 45818 45820 := lane at45818
theorem at45820p0 : part 45820 0 = true := by decide +kernel
theorem at45820p1 : part 45820 1 = true := by decide +kernel
theorem at45820p2 : part 45820 2 = true := by decide +kernel
theorem at45820p3 : part 45820 3 = true := by decide +kernel
theorem tested45820 : Done 45820 45821 := one (join at45820p0 at45820p1 at45820p2 at45820p3)
theorem at45821 : batch kept 45821 2 = true := by decide +kernel
theorem tested45821 : Done 45821 45823 := lane at45821
theorem at45823 : job kept 45823 = true := by decide +kernel
theorem tested45823 : Done 45823 45824 := one at45823
theorem at45824 : job kept 45824 = true := by decide +kernel
theorem tested45824 : Done 45824 45825 := one at45824
theorem at45825p0 : part 45825 0 = true := by decide +kernel
theorem at45825p1 : part 45825 1 = true := by decide +kernel
theorem at45825p2 : part 45825 2 = true := by decide +kernel
theorem at45825p3 : part 45825 3 = true := by decide +kernel
theorem tested45825 : Done 45825 45826 := one (join at45825p0 at45825p1 at45825p2 at45825p3)
theorem at45826 : job kept 45826 = true := by decide +kernel
theorem tested45826 : Done 45826 45827 := one at45826
theorem at45827 : job kept 45827 = true := by decide +kernel
theorem tested45827 : Done 45827 45828 := one at45827
theorem at45828 : job kept 45828 = true := by decide +kernel
theorem tested45828 : Done 45828 45829 := one at45828
theorem at45829 : job kept 45829 = true := by decide +kernel
theorem tested45829 : Done 45829 45830 := one at45829
theorem at45830 : job kept 45830 = true := by decide +kernel
theorem tested45830 : Done 45830 45831 := one at45830
theorem at45831 : job kept 45831 = true := by decide +kernel
theorem tested45831 : Done 45831 45832 := one at45831
theorem at45832 : job kept 45832 = true := by decide +kernel
theorem tested45832 : Done 45832 45833 := one at45832
theorem at45833 : job kept 45833 = true := by decide +kernel
theorem tested45833 : Done 45833 45834 := one at45833
theorem at45834 : job kept 45834 = true := by decide +kernel
theorem tested45834 : Done 45834 45835 := one at45834
theorem at45835 : job kept 45835 = true := by decide +kernel
theorem tested45835 : Done 45835 45836 := one at45835
theorem at45836 : batch kept 45836 2 = true := by decide +kernel
theorem tested45836 : Done 45836 45838 := lane at45836
theorem at45838 : job kept 45838 = true := by decide +kernel
theorem tested45838 : Done 45838 45839 := one at45838
theorem at45839 : job kept 45839 = true := by decide +kernel
theorem tested45839 : Done 45839 45840 := one at45839
theorem at45840 : job kept 45840 = true := by decide +kernel
theorem tested45840 : Done 45840 45841 := one at45840
theorem at45841p0 : part 45841 0 = true := by decide +kernel
theorem at45841p1 : part 45841 1 = true := by decide +kernel
theorem at45841p2 : part 45841 2 = true := by decide +kernel
theorem at45841p3 : part 45841 3 = true := by decide +kernel
theorem tested45841 : Done 45841 45842 := one (join at45841p0 at45841p1 at45841p2 at45841p3)
theorem at45842 : batch kept 45842 2 = true := by decide +kernel
theorem tested45842 : Done 45842 45844 := lane at45842
theorem at45844p0 : part 45844 0 = true := by decide +kernel
theorem at45844p1 : part 45844 1 = true := by decide +kernel
theorem at45844p2 : part 45844 2 = true := by decide +kernel
theorem at45844p3 : part 45844 3 = true := by decide +kernel
theorem tested45844 : Done 45844 45845 := one (join at45844p0 at45844p1 at45844p2 at45844p3)
theorem at45845 : job kept 45845 = true := by decide +kernel
theorem tested45845 : Done 45845 45846 := one at45845
theorem at45846 : job kept 45846 = true := by decide +kernel
theorem tested45846 : Done 45846 45847 := one at45846
theorem at45847 : batch kept 45847 2 = true := by decide +kernel
theorem tested45847 : Done 45847 45849 := lane at45847
theorem at45849p0 : part 45849 0 = true := by decide +kernel
theorem at45849p1 : part 45849 1 = true := by decide +kernel
theorem at45849p2 : part 45849 2 = true := by decide +kernel
theorem at45849p3 : part 45849 3 = true := by decide +kernel
theorem tested45849 : Done 45849 45850 := one (join at45849p0 at45849p1 at45849p2 at45849p3)
theorem at45850 : job kept 45850 = true := by decide +kernel
theorem tested45850 : Done 45850 45851 := one at45850
theorem at45851 : job kept 45851 = true := by decide +kernel
theorem tested45851 : Done 45851 45852 := one at45851
theorem at45852 : job kept 45852 = true := by decide +kernel
theorem tested45852 : Done 45852 45853 := one at45852
theorem at45853 : batch kept 45853 2 = true := by decide +kernel
theorem tested45853 : Done 45853 45855 := lane at45853
theorem at45855 : job kept 45855 = true := by decide +kernel
theorem tested45855 : Done 45855 45856 := one at45855
theorem at45856p0 : part 45856 0 = true := by decide +kernel
theorem at45856p1 : part 45856 1 = true := by decide +kernel
theorem at45856p2 : part 45856 2 = true := by decide +kernel
theorem at45856p3 : part 45856 3 = true := by decide +kernel
theorem tested45856 : Done 45856 45857 := one (join at45856p0 at45856p1 at45856p2 at45856p3)
theorem at45857 : job kept 45857 = true := by decide +kernel
theorem tested45857 : Done 45857 45858 := one at45857
theorem at45858 : job kept 45858 = true := by decide +kernel
theorem tested45858 : Done 45858 45859 := one at45858
theorem at45859 : job kept 45859 = true := by decide +kernel
theorem tested45859 : Done 45859 45860 := one at45859
theorem at45860 : job kept 45860 = true := by decide +kernel
theorem tested45860 : Done 45860 45861 := one at45860
theorem at45861 : job kept 45861 = true := by decide +kernel
theorem tested45861 : Done 45861 45862 := one at45861
theorem at45862 : job kept 45862 = true := by decide +kernel
theorem tested45862 : Done 45862 45863 := one at45862
theorem at45863 : job kept 45863 = true := by decide +kernel
theorem tested45863 : Done 45863 45864 := one at45863
theorem at45864 : job kept 45864 = true := by decide +kernel
theorem tested45864 : Done 45864 45865 := one at45864
theorem at45865p0 : part 45865 0 = true := by decide +kernel
theorem at45865p1 : part 45865 1 = true := by decide +kernel
theorem at45865p2 : part 45865 2 = true := by decide +kernel
theorem at45865p3 : part 45865 3 = true := by decide +kernel
theorem tested45865 : Done 45865 45866 := one (join at45865p0 at45865p1 at45865p2 at45865p3)
theorem at45866 : batch kept 45866 2 = true := by decide +kernel
theorem tested45866 : Done 45866 45868 := lane at45866
theorem at45868 : job kept 45868 = true := by decide +kernel
theorem tested45868 : Done 45868 45869 := one at45868
theorem at45869 : job kept 45869 = true := by decide +kernel
theorem tested45869 : Done 45869 45870 := one at45869
theorem at45870 : job kept 45870 = true := by decide +kernel
theorem tested45870 : Done 45870 45871 := one at45870
theorem at45871 : job kept 45871 = true := by decide +kernel
theorem tested45871 : Done 45871 45872 := one at45871
theorem at45872 : job kept 45872 = true := by decide +kernel
theorem tested45872 : Done 45872 45873 := one at45872
theorem at45873 : job kept 45873 = true := by decide +kernel
theorem tested45873 : Done 45873 45874 := one at45873
theorem at45874 : job kept 45874 = true := by decide +kernel
theorem tested45874 : Done 45874 45875 := one at45874
theorem at45875 : job kept 45875 = true := by decide +kernel
theorem tested45875 : Done 45875 45876 := one at45875
theorem at45876 : job kept 45876 = true := by decide +kernel
theorem tested45876 : Done 45876 45877 := one at45876
theorem at45877 : batch kept 45877 2 = true := by decide +kernel
theorem tested45877 : Done 45877 45879 := lane at45877
theorem at45879 : job kept 45879 = true := by decide +kernel
theorem tested45879 : Done 45879 45880 := one at45879
theorem at45880p0 : part 45880 0 = true := by decide +kernel
theorem at45880p1 : part 45880 1 = true := by decide +kernel
theorem at45880p2 : part 45880 2 = true := by decide +kernel
theorem at45880p3 : part 45880 3 = true := by decide +kernel
theorem tested45880 : Done 45880 45881 := one (join at45880p0 at45880p1 at45880p2 at45880p3)
theorem at45881 : job kept 45881 = true := by decide +kernel
theorem tested45881 : Done 45881 45882 := one at45881
theorem at45882 : batch kept 45882 2 = true := by decide +kernel
theorem tested45882 : Done 45882 45884 := lane at45882
theorem at45884 : job kept 45884 = true := by decide +kernel
theorem tested45884 : Done 45884 45885 := one at45884
theorem at45885 : job kept 45885 = true := by decide +kernel
theorem tested45885 : Done 45885 45886 := one at45885
theorem at45886p0 : part 45886 0 = true := by decide +kernel
theorem at45886p1 : part 45886 1 = true := by decide +kernel
theorem at45886p2 : part 45886 2 = true := by decide +kernel
theorem at45886p3 : part 45886 3 = true := by decide +kernel
theorem tested45886 : Done 45886 45887 := one (join at45886p0 at45886p1 at45886p2 at45886p3)
theorem at45887 : job kept 45887 = true := by decide +kernel
theorem tested45887 : Done 45887 45888 := one at45887
theorem at45888 : job kept 45888 = true := by decide +kernel
theorem tested45888 : Done 45888 45889 := one at45888
theorem at45889p0 : part 45889 0 = true := by decide +kernel
theorem at45889p1 : part 45889 1 = true := by decide +kernel
theorem at45889p2 : part 45889 2 = true := by decide +kernel
theorem at45889p3 : part 45889 3 = true := by decide +kernel
theorem tested45889 : Done 45889 45890 := one (join at45889p0 at45889p1 at45889p2 at45889p3)
theorem at45890 : job kept 45890 = true := by decide +kernel
theorem tested45890 : Done 45890 45891 := one at45890
theorem at45891 : job kept 45891 = true := by decide +kernel
theorem tested45891 : Done 45891 45892 := one at45891
theorem at45892 : job kept 45892 = true := by decide +kernel
theorem tested45892 : Done 45892 45893 := one at45892
theorem at45893 : job kept 45893 = true := by decide +kernel
theorem tested45893 : Done 45893 45894 := one at45893
theorem at45894 : job kept 45894 = true := by decide +kernel
theorem tested45894 : Done 45894 45895 := one at45894
theorem at45895 : job kept 45895 = true := by decide +kernel
theorem tested45895 : Done 45895 45896 := one at45895
theorem at45896 : job kept 45896 = true := by decide +kernel
theorem tested45896 : Done 45896 45897 := one at45896
theorem at45897 : job kept 45897 = true := by decide +kernel
theorem tested45897 : Done 45897 45898 := one at45897
theorem at45898 : job kept 45898 = true := by decide +kernel
theorem tested45898 : Done 45898 45899 := one at45898
theorem at45899 : job kept 45899 = true := by decide +kernel
theorem tested45899 : Done 45899 45900 := one at45899
theorem at45900 : job kept 45900 = true := by decide +kernel
theorem tested45900 : Done 45900 45901 := one at45900
theorem at45901 : job kept 45901 = true := by decide +kernel
theorem tested45901 : Done 45901 45902 := one at45901
theorem at45902 : batch kept 45902 2 = true := by decide +kernel
theorem tested45902 : Done 45902 45904 := lane at45902
theorem at45904p0 : part 45904 0 = true := by decide +kernel
theorem at45904p1 : part 45904 1 = true := by decide +kernel
theorem at45904p2 : part 45904 2 = true := by decide +kernel
theorem at45904p3 : part 45904 3 = true := by decide +kernel
theorem tested45904 : Done 45904 45905 := one (join at45904p0 at45904p1 at45904p2 at45904p3)
theorem at45905 : job kept 45905 = true := by decide +kernel
theorem tested45905 : Done 45905 45906 := one at45905
theorem at45906 : job kept 45906 = true := by decide +kernel
theorem tested45906 : Done 45906 45907 := one at45906
theorem at45907 : job kept 45907 = true := by decide +kernel
theorem tested45907 : Done 45907 45908 := one at45907
theorem at45908 : batch kept 45908 2 = true := by decide +kernel
theorem tested45908 : Done 45908 45910 := lane at45908
theorem at45910 : job kept 45910 = true := by decide +kernel
theorem tested45910 : Done 45910 45911 := one at45910

theorem page45698 : Done 45698 45911 :=
  (pair (pair (pair (pair (pair (pair (pair tested45698 tested45700) (pair tested45701 (pair tested45703 tested45704))) (pair (pair tested45705 (pair tested45706 tested45707)) (pair tested45708 (pair tested45709 tested45710)))) (pair (pair (pair tested45711 (pair tested45712 tested45713)) (pair tested45714 (pair tested45715 tested45716))) (pair (pair tested45717 (pair tested45718 tested45719)) (pair tested45720 (pair tested45721 tested45722))))) (pair (pair (pair (pair tested45724 tested45725) (pair tested45726 (pair tested45727 tested45729))) (pair (pair tested45730 (pair tested45731 tested45732)) (pair tested45733 (pair tested45734 tested45736)))) (pair (pair (pair tested45737 (pair tested45738 tested45739)) (pair tested45740 (pair tested45741 tested45742))) (pair (pair tested45743 (pair tested45744 tested45745)) (pair tested45746 (pair tested45748 tested45749)))))) (pair (pair (pair (pair (pair tested45751 tested45752) (pair tested45753 (pair tested45754 tested45755))) (pair (pair tested45756 (pair tested45757 tested45759)) (pair tested45760 (pair tested45761 tested45762)))) (pair (pair (pair tested45763 (pair tested45764 tested45765)) (pair tested45766 (pair tested45767 tested45768))) (pair (pair tested45769 (pair tested45770 tested45772)) (pair tested45773 (pair tested45774 tested45775))))) (pair (pair (pair (pair tested45776 (pair tested45777 tested45778)) (pair tested45779 (pair tested45780 tested45781))) (pair (pair tested45782 (pair tested45784 tested45785)) (pair tested45786 (pair tested45787 tested45789)))) (pair (pair (pair tested45790 (pair tested45791 tested45793)) (pair tested45794 (pair tested45796 tested45797))) (pair (pair tested45799 (pair tested45800 tested45801)) (pair tested45802 (pair tested45803 tested45804))))))) (pair (pair (pair (pair (pair (pair tested45805 tested45806) (pair tested45808 (pair tested45809 tested45810))) (pair (pair tested45811 (pair tested45812 tested45814)) (pair tested45815 (pair tested45816 tested45817)))) (pair (pair (pair tested45818 (pair tested45820 tested45821)) (pair tested45823 (pair tested45824 tested45825))) (pair (pair tested45826 (pair tested45827 tested45828)) (pair tested45829 (pair tested45830 tested45831))))) (pair (pair (pair (pair tested45832 tested45833) (pair tested45834 (pair tested45835 tested45836))) (pair (pair tested45838 (pair tested45839 tested45840)) (pair tested45841 (pair tested45842 tested45844)))) (pair (pair (pair tested45845 (pair tested45846 tested45847)) (pair tested45849 (pair tested45850 tested45851))) (pair (pair tested45852 (pair tested45853 tested45855)) (pair tested45856 (pair tested45857 tested45858)))))) (pair (pair (pair (pair (pair tested45859 tested45860) (pair tested45861 (pair tested45862 tested45863))) (pair (pair tested45864 (pair tested45865 tested45866)) (pair tested45868 (pair tested45869 tested45870)))) (pair (pair (pair tested45871 (pair tested45872 tested45873)) (pair tested45874 (pair tested45875 tested45876))) (pair (pair tested45877 (pair tested45879 tested45880)) (pair tested45881 (pair tested45882 tested45884))))) (pair (pair (pair (pair tested45885 (pair tested45886 tested45887)) (pair tested45888 (pair tested45889 tested45890))) (pair (pair tested45891 (pair tested45892 tested45893)) (pair tested45894 (pair tested45895 tested45896)))) (pair (pair (pair tested45897 (pair tested45898 tested45899)) (pair tested45900 (pair tested45901 tested45902))) (pair (pair tested45904 (pair tested45905 tested45906)) (pair tested45907 (pair tested45908 tested45910))))))))

end A366724.Junco
#print axioms A366724.Junco.page45698
