import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at62681 : job kept 62681 = true := by decide +kernel
theorem tested62681 : Done 62681 62682 := one at62681
theorem at62682 : batch kept 62682 2 = true := by decide +kernel
theorem tested62682 : Done 62682 62684 := lane at62682
theorem at62684 : batch kept 62684 2 = true := by decide +kernel
theorem tested62684 : Done 62684 62686 := lane at62684
theorem at62686p0 : part 62686 0 = true := by decide +kernel
theorem at62686p1 : part 62686 1 = true := by decide +kernel
theorem at62686p2 : part 62686 2 = true := by decide +kernel
theorem at62686p3 : part 62686 3 = true := by decide +kernel
theorem tested62686 : Done 62686 62687 := one (join at62686p0 at62686p1 at62686p2 at62686p3)
theorem at62687 : batch kept 62687 2 = true := by decide +kernel
theorem tested62687 : Done 62687 62689 := lane at62687
theorem at62689p0 : part 62689 0 = true := by decide +kernel
theorem at62689p1 : part 62689 1 = true := by decide +kernel
theorem at62689p2 : part 62689 2 = true := by decide +kernel
theorem at62689p3 : part 62689 3 = true := by decide +kernel
theorem tested62689 : Done 62689 62690 := one (join at62689p0 at62689p1 at62689p2 at62689p3)
theorem at62690 : job kept 62690 = true := by decide +kernel
theorem tested62690 : Done 62690 62691 := one at62690
theorem at62691 : job kept 62691 = true := by decide +kernel
theorem tested62691 : Done 62691 62692 := one at62691
theorem at62692 : job kept 62692 = true := by decide +kernel
theorem tested62692 : Done 62692 62693 := one at62692
theorem at62693 : job kept 62693 = true := by decide +kernel
theorem tested62693 : Done 62693 62694 := one at62693
theorem at62694 : job kept 62694 = true := by decide +kernel
theorem tested62694 : Done 62694 62695 := one at62694
theorem at62695 : batch kept 62695 2 = true := by decide +kernel
theorem tested62695 : Done 62695 62697 := lane at62695
theorem at62697 : job kept 62697 = true := by decide +kernel
theorem tested62697 : Done 62697 62698 := one at62697
theorem at62698 : job kept 62698 = true := by decide +kernel
theorem tested62698 : Done 62698 62699 := one at62698
theorem at62699 : job kept 62699 = true := by decide +kernel
theorem tested62699 : Done 62699 62700 := one at62699
theorem at62700 : job kept 62700 = true := by decide +kernel
theorem tested62700 : Done 62700 62701 := one at62700
theorem at62701 : job kept 62701 = true := by decide +kernel
theorem tested62701 : Done 62701 62702 := one at62701
theorem at62702 : batch kept 62702 2 = true := by decide +kernel
theorem tested62702 : Done 62702 62704 := lane at62702
theorem at62704p0 : part 62704 0 = true := by decide +kernel
theorem at62704p1 : part 62704 1 = true := by decide +kernel
theorem at62704p2 : part 62704 2 = true := by decide +kernel
theorem at62704p3 : part 62704 3 = true := by decide +kernel
theorem tested62704 : Done 62704 62705 := one (join at62704p0 at62704p1 at62704p2 at62704p3)
theorem at62705 : job kept 62705 = true := by decide +kernel
theorem tested62705 : Done 62705 62706 := one at62705
theorem at62706 : job kept 62706 = true := by decide +kernel
theorem tested62706 : Done 62706 62707 := one at62706
theorem at62707 : job kept 62707 = true := by decide +kernel
theorem tested62707 : Done 62707 62708 := one at62707
theorem at62708 : batch kept 62708 2 = true := by decide +kernel
theorem tested62708 : Done 62708 62710 := lane at62708
theorem at62710 : job kept 62710 = true := by decide +kernel
theorem tested62710 : Done 62710 62711 := one at62710
theorem at62711 : job kept 62711 = true := by decide +kernel
theorem tested62711 : Done 62711 62712 := one at62711
theorem at62712 : job kept 62712 = true := by decide +kernel
theorem tested62712 : Done 62712 62713 := one at62712
theorem at62713 : job kept 62713 = true := by decide +kernel
theorem tested62713 : Done 62713 62714 := one at62713
theorem at62714 : batch kept 62714 2 = true := by decide +kernel
theorem tested62714 : Done 62714 62716 := lane at62714
theorem at62716p0 : part 62716 0 = true := by decide +kernel
theorem at62716p1 : part 62716 1 = true := by decide +kernel
theorem at62716p2 : part 62716 2 = true := by decide +kernel
theorem at62716p3 : part 62716 3 = true := by decide +kernel
theorem tested62716 : Done 62716 62717 := one (join at62716p0 at62716p1 at62716p2 at62716p3)
theorem at62717 : batch kept 62717 2 = true := by decide +kernel
theorem tested62717 : Done 62717 62719 := lane at62717
theorem at62719 : job kept 62719 = true := by decide +kernel
theorem tested62719 : Done 62719 62720 := one at62719
theorem at62720 : job kept 62720 = true := by decide +kernel
theorem tested62720 : Done 62720 62721 := one at62720
theorem at62721p0 : part 62721 0 = true := by decide +kernel
theorem at62721p1 : part 62721 1 = true := by decide +kernel
theorem at62721p2 : part 62721 2 = true := by decide +kernel
theorem at62721p3 : part 62721 3 = true := by decide +kernel
theorem tested62721 : Done 62721 62722 := one (join at62721p0 at62721p1 at62721p2 at62721p3)
theorem at62722 : job kept 62722 = true := by decide +kernel
theorem tested62722 : Done 62722 62723 := one at62722
theorem at62723 : job kept 62723 = true := by decide +kernel
theorem tested62723 : Done 62723 62724 := one at62723
theorem at62724 : job kept 62724 = true := by decide +kernel
theorem tested62724 : Done 62724 62725 := one at62724
theorem at62725 : batch kept 62725 2 = true := by decide +kernel
theorem tested62725 : Done 62725 62727 := lane at62725
theorem at62727 : job kept 62727 = true := by decide +kernel
theorem tested62727 : Done 62727 62728 := one at62727
theorem at62728 : job kept 62728 = true := by decide +kernel
theorem tested62728 : Done 62728 62729 := one at62728
theorem at62729 : job kept 62729 = true := by decide +kernel
theorem tested62729 : Done 62729 62730 := one at62729
theorem at62730 : job kept 62730 = true := by decide +kernel
theorem tested62730 : Done 62730 62731 := one at62730
theorem at62731 : batch kept 62731 2 = true := by decide +kernel
theorem tested62731 : Done 62731 62733 := lane at62731
theorem at62733 : job kept 62733 = true := by decide +kernel
theorem tested62733 : Done 62733 62734 := one at62733
theorem at62734 : job kept 62734 = true := by decide +kernel
theorem tested62734 : Done 62734 62735 := one at62734
theorem at62735 : job kept 62735 = true := by decide +kernel
theorem tested62735 : Done 62735 62736 := one at62735
theorem at62736p0 : part 62736 0 = true := by decide +kernel
theorem at62736p1 : part 62736 1 = true := by decide +kernel
theorem at62736p2 : part 62736 2 = true := by decide +kernel
theorem at62736p3 : part 62736 3 = true := by decide +kernel
theorem tested62736 : Done 62736 62737 := one (join at62736p0 at62736p1 at62736p2 at62736p3)
theorem at62737 : job kept 62737 = true := by decide +kernel
theorem tested62737 : Done 62737 62738 := one at62737
theorem at62738 : batch kept 62738 2 = true := by decide +kernel
theorem tested62738 : Done 62738 62740 := lane at62738
theorem at62740p0 : part 62740 0 = true := by decide +kernel
theorem at62740p1 : part 62740 1 = true := by decide +kernel
theorem at62740p2 : part 62740 2 = true := by decide +kernel
theorem at62740p3 : part 62740 3 = true := by decide +kernel
theorem tested62740 : Done 62740 62741 := one (join at62740p0 at62740p1 at62740p2 at62740p3)
theorem at62741 : batch kept 62741 2 = true := by decide +kernel
theorem tested62741 : Done 62741 62743 := lane at62741
theorem at62743 : job kept 62743 = true := by decide +kernel
theorem tested62743 : Done 62743 62744 := one at62743
theorem at62744 : job kept 62744 = true := by decide +kernel
theorem tested62744 : Done 62744 62745 := one at62744
theorem at62745 : job kept 62745 = true := by decide +kernel
theorem tested62745 : Done 62745 62746 := one at62745
theorem at62746 : job kept 62746 = true := by decide +kernel
theorem tested62746 : Done 62746 62747 := one at62746
theorem at62747 : batch kept 62747 2 = true := by decide +kernel
theorem tested62747 : Done 62747 62749 := lane at62747
theorem at62749 : job kept 62749 = true := by decide +kernel
theorem tested62749 : Done 62749 62750 := one at62749
theorem at62750 : batch kept 62750 2 = true := by decide +kernel
theorem tested62750 : Done 62750 62752 := lane at62750
theorem at62752 : job kept 62752 = true := by decide +kernel
theorem tested62752 : Done 62752 62753 := one at62752
theorem at62753 : job kept 62753 = true := by decide +kernel
theorem tested62753 : Done 62753 62754 := one at62753
theorem at62754 : job kept 62754 = true := by decide +kernel
theorem tested62754 : Done 62754 62755 := one at62754
theorem at62755 : job kept 62755 = true := by decide +kernel
theorem tested62755 : Done 62755 62756 := one at62755
theorem at62756 : job kept 62756 = true := by decide +kernel
theorem tested62756 : Done 62756 62757 := one at62756
theorem at62757 : job kept 62757 = true := by decide +kernel
theorem tested62757 : Done 62757 62758 := one at62757
theorem at62758 : batch kept 62758 2 = true := by decide +kernel
theorem tested62758 : Done 62758 62760 := lane at62758
theorem at62760 : job kept 62760 = true := by decide +kernel
theorem tested62760 : Done 62760 62761 := one at62760
theorem at62761p0 : part 62761 0 = true := by decide +kernel
theorem at62761p1 : part 62761 1 = true := by decide +kernel
theorem at62761p2 : part 62761 2 = true := by decide +kernel
theorem at62761p3 : part 62761 3 = true := by decide +kernel
theorem tested62761 : Done 62761 62762 := one (join at62761p0 at62761p1 at62761p2 at62761p3)
theorem at62762 : batch kept 62762 2 = true := by decide +kernel
theorem tested62762 : Done 62762 62764 := lane at62762
theorem at62764p0 : part 62764 0 = true := by decide +kernel
theorem at62764p1 : part 62764 1 = true := by decide +kernel
theorem at62764p2 : part 62764 2 = true := by decide +kernel
theorem at62764p3 : part 62764 3 = true := by decide +kernel
theorem tested62764 : Done 62764 62765 := one (join at62764p0 at62764p1 at62764p2 at62764p3)
theorem at62765 : batch kept 62765 2 = true := by decide +kernel
theorem tested62765 : Done 62765 62767 := lane at62765
theorem at62767 : batch kept 62767 2 = true := by decide +kernel
theorem tested62767 : Done 62767 62769 := lane at62767
theorem at62769 : job kept 62769 = true := by decide +kernel
theorem tested62769 : Done 62769 62770 := one at62769
theorem at62770 : job kept 62770 = true := by decide +kernel
theorem tested62770 : Done 62770 62771 := one at62770
theorem at62771 : job kept 62771 = true := by decide +kernel
theorem tested62771 : Done 62771 62772 := one at62771
theorem at62772 : job kept 62772 = true := by decide +kernel
theorem tested62772 : Done 62772 62773 := one at62772
theorem at62773 : batch kept 62773 2 = true := by decide +kernel
theorem tested62773 : Done 62773 62775 := lane at62773
theorem at62775 : job kept 62775 = true := by decide +kernel
theorem tested62775 : Done 62775 62776 := one at62775
theorem at62776p0 : part 62776 0 = true := by decide +kernel
theorem at62776p1 : part 62776 1 = true := by decide +kernel
theorem at62776p2 : part 62776 2 = true := by decide +kernel
theorem at62776p3 : part 62776 3 = true := by decide +kernel
theorem tested62776 : Done 62776 62777 := one (join at62776p0 at62776p1 at62776p2 at62776p3)
theorem at62777 : job kept 62777 = true := by decide +kernel
theorem tested62777 : Done 62777 62778 := one at62777
theorem at62778 : job kept 62778 = true := by decide +kernel
theorem tested62778 : Done 62778 62779 := one at62778
theorem at62779 : job kept 62779 = true := by decide +kernel
theorem tested62779 : Done 62779 62780 := one at62779
theorem at62780 : batch kept 62780 2 = true := by decide +kernel
theorem tested62780 : Done 62780 62782 := lane at62780
theorem at62782 : job kept 62782 = true := by decide +kernel
theorem tested62782 : Done 62782 62783 := one at62782
theorem at62783 : job kept 62783 = true := by decide +kernel
theorem tested62783 : Done 62783 62784 := one at62783
theorem at62784 : job kept 62784 = true := by decide +kernel
theorem tested62784 : Done 62784 62785 := one at62784
theorem at62785p0 : part 62785 0 = true := by decide +kernel
theorem at62785p1 : part 62785 1 = true := by decide +kernel
theorem at62785p2 : part 62785 2 = true := by decide +kernel
theorem at62785p3 : part 62785 3 = true := by decide +kernel
theorem tested62785 : Done 62785 62786 := one (join at62785p0 at62785p1 at62785p2 at62785p3)
theorem at62786 : batch kept 62786 2 = true := by decide +kernel
theorem tested62786 : Done 62786 62788 := lane at62786
theorem at62788 : job kept 62788 = true := by decide +kernel
theorem tested62788 : Done 62788 62789 := one at62788
theorem at62789 : batch kept 62789 2 = true := by decide +kernel
theorem tested62789 : Done 62789 62791 := lane at62789
theorem at62791 : job kept 62791 = true := by decide +kernel
theorem tested62791 : Done 62791 62792 := one at62791
theorem at62792 : job kept 62792 = true := by decide +kernel
theorem tested62792 : Done 62792 62793 := one at62792
theorem at62793 : job kept 62793 = true := by decide +kernel
theorem tested62793 : Done 62793 62794 := one at62793
theorem at62794 : job kept 62794 = true := by decide +kernel
theorem tested62794 : Done 62794 62795 := one at62794
theorem at62795 : job kept 62795 = true := by decide +kernel
theorem tested62795 : Done 62795 62796 := one at62795
theorem at62796 : job kept 62796 = true := by decide +kernel
theorem tested62796 : Done 62796 62797 := one at62796
theorem at62797 : batch kept 62797 2 = true := by decide +kernel
theorem tested62797 : Done 62797 62799 := lane at62797
theorem at62799 : job kept 62799 = true := by decide +kernel
theorem tested62799 : Done 62799 62800 := one at62799
theorem at62800 : job kept 62800 = true := by decide +kernel
theorem tested62800 : Done 62800 62801 := one at62800
theorem at62801 : batch kept 62801 2 = true := by decide +kernel
theorem tested62801 : Done 62801 62803 := lane at62801
theorem at62803 : job kept 62803 = true := by decide +kernel
theorem tested62803 : Done 62803 62804 := one at62803
theorem at62804 : batch kept 62804 2 = true := by decide +kernel
theorem tested62804 : Done 62804 62806 := lane at62804
theorem at62806p0 : part 62806 0 = true := by decide +kernel
theorem at62806p1 : part 62806 1 = true := by decide +kernel
theorem at62806p2 : part 62806 2 = true := by decide +kernel
theorem at62806p3 : part 62806 3 = true := by decide +kernel
theorem tested62806 : Done 62806 62807 := one (join at62806p0 at62806p1 at62806p2 at62806p3)
theorem at62807 : batch kept 62807 2 = true := by decide +kernel
theorem tested62807 : Done 62807 62809 := lane at62807
theorem at62809p0 : part 62809 0 = true := by decide +kernel
theorem at62809p1 : part 62809 1 = true := by decide +kernel
theorem at62809p2 : part 62809 2 = true := by decide +kernel
theorem at62809p3 : part 62809 3 = true := by decide +kernel
theorem tested62809 : Done 62809 62810 := one (join at62809p0 at62809p1 at62809p2 at62809p3)
theorem at62810 : batch kept 62810 2 = true := by decide +kernel
theorem tested62810 : Done 62810 62812 := lane at62810
theorem at62812 : job kept 62812 = true := by decide +kernel
theorem tested62812 : Done 62812 62813 := one at62812
theorem at62813 : batch kept 62813 2 = true := by decide +kernel
theorem tested62813 : Done 62813 62815 := lane at62813
theorem at62815 : batch kept 62815 2 = true := by decide +kernel
theorem tested62815 : Done 62815 62817 := lane at62815
theorem at62817 : job kept 62817 = true := by decide +kernel
theorem tested62817 : Done 62817 62818 := one at62817
theorem at62818 : batch kept 62818 2 = true := by decide +kernel
theorem tested62818 : Done 62818 62820 := lane at62818
theorem at62820 : job kept 62820 = true := by decide +kernel
theorem tested62820 : Done 62820 62821 := one at62820
theorem at62821 : batch kept 62821 2 = true := by decide +kernel
theorem tested62821 : Done 62821 62823 := lane at62821
theorem at62823 : job kept 62823 = true := by decide +kernel
theorem tested62823 : Done 62823 62824 := one at62823
theorem at62824p0 : part 62824 0 = true := by decide +kernel
theorem at62824p1 : part 62824 1 = true := by decide +kernel
theorem at62824p2 : part 62824 2 = true := by decide +kernel
theorem at62824p3 : part 62824 3 = true := by decide +kernel
theorem tested62824 : Done 62824 62825 := one (join at62824p0 at62824p1 at62824p2 at62824p3)
theorem at62825 : job kept 62825 = true := by decide +kernel
theorem tested62825 : Done 62825 62826 := one at62825
theorem at62826 : job kept 62826 = true := by decide +kernel
theorem tested62826 : Done 62826 62827 := one at62826
theorem at62827 : batch kept 62827 2 = true := by decide +kernel
theorem tested62827 : Done 62827 62829 := lane at62827
theorem at62829 : job kept 62829 = true := by decide +kernel
theorem tested62829 : Done 62829 62830 := one at62829
theorem at62830 : job kept 62830 = true := by decide +kernel
theorem tested62830 : Done 62830 62831 := one at62830
theorem at62831 : batch kept 62831 2 = true := by decide +kernel
theorem tested62831 : Done 62831 62833 := lane at62831
theorem at62833p0 : part 62833 0 = true := by decide +kernel
theorem at62833p1 : part 62833 1 = true := by decide +kernel
theorem at62833p2 : part 62833 2 = true := by decide +kernel
theorem at62833p3 : part 62833 3 = true := by decide +kernel
theorem tested62833 : Done 62833 62834 := one (join at62833p0 at62833p1 at62833p2 at62833p3)
theorem at62834 : batch kept 62834 2 = true := by decide +kernel
theorem tested62834 : Done 62834 62836 := lane at62834
theorem at62836p0 : part 62836 0 = true := by decide +kernel
theorem at62836p1 : part 62836 1 = true := by decide +kernel
theorem at62836p2 : part 62836 2 = true := by decide +kernel
theorem at62836p3 : part 62836 3 = true := by decide +kernel
theorem tested62836 : Done 62836 62837 := one (join at62836p0 at62836p1 at62836p2 at62836p3)
theorem at62837 : batch kept 62837 2 = true := by decide +kernel
theorem tested62837 : Done 62837 62839 := lane at62837
theorem at62839 : job kept 62839 = true := by decide +kernel
theorem tested62839 : Done 62839 62840 := one at62839
theorem at62840 : job kept 62840 = true := by decide +kernel
theorem tested62840 : Done 62840 62841 := one at62840
theorem at62841p0 : part 62841 0 = true := by decide +kernel
theorem at62841p1 : part 62841 1 = true := by decide +kernel
theorem at62841p2 : part 62841 2 = true := by decide +kernel
theorem at62841p3 : part 62841 3 = true := by decide +kernel
theorem tested62841 : Done 62841 62842 := one (join at62841p0 at62841p1 at62841p2 at62841p3)
theorem at62842 : batch kept 62842 2 = true := by decide +kernel
theorem tested62842 : Done 62842 62844 := lane at62842
theorem at62844 : job kept 62844 = true := by decide +kernel
theorem tested62844 : Done 62844 62845 := one at62844
theorem at62845 : job kept 62845 = true := by decide +kernel
theorem tested62845 : Done 62845 62846 := one at62845
theorem at62846 : batch kept 62846 2 = true := by decide +kernel
theorem tested62846 : Done 62846 62848 := lane at62846
theorem at62848 : job kept 62848 = true := by decide +kernel
theorem tested62848 : Done 62848 62849 := one at62848
theorem at62849 : job kept 62849 = true := by decide +kernel
theorem tested62849 : Done 62849 62850 := one at62849
theorem at62850 : job kept 62850 = true := by decide +kernel
theorem tested62850 : Done 62850 62851 := one at62850
theorem at62851 : job kept 62851 = true := by decide +kernel
theorem tested62851 : Done 62851 62852 := one at62851
theorem at62852 : batch kept 62852 2 = true := by decide +kernel
theorem tested62852 : Done 62852 62854 := lane at62852
theorem at62854p0 : part 62854 0 = true := by decide +kernel
theorem at62854p1 : part 62854 1 = true := by decide +kernel
theorem at62854p2 : part 62854 2 = true := by decide +kernel
theorem at62854p3 : part 62854 3 = true := by decide +kernel
theorem tested62854 : Done 62854 62855 := one (join at62854p0 at62854p1 at62854p2 at62854p3)
theorem at62855 : job kept 62855 = true := by decide +kernel
theorem tested62855 : Done 62855 62856 := one at62855
theorem at62856 : job kept 62856 = true := by decide +kernel
theorem tested62856 : Done 62856 62857 := one at62856
theorem at62857 : job kept 62857 = true := by decide +kernel
theorem tested62857 : Done 62857 62858 := one at62857
theorem at62858 : batch kept 62858 2 = true := by decide +kernel
theorem tested62858 : Done 62858 62860 := lane at62858
theorem at62860 : job kept 62860 = true := by decide +kernel
theorem tested62860 : Done 62860 62861 := one at62860
theorem at62861 : job kept 62861 = true := by decide +kernel
theorem tested62861 : Done 62861 62862 := one at62861
theorem at62862 : job kept 62862 = true := by decide +kernel
theorem tested62862 : Done 62862 62863 := one at62862
theorem at62863 : batch kept 62863 2 = true := by decide +kernel
theorem tested62863 : Done 62863 62865 := lane at62863
theorem at62865 : job kept 62865 = true := by decide +kernel
theorem tested62865 : Done 62865 62866 := one at62865
theorem at62866p0 : part 62866 0 = true := by decide +kernel
theorem at62866p1 : part 62866 1 = true := by decide +kernel
theorem at62866p2 : part 62866 2 = true := by decide +kernel
theorem at62866p3 : part 62866 3 = true := by decide +kernel
theorem tested62866 : Done 62866 62867 := one (join at62866p0 at62866p1 at62866p2 at62866p3)
theorem at62867 : job kept 62867 = true := by decide +kernel
theorem tested62867 : Done 62867 62868 := one at62867
theorem at62868 : job kept 62868 = true := by decide +kernel
theorem tested62868 : Done 62868 62869 := one at62868
theorem at62869 : job kept 62869 = true := by decide +kernel
theorem tested62869 : Done 62869 62870 := one at62869
theorem at62870 : batch kept 62870 2 = true := by decide +kernel
theorem tested62870 : Done 62870 62872 := lane at62870
theorem at62872 : job kept 62872 = true := by decide +kernel
theorem tested62872 : Done 62872 62873 := one at62872
theorem at62873 : job kept 62873 = true := by decide +kernel
theorem tested62873 : Done 62873 62874 := one at62873
theorem at62874 : job kept 62874 = true := by decide +kernel
theorem tested62874 : Done 62874 62875 := one at62874
theorem at62875 : job kept 62875 = true := by decide +kernel
theorem tested62875 : Done 62875 62876 := one at62875
theorem at62876 : batch kept 62876 2 = true := by decide +kernel
theorem tested62876 : Done 62876 62878 := lane at62876
theorem at62878 : batch kept 62878 2 = true := by decide +kernel
theorem tested62878 : Done 62878 62880 := lane at62878
theorem at62880 : job kept 62880 = true := by decide +kernel
theorem tested62880 : Done 62880 62881 := one at62880
theorem at62881p0 : part 62881 0 = true := by decide +kernel
theorem at62881p1 : part 62881 1 = true := by decide +kernel
theorem at62881p2 : part 62881 2 = true := by decide +kernel
theorem at62881p3 : part 62881 3 = true := by decide +kernel
theorem tested62881 : Done 62881 62882 := one (join at62881p0 at62881p1 at62881p2 at62881p3)
theorem at62882 : batch kept 62882 2 = true := by decide +kernel
theorem tested62882 : Done 62882 62884 := lane at62882
theorem at62884p0 : part 62884 0 = true := by decide +kernel
theorem at62884p1 : part 62884 1 = true := by decide +kernel
theorem at62884p2 : part 62884 2 = true := by decide +kernel
theorem at62884p3 : part 62884 3 = true := by decide +kernel
theorem tested62884 : Done 62884 62885 := one (join at62884p0 at62884p1 at62884p2 at62884p3)
theorem at62885 : batch kept 62885 2 = true := by decide +kernel
theorem tested62885 : Done 62885 62887 := lane at62885
theorem at62887 : batch kept 62887 2 = true := by decide +kernel
theorem tested62887 : Done 62887 62889 := lane at62887
theorem at62889p0 : part 62889 0 = true := by decide +kernel
theorem at62889p1 : part 62889 1 = true := by decide +kernel
theorem at62889p2 : part 62889 2 = true := by decide +kernel
theorem at62889p3 : part 62889 3 = true := by decide +kernel
theorem tested62889 : Done 62889 62890 := one (join at62889p0 at62889p1 at62889p2 at62889p3)
theorem at62890 : job kept 62890 = true := by decide +kernel
theorem tested62890 : Done 62890 62891 := one at62890
theorem at62891 : batch kept 62891 2 = true := by decide +kernel
theorem tested62891 : Done 62891 62893 := lane at62891
theorem at62893 : batch kept 62893 2 = true := by decide +kernel
theorem tested62893 : Done 62893 62895 := lane at62893
theorem at62895 : job kept 62895 = true := by decide +kernel
theorem tested62895 : Done 62895 62896 := one at62895
theorem at62896p0 : part 62896 0 = true := by decide +kernel
theorem at62896p1 : part 62896 1 = true := by decide +kernel
theorem at62896p2 : part 62896 2 = true := by decide +kernel
theorem at62896p3 : part 62896 3 = true := by decide +kernel
theorem tested62896 : Done 62896 62897 := one (join at62896p0 at62896p1 at62896p2 at62896p3)
theorem at62897 : batch kept 62897 2 = true := by decide +kernel
theorem tested62897 : Done 62897 62899 := lane at62897
theorem at62899 : job kept 62899 = true := by decide +kernel
theorem tested62899 : Done 62899 62900 := one at62899
theorem at62900 : batch kept 62900 2 = true := by decide +kernel
theorem tested62900 : Done 62900 62902 := lane at62900
theorem at62902 : batch kept 62902 2 = true := by decide +kernel
theorem tested62902 : Done 62902 62904 := lane at62902
theorem at62904 : job kept 62904 = true := by decide +kernel
theorem tested62904 : Done 62904 62905 := one at62904
theorem at62905p0 : part 62905 0 = true := by decide +kernel
theorem at62905p1 : part 62905 1 = true := by decide +kernel
theorem at62905p2 : part 62905 2 = true := by decide +kernel
theorem at62905p3 : part 62905 3 = true := by decide +kernel
theorem tested62905 : Done 62905 62906 := one (join at62905p0 at62905p1 at62905p2 at62905p3)
theorem at62906 : batch kept 62906 2 = true := by decide +kernel
theorem tested62906 : Done 62906 62908 := lane at62906
theorem at62908 : job kept 62908 = true := by decide +kernel
theorem tested62908 : Done 62908 62909 := one at62908
theorem at62909 : job kept 62909 = true := by decide +kernel
theorem tested62909 : Done 62909 62910 := one at62909
theorem at62910 : job kept 62910 = true := by decide +kernel
theorem tested62910 : Done 62910 62911 := one at62910
theorem at62911 : job kept 62911 = true := by decide +kernel
theorem tested62911 : Done 62911 62912 := one at62911
theorem at62912 : batch kept 62912 2 = true := by decide +kernel
theorem tested62912 : Done 62912 62914 := lane at62912
theorem at62914 : job kept 62914 = true := by decide +kernel
theorem tested62914 : Done 62914 62915 := one at62914
theorem at62915 : job kept 62915 = true := by decide +kernel
theorem tested62915 : Done 62915 62916 := one at62915
theorem at62916 : job kept 62916 = true := by decide +kernel
theorem tested62916 : Done 62916 62917 := one at62916
theorem at62917 : batch kept 62917 2 = true := by decide +kernel
theorem tested62917 : Done 62917 62919 := lane at62917
theorem at62919 : job kept 62919 = true := by decide +kernel
theorem tested62919 : Done 62919 62920 := one at62919
theorem at62920 : job kept 62920 = true := by decide +kernel
theorem tested62920 : Done 62920 62921 := one at62920
theorem at62921 : job kept 62921 = true := by decide +kernel
theorem tested62921 : Done 62921 62922 := one at62921
theorem at62922 : job kept 62922 = true := by decide +kernel
theorem tested62922 : Done 62922 62923 := one at62922
theorem at62923 : job kept 62923 = true := by decide +kernel
theorem tested62923 : Done 62923 62924 := one at62923
theorem at62924 : job kept 62924 = true := by decide +kernel
theorem tested62924 : Done 62924 62925 := one at62924
theorem at62925 : job kept 62925 = true := by decide +kernel
theorem tested62925 : Done 62925 62926 := one at62925
theorem at62926 : job kept 62926 = true := by decide +kernel
theorem tested62926 : Done 62926 62927 := one at62926
theorem at62927 : batch kept 62927 2 = true := by decide +kernel
theorem tested62927 : Done 62927 62929 := lane at62927
theorem at62929p0 : part 62929 0 = true := by decide +kernel
theorem at62929p1 : part 62929 1 = true := by decide +kernel
theorem at62929p2 : part 62929 2 = true := by decide +kernel
theorem at62929p3 : part 62929 3 = true := by decide +kernel
theorem tested62929 : Done 62929 62930 := one (join at62929p0 at62929p1 at62929p2 at62929p3)
theorem at62930 : batch kept 62930 2 = true := by decide +kernel
theorem tested62930 : Done 62930 62932 := lane at62930
theorem at62932p0 : part 62932 0 = true := by decide +kernel
theorem at62932p1 : part 62932 1 = true := by decide +kernel
theorem at62932p2 : part 62932 2 = true := by decide +kernel
theorem at62932p3 : part 62932 3 = true := by decide +kernel
theorem tested62932 : Done 62932 62933 := one (join at62932p0 at62932p1 at62932p2 at62932p3)
theorem at62933 : job kept 62933 = true := by decide +kernel
theorem tested62933 : Done 62933 62934 := one at62933
theorem at62934 : job kept 62934 = true := by decide +kernel
theorem tested62934 : Done 62934 62935 := one at62934
theorem at62935 : job kept 62935 = true := by decide +kernel
theorem tested62935 : Done 62935 62936 := one at62935
theorem at62936 : job kept 62936 = true := by decide +kernel
theorem tested62936 : Done 62936 62937 := one at62936
theorem at62937 : job kept 62937 = true := by decide +kernel
theorem tested62937 : Done 62937 62938 := one at62937
theorem at62938 : job kept 62938 = true := by decide +kernel
theorem tested62938 : Done 62938 62939 := one at62938
theorem at62939 : job kept 62939 = true := by decide +kernel
theorem tested62939 : Done 62939 62940 := one at62939
theorem at62940 : job kept 62940 = true := by decide +kernel
theorem tested62940 : Done 62940 62941 := one at62940
theorem at62941 : batch kept 62941 2 = true := by decide +kernel
theorem tested62941 : Done 62941 62943 := lane at62941
theorem at62943 : job kept 62943 = true := by decide +kernel
theorem tested62943 : Done 62943 62944 := one at62943
theorem at62944p0 : part 62944 0 = true := by decide +kernel
theorem at62944p1 : part 62944 1 = true := by decide +kernel
theorem at62944p2 : part 62944 2 = true := by decide +kernel
theorem at62944p3 : part 62944 3 = true := by decide +kernel
theorem tested62944 : Done 62944 62945 := one (join at62944p0 at62944p1 at62944p2 at62944p3)
theorem at62945 : job kept 62945 = true := by decide +kernel
theorem tested62945 : Done 62945 62946 := one at62945
theorem at62946 : job kept 62946 = true := by decide +kernel
theorem tested62946 : Done 62946 62947 := one at62946
theorem at62947 : batch kept 62947 3 = true := by decide +kernel
theorem tested62947 : Done 62947 62950 := lane at62947
theorem at62950 : job kept 62950 = true := by decide +kernel
theorem tested62950 : Done 62950 62951 := one at62950
theorem at62951 : job kept 62951 = true := by decide +kernel
theorem tested62951 : Done 62951 62952 := one at62951
theorem at62952 : job kept 62952 = true := by decide +kernel
theorem tested62952 : Done 62952 62953 := one at62952
theorem at62953p0 : part 62953 0 = true := by decide +kernel
theorem at62953p1 : part 62953 1 = true := by decide +kernel
theorem at62953p2 : part 62953 2 = true := by decide +kernel
theorem at62953p3 : part 62953 3 = true := by decide +kernel
theorem tested62953 : Done 62953 62954 := one (join at62953p0 at62953p1 at62953p2 at62953p3)

