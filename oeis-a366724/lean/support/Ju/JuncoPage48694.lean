import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at48694p0 : part 48694 0 = true := by decide +kernel
theorem at48694p1 : part 48694 1 = true := by decide +kernel
theorem at48694p2 : part 48694 2 = true := by decide +kernel
theorem at48694p3 : part 48694 3 = true := by decide +kernel
theorem tested48694 : Done 48694 48695 := one (join at48694p0 at48694p1 at48694p2 at48694p3)
theorem at48695 : job kept 48695 = true := by decide +kernel
theorem tested48695 : Done 48695 48696 := one at48695
theorem at48696 : job kept 48696 = true := by decide +kernel
theorem tested48696 : Done 48696 48697 := one at48696
theorem at48697 : job kept 48697 = true := by decide +kernel
theorem tested48697 : Done 48697 48698 := one at48697
theorem at48698 : batch kept 48698 2 = true := by decide +kernel
theorem tested48698 : Done 48698 48700 := lane at48698
theorem at48700p0 : part 48700 0 = true := by decide +kernel
theorem at48700p1 : part 48700 1 = true := by decide +kernel
theorem at48700p2 : part 48700 2 = true := by decide +kernel
theorem at48700p3 : part 48700 3 = true := by decide +kernel
theorem tested48700 : Done 48700 48701 := one (join at48700p0 at48700p1 at48700p2 at48700p3)
theorem at48701 : batch kept 48701 2 = true := by decide +kernel
theorem tested48701 : Done 48701 48703 := lane at48701
theorem at48703 : batch kept 48703 2 = true := by decide +kernel
theorem tested48703 : Done 48703 48705 := lane at48703
theorem at48705p0 : part 48705 0 = true := by decide +kernel
theorem at48705p1 : part 48705 1 = true := by decide +kernel
theorem at48705p2 : part 48705 2 = true := by decide +kernel
theorem at48705p3 : part 48705 3 = true := by decide +kernel
theorem tested48705 : Done 48705 48706 := one (join at48705p0 at48705p1 at48705p2 at48705p3)
theorem at48706 : job kept 48706 = true := by decide +kernel
theorem tested48706 : Done 48706 48707 := one at48706
theorem at48707 : job kept 48707 = true := by decide +kernel
theorem tested48707 : Done 48707 48708 := one at48707
theorem at48708 : job kept 48708 = true := by decide +kernel
theorem tested48708 : Done 48708 48709 := one at48708
theorem at48709 : job kept 48709 = true := by decide +kernel
theorem tested48709 : Done 48709 48710 := one at48709
theorem at48710 : batch kept 48710 2 = true := by decide +kernel
theorem tested48710 : Done 48710 48712 := lane at48710
theorem at48712p0 : part 48712 0 = true := by decide +kernel
theorem at48712p1 : part 48712 1 = true := by decide +kernel
theorem at48712p2 : part 48712 2 = true := by decide +kernel
theorem at48712p3 : part 48712 3 = true := by decide +kernel
theorem tested48712 : Done 48712 48713 := one (join at48712p0 at48712p1 at48712p2 at48712p3)
theorem at48713 : job kept 48713 = true := by decide +kernel
theorem tested48713 : Done 48713 48714 := one at48713
theorem at48714p0 : part 48714 0 = true := by decide +kernel
theorem at48714p1 : part 48714 1 = true := by decide +kernel
theorem at48714p2 : part 48714 2 = true := by decide +kernel
theorem at48714p3 : part 48714 3 = true := by decide +kernel
theorem tested48714 : Done 48714 48715 := one (join at48714p0 at48714p1 at48714p2 at48714p3)
theorem at48715 : job kept 48715 = true := by decide +kernel
theorem tested48715 : Done 48715 48716 := one at48715
theorem at48716 : batch kept 48716 2 = true := by decide +kernel
theorem tested48716 : Done 48716 48718 := lane at48716
theorem at48718 : job kept 48718 = true := by decide +kernel
theorem tested48718 : Done 48718 48719 := one at48718
theorem at48719 : job kept 48719 = true := by decide +kernel
theorem tested48719 : Done 48719 48720 := one at48719
theorem at48720 : job kept 48720 = true := by decide +kernel
theorem tested48720 : Done 48720 48721 := one at48720
theorem at48721p0 : part 48721 0 = true := by decide +kernel
theorem at48721p1 : part 48721 1 = true := by decide +kernel
theorem at48721p2 : part 48721 2 = true := by decide +kernel
theorem at48721p3 : part 48721 3 = true := by decide +kernel
theorem tested48721 : Done 48721 48722 := one (join at48721p0 at48721p1 at48721p2 at48721p3)
theorem at48722 : batch kept 48722 2 = true := by decide +kernel
theorem tested48722 : Done 48722 48724 := lane at48722
theorem at48724p0 : part 48724 0 = true := by decide +kernel
theorem at48724p1 : part 48724 1 = true := by decide +kernel
theorem at48724p2 : part 48724 2 = true := by decide +kernel
theorem at48724p3 : part 48724 3 = true := by decide +kernel
theorem tested48724 : Done 48724 48725 := one (join at48724p0 at48724p1 at48724p2 at48724p3)
theorem at48725 : job kept 48725 = true := by decide +kernel
theorem tested48725 : Done 48725 48726 := one at48725
theorem at48726 : job kept 48726 = true := by decide +kernel
theorem tested48726 : Done 48726 48727 := one at48726
theorem at48727 : batch kept 48727 2 = true := by decide +kernel
theorem tested48727 : Done 48727 48729 := lane at48727
theorem at48729p0 : part 48729 0 = true := by decide +kernel
theorem at48729p1 : part 48729 1 = true := by decide +kernel
theorem at48729p2 : part 48729 2 = true := by decide +kernel
theorem at48729p3 : part 48729 3 = true := by decide +kernel
theorem tested48729 : Done 48729 48730 := one (join at48729p0 at48729p1 at48729p2 at48729p3)
theorem at48730 : job kept 48730 = true := by decide +kernel
theorem tested48730 : Done 48730 48731 := one at48730
theorem at48731 : job kept 48731 = true := by decide +kernel
theorem tested48731 : Done 48731 48732 := one at48731
theorem at48732 : job kept 48732 = true := by decide +kernel
theorem tested48732 : Done 48732 48733 := one at48732
theorem at48733 : job kept 48733 = true := by decide +kernel
theorem tested48733 : Done 48733 48734 := one at48733
theorem at48734 : batch kept 48734 2 = true := by decide +kernel
theorem tested48734 : Done 48734 48736 := lane at48734
theorem at48736p0 : part 48736 0 = true := by decide +kernel
theorem at48736p1 : part 48736 1 = true := by decide +kernel
theorem at48736p2 : part 48736 2 = true := by decide +kernel
theorem at48736p3 : part 48736 3 = true := by decide +kernel
theorem tested48736 : Done 48736 48737 := one (join at48736p0 at48736p1 at48736p2 at48736p3)
theorem at48737 : batch kept 48737 2 = true := by decide +kernel
theorem tested48737 : Done 48737 48739 := lane at48737
theorem at48739 : job kept 48739 = true := by decide +kernel
theorem tested48739 : Done 48739 48740 := one at48739
theorem at48740 : job kept 48740 = true := by decide +kernel
theorem tested48740 : Done 48740 48741 := one at48740
theorem at48741 : job kept 48741 = true := by decide +kernel
theorem tested48741 : Done 48741 48742 := one at48741
theorem at48742 : job kept 48742 = true := by decide +kernel
theorem tested48742 : Done 48742 48743 := one at48742
theorem at48743 : job kept 48743 = true := by decide +kernel
theorem tested48743 : Done 48743 48744 := one at48743
theorem at48744 : job kept 48744 = true := by decide +kernel
theorem tested48744 : Done 48744 48745 := one at48744
theorem at48745p0 : part 48745 0 = true := by decide +kernel
theorem at48745p1 : part 48745 1 = true := by decide +kernel
theorem at48745p2 : part 48745 2 = true := by decide +kernel
theorem at48745p3 : part 48745 3 = true := by decide +kernel
theorem tested48745 : Done 48745 48746 := one (join at48745p0 at48745p1 at48745p2 at48745p3)
theorem at48746 : batch kept 48746 2 = true := by decide +kernel
theorem tested48746 : Done 48746 48748 := lane at48746
theorem at48748 : job kept 48748 = true := by decide +kernel
theorem tested48748 : Done 48748 48749 := one at48748
theorem at48749 : job kept 48749 = true := by decide +kernel
theorem tested48749 : Done 48749 48750 := one at48749
theorem at48750 : job kept 48750 = true := by decide +kernel
theorem tested48750 : Done 48750 48751 := one at48750
theorem at48751 : job kept 48751 = true := by decide +kernel
theorem tested48751 : Done 48751 48752 := one at48751
theorem at48752 : job kept 48752 = true := by decide +kernel
theorem tested48752 : Done 48752 48753 := one at48752
theorem at48753 : job kept 48753 = true := by decide +kernel
theorem tested48753 : Done 48753 48754 := one at48753
theorem at48754p0 : part 48754 0 = true := by decide +kernel
theorem at48754p1 : part 48754 1 = true := by decide +kernel
theorem at48754p2 : part 48754 2 = true := by decide +kernel
theorem at48754p3 : part 48754 3 = true := by decide +kernel
theorem tested48754 : Done 48754 48755 := one (join at48754p0 at48754p1 at48754p2 at48754p3)
theorem at48755 : job kept 48755 = true := by decide +kernel
theorem tested48755 : Done 48755 48756 := one at48755
theorem at48756p0 : part 48756 0 = true := by decide +kernel
theorem at48756p1 : part 48756 1 = true := by decide +kernel
theorem at48756p2 : part 48756 2 = true := by decide +kernel
theorem at48756p3 : part 48756 3 = true := by decide +kernel
theorem tested48756 : Done 48756 48757 := one (join at48756p0 at48756p1 at48756p2 at48756p3)
theorem at48757 : batch kept 48757 2 = true := by decide +kernel
theorem tested48757 : Done 48757 48759 := lane at48757
theorem at48759 : job kept 48759 = true := by decide +kernel
theorem tested48759 : Done 48759 48760 := one at48759
theorem at48760p0 : part 48760 0 = true := by decide +kernel
theorem at48760p1 : part 48760 1 = true := by decide +kernel
theorem at48760p2 : part 48760 2 = true := by decide +kernel
theorem at48760p3 : part 48760 3 = true := by decide +kernel
theorem tested48760 : Done 48760 48761 := one (join at48760p0 at48760p1 at48760p2 at48760p3)
theorem at48761 : job kept 48761 = true := by decide +kernel
theorem tested48761 : Done 48761 48762 := one at48761
theorem at48762 : job kept 48762 = true := by decide +kernel
theorem tested48762 : Done 48762 48763 := one at48762
theorem at48763 : job kept 48763 = true := by decide +kernel
theorem tested48763 : Done 48763 48764 := one at48763
theorem at48764 : job kept 48764 = true := by decide +kernel
theorem tested48764 : Done 48764 48765 := one at48764
theorem at48765 : job kept 48765 = true := by decide +kernel
theorem tested48765 : Done 48765 48766 := one at48765
theorem at48766 : job kept 48766 = true := by decide +kernel
theorem tested48766 : Done 48766 48767 := one at48766
theorem at48767 : job kept 48767 = true := by decide +kernel
theorem tested48767 : Done 48767 48768 := one at48767
theorem at48768 : job kept 48768 = true := by decide +kernel
theorem tested48768 : Done 48768 48769 := one at48768
theorem at48769p0 : part 48769 0 = true := by decide +kernel
theorem at48769p1 : part 48769 1 = true := by decide +kernel
theorem at48769p2 : part 48769 2 = true := by decide +kernel
theorem at48769p3 : part 48769 3 = true := by decide +kernel
theorem tested48769 : Done 48769 48770 := one (join at48769p0 at48769p1 at48769p2 at48769p3)
theorem at48770 : job kept 48770 = true := by decide +kernel
theorem tested48770 : Done 48770 48771 := one at48770
theorem at48771 : job kept 48771 = true := by decide +kernel
theorem tested48771 : Done 48771 48772 := one at48771
theorem at48772 : job kept 48772 = true := by decide +kernel
theorem tested48772 : Done 48772 48773 := one at48772
theorem at48773 : job kept 48773 = true := by decide +kernel
theorem tested48773 : Done 48773 48774 := one at48773
theorem at48774 : job kept 48774 = true := by decide +kernel
theorem tested48774 : Done 48774 48775 := one at48774
theorem at48775 : job kept 48775 = true := by decide +kernel
theorem tested48775 : Done 48775 48776 := one at48775
theorem at48776 : job kept 48776 = true := by decide +kernel
theorem tested48776 : Done 48776 48777 := one at48776
theorem at48777p0 : part 48777 0 = true := by decide +kernel
theorem at48777p1 : part 48777 1 = true := by decide +kernel
theorem at48777p2 : part 48777 2 = true := by decide +kernel
theorem at48777p3 : part 48777 3 = true := by decide +kernel
theorem tested48777 : Done 48777 48778 := one (join at48777p0 at48777p1 at48777p2 at48777p3)
theorem at48778 : job kept 48778 = true := by decide +kernel
theorem tested48778 : Done 48778 48779 := one at48778
theorem at48779 : job kept 48779 = true := by decide +kernel
theorem tested48779 : Done 48779 48780 := one at48779
theorem at48780 : job kept 48780 = true := by decide +kernel
theorem tested48780 : Done 48780 48781 := one at48780
theorem at48781 : job kept 48781 = true := by decide +kernel
theorem tested48781 : Done 48781 48782 := one at48781
theorem at48782 : batch kept 48782 2 = true := by decide +kernel
theorem tested48782 : Done 48782 48784 := lane at48782
theorem at48784p0 : part 48784 0 = true := by decide +kernel
theorem at48784p1 : part 48784 1 = true := by decide +kernel
theorem at48784p2 : part 48784 2 = true := by decide +kernel
theorem at48784p3 : part 48784 3 = true := by decide +kernel
theorem tested48784 : Done 48784 48785 := one (join at48784p0 at48784p1 at48784p2 at48784p3)
theorem at48785 : job kept 48785 = true := by decide +kernel
theorem tested48785 : Done 48785 48786 := one at48785
theorem at48786 : job kept 48786 = true := by decide +kernel
theorem tested48786 : Done 48786 48787 := one at48786
theorem at48787 : batch kept 48787 2 = true := by decide +kernel
theorem tested48787 : Done 48787 48789 := lane at48787
theorem at48789 : job kept 48789 = true := by decide +kernel
theorem tested48789 : Done 48789 48790 := one at48789
theorem at48790 : job kept 48790 = true := by decide +kernel
theorem tested48790 : Done 48790 48791 := one at48790
theorem at48791 : job kept 48791 = true := by decide +kernel
theorem tested48791 : Done 48791 48792 := one at48791
theorem at48792 : job kept 48792 = true := by decide +kernel
theorem tested48792 : Done 48792 48793 := one at48792
theorem at48793 : job kept 48793 = true := by decide +kernel
theorem tested48793 : Done 48793 48794 := one at48793
theorem at48794 : batch kept 48794 2 = true := by decide +kernel
theorem tested48794 : Done 48794 48796 := lane at48794
theorem at48796p0 : part 48796 0 = true := by decide +kernel
theorem at48796p1 : part 48796 1 = true := by decide +kernel
theorem at48796p2 : part 48796 2 = true := by decide +kernel
theorem at48796p3 : part 48796 3 = true := by decide +kernel
theorem tested48796 : Done 48796 48797 := one (join at48796p0 at48796p1 at48796p2 at48796p3)
theorem at48797 : batch kept 48797 2 = true := by decide +kernel
theorem tested48797 : Done 48797 48799 := lane at48797
theorem at48799 : job kept 48799 = true := by decide +kernel
theorem tested48799 : Done 48799 48800 := one at48799
theorem at48800 : job kept 48800 = true := by decide +kernel
theorem tested48800 : Done 48800 48801 := one at48800
theorem at48801 : job kept 48801 = true := by decide +kernel
theorem tested48801 : Done 48801 48802 := one at48801
theorem at48802 : job kept 48802 = true := by decide +kernel
theorem tested48802 : Done 48802 48803 := one at48802
theorem at48803 : job kept 48803 = true := by decide +kernel
theorem tested48803 : Done 48803 48804 := one at48803
theorem at48804p0 : part 48804 0 = true := by decide +kernel
theorem at48804p1 : part 48804 1 = true := by decide +kernel
theorem at48804p2 : part 48804 2 = true := by decide +kernel
theorem at48804p3 : part 48804 3 = true := by decide +kernel
theorem tested48804 : Done 48804 48805 := one (join at48804p0 at48804p1 at48804p2 at48804p3)
theorem at48805 : job kept 48805 = true := by decide +kernel
theorem tested48805 : Done 48805 48806 := one at48805
theorem at48806 : batch kept 48806 2 = true := by decide +kernel
theorem tested48806 : Done 48806 48808 := lane at48806
theorem at48808 : job kept 48808 = true := by decide +kernel
theorem tested48808 : Done 48808 48809 := one at48808
theorem at48809 : job kept 48809 = true := by decide +kernel
theorem tested48809 : Done 48809 48810 := one at48809
theorem at48810 : job kept 48810 = true := by decide +kernel
theorem tested48810 : Done 48810 48811 := one at48810
theorem at48811 : job kept 48811 = true := by decide +kernel
theorem tested48811 : Done 48811 48812 := one at48811
theorem at48812 : batch kept 48812 2 = true := by decide +kernel
theorem tested48812 : Done 48812 48814 := lane at48812
theorem at48814 : job kept 48814 = true := by decide +kernel
theorem tested48814 : Done 48814 48815 := one at48814
theorem at48815 : job kept 48815 = true := by decide +kernel
theorem tested48815 : Done 48815 48816 := one at48815
theorem at48816 : job kept 48816 = true := by decide +kernel
theorem tested48816 : Done 48816 48817 := one at48816
theorem at48817p0 : part 48817 0 = true := by decide +kernel
theorem at48817p1 : part 48817 1 = true := by decide +kernel
theorem at48817p2 : part 48817 2 = true := by decide +kernel
theorem at48817p3 : part 48817 3 = true := by decide +kernel
theorem tested48817 : Done 48817 48818 := one (join at48817p0 at48817p1 at48817p2 at48817p3)
theorem at48818 : batch kept 48818 2 = true := by decide +kernel
theorem tested48818 : Done 48818 48820 := lane at48818
theorem at48820p0 : part 48820 0 = true := by decide +kernel
theorem at48820p1 : part 48820 1 = true := by decide +kernel
theorem at48820p2 : part 48820 2 = true := by decide +kernel
theorem at48820p3 : part 48820 3 = true := by decide +kernel
theorem tested48820 : Done 48820 48821 := one (join at48820p0 at48820p1 at48820p2 at48820p3)
theorem at48821 : batch kept 48821 2 = true := by decide +kernel
theorem tested48821 : Done 48821 48823 := lane at48821
theorem at48823 : job kept 48823 = true := by decide +kernel
theorem tested48823 : Done 48823 48824 := one at48823
theorem at48824 : job kept 48824 = true := by decide +kernel
theorem tested48824 : Done 48824 48825 := one at48824
theorem at48825 : job kept 48825 = true := by decide +kernel
theorem tested48825 : Done 48825 48826 := one at48825
theorem at48826p0 : part 48826 0 = true := by decide +kernel
theorem at48826p1 : part 48826 1 = true := by decide +kernel
theorem at48826p2 : part 48826 2 = true := by decide +kernel
theorem at48826p3 : part 48826 3 = true := by decide +kernel
theorem tested48826 : Done 48826 48827 := one (join at48826p0 at48826p1 at48826p2 at48826p3)
theorem at48827 : batch kept 48827 2 = true := by decide +kernel
theorem tested48827 : Done 48827 48829 := lane at48827
theorem at48829 : job kept 48829 = true := by decide +kernel
theorem tested48829 : Done 48829 48830 := one at48829
theorem at48830 : job kept 48830 = true := by decide +kernel
theorem tested48830 : Done 48830 48831 := one at48830
theorem at48831 : job kept 48831 = true := by decide +kernel
theorem tested48831 : Done 48831 48832 := one at48831
theorem at48832 : job kept 48832 = true := by decide +kernel
theorem tested48832 : Done 48832 48833 := one at48832
theorem at48833 : job kept 48833 = true := by decide +kernel
theorem tested48833 : Done 48833 48834 := one at48833
theorem at48834 : job kept 48834 = true := by decide +kernel
theorem tested48834 : Done 48834 48835 := one at48834
theorem at48835 : job kept 48835 = true := by decide +kernel
theorem tested48835 : Done 48835 48836 := one at48835
theorem at48836 : batch kept 48836 2 = true := by decide +kernel
theorem tested48836 : Done 48836 48838 := lane at48836
theorem at48838 : job kept 48838 = true := by decide +kernel
theorem tested48838 : Done 48838 48839 := one at48838
theorem at48839 : job kept 48839 = true := by decide +kernel
theorem tested48839 : Done 48839 48840 := one at48839
theorem at48840p0 : part 48840 0 = true := by decide +kernel
theorem at48840p1 : part 48840 1 = true := by decide +kernel
theorem at48840p2 : part 48840 2 = true := by decide +kernel
theorem at48840p3 : part 48840 3 = true := by decide +kernel
theorem tested48840 : Done 48840 48841 := one (join at48840p0 at48840p1 at48840p2 at48840p3)
theorem at48841p0 : part 48841 0 = true := by decide +kernel
theorem at48841p1 : part 48841 1 = true := by decide +kernel
theorem at48841p2 : part 48841 2 = true := by decide +kernel
theorem at48841p3 : part 48841 3 = true := by decide +kernel
theorem tested48841 : Done 48841 48842 := one (join at48841p0 at48841p1 at48841p2 at48841p3)
theorem at48842 : batch kept 48842 2 = true := by decide +kernel
theorem tested48842 : Done 48842 48844 := lane at48842
theorem at48844p0 : part 48844 0 = true := by decide +kernel
theorem at48844p1 : part 48844 1 = true := by decide +kernel
theorem at48844p2 : part 48844 2 = true := by decide +kernel
theorem at48844p3 : part 48844 3 = true := by decide +kernel
theorem tested48844 : Done 48844 48845 := one (join at48844p0 at48844p1 at48844p2 at48844p3)
theorem at48845 : job kept 48845 = true := by decide +kernel
theorem tested48845 : Done 48845 48846 := one at48845
theorem at48846 : job kept 48846 = true := by decide +kernel
theorem tested48846 : Done 48846 48847 := one at48846
theorem at48847 : job kept 48847 = true := by decide +kernel
theorem tested48847 : Done 48847 48848 := one at48847
theorem at48848 : job kept 48848 = true := by decide +kernel
theorem tested48848 : Done 48848 48849 := one at48848
theorem at48849p0 : part 48849 0 = true := by decide +kernel
theorem at48849p1 : part 48849 1 = true := by decide +kernel
theorem at48849p2 : part 48849 2 = true := by decide +kernel
theorem at48849p3 : part 48849 3 = true := by decide +kernel
theorem tested48849 : Done 48849 48850 := one (join at48849p0 at48849p1 at48849p2 at48849p3)
theorem at48850 : job kept 48850 = true := by decide +kernel
theorem tested48850 : Done 48850 48851 := one at48850
theorem at48851 : job kept 48851 = true := by decide +kernel
theorem tested48851 : Done 48851 48852 := one at48851
theorem at48852 : job kept 48852 = true := by decide +kernel
theorem tested48852 : Done 48852 48853 := one at48852
theorem at48853 : job kept 48853 = true := by decide +kernel
theorem tested48853 : Done 48853 48854 := one at48853
theorem at48854 : job kept 48854 = true := by decide +kernel
theorem tested48854 : Done 48854 48855 := one at48854
theorem at48855 : job kept 48855 = true := by decide +kernel
theorem tested48855 : Done 48855 48856 := one at48855
theorem at48856p0 : part 48856 0 = true := by decide +kernel
theorem at48856p1 : part 48856 1 = true := by decide +kernel
theorem at48856p2 : part 48856 2 = true := by decide +kernel
theorem at48856p3 : part 48856 3 = true := by decide +kernel
theorem tested48856 : Done 48856 48857 := one (join at48856p0 at48856p1 at48856p2 at48856p3)
theorem at48857 : batch kept 48857 2 = true := by decide +kernel
theorem tested48857 : Done 48857 48859 := lane at48857
theorem at48859 : job kept 48859 = true := by decide +kernel
theorem tested48859 : Done 48859 48860 := one at48859
theorem at48860 : job kept 48860 = true := by decide +kernel
theorem tested48860 : Done 48860 48861 := one at48860
theorem at48861 : job kept 48861 = true := by decide +kernel
theorem tested48861 : Done 48861 48862 := one at48861
theorem at48862 : job kept 48862 = true := by decide +kernel
theorem tested48862 : Done 48862 48863 := one at48862
theorem at48863 : job kept 48863 = true := by decide +kernel
theorem tested48863 : Done 48863 48864 := one at48863
theorem at48864 : job kept 48864 = true := by decide +kernel
theorem tested48864 : Done 48864 48865 := one at48864
theorem at48865p0 : part 48865 0 = true := by decide +kernel
theorem at48865p1 : part 48865 1 = true := by decide +kernel
theorem at48865p2 : part 48865 2 = true := by decide +kernel
theorem at48865p3 : part 48865 3 = true := by decide +kernel
theorem tested48865 : Done 48865 48866 := one (join at48865p0 at48865p1 at48865p2 at48865p3)
theorem at48866 : batch kept 48866 2 = true := by decide +kernel
theorem tested48866 : Done 48866 48868 := lane at48866
theorem at48868p0 : part 48868 0 = true := by decide +kernel
theorem at48868p1 : part 48868 1 = true := by decide +kernel
theorem at48868p2 : part 48868 2 = true := by decide +kernel
theorem at48868p3 : part 48868 3 = true := by decide +kernel
theorem tested48868 : Done 48868 48869 := one (join at48868p0 at48868p1 at48868p2 at48868p3)
theorem at48869 : batch kept 48869 2 = true := by decide +kernel
theorem tested48869 : Done 48869 48871 := lane at48869
theorem at48871 : job kept 48871 = true := by decide +kernel
theorem tested48871 : Done 48871 48872 := one at48871
theorem at48872 : job kept 48872 = true := by decide +kernel
theorem tested48872 : Done 48872 48873 := one at48872
theorem at48873 : job kept 48873 = true := by decide +kernel
theorem tested48873 : Done 48873 48874 := one at48873
theorem at48874 : job kept 48874 = true := by decide +kernel
theorem tested48874 : Done 48874 48875 := one at48874
theorem at48875 : job kept 48875 = true := by decide +kernel
theorem tested48875 : Done 48875 48876 := one at48875
theorem at48876p0 : part 48876 0 = true := by decide +kernel
theorem at48876p1 : part 48876 1 = true := by decide +kernel
theorem at48876p2 : part 48876 2 = true := by decide +kernel
theorem at48876p3 : part 48876 3 = true := by decide +kernel
theorem tested48876 : Done 48876 48877 := one (join at48876p0 at48876p1 at48876p2 at48876p3)
theorem at48877 : batch kept 48877 2 = true := by decide +kernel
theorem tested48877 : Done 48877 48879 := lane at48877
theorem at48879 : job kept 48879 = true := by decide +kernel
theorem tested48879 : Done 48879 48880 := one at48879
theorem at48880p0 : part 48880 0 = true := by decide +kernel
theorem at48880p1 : part 48880 1 = true := by decide +kernel
theorem at48880p2 : part 48880 2 = true := by decide +kernel
theorem at48880p3 : part 48880 3 = true := by decide +kernel
theorem tested48880 : Done 48880 48881 := one (join at48880p0 at48880p1 at48880p2 at48880p3)
theorem at48881 : job kept 48881 = true := by decide +kernel
theorem tested48881 : Done 48881 48882 := one at48881
theorem at48882 : job kept 48882 = true := by decide +kernel
theorem tested48882 : Done 48882 48883 := one at48882
theorem at48883 : job kept 48883 = true := by decide +kernel
theorem tested48883 : Done 48883 48884 := one at48883
theorem at48884 : job kept 48884 = true := by decide +kernel
theorem tested48884 : Done 48884 48885 := one at48884
theorem at48885 : job kept 48885 = true := by decide +kernel
theorem tested48885 : Done 48885 48886 := one at48885
theorem at48886 : job kept 48886 = true := by decide +kernel
theorem tested48886 : Done 48886 48887 := one at48886
theorem at48887 : batch kept 48887 2 = true := by decide +kernel
theorem tested48887 : Done 48887 48889 := lane at48887
theorem at48889p0 : part 48889 0 = true := by decide +kernel
theorem at48889p1 : part 48889 1 = true := by decide +kernel
theorem at48889p2 : part 48889 2 = true := by decide +kernel
theorem at48889p3 : part 48889 3 = true := by decide +kernel
theorem tested48889 : Done 48889 48890 := one (join at48889p0 at48889p1 at48889p2 at48889p3)
theorem at48890 : batch kept 48890 2 = true := by decide +kernel
theorem tested48890 : Done 48890 48892 := lane at48890
theorem at48892 : job kept 48892 = true := by decide +kernel
theorem tested48892 : Done 48892 48893 := one at48892
theorem at48893 : job kept 48893 = true := by decide +kernel
theorem tested48893 : Done 48893 48894 := one at48893
theorem at48894p0 : part 48894 0 = true := by decide +kernel
theorem at48894p1 : part 48894 1 = true := by decide +kernel
theorem at48894p2 : part 48894 2 = true := by decide +kernel
theorem at48894p3 : part 48894 3 = true := by decide +kernel
theorem tested48894 : Done 48894 48895 := one (join at48894p0 at48894p1 at48894p2 at48894p3)
theorem at48895 : job kept 48895 = true := by decide +kernel
theorem tested48895 : Done 48895 48896 := one at48895
theorem at48896 : job kept 48896 = true := by decide +kernel
theorem tested48896 : Done 48896 48897 := one at48896
theorem at48897 : job kept 48897 = true := by decide +kernel
theorem tested48897 : Done 48897 48898 := one at48897
theorem at48898 : job kept 48898 = true := by decide +kernel
theorem tested48898 : Done 48898 48899 := one at48898
theorem at48899 : job kept 48899 = true := by decide +kernel
theorem tested48899 : Done 48899 48900 := one at48899
theorem at48900 : job kept 48900 = true := by decide +kernel
theorem tested48900 : Done 48900 48901 := one at48900
theorem at48901 : job kept 48901 = true := by decide +kernel
theorem tested48901 : Done 48901 48902 := one at48901
theorem at48902 : batch kept 48902 2 = true := by decide +kernel
theorem tested48902 : Done 48902 48904 := lane at48902
theorem at48904p0 : part 48904 0 = true := by decide +kernel
theorem at48904p1 : part 48904 1 = true := by decide +kernel
theorem at48904p2 : part 48904 2 = true := by decide +kernel
theorem at48904p3 : part 48904 3 = true := by decide +kernel
theorem tested48904 : Done 48904 48905 := one (join at48904p0 at48904p1 at48904p2 at48904p3)
theorem at48905 : job kept 48905 = true := by decide +kernel
theorem tested48905 : Done 48905 48906 := one at48905
theorem at48906 : job kept 48906 = true := by decide +kernel
theorem tested48906 : Done 48906 48907 := one at48906

