import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at23754 : job kept 23754 = true := by decide +kernel
theorem tested23754 : Done 23754 23755 := one at23754
theorem at23755 : job kept 23755 = true := by decide +kernel
theorem tested23755 : Done 23755 23756 := one at23755
theorem at23756 : job kept 23756 = true := by decide +kernel
theorem tested23756 : Done 23756 23757 := one at23756
theorem at23757 : job kept 23757 = true := by decide +kernel
theorem tested23757 : Done 23757 23758 := one at23757
theorem at23758 : job kept 23758 = true := by decide +kernel
theorem tested23758 : Done 23758 23759 := one at23758
theorem at23759 : job kept 23759 = true := by decide +kernel
theorem tested23759 : Done 23759 23760 := one at23759
theorem at23760p0 : part 23760 0 = true := by decide +kernel
theorem at23760p1 : part 23760 1 = true := by decide +kernel
theorem at23760p2 : part 23760 2 = true := by decide +kernel
theorem at23760p3 : part 23760 3 = true := by decide +kernel
theorem tested23760 : Done 23760 23761 := one (join at23760p0 at23760p1 at23760p2 at23760p3)
theorem at23761p0 : part 23761 0 = true := by decide +kernel
theorem at23761p1 : part 23761 1 = true := by decide +kernel
theorem at23761p2 : part 23761 2 = true := by decide +kernel
theorem at23761p3 : part 23761 3 = true := by decide +kernel
theorem tested23761 : Done 23761 23762 := one (join at23761p0 at23761p1 at23761p2 at23761p3)
theorem at23762 : batch kept 23762 2 = true := by decide +kernel
theorem tested23762 : Done 23762 23764 := lane at23762
theorem at23764p0 : part 23764 0 = true := by decide +kernel
theorem at23764p1 : part 23764 1 = true := by decide +kernel
theorem at23764p2 : part 23764 2 = true := by decide +kernel
theorem at23764p3 : part 23764 3 = true := by decide +kernel
theorem tested23764 : Done 23764 23765 := one (join at23764p0 at23764p1 at23764p2 at23764p3)
theorem at23765 : job kept 23765 = true := by decide +kernel
theorem tested23765 : Done 23765 23766 := one at23765
theorem at23766p0 : part 23766 0 = true := by decide +kernel
theorem at23766p1 : part 23766 1 = true := by decide +kernel
theorem at23766p2 : part 23766 2 = true := by decide +kernel
theorem at23766p3 : part 23766 3 = true := by decide +kernel
theorem tested23766 : Done 23766 23767 := one (join at23766p0 at23766p1 at23766p2 at23766p3)
theorem at23767 : job kept 23767 = true := by decide +kernel
theorem tested23767 : Done 23767 23768 := one at23767
theorem at23768 : job kept 23768 = true := by decide +kernel
theorem tested23768 : Done 23768 23769 := one at23768
theorem at23769p0 : part 23769 0 = true := by decide +kernel
theorem at23769p1 : part 23769 1 = true := by decide +kernel
theorem at23769p2 : part 23769 2 = true := by decide +kernel
theorem at23769p3 : part 23769 3 = true := by decide +kernel
theorem tested23769 : Done 23769 23770 := one (join at23769p0 at23769p1 at23769p2 at23769p3)
theorem at23770 : job kept 23770 = true := by decide +kernel
theorem tested23770 : Done 23770 23771 := one at23770
theorem at23771 : job kept 23771 = true := by decide +kernel
theorem tested23771 : Done 23771 23772 := one at23771
theorem at23772 : job kept 23772 = true := by decide +kernel
theorem tested23772 : Done 23772 23773 := one at23772
theorem at23773 : job kept 23773 = true := by decide +kernel
theorem tested23773 : Done 23773 23774 := one at23773
theorem at23774 : job kept 23774 = true := by decide +kernel
theorem tested23774 : Done 23774 23775 := one at23774
theorem at23775 : job kept 23775 = true := by decide +kernel
theorem tested23775 : Done 23775 23776 := one at23775
theorem at23776p0 : part 23776 0 = true := by decide +kernel
theorem at23776p1 : part 23776 1 = true := by decide +kernel
theorem at23776p2 : part 23776 2 = true := by decide +kernel
theorem at23776p3 : part 23776 3 = true := by decide +kernel
theorem tested23776 : Done 23776 23777 := one (join at23776p0 at23776p1 at23776p2 at23776p3)
theorem at23777 : job kept 23777 = true := by decide +kernel
theorem tested23777 : Done 23777 23778 := one at23777
theorem at23778 : job kept 23778 = true := by decide +kernel
theorem tested23778 : Done 23778 23779 := one at23778
theorem at23779 : job kept 23779 = true := by decide +kernel
theorem tested23779 : Done 23779 23780 := one at23779
theorem at23780 : job kept 23780 = true := by decide +kernel
theorem tested23780 : Done 23780 23781 := one at23780
theorem at23781 : job kept 23781 = true := by decide +kernel
theorem tested23781 : Done 23781 23782 := one at23781
theorem at23782 : job kept 23782 = true := by decide +kernel
theorem tested23782 : Done 23782 23783 := one at23782
theorem at23783 : job kept 23783 = true := by decide +kernel
theorem tested23783 : Done 23783 23784 := one at23783
theorem at23784p0 : part 23784 0 = true := by decide +kernel
theorem at23784p1 : part 23784 1 = true := by decide +kernel
theorem at23784p2 : part 23784 2 = true := by decide +kernel
theorem at23784p3 : part 23784 3 = true := by decide +kernel
theorem tested23784 : Done 23784 23785 := one (join at23784p0 at23784p1 at23784p2 at23784p3)
theorem at23785p0 : part 23785 0 = true := by decide +kernel
theorem at23785p1 : part 23785 1 = true := by decide +kernel
theorem at23785p2 : part 23785 2 = true := by decide +kernel
theorem at23785p3 : part 23785 3 = true := by decide +kernel
theorem tested23785 : Done 23785 23786 := one (join at23785p0 at23785p1 at23785p2 at23785p3)
theorem at23786 : batch kept 23786 2 = true := by decide +kernel
theorem tested23786 : Done 23786 23788 := lane at23786
theorem at23788p0 : part 23788 0 = true := by decide +kernel
theorem at23788p1 : part 23788 1 = true := by decide +kernel
theorem at23788p2 : part 23788 2 = true := by decide +kernel
theorem at23788p3 : part 23788 3 = true := by decide +kernel
theorem tested23788 : Done 23788 23789 := one (join at23788p0 at23788p1 at23788p2 at23788p3)
theorem at23789 : job kept 23789 = true := by decide +kernel
theorem tested23789 : Done 23789 23790 := one at23789
theorem at23790 : job kept 23790 = true := by decide +kernel
theorem tested23790 : Done 23790 23791 := one at23790
theorem at23791 : job kept 23791 = true := by decide +kernel
theorem tested23791 : Done 23791 23792 := one at23791
theorem at23792 : job kept 23792 = true := by decide +kernel
theorem tested23792 : Done 23792 23793 := one at23792
theorem at23793 : job kept 23793 = true := by decide +kernel
theorem tested23793 : Done 23793 23794 := one at23793
theorem at23794p0 : part 23794 0 = true := by decide +kernel
theorem at23794p1 : part 23794 1 = true := by decide +kernel
theorem at23794p2 : part 23794 2 = true := by decide +kernel
theorem at23794p3 : part 23794 3 = true := by decide +kernel
theorem tested23794 : Done 23794 23795 := one (join at23794p0 at23794p1 at23794p2 at23794p3)
theorem at23795 : job kept 23795 = true := by decide +kernel
theorem tested23795 : Done 23795 23796 := one at23795
theorem at23796p0 : part 23796 0 = true := by decide +kernel
theorem at23796p1 : part 23796 1 = true := by decide +kernel
theorem at23796p2 : part 23796 2 = true := by decide +kernel
theorem at23796p3 : part 23796 3 = true := by decide +kernel
theorem tested23796 : Done 23796 23797 := one (join at23796p0 at23796p1 at23796p2 at23796p3)
theorem at23797 : batch kept 23797 2 = true := by decide +kernel
theorem tested23797 : Done 23797 23799 := lane at23797
theorem at23799 : job kept 23799 = true := by decide +kernel
theorem tested23799 : Done 23799 23800 := one at23799
theorem at23800p0 : part 23800 0 = true := by decide +kernel
theorem at23800p1 : part 23800 1 = true := by decide +kernel
theorem at23800p2 : part 23800 2 = true := by decide +kernel
theorem at23800p3 : part 23800 3 = true := by decide +kernel
theorem tested23800 : Done 23800 23801 := one (join at23800p0 at23800p1 at23800p2 at23800p3)
theorem at23801 : job kept 23801 = true := by decide +kernel
theorem tested23801 : Done 23801 23802 := one at23801
theorem at23802 : job kept 23802 = true := by decide +kernel
theorem tested23802 : Done 23802 23803 := one at23802
theorem at23803 : job kept 23803 = true := by decide +kernel
theorem tested23803 : Done 23803 23804 := one at23803
theorem at23804 : job kept 23804 = true := by decide +kernel
theorem tested23804 : Done 23804 23805 := one at23804
theorem at23805 : job kept 23805 = true := by decide +kernel
theorem tested23805 : Done 23805 23806 := one at23805
theorem at23806p0 : part 23806 0 = true := by decide +kernel
theorem at23806p1 : part 23806 1 = true := by decide +kernel
theorem at23806p2 : part 23806 2 = true := by decide +kernel
theorem at23806p3 : part 23806 3 = true := by decide +kernel
theorem tested23806 : Done 23806 23807 := one (join at23806p0 at23806p1 at23806p2 at23806p3)
theorem at23807 : job kept 23807 = true := by decide +kernel
theorem tested23807 : Done 23807 23808 := one at23807
theorem at23808 : job kept 23808 = true := by decide +kernel
theorem tested23808 : Done 23808 23809 := one at23808
theorem at23809p0 : part 23809 0 = true := by decide +kernel
theorem at23809p1 : part 23809 1 = true := by decide +kernel
theorem at23809p2 : part 23809 2 = true := by decide +kernel
theorem at23809p3 : part 23809 3 = true := by decide +kernel
theorem tested23809 : Done 23809 23810 := one (join at23809p0 at23809p1 at23809p2 at23809p3)
theorem at23810 : job kept 23810 = true := by decide +kernel
theorem tested23810 : Done 23810 23811 := one at23810
theorem at23811 : job kept 23811 = true := by decide +kernel
theorem tested23811 : Done 23811 23812 := one at23811
theorem at23812p0 : part 23812 0 = true := by decide +kernel
theorem at23812p1 : part 23812 1 = true := by decide +kernel
theorem at23812p2 : part 23812 2 = true := by decide +kernel
theorem at23812p3 : part 23812 3 = true := by decide +kernel
theorem tested23812 : Done 23812 23813 := one (join at23812p0 at23812p1 at23812p2 at23812p3)
theorem at23813 : job kept 23813 = true := by decide +kernel
theorem tested23813 : Done 23813 23814 := one at23813
theorem at23814 : job kept 23814 = true := by decide +kernel
theorem tested23814 : Done 23814 23815 := one at23814
theorem at23815 : job kept 23815 = true := by decide +kernel
theorem tested23815 : Done 23815 23816 := one at23815
theorem at23816 : job kept 23816 = true := by decide +kernel
theorem tested23816 : Done 23816 23817 := one at23816
theorem at23817 : job kept 23817 = true := by decide +kernel
theorem tested23817 : Done 23817 23818 := one at23817
theorem at23818 : job kept 23818 = true := by decide +kernel
theorem tested23818 : Done 23818 23819 := one at23818
theorem at23819 : job kept 23819 = true := by decide +kernel
theorem tested23819 : Done 23819 23820 := one at23819
theorem at23820p0 : part 23820 0 = true := by decide +kernel
theorem at23820p1 : part 23820 1 = true := by decide +kernel
theorem at23820p2 : part 23820 2 = true := by decide +kernel
theorem at23820p3 : part 23820 3 = true := by decide +kernel
theorem tested23820 : Done 23820 23821 := one (join at23820p0 at23820p1 at23820p2 at23820p3)
theorem at23821 : job kept 23821 = true := by decide +kernel
theorem tested23821 : Done 23821 23822 := one at23821
theorem at23822 : batch kept 23822 2 = true := by decide +kernel
theorem tested23822 : Done 23822 23824 := lane at23822
theorem at23824p0 : part 23824 0 = true := by decide +kernel
theorem at23824p1 : part 23824 1 = true := by decide +kernel
theorem at23824p2 : part 23824 2 = true := by decide +kernel
theorem at23824p3 : part 23824 3 = true := by decide +kernel
theorem tested23824 : Done 23824 23825 := one (join at23824p0 at23824p1 at23824p2 at23824p3)
theorem at23825 : job kept 23825 = true := by decide +kernel
theorem tested23825 : Done 23825 23826 := one at23825
theorem at23826 : job kept 23826 = true := by decide +kernel
theorem tested23826 : Done 23826 23827 := one at23826
theorem at23827 : job kept 23827 = true := by decide +kernel
theorem tested23827 : Done 23827 23828 := one at23827
theorem at23828 : job kept 23828 = true := by decide +kernel
theorem tested23828 : Done 23828 23829 := one at23828
theorem at23829 : job kept 23829 = true := by decide +kernel
theorem tested23829 : Done 23829 23830 := one at23829
theorem at23830p0 : part 23830 0 = true := by decide +kernel
theorem at23830p1 : part 23830 1 = true := by decide +kernel
theorem at23830p2 : part 23830 2 = true := by decide +kernel
theorem at23830p3 : part 23830 3 = true := by decide +kernel
theorem tested23830 : Done 23830 23831 := one (join at23830p0 at23830p1 at23830p2 at23830p3)
theorem at23831 : job kept 23831 = true := by decide +kernel
theorem tested23831 : Done 23831 23832 := one at23831
theorem at23832 : job kept 23832 = true := by decide +kernel
theorem tested23832 : Done 23832 23833 := one at23832
theorem at23833p0 : part 23833 0 = true := by decide +kernel
theorem at23833p1 : part 23833 1 = true := by decide +kernel
theorem at23833p2 : part 23833 2 = true := by decide +kernel
theorem at23833p3 : part 23833 3 = true := by decide +kernel
theorem tested23833 : Done 23833 23834 := one (join at23833p0 at23833p1 at23833p2 at23833p3)
theorem at23834 : job kept 23834 = true := by decide +kernel
theorem tested23834 : Done 23834 23835 := one at23834
theorem at23835 : job kept 23835 = true := by decide +kernel
theorem tested23835 : Done 23835 23836 := one at23835
theorem at23836p0 : part 23836 0 = true := by decide +kernel
theorem at23836p1 : part 23836 1 = true := by decide +kernel
theorem at23836p2 : part 23836 2 = true := by decide +kernel
theorem at23836p3 : part 23836 3 = true := by decide +kernel
theorem tested23836 : Done 23836 23837 := one (join at23836p0 at23836p1 at23836p2 at23836p3)
theorem at23837 : batch kept 23837 2 = true := by decide +kernel
theorem tested23837 : Done 23837 23839 := lane at23837
theorem at23839 : job kept 23839 = true := by decide +kernel
theorem tested23839 : Done 23839 23840 := one at23839
theorem at23840 : job kept 23840 = true := by decide +kernel
theorem tested23840 : Done 23840 23841 := one at23840
theorem at23841p0 : part 23841 0 = true := by decide +kernel
theorem at23841p1 : part 23841 1 = true := by decide +kernel
theorem at23841p2 : part 23841 2 = true := by decide +kernel
theorem at23841p3 : part 23841 3 = true := by decide +kernel
theorem tested23841 : Done 23841 23842 := one (join at23841p0 at23841p1 at23841p2 at23841p3)
theorem at23842 : job kept 23842 = true := by decide +kernel
theorem tested23842 : Done 23842 23843 := one at23842
theorem at23843 : job kept 23843 = true := by decide +kernel
theorem tested23843 : Done 23843 23844 := one at23843
theorem at23844p0 : part 23844 0 = true := by decide +kernel
theorem at23844p1 : part 23844 1 = true := by decide +kernel
theorem at23844p2 : part 23844 2 = true := by decide +kernel
theorem at23844p3 : part 23844 3 = true := by decide +kernel
theorem tested23844 : Done 23844 23845 := one (join at23844p0 at23844p1 at23844p2 at23844p3)
theorem at23845 : job kept 23845 = true := by decide +kernel
theorem tested23845 : Done 23845 23846 := one at23845
theorem at23846 : batch kept 23846 2 = true := by decide +kernel
theorem tested23846 : Done 23846 23848 := lane at23846
theorem at23848p0 : part 23848 0 = true := by decide +kernel
theorem at23848p1 : part 23848 1 = true := by decide +kernel
theorem at23848p2 : part 23848 2 = true := by decide +kernel
theorem at23848p3 : part 23848 3 = true := by decide +kernel
theorem tested23848 : Done 23848 23849 := one (join at23848p0 at23848p1 at23848p2 at23848p3)
theorem at23849 : job kept 23849 = true := by decide +kernel
theorem tested23849 : Done 23849 23850 := one at23849
theorem at23850 : job kept 23850 = true := by decide +kernel
theorem tested23850 : Done 23850 23851 := one at23850
theorem at23851 : job kept 23851 = true := by decide +kernel
theorem tested23851 : Done 23851 23852 := one at23851
theorem at23852 : batch kept 23852 2 = true := by decide +kernel
theorem tested23852 : Done 23852 23854 := lane at23852
theorem at23854p0 : part 23854 0 = true := by decide +kernel
theorem at23854p1 : part 23854 1 = true := by decide +kernel
theorem at23854p2 : part 23854 2 = true := by decide +kernel
theorem at23854p3 : part 23854 3 = true := by decide +kernel
theorem tested23854 : Done 23854 23855 := one (join at23854p0 at23854p1 at23854p2 at23854p3)
theorem at23855 : job kept 23855 = true := by decide +kernel
theorem tested23855 : Done 23855 23856 := one at23855
theorem at23856p0 : part 23856 0 = true := by decide +kernel
theorem at23856p1 : part 23856 1 = true := by decide +kernel
theorem at23856p2 : part 23856 2 = true := by decide +kernel
theorem at23856p3 : part 23856 3 = true := by decide +kernel
theorem tested23856 : Done 23856 23857 := one (join at23856p0 at23856p1 at23856p2 at23856p3)
theorem at23857p0 : part 23857 0 = true := by decide +kernel
theorem at23857p1 : part 23857 1 = true := by decide +kernel
theorem at23857p2 : part 23857 2 = true := by decide +kernel
theorem at23857p3 : part 23857 3 = true := by decide +kernel
theorem tested23857 : Done 23857 23858 := one (join at23857p0 at23857p1 at23857p2 at23857p3)
theorem at23858 : batch kept 23858 2 = true := by decide +kernel
theorem tested23858 : Done 23858 23860 := lane at23858
theorem at23860p0 : part 23860 0 = true := by decide +kernel
theorem at23860p1 : part 23860 1 = true := by decide +kernel
theorem at23860p2 : part 23860 2 = true := by decide +kernel
theorem at23860p3 : part 23860 3 = true := by decide +kernel
theorem tested23860 : Done 23860 23861 := one (join at23860p0 at23860p1 at23860p2 at23860p3)
theorem at23861 : job kept 23861 = true := by decide +kernel
theorem tested23861 : Done 23861 23862 := one at23861
theorem at23862 : job kept 23862 = true := by decide +kernel
theorem tested23862 : Done 23862 23863 := one at23862
theorem at23863 : job kept 23863 = true := by decide +kernel
theorem tested23863 : Done 23863 23864 := one at23863
theorem at23864 : job kept 23864 = true := by decide +kernel
theorem tested23864 : Done 23864 23865 := one at23864
theorem at23865p0 : part 23865 0 = true := by decide +kernel
theorem at23865p1 : part 23865 1 = true := by decide +kernel
theorem at23865p2 : part 23865 2 = true := by decide +kernel
theorem at23865p3 : part 23865 3 = true := by decide +kernel
theorem tested23865 : Done 23865 23866 := one (join at23865p0 at23865p1 at23865p2 at23865p3)
theorem at23866p0 : part 23866 0 = true := by decide +kernel
theorem at23866p1 : part 23866 1 = true := by decide +kernel
theorem at23866p2 : part 23866 2 = true := by decide +kernel
theorem at23866p3 : part 23866 3 = true := by decide +kernel
theorem tested23866 : Done 23866 23867 := one (join at23866p0 at23866p1 at23866p2 at23866p3)
theorem at23867 : job kept 23867 = true := by decide +kernel
theorem tested23867 : Done 23867 23868 := one at23867
theorem at23868 : job kept 23868 = true := by decide +kernel
theorem tested23868 : Done 23868 23869 := one at23868
theorem at23869 : job kept 23869 = true := by decide +kernel
theorem tested23869 : Done 23869 23870 := one at23869
theorem at23870 : job kept 23870 = true := by decide +kernel
theorem tested23870 : Done 23870 23871 := one at23870
theorem at23871 : job kept 23871 = true := by decide +kernel
theorem tested23871 : Done 23871 23872 := one at23871
theorem at23872p0 : part 23872 0 = true := by decide +kernel
theorem at23872p1 : part 23872 1 = true := by decide +kernel
theorem at23872p2 : part 23872 2 = true := by decide +kernel
theorem at23872p3 : part 23872 3 = true := by decide +kernel
theorem tested23872 : Done 23872 23873 := one (join at23872p0 at23872p1 at23872p2 at23872p3)
theorem at23873 : job kept 23873 = true := by decide +kernel
theorem tested23873 : Done 23873 23874 := one at23873
theorem at23874 : job kept 23874 = true := by decide +kernel
theorem tested23874 : Done 23874 23875 := one at23874
theorem at23875 : job kept 23875 = true := by decide +kernel
theorem tested23875 : Done 23875 23876 := one at23875
theorem at23876 : job kept 23876 = true := by decide +kernel
theorem tested23876 : Done 23876 23877 := one at23876
theorem at23877 : job kept 23877 = true := by decide +kernel
theorem tested23877 : Done 23877 23878 := one at23877
theorem at23878 : job kept 23878 = true := by decide +kernel
theorem tested23878 : Done 23878 23879 := one at23878
theorem at23879 : job kept 23879 = true := by decide +kernel
theorem tested23879 : Done 23879 23880 := one at23879
theorem at23880 : job kept 23880 = true := by decide +kernel
theorem tested23880 : Done 23880 23881 := one at23880
theorem at23881p0 : part 23881 0 = true := by decide +kernel
theorem at23881p1 : part 23881 1 = true := by decide +kernel
theorem at23881p2 : part 23881 2 = true := by decide +kernel
theorem at23881p3 : part 23881 3 = true := by decide +kernel
theorem tested23881 : Done 23881 23882 := one (join at23881p0 at23881p1 at23881p2 at23881p3)
theorem at23882 : batch kept 23882 2 = true := by decide +kernel
theorem tested23882 : Done 23882 23884 := lane at23882
theorem at23884p0 : part 23884 0 = true := by decide +kernel
theorem at23884p1 : part 23884 1 = true := by decide +kernel
theorem at23884p2 : part 23884 2 = true := by decide +kernel
theorem at23884p3 : part 23884 3 = true := by decide +kernel
theorem tested23884 : Done 23884 23885 := one (join at23884p0 at23884p1 at23884p2 at23884p3)
theorem at23885 : job kept 23885 = true := by decide +kernel
theorem tested23885 : Done 23885 23886 := one at23885
theorem at23886 : job kept 23886 = true := by decide +kernel
theorem tested23886 : Done 23886 23887 := one at23886
theorem at23887 : batch kept 23887 2 = true := by decide +kernel
theorem tested23887 : Done 23887 23889 := lane at23887
theorem at23889p0 : part 23889 0 = true := by decide +kernel
theorem at23889p1 : part 23889 1 = true := by decide +kernel
theorem at23889p2 : part 23889 2 = true := by decide +kernel
theorem at23889p3 : part 23889 3 = true := by decide +kernel
theorem tested23889 : Done 23889 23890 := one (join at23889p0 at23889p1 at23889p2 at23889p3)
theorem at23890p0 : part 23890 0 = true := by decide +kernel
theorem at23890p1 : part 23890 1 = true := by decide +kernel
theorem at23890p2 : part 23890 2 = true := by decide +kernel
theorem at23890p3 : part 23890 3 = true := by decide +kernel
theorem tested23890 : Done 23890 23891 := one (join at23890p0 at23890p1 at23890p2 at23890p3)
theorem at23891 : job kept 23891 = true := by decide +kernel
theorem tested23891 : Done 23891 23892 := one at23891
theorem at23892p0 : part 23892 0 = true := by decide +kernel
theorem at23892p1 : part 23892 1 = true := by decide +kernel
theorem at23892p2 : part 23892 2 = true := by decide +kernel
theorem at23892p3 : part 23892 3 = true := by decide +kernel
theorem tested23892 : Done 23892 23893 := one (join at23892p0 at23892p1 at23892p2 at23892p3)
theorem at23893 : job kept 23893 = true := by decide +kernel
theorem tested23893 : Done 23893 23894 := one at23893
theorem at23894 : batch kept 23894 2 = true := by decide +kernel
theorem tested23894 : Done 23894 23896 := lane at23894
theorem at23896p0 : part 23896 0 = true := by decide +kernel
theorem at23896p1 : part 23896 1 = true := by decide +kernel
theorem at23896p2 : part 23896 2 = true := by decide +kernel
theorem at23896p3 : part 23896 3 = true := by decide +kernel
theorem tested23896 : Done 23896 23897 := one (join at23896p0 at23896p1 at23896p2 at23896p3)
theorem at23897 : job kept 23897 = true := by decide +kernel
theorem tested23897 : Done 23897 23898 := one at23897
theorem at23898 : job kept 23898 = true := by decide +kernel
theorem tested23898 : Done 23898 23899 := one at23898
theorem at23899 : job kept 23899 = true := by decide +kernel
theorem tested23899 : Done 23899 23900 := one at23899
theorem at23900 : job kept 23900 = true := by decide +kernel
theorem tested23900 : Done 23900 23901 := one at23900
theorem at23901 : job kept 23901 = true := by decide +kernel
theorem tested23901 : Done 23901 23902 := one at23901
theorem at23902 : job kept 23902 = true := by decide +kernel
theorem tested23902 : Done 23902 23903 := one at23902
theorem at23903 : job kept 23903 = true := by decide +kernel
theorem tested23903 : Done 23903 23904 := one at23903
theorem at23904p0 : part 23904 0 = true := by decide +kernel
theorem at23904p1 : part 23904 1 = true := by decide +kernel
theorem at23904p2 : part 23904 2 = true := by decide +kernel
theorem at23904p3 : part 23904 3 = true := by decide +kernel
theorem tested23904 : Done 23904 23905 := one (join at23904p0 at23904p1 at23904p2 at23904p3)
theorem at23905p0 : part 23905 0 = true := by decide +kernel
theorem at23905p1 : part 23905 1 = true := by decide +kernel
theorem at23905p2 : part 23905 2 = true := by decide +kernel
theorem at23905p3 : part 23905 3 = true := by decide +kernel
theorem tested23905 : Done 23905 23906 := one (join at23905p0 at23905p1 at23905p2 at23905p3)
theorem at23906 : job kept 23906 = true := by decide +kernel
theorem tested23906 : Done 23906 23907 := one at23906
theorem at23907 : job kept 23907 = true := by decide +kernel
theorem tested23907 : Done 23907 23908 := one at23907
theorem at23908p0 : part 23908 0 = true := by decide +kernel
theorem at23908p1 : part 23908 1 = true := by decide +kernel
theorem at23908p2 : part 23908 2 = true := by decide +kernel
theorem at23908p3 : part 23908 3 = true := by decide +kernel
theorem tested23908 : Done 23908 23909 := one (join at23908p0 at23908p1 at23908p2 at23908p3)
theorem at23909 : job kept 23909 = true := by decide +kernel
theorem tested23909 : Done 23909 23910 := one at23909
theorem at23910 : job kept 23910 = true := by decide +kernel
theorem tested23910 : Done 23910 23911 := one at23910
theorem at23911 : job kept 23911 = true := by decide +kernel
theorem tested23911 : Done 23911 23912 := one at23911
theorem at23912 : job kept 23912 = true := by decide +kernel
theorem tested23912 : Done 23912 23913 := one at23912
theorem at23913p0 : part 23913 0 = true := by decide +kernel
theorem at23913p1 : part 23913 1 = true := by decide +kernel
theorem at23913p2 : part 23913 2 = true := by decide +kernel
theorem at23913p3 : part 23913 3 = true := by decide +kernel
theorem tested23913 : Done 23913 23914 := one (join at23913p0 at23913p1 at23913p2 at23913p3)
theorem at23914p0 : part 23914 0 = true := by decide +kernel
theorem at23914p1 : part 23914 1 = true := by decide +kernel
theorem at23914p2 : part 23914 2 = true := by decide +kernel
theorem at23914p3 : part 23914 3 = true := by decide +kernel
theorem tested23914 : Done 23914 23915 := one (join at23914p0 at23914p1 at23914p2 at23914p3)
theorem at23915 : job kept 23915 = true := by decide +kernel
theorem tested23915 : Done 23915 23916 := one at23915
theorem at23916 : job kept 23916 = true := by decide +kernel
theorem tested23916 : Done 23916 23917 := one at23916
theorem at23917 : batch kept 23917 2 = true := by decide +kernel
theorem tested23917 : Done 23917 23919 := lane at23917
theorem at23919 : job kept 23919 = true := by decide +kernel
theorem tested23919 : Done 23919 23920 := one at23919
theorem at23920p0 : part 23920 0 = true := by decide +kernel
theorem at23920p1 : part 23920 1 = true := by decide +kernel
theorem at23920p2 : part 23920 2 = true := by decide +kernel
theorem at23920p3 : part 23920 3 = true := by decide +kernel
theorem tested23920 : Done 23920 23921 := one (join at23920p0 at23920p1 at23920p2 at23920p3)
theorem at23921 : job kept 23921 = true := by decide +kernel
theorem tested23921 : Done 23921 23922 := one at23921
theorem at23922 : job kept 23922 = true := by decide +kernel
theorem tested23922 : Done 23922 23923 := one at23922
theorem at23923 : job kept 23923 = true := by decide +kernel
theorem tested23923 : Done 23923 23924 := one at23923
theorem at23924 : job kept 23924 = true := by decide +kernel
theorem tested23924 : Done 23924 23925 := one at23924
theorem at23925 : job kept 23925 = true := by decide +kernel
theorem tested23925 : Done 23925 23926 := one at23925
theorem at23926p0 : part 23926 0 = true := by decide +kernel
theorem at23926p1 : part 23926 1 = true := by decide +kernel
theorem at23926p2 : part 23926 2 = true := by decide +kernel
theorem at23926p3 : part 23926 3 = true := by decide +kernel
theorem tested23926 : Done 23926 23927 := one (join at23926p0 at23926p1 at23926p2 at23926p3)