theorem page62681 : Done 62681 62954 :=
  (pair (pair (pair (pair (pair (pair (pair tested62681 (pair tested62682 tested62684)) (pair tested62686 (pair tested62687 tested62689))) (pair (pair tested62690 (pair tested62691 tested62692)) (pair (pair tested62693 tested62694) (pair tested62695 tested62697)))) (pair (pair (pair tested62698 (pair tested62699 tested62700)) (pair tested62701 (pair tested62702 tested62704))) (pair (pair tested62705 (pair tested62706 tested62707)) (pair (pair tested62708 tested62710) (pair tested62711 tested62712))))) (pair (pair (pair (pair tested62713 (pair tested62714 tested62716)) (pair tested62717 (pair tested62719 tested62720))) (pair (pair tested62721 (pair tested62722 tested62723)) (pair (pair tested62724 tested62725) (pair tested62727 tested62728)))) (pair (pair (pair tested62729 (pair tested62730 tested62731)) (pair (pair tested62733 tested62734) (pair tested62735 tested62736))) (pair (pair tested62737 (pair tested62738 tested62740)) (pair (pair tested62741 tested62743) (pair tested62744 tested62745)))))) (pair (pair (pair (pair (pair tested62746 (pair tested62747 tested62749)) (pair tested62750 (pair tested62752 tested62753))) (pair (pair tested62754 (pair tested62755 tested62756)) (pair (pair tested62757 tested62758) (pair tested62760 tested62761)))) (pair (pair (pair tested62762 (pair tested62764 tested62765)) (pair (pair tested62767 tested62769) (pair tested62770 tested62771))) (pair (pair tested62772 (pair tested62773 tested62775)) (pair (pair tested62776 tested62777) (pair tested62778 tested62779))))) (pair (pair (pair (pair tested62780 (pair tested62782 tested62783)) (pair tested62784 (pair tested62785 tested62786))) (pair (pair tested62788 (pair tested62789 tested62791)) (pair (pair tested62792 tested62793) (pair tested62794 tested62795)))) (pair (pair (pair tested62796 (pair tested62797 tested62799)) (pair (pair tested62800 tested62801) (pair tested62803 tested62804))) (pair (pair tested62806 (pair tested62807 tested62809)) (pair (pair tested62810 tested62812) (pair tested62813 tested62815))))))) (pair (pair (pair (pair (pair (pair tested62817 (pair tested62818 tested62820)) (pair tested62821 (pair tested62823 tested62824))) (pair (pair tested62825 (pair tested62826 tested62827)) (pair (pair tested62829 tested62830) (pair tested62831 tested62833)))) (pair (pair (pair tested62834 (pair tested62836 tested62837)) (pair tested62839 (pair tested62840 tested62841))) (pair (pair tested62842 (pair tested62844 tested62845)) (pair (pair tested62846 tested62848) (pair tested62849 tested62850))))) (pair (pair (pair (pair tested62851 (pair tested62852 tested62854)) (pair tested62855 (pair tested62856 tested62857))) (pair (pair tested62858 (pair tested62860 tested62861)) (pair (pair tested62862 tested62863) (pair tested62865 tested62866)))) (pair (pair (pair tested62867 (pair tested62868 tested62869)) (pair (pair tested62870 tested62872) (pair tested62873 tested62874))) (pair (pair tested62875 (pair tested62876 tested62878)) (pair (pair tested62880 tested62881) (pair tested62882 tested62884)))))) (pair (pair (pair (pair (pair tested62885 (pair tested62887 tested62889)) (pair tested62890 (pair tested62891 tested62893))) (pair (pair tested62895 (pair tested62896 tested62897)) (pair (pair tested62899 tested62900) (pair tested62902 tested62904)))) (pair (pair (pair tested62905 (pair tested62906 tested62908)) (pair (pair tested62909 tested62910) (pair tested62911 tested62912))) (pair (pair tested62914 (pair tested62915 tested62916)) (pair (pair tested62917 tested62919) (pair tested62920 tested62921))))) (pair (pair (pair (pair tested62922 (pair tested62923 tested62924)) (pair tested62925 (pair tested62926 tested62927))) (pair (pair tested62929 (pair tested62930 tested62932)) (pair (pair tested62933 tested62934) (pair tested62935 tested62936)))) (pair (pair (pair tested62937 (pair tested62938 tested62939)) (pair (pair tested62940 tested62941) (pair tested62943 tested62944))) (pair (pair tested62945 (pair tested62946 tested62947)) (pair (pair tested62950 tested62951) (pair tested62952 tested62953))))))))

end A366724.Junco
#print axioms A366724.Junco.page62681