theorem page48694 : Done 48694 48907 :=
  (pair (pair (pair (pair (pair (pair (pair tested48694 tested48695) (pair tested48696 (pair tested48697 tested48698))) (pair (pair tested48700 (pair tested48701 tested48703)) (pair tested48705 (pair tested48706 tested48707)))) (pair (pair (pair tested48708 (pair tested48709 tested48710)) (pair tested48712 (pair tested48713 tested48714))) (pair (pair tested48715 (pair tested48716 tested48718)) (pair tested48719 (pair tested48720 tested48721))))) (pair (pair (pair (pair tested48722 tested48724) (pair tested48725 (pair tested48726 tested48727))) (pair (pair tested48729 (pair tested48730 tested48731)) (pair tested48732 (pair tested48733 tested48734)))) (pair (pair (pair tested48736 (pair tested48737 tested48739)) (pair tested48740 (pair tested48741 tested48742))) (pair (pair tested48743 (pair tested48744 tested48745)) (pair tested48746 (pair tested48748 tested48749)))))) (pair (pair (pair (pair (pair tested48750 tested48751) (pair tested48752 (pair tested48753 tested48754))) (pair (pair tested48755 (pair tested48756 tested48757)) (pair tested48759 (pair tested48760 tested48761)))) (pair (pair (pair tested48762 (pair tested48763 tested48764)) (pair tested48765 (pair tested48766 tested48767))) (pair (pair tested48768 (pair tested48769 tested48770)) (pair tested48771 (pair tested48772 tested48773))))) (pair (pair (pair (pair tested48774 tested48775) (pair tested48776 (pair tested48777 tested48778))) (pair (pair tested48779 (pair tested48780 tested48781)) (pair tested48782 (pair tested48784 tested48785)))) (pair (pair (pair tested48786 (pair tested48787 tested48789)) (pair tested48790 (pair tested48791 tested48792))) (pair (pair tested48793 (pair tested48794 tested48796)) (pair tested48797 (pair tested48799 tested48800))))))) (pair (pair (pair (pair (pair (pair tested48801 tested48802) (pair tested48803 (pair tested48804 tested48805))) (pair (pair tested48806 (pair tested48808 tested48809)) (pair tested48810 (pair tested48811 tested48812)))) (pair (pair (pair tested48814 (pair tested48815 tested48816)) (pair tested48817 (pair tested48818 tested48820))) (pair (pair tested48821 (pair tested48823 tested48824)) (pair tested48825 (pair tested48826 tested48827))))) (pair (pair (pair (pair tested48829 tested48830) (pair tested48831 (pair tested48832 tested48833))) (pair (pair tested48834 (pair tested48835 tested48836)) (pair tested48838 (pair tested48839 tested48840)))) (pair (pair (pair tested48841 (pair tested48842 tested48844)) (pair tested48845 (pair tested48846 tested48847))) (pair (pair tested48848 (pair tested48849 tested48850)) (pair tested48851 (pair tested48852 tested48853)))))) (pair (pair (pair (pair (pair tested48854 tested48855) (pair tested48856 (pair tested48857 tested48859))) (pair (pair tested48860 (pair tested48861 tested48862)) (pair tested48863 (pair tested48864 tested48865)))) (pair (pair (pair tested48866 (pair tested48868 tested48869)) (pair tested48871 (pair tested48872 tested48873))) (pair (pair tested48874 (pair tested48875 tested48876)) (pair tested48877 (pair tested48879 tested48880))))) (pair (pair (pair (pair tested48881 tested48882) (pair tested48883 (pair tested48884 tested48885))) (pair (pair tested48886 (pair tested48887 tested48889)) (pair tested48890 (pair tested48892 tested48893)))) (pair (pair (pair tested48894 (pair tested48895 tested48896)) (pair tested48897 (pair tested48898 tested48899))) (pair (pair tested48900 (pair tested48901 tested48902)) (pair tested48904 (pair tested48905 tested48906))))))))

end A366724.Junco
#print axioms A366724.Junco.page48694