theorem page23754 : Done 23754 23927 :=
  (pair (pair (pair (pair (pair (pair (pair tested23754 tested23755) (pair tested23756 (pair tested23757 tested23758))) (pair (pair tested23759 tested23760) (pair tested23761 (pair tested23762 tested23764)))) (pair (pair (pair tested23765 tested23766) (pair tested23767 (pair tested23768 tested23769))) (pair (pair tested23770 tested23771) (pair tested23772 (pair tested23773 tested23774))))) (pair (pair (pair (pair tested23775 tested23776) (pair tested23777 (pair tested23778 tested23779))) (pair (pair tested23780 tested23781) (pair tested23782 (pair tested23783 tested23784)))) (pair (pair (pair tested23785 tested23786) (pair tested23788 (pair tested23789 tested23790))) (pair (pair tested23791 tested23792) (pair tested23793 (pair tested23794 tested23795)))))) (pair (pair (pair (pair (pair tested23796 tested23797) (pair tested23799 (pair tested23800 tested23801))) (pair (pair tested23802 tested23803) (pair tested23804 (pair tested23805 tested23806)))) (pair (pair (pair tested23807 tested23808) (pair tested23809 (pair tested23810 tested23811))) (pair (pair tested23812 tested23813) (pair tested23814 (pair tested23815 tested23816))))) (pair (pair (pair (pair tested23817 tested23818) (pair tested23819 (pair tested23820 tested23821))) (pair (pair tested23822 tested23824) (pair tested23825 (pair tested23826 tested23827)))) (pair (pair (pair tested23828 tested23829) (pair tested23830 (pair tested23831 tested23832))) (pair (pair tested23833 tested23834) (pair tested23835 (pair tested23836 tested23837))))))) (pair (pair (pair (pair (pair (pair tested23839 tested23840) (pair tested23841 (pair tested23842 tested23843))) (pair (pair tested23844 tested23845) (pair tested23846 (pair tested23848 tested23849)))) (pair (pair (pair tested23850 tested23851) (pair tested23852 (pair tested23854 tested23855))) (pair (pair tested23856 tested23857) (pair tested23858 (pair tested23860 tested23861))))) (pair (pair (pair (pair tested23862 tested23863) (pair tested23864 (pair tested23865 tested23866))) (pair (pair tested23867 tested23868) (pair tested23869 (pair tested23870 tested23871)))) (pair (pair (pair tested23872 tested23873) (pair tested23874 (pair tested23875 tested23876))) (pair (pair tested23877 tested23878) (pair tested23879 (pair tested23880 tested23881)))))) (pair (pair (pair (pair (pair tested23882 tested23884) (pair tested23885 (pair tested23886 tested23887))) (pair (pair tested23889 tested23890) (pair tested23891 (pair tested23892 tested23893)))) (pair (pair (pair tested23894 tested23896) (pair tested23897 (pair tested23898 tested23899))) (pair (pair tested23900 tested23901) (pair tested23902 (pair tested23903 tested23904))))) (pair (pair (pair (pair tested23905 tested23906) (pair tested23907 (pair tested23908 tested23909))) (pair (pair tested23910 tested23911) (pair tested23912 (pair tested23913 tested23914)))) (pair (pair (pair tested23915 tested23916) (pair tested23917 (pair tested23919 tested23920))) (pair (pair tested23921 (pair tested23922 tested23923)) (pair tested23924 (pair tested23925 tested23926))))))))

end A366724.Junco
#print axioms A366724.Junco.page23754
