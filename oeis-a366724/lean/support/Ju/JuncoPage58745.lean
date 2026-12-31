import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at58745 : job kept 58745 = true := by decide +kernel
theorem tested58745 : Done 58745 58746 := one at58745
theorem at58746 : job kept 58746 = true := by decide +kernel
theorem tested58746 : Done 58746 58747 := one at58746
theorem at58747 : batch kept 58747 2 = true := by decide +kernel
theorem tested58747 : Done 58747 58749 := lane at58747
theorem at58749 : job kept 58749 = true := by decide +kernel
theorem tested58749 : Done 58749 58750 := one at58749
theorem at58750 : job kept 58750 = true := by decide +kernel
theorem tested58750 : Done 58750 58751 := one at58750
theorem at58751 : job kept 58751 = true := by decide +kernel
theorem tested58751 : Done 58751 58752 := one at58751
theorem at58752 : job kept 58752 = true := by decide +kernel
theorem tested58752 : Done 58752 58753 := one at58752
theorem at58753p0 : part 58753 0 = true := by decide +kernel
theorem at58753p1 : part 58753 1 = true := by decide +kernel
theorem at58753p2 : part 58753 2 = true := by decide +kernel
theorem at58753p3 : part 58753 3 = true := by decide +kernel
theorem tested58753 : Done 58753 58754 := one (join at58753p0 at58753p1 at58753p2 at58753p3)
theorem at58754 : batch kept 58754 2 = true := by decide +kernel
theorem tested58754 : Done 58754 58756 := lane at58754
theorem at58756p0 : part 58756 0 = true := by decide +kernel
theorem at58756p1 : part 58756 1 = true := by decide +kernel
theorem at58756p2 : part 58756 2 = true := by decide +kernel
theorem at58756p3 : part 58756 3 = true := by decide +kernel
theorem tested58756 : Done 58756 58757 := one (join at58756p0 at58756p1 at58756p2 at58756p3)
theorem at58757 : batch kept 58757 2 = true := by decide +kernel
theorem tested58757 : Done 58757 58759 := lane at58757
theorem at58759 : job kept 58759 = true := by decide +kernel
theorem tested58759 : Done 58759 58760 := one at58759
theorem at58760 : job kept 58760 = true := by decide +kernel
theorem tested58760 : Done 58760 58761 := one at58760
theorem at58761 : job kept 58761 = true := by decide +kernel
theorem tested58761 : Done 58761 58762 := one at58761
theorem at58762 : batch kept 58762 2 = true := by decide +kernel
theorem tested58762 : Done 58762 58764 := lane at58762
theorem at58764 : job kept 58764 = true := by decide +kernel
theorem tested58764 : Done 58764 58765 := one at58764
theorem at58765 : job kept 58765 = true := by decide +kernel
theorem tested58765 : Done 58765 58766 := one at58765
theorem at58766 : batch kept 58766 2 = true := by decide +kernel
theorem tested58766 : Done 58766 58768 := lane at58766
theorem at58768 : job kept 58768 = true := by decide +kernel
theorem tested58768 : Done 58768 58769 := one at58768
theorem at58769 : job kept 58769 = true := by decide +kernel
theorem tested58769 : Done 58769 58770 := one at58769
theorem at58770 : job kept 58770 = true := by decide +kernel
theorem tested58770 : Done 58770 58771 := one at58770
theorem at58771 : job kept 58771 = true := by decide +kernel
theorem tested58771 : Done 58771 58772 := one at58771
theorem at58772 : batch kept 58772 2 = true := by decide +kernel
theorem tested58772 : Done 58772 58774 := lane at58772
theorem at58774p0 : part 58774 0 = true := by decide +kernel
theorem at58774p1 : part 58774 1 = true := by decide +kernel
theorem at58774p2 : part 58774 2 = true := by decide +kernel
theorem at58774p3 : part 58774 3 = true := by decide +kernel
theorem tested58774 : Done 58774 58775 := one (join at58774p0 at58774p1 at58774p2 at58774p3)
theorem at58775 : job kept 58775 = true := by decide +kernel
theorem tested58775 : Done 58775 58776 := one at58775
theorem at58776 : job kept 58776 = true := by decide +kernel
theorem tested58776 : Done 58776 58777 := one at58776
theorem at58777 : job kept 58777 = true := by decide +kernel
theorem tested58777 : Done 58777 58778 := one at58777
theorem at58778 : batch kept 58778 2 = true := by decide +kernel
theorem tested58778 : Done 58778 58780 := lane at58778
theorem at58780p0 : part 58780 0 = true := by decide +kernel
theorem at58780p1 : part 58780 1 = true := by decide +kernel
theorem at58780p2 : part 58780 2 = true := by decide +kernel
theorem at58780p3 : part 58780 3 = true := by decide +kernel
theorem tested58780 : Done 58780 58781 := one (join at58780p0 at58780p1 at58780p2 at58780p3)
theorem at58781 : batch kept 58781 2 = true := by decide +kernel
theorem tested58781 : Done 58781 58783 := lane at58781
theorem at58783 : batch kept 58783 2 = true := by decide +kernel
theorem tested58783 : Done 58783 58785 := lane at58783
theorem at58785p0 : part 58785 0 = true := by decide +kernel
theorem at58785p1 : part 58785 1 = true := by decide +kernel
theorem at58785p2 : part 58785 2 = true := by decide +kernel
theorem at58785p3 : part 58785 3 = true := by decide +kernel
theorem tested58785 : Done 58785 58786 := one (join at58785p0 at58785p1 at58785p2 at58785p3)
theorem at58786 : job kept 58786 = true := by decide +kernel
theorem tested58786 : Done 58786 58787 := one at58786
theorem at58787 : job kept 58787 = true := by decide +kernel
theorem tested58787 : Done 58787 58788 := one at58787
theorem at58788 : job kept 58788 = true := by decide +kernel
theorem tested58788 : Done 58788 58789 := one at58788
theorem at58789 : job kept 58789 = true := by decide +kernel
theorem tested58789 : Done 58789 58790 := one at58789
theorem at58790 : batch kept 58790 2 = true := by decide +kernel
theorem tested58790 : Done 58790 58792 := lane at58790
theorem at58792 : job kept 58792 = true := by decide +kernel
theorem tested58792 : Done 58792 58793 := one at58792
theorem at58793 : job kept 58793 = true := by decide +kernel
theorem tested58793 : Done 58793 58794 := one at58793
theorem at58794 : job kept 58794 = true := by decide +kernel
theorem tested58794 : Done 58794 58795 := one at58794
theorem at58795 : job kept 58795 = true := by decide +kernel
theorem tested58795 : Done 58795 58796 := one at58795
theorem at58796 : batch kept 58796 2 = true := by decide +kernel
theorem tested58796 : Done 58796 58798 := lane at58796
theorem at58798 : job kept 58798 = true := by decide +kernel
theorem tested58798 : Done 58798 58799 := one at58798
theorem at58799 : job kept 58799 = true := by decide +kernel
theorem tested58799 : Done 58799 58800 := one at58799
theorem at58800 : job kept 58800 = true := by decide +kernel
theorem tested58800 : Done 58800 58801 := one at58800
theorem at58801p0 : part 58801 0 = true := by decide +kernel
theorem at58801p1 : part 58801 1 = true := by decide +kernel
theorem at58801p2 : part 58801 2 = true := by decide +kernel
theorem at58801p3 : part 58801 3 = true := by decide +kernel
theorem tested58801 : Done 58801 58802 := one (join at58801p0 at58801p1 at58801p2 at58801p3)
theorem at58802 : batch kept 58802 2 = true := by decide +kernel
theorem tested58802 : Done 58802 58804 := lane at58802
theorem at58804p0 : part 58804 0 = true := by decide +kernel
theorem at58804p1 : part 58804 1 = true := by decide +kernel
theorem at58804p2 : part 58804 2 = true := by decide +kernel
theorem at58804p3 : part 58804 3 = true := by decide +kernel
theorem tested58804 : Done 58804 58805 := one (join at58804p0 at58804p1 at58804p2 at58804p3)
theorem at58805 : job kept 58805 = true := by decide +kernel
theorem tested58805 : Done 58805 58806 := one at58805
theorem at58806 : job kept 58806 = true := by decide +kernel
theorem tested58806 : Done 58806 58807 := one at58806
theorem at58807 : batch kept 58807 2 = true := by decide +kernel
theorem tested58807 : Done 58807 58809 := lane at58807
theorem at58809p0 : part 58809 0 = true := by decide +kernel
theorem at58809p1 : part 58809 1 = true := by decide +kernel
theorem at58809p2 : part 58809 2 = true := by decide +kernel
theorem at58809p3 : part 58809 3 = true := by decide +kernel
theorem tested58809 : Done 58809 58810 := one (join at58809p0 at58809p1 at58809p2 at58809p3)
theorem at58810 : job kept 58810 = true := by decide +kernel
theorem tested58810 : Done 58810 58811 := one at58810
theorem at58811 : batch kept 58811 2 = true := by decide +kernel
theorem tested58811 : Done 58811 58813 := lane at58811
theorem at58813 : batch kept 58813 2 = true := by decide +kernel
theorem tested58813 : Done 58813 58815 := lane at58813
theorem at58815 : job kept 58815 = true := by decide +kernel
theorem tested58815 : Done 58815 58816 := one at58815
theorem at58816p0 : part 58816 0 = true := by decide +kernel
theorem at58816p1 : part 58816 1 = true := by decide +kernel
theorem at58816p2 : part 58816 2 = true := by decide +kernel
theorem at58816p3 : part 58816 3 = true := by decide +kernel
theorem tested58816 : Done 58816 58817 := one (join at58816p0 at58816p1 at58816p2 at58816p3)
theorem at58817 : batch kept 58817 2 = true := by decide +kernel
theorem tested58817 : Done 58817 58819 := lane at58817
theorem at58819 : job kept 58819 = true := by decide +kernel
theorem tested58819 : Done 58819 58820 := one at58819
theorem at58820 : job kept 58820 = true := by decide +kernel
theorem tested58820 : Done 58820 58821 := one at58820
theorem at58821 : job kept 58821 = true := by decide +kernel
theorem tested58821 : Done 58821 58822 := one at58821
theorem at58822 : job kept 58822 = true := by decide +kernel
theorem tested58822 : Done 58822 58823 := one at58822
theorem at58823 : job kept 58823 = true := by decide +kernel
theorem tested58823 : Done 58823 58824 := one at58823
theorem at58824 : job kept 58824 = true := by decide +kernel
theorem tested58824 : Done 58824 58825 := one at58824
theorem at58825p0 : part 58825 0 = true := by decide +kernel
theorem at58825p1 : part 58825 1 = true := by decide +kernel
theorem at58825p2 : part 58825 2 = true := by decide +kernel
theorem at58825p3 : part 58825 3 = true := by decide +kernel
theorem tested58825 : Done 58825 58826 := one (join at58825p0 at58825p1 at58825p2 at58825p3)
theorem at58826 : batch kept 58826 2 = true := by decide +kernel
theorem tested58826 : Done 58826 58828 := lane at58826
theorem at58828 : job kept 58828 = true := by decide +kernel
theorem tested58828 : Done 58828 58829 := one at58828
theorem at58829 : job kept 58829 = true := by decide +kernel
theorem tested58829 : Done 58829 58830 := one at58829
theorem at58830 : job kept 58830 = true := by decide +kernel
theorem tested58830 : Done 58830 58831 := one at58830
theorem at58831 : job kept 58831 = true := by decide +kernel
theorem tested58831 : Done 58831 58832 := one at58831
theorem at58832 : job kept 58832 = true := by decide +kernel
theorem tested58832 : Done 58832 58833 := one at58832
theorem at58833 : job kept 58833 = true := by decide +kernel
theorem tested58833 : Done 58833 58834 := one at58833
theorem at58834p0 : part 58834 0 = true := by decide +kernel
theorem at58834p1 : part 58834 1 = true := by decide +kernel
theorem at58834p2 : part 58834 2 = true := by decide +kernel
theorem at58834p3 : part 58834 3 = true := by decide +kernel
theorem tested58834 : Done 58834 58835 := one (join at58834p0 at58834p1 at58834p2 at58834p3)
theorem at58835 : job kept 58835 = true := by decide +kernel
theorem tested58835 : Done 58835 58836 := one at58835
theorem at58836p0 : part 58836 0 = true := by decide +kernel
theorem at58836p1 : part 58836 1 = true := by decide +kernel
theorem at58836p2 : part 58836 2 = true := by decide +kernel
theorem at58836p3 : part 58836 3 = true := by decide +kernel
theorem tested58836 : Done 58836 58837 := one (join at58836p0 at58836p1 at58836p2 at58836p3)
theorem at58837 : batch kept 58837 2 = true := by decide +kernel
theorem tested58837 : Done 58837 58839 := lane at58837
theorem at58839 : job kept 58839 = true := by decide +kernel
theorem tested58839 : Done 58839 58840 := one at58839
theorem at58840 : job kept 58840 = true := by decide +kernel
theorem tested58840 : Done 58840 58841 := one at58840
theorem at58841 : job kept 58841 = true := by decide +kernel
theorem tested58841 : Done 58841 58842 := one at58841
theorem at58842 : job kept 58842 = true := by decide +kernel
theorem tested58842 : Done 58842 58843 := one at58842
theorem at58843 : job kept 58843 = true := by decide +kernel
theorem tested58843 : Done 58843 58844 := one at58843
theorem at58844 : batch kept 58844 2 = true := by decide +kernel
theorem tested58844 : Done 58844 58846 := lane at58844
theorem at58846 : job kept 58846 = true := by decide +kernel
theorem tested58846 : Done 58846 58847 := one at58846
theorem at58847 : job kept 58847 = true := by decide +kernel
theorem tested58847 : Done 58847 58848 := one at58847
theorem at58848 : job kept 58848 = true := by decide +kernel
theorem tested58848 : Done 58848 58849 := one at58848
theorem at58849p0 : part 58849 0 = true := by decide +kernel
theorem at58849p1 : part 58849 1 = true := by decide +kernel
theorem at58849p2 : part 58849 2 = true := by decide +kernel
theorem at58849p3 : part 58849 3 = true := by decide +kernel
theorem tested58849 : Done 58849 58850 := one (join at58849p0 at58849p1 at58849p2 at58849p3)
theorem at58850 : job kept 58850 = true := by decide +kernel
theorem tested58850 : Done 58850 58851 := one at58850
theorem at58851 : job kept 58851 = true := by decide +kernel
theorem tested58851 : Done 58851 58852 := one at58851
theorem at58852 : job kept 58852 = true := by decide +kernel
theorem tested58852 : Done 58852 58853 := one at58852
theorem at58853 : batch kept 58853 2 = true := by decide +kernel
theorem tested58853 : Done 58853 58855 := lane at58853
theorem at58855 : job kept 58855 = true := by decide +kernel
theorem tested58855 : Done 58855 58856 := one at58855
theorem at58856 : job kept 58856 = true := by decide +kernel
theorem tested58856 : Done 58856 58857 := one at58856
theorem at58857 : job kept 58857 = true := by decide +kernel
theorem tested58857 : Done 58857 58858 := one at58857
theorem at58858 : job kept 58858 = true := by decide +kernel
theorem tested58858 : Done 58858 58859 := one at58858
theorem at58859 : job kept 58859 = true := by decide +kernel
theorem tested58859 : Done 58859 58860 := one at58859
theorem at58860 : job kept 58860 = true := by decide +kernel
theorem tested58860 : Done 58860 58861 := one at58860
theorem at58861 : job kept 58861 = true := by decide +kernel
theorem tested58861 : Done 58861 58862 := one at58861
theorem at58862 : batch kept 58862 2 = true := by decide +kernel
theorem tested58862 : Done 58862 58864 := lane at58862
theorem at58864p0 : part 58864 0 = true := by decide +kernel
theorem at58864p1 : part 58864 1 = true := by decide +kernel
theorem at58864p2 : part 58864 2 = true := by decide +kernel
theorem at58864p3 : part 58864 3 = true := by decide +kernel
theorem tested58864 : Done 58864 58865 := one (join at58864p0 at58864p1 at58864p2 at58864p3)
theorem at58865 : job kept 58865 = true := by decide +kernel
theorem tested58865 : Done 58865 58866 := one at58865
theorem at58866 : job kept 58866 = true := by decide +kernel
theorem tested58866 : Done 58866 58867 := one at58866
theorem at58867 : batch kept 58867 2 = true := by decide +kernel
theorem tested58867 : Done 58867 58869 := lane at58867
theorem at58869 : job kept 58869 = true := by decide +kernel
theorem tested58869 : Done 58869 58870 := one at58869
theorem at58870 : job kept 58870 = true := by decide +kernel
theorem tested58870 : Done 58870 58871 := one at58870
theorem at58871 : job kept 58871 = true := by decide +kernel
theorem tested58871 : Done 58871 58872 := one at58871
theorem at58872 : job kept 58872 = true := by decide +kernel
theorem tested58872 : Done 58872 58873 := one at58872
theorem at58873 : job kept 58873 = true := by decide +kernel
theorem tested58873 : Done 58873 58874 := one at58873
theorem at58874 : batch kept 58874 2 = true := by decide +kernel
theorem tested58874 : Done 58874 58876 := lane at58874
theorem at58876p0 : part 58876 0 = true := by decide +kernel
theorem at58876p1 : part 58876 1 = true := by decide +kernel
theorem at58876p2 : part 58876 2 = true := by decide +kernel
theorem at58876p3 : part 58876 3 = true := by decide +kernel
theorem tested58876 : Done 58876 58877 := one (join at58876p0 at58876p1 at58876p2 at58876p3)
theorem at58877 : batch kept 58877 2 = true := by decide +kernel
theorem tested58877 : Done 58877 58879 := lane at58877
theorem at58879 : job kept 58879 = true := by decide +kernel
theorem tested58879 : Done 58879 58880 := one at58879
theorem at58880 : job kept 58880 = true := by decide +kernel
theorem tested58880 : Done 58880 58881 := one at58880
theorem at58881 : job kept 58881 = true := by decide +kernel
theorem tested58881 : Done 58881 58882 := one at58881
theorem at58882 : batch kept 58882 2 = true := by decide +kernel
theorem tested58882 : Done 58882 58884 := lane at58882
theorem at58884 : job kept 58884 = true := by decide +kernel
theorem tested58884 : Done 58884 58885 := one at58884
theorem at58885 : job kept 58885 = true := by decide +kernel
theorem tested58885 : Done 58885 58886 := one at58885
theorem at58886 : batch kept 58886 2 = true := by decide +kernel
theorem tested58886 : Done 58886 58888 := lane at58886
theorem at58888 : job kept 58888 = true := by decide +kernel
theorem tested58888 : Done 58888 58889 := one at58888
theorem at58889 : job kept 58889 = true := by decide +kernel
theorem tested58889 : Done 58889 58890 := one at58889
theorem at58890 : job kept 58890 = true := by decide +kernel
theorem tested58890 : Done 58890 58891 := one at58890
theorem at58891 : job kept 58891 = true := by decide +kernel
theorem tested58891 : Done 58891 58892 := one at58891
theorem at58892 : batch kept 58892 2 = true := by decide +kernel
theorem tested58892 : Done 58892 58894 := lane at58892
theorem at58894 : job kept 58894 = true := by decide +kernel
theorem tested58894 : Done 58894 58895 := one at58894
theorem at58895 : job kept 58895 = true := by decide +kernel
theorem tested58895 : Done 58895 58896 := one at58895
theorem at58896 : job kept 58896 = true := by decide +kernel
theorem tested58896 : Done 58896 58897 := one at58896
theorem at58897p0 : part 58897 0 = true := by decide +kernel
theorem at58897p1 : part 58897 1 = true := by decide +kernel
theorem at58897p2 : part 58897 2 = true := by decide +kernel
theorem at58897p3 : part 58897 3 = true := by decide +kernel
theorem tested58897 : Done 58897 58898 := one (join at58897p0 at58897p1 at58897p2 at58897p3)
theorem at58898 : batch kept 58898 2 = true := by decide +kernel
theorem tested58898 : Done 58898 58900 := lane at58898
theorem at58900p0 : part 58900 0 = true := by decide +kernel
theorem at58900p1 : part 58900 1 = true := by decide +kernel
theorem at58900p2 : part 58900 2 = true := by decide +kernel
theorem at58900p3 : part 58900 3 = true := by decide +kernel
theorem tested58900 : Done 58900 58901 := one (join at58900p0 at58900p1 at58900p2 at58900p3)
theorem at58901 : batch kept 58901 2 = true := by decide +kernel
theorem tested58901 : Done 58901 58903 := lane at58901
theorem at58903 : job kept 58903 = true := by decide +kernel
theorem tested58903 : Done 58903 58904 := one at58903
theorem at58904 : job kept 58904 = true := by decide +kernel
theorem tested58904 : Done 58904 58905 := one at58904
theorem at58905 : job kept 58905 = true := by decide +kernel
theorem tested58905 : Done 58905 58906 := one at58905
theorem at58906p0 : part 58906 0 = true := by decide +kernel
theorem at58906p1 : part 58906 1 = true := by decide +kernel
theorem at58906p2 : part 58906 2 = true := by decide +kernel
theorem at58906p3 : part 58906 3 = true := by decide +kernel
theorem tested58906 : Done 58906 58907 := one (join at58906p0 at58906p1 at58906p2 at58906p3)
theorem at58907 : batch kept 58907 2 = true := by decide +kernel
theorem tested58907 : Done 58907 58909 := lane at58907
theorem at58909 : job kept 58909 = true := by decide +kernel
theorem tested58909 : Done 58909 58910 := one at58909
theorem at58910 : job kept 58910 = true := by decide +kernel
theorem tested58910 : Done 58910 58911 := one at58910
theorem at58911 : job kept 58911 = true := by decide +kernel
theorem tested58911 : Done 58911 58912 := one at58911
theorem at58912 : job kept 58912 = true := by decide +kernel
theorem tested58912 : Done 58912 58913 := one at58912
theorem at58913 : job kept 58913 = true := by decide +kernel
theorem tested58913 : Done 58913 58914 := one at58913
theorem at58914 : job kept 58914 = true := by decide +kernel
theorem tested58914 : Done 58914 58915 := one at58914
theorem at58915 : job kept 58915 = true := by decide +kernel
theorem tested58915 : Done 58915 58916 := one at58915
theorem at58916 : batch kept 58916 2 = true := by decide +kernel
theorem tested58916 : Done 58916 58918 := lane at58916
theorem at58918 : job kept 58918 = true := by decide +kernel
theorem tested58918 : Done 58918 58919 := one at58918
theorem at58919 : job kept 58919 = true := by decide +kernel
theorem tested58919 : Done 58919 58920 := one at58919
theorem at58920 : job kept 58920 = true := by decide +kernel
theorem tested58920 : Done 58920 58921 := one at58920
theorem at58921p0 : part 58921 0 = true := by decide +kernel
theorem at58921p1 : part 58921 1 = true := by decide +kernel
theorem at58921p2 : part 58921 2 = true := by decide +kernel
theorem at58921p3 : part 58921 3 = true := by decide +kernel
theorem tested58921 : Done 58921 58922 := one (join at58921p0 at58921p1 at58921p2 at58921p3)
theorem at58922 : batch kept 58922 2 = true := by decide +kernel
theorem tested58922 : Done 58922 58924 := lane at58922
theorem at58924p0 : part 58924 0 = true := by decide +kernel
theorem at58924p1 : part 58924 1 = true := by decide +kernel
theorem at58924p2 : part 58924 2 = true := by decide +kernel
theorem at58924p3 : part 58924 3 = true := by decide +kernel
theorem tested58924 : Done 58924 58925 := one (join at58924p0 at58924p1 at58924p2 at58924p3)
theorem at58925 : batch kept 58925 2 = true := by decide +kernel
theorem tested58925 : Done 58925 58927 := lane at58925
theorem at58927 : job kept 58927 = true := by decide +kernel
theorem tested58927 : Done 58927 58928 := one at58927
theorem at58928 : job kept 58928 = true := by decide +kernel
theorem tested58928 : Done 58928 58929 := one at58928
theorem at58929p0 : part 58929 0 = true := by decide +kernel
theorem at58929p1 : part 58929 1 = true := by decide +kernel
theorem at58929p2 : part 58929 2 = true := by decide +kernel
theorem at58929p3 : part 58929 3 = true := by decide +kernel
theorem tested58929 : Done 58929 58930 := one (join at58929p0 at58929p1 at58929p2 at58929p3)
theorem at58930 : job kept 58930 = true := by decide +kernel
theorem tested58930 : Done 58930 58931 := one at58930
theorem at58931 : job kept 58931 = true := by decide +kernel
theorem tested58931 : Done 58931 58932 := one at58931
theorem at58932 : job kept 58932 = true := by decide +kernel
theorem tested58932 : Done 58932 58933 := one at58932
theorem at58933 : batch kept 58933 2 = true := by decide +kernel
theorem tested58933 : Done 58933 58935 := lane at58933
theorem at58935 : job kept 58935 = true := by decide +kernel
theorem tested58935 : Done 58935 58936 := one at58935
theorem at58936p0 : part 58936 0 = true := by decide +kernel
theorem at58936p1 : part 58936 1 = true := by decide +kernel
theorem at58936p2 : part 58936 2 = true := by decide +kernel
theorem at58936p3 : part 58936 3 = true := by decide +kernel
theorem tested58936 : Done 58936 58937 := one (join at58936p0 at58936p1 at58936p2 at58936p3)
theorem at58937 : batch kept 58937 2 = true := by decide +kernel
theorem tested58937 : Done 58937 58939 := lane at58937
theorem at58939 : job kept 58939 = true := by decide +kernel
theorem tested58939 : Done 58939 58940 := one at58939
theorem at58940 : batch kept 58940 2 = true := by decide +kernel
theorem tested58940 : Done 58940 58942 := lane at58940
theorem at58942 : job kept 58942 = true := by decide +kernel
theorem tested58942 : Done 58942 58943 := one at58942
theorem at58943 : job kept 58943 = true := by decide +kernel
theorem tested58943 : Done 58943 58944 := one at58943
theorem at58944 : job kept 58944 = true := by decide +kernel
theorem tested58944 : Done 58944 58945 := one at58944
theorem at58945p0 : part 58945 0 = true := by decide +kernel
theorem at58945p1 : part 58945 1 = true := by decide +kernel
theorem at58945p2 : part 58945 2 = true := by decide +kernel
theorem at58945p3 : part 58945 3 = true := by decide +kernel
theorem tested58945 : Done 58945 58946 := one (join at58945p0 at58945p1 at58945p2 at58945p3)
theorem at58946 : batch kept 58946 2 = true := by decide +kernel
theorem tested58946 : Done 58946 58948 := lane at58946
theorem at58948p0 : part 58948 0 = true := by decide +kernel
theorem at58948p1 : part 58948 1 = true := by decide +kernel
theorem at58948p2 : part 58948 2 = true := by decide +kernel
theorem at58948p3 : part 58948 3 = true := by decide +kernel
theorem tested58948 : Done 58948 58949 := one (join at58948p0 at58948p1 at58948p2 at58948p3)
theorem at58949 : batch kept 58949 2 = true := by decide +kernel
theorem tested58949 : Done 58949 58951 := lane at58949
theorem at58951 : job kept 58951 = true := by decide +kernel
theorem tested58951 : Done 58951 58952 := one at58951
theorem at58952 : job kept 58952 = true := by decide +kernel
theorem tested58952 : Done 58952 58953 := one at58952
theorem at58953 : job kept 58953 = true := by decide +kernel
theorem tested58953 : Done 58953 58954 := one at58953
theorem at58954 : job kept 58954 = true := by decide +kernel
theorem tested58954 : Done 58954 58955 := one at58954
theorem at58955 : job kept 58955 = true := by decide +kernel
theorem tested58955 : Done 58955 58956 := one at58955
theorem at58956p0 : part 58956 0 = true := by decide +kernel
theorem at58956p1 : part 58956 1 = true := by decide +kernel
theorem at58956p2 : part 58956 2 = true := by decide +kernel
theorem at58956p3 : part 58956 3 = true := by decide +kernel
theorem tested58956 : Done 58956 58957 := one (join at58956p0 at58956p1 at58956p2 at58956p3)
theorem at58957 : batch kept 58957 3 = true := by decide +kernel
theorem tested58957 : Done 58957 58960 := lane at58957
theorem at58960p0 : part 58960 0 = true := by decide +kernel
theorem at58960p1 : part 58960 1 = true := by decide +kernel
theorem at58960p2 : part 58960 2 = true := by decide +kernel
theorem at58960p3 : part 58960 3 = true := by decide +kernel
theorem tested58960 : Done 58960 58961 := one (join at58960p0 at58960p1 at58960p2 at58960p3)
theorem at58961 : job kept 58961 = true := by decide +kernel
theorem tested58961 : Done 58961 58962 := one at58961
theorem at58962 : job kept 58962 = true := by decide +kernel
theorem tested58962 : Done 58962 58963 := one at58962
theorem at58963 : job kept 58963 = true := by decide +kernel
theorem tested58963 : Done 58963 58964 := one at58963
theorem at58964 : batch kept 58964 2 = true := by decide +kernel
theorem tested58964 : Done 58964 58966 := lane at58964
theorem at58966 : job kept 58966 = true := by decide +kernel
theorem tested58966 : Done 58966 58967 := one at58966
theorem at58967 : batch kept 58967 2 = true := by decide +kernel
theorem tested58967 : Done 58967 58969 := lane at58967
theorem at58969p0 : part 58969 0 = true := by decide +kernel
theorem at58969p1 : part 58969 1 = true := by decide +kernel
theorem at58969p2 : part 58969 2 = true := by decide +kernel
theorem at58969p3 : part 58969 3 = true := by decide +kernel
theorem tested58969 : Done 58969 58970 := one (join at58969p0 at58969p1 at58969p2 at58969p3)
theorem at58970 : batch kept 58970 2 = true := by decide +kernel
theorem tested58970 : Done 58970 58972 := lane at58970
theorem at58972 : job kept 58972 = true := by decide +kernel
theorem tested58972 : Done 58972 58973 := one at58972
theorem at58973 : job kept 58973 = true := by decide +kernel
theorem tested58973 : Done 58973 58974 := one at58973
theorem at58974 : job kept 58974 = true := by decide +kernel
theorem tested58974 : Done 58974 58975 := one at58974
theorem at58975 : job kept 58975 = true := by decide +kernel
theorem tested58975 : Done 58975 58976 := one at58975
theorem at58976 : job kept 58976 = true := by decide +kernel
theorem tested58976 : Done 58976 58977 := one at58976
theorem at58977 : job kept 58977 = true := by decide +kernel
theorem tested58977 : Done 58977 58978 := one at58977
theorem at58978 : batch kept 58978 2 = true := by decide +kernel
theorem tested58978 : Done 58978 58980 := lane at58978
theorem at58980 : job kept 58980 = true := by decide +kernel
theorem tested58980 : Done 58980 58981 := one at58980
theorem at58981 : job kept 58981 = true := by decide +kernel
theorem tested58981 : Done 58981 58982 := one at58981
theorem at58982 : batch kept 58982 2 = true := by decide +kernel
theorem tested58982 : Done 58982 58984 := lane at58982
theorem at58984p0 : part 58984 0 = true := by decide +kernel
theorem at58984p1 : part 58984 1 = true := by decide +kernel
theorem at58984p2 : part 58984 2 = true := by decide +kernel
theorem at58984p3 : part 58984 3 = true := by decide +kernel
theorem tested58984 : Done 58984 58985 := one (join at58984p0 at58984p1 at58984p2 at58984p3)
theorem at58985 : job kept 58985 = true := by decide +kernel
theorem tested58985 : Done 58985 58986 := one at58985
theorem at58986 : job kept 58986 = true := by decide +kernel
theorem tested58986 : Done 58986 58987 := one at58986
theorem at58987 : batch kept 58987 2 = true := by decide +kernel
theorem tested58987 : Done 58987 58989 := lane at58987
theorem at58989 : job kept 58989 = true := by decide +kernel
theorem tested58989 : Done 58989 58990 := one at58989
theorem at58990 : job kept 58990 = true := by decide +kernel
theorem tested58990 : Done 58990 58991 := one at58990
theorem at58991 : job kept 58991 = true := by decide +kernel
theorem tested58991 : Done 58991 58992 := one at58991
theorem at58992 : job kept 58992 = true := by decide +kernel
theorem tested58992 : Done 58992 58993 := one at58992
theorem at58993 : job kept 58993 = true := by decide +kernel
theorem tested58993 : Done 58993 58994 := one at58993
theorem at58994 : batch kept 58994 2 = true := by decide +kernel
theorem tested58994 : Done 58994 58996 := lane at58994
theorem at58996p0 : part 58996 0 = true := by decide +kernel
theorem at58996p1 : part 58996 1 = true := by decide +kernel
theorem at58996p2 : part 58996 2 = true := by decide +kernel
theorem at58996p3 : part 58996 3 = true := by decide +kernel
theorem tested58996 : Done 58996 58997 := one (join at58996p0 at58996p1 at58996p2 at58996p3)

theorem page58745 : Done 58745 58997 :=
  (pair (pair (pair (pair (pair (pair (pair tested58745 (pair tested58746 tested58747)) (pair tested58749 (pair tested58750 tested58751))) (pair (pair tested58752 (pair tested58753 tested58754)) (pair tested58756 (pair tested58757 tested58759)))) (pair (pair (pair tested58760 (pair tested58761 tested58762)) (pair tested58764 (pair tested58765 tested58766))) (pair (pair tested58768 (pair tested58769 tested58770)) (pair (pair tested58771 tested58772) (pair tested58774 tested58775))))) (pair (pair (pair (pair tested58776 (pair tested58777 tested58778)) (pair tested58780 (pair tested58781 tested58783))) (pair (pair tested58785 (pair tested58786 tested58787)) (pair (pair tested58788 tested58789) (pair tested58790 tested58792)))) (pair (pair (pair tested58793 (pair tested58794 tested58795)) (pair tested58796 (pair tested58798 tested58799))) (pair (pair tested58800 (pair tested58801 tested58802)) (pair (pair tested58804 tested58805) (pair tested58806 tested58807)))))) (pair (pair (pair (pair (pair tested58809 (pair tested58810 tested58811)) (pair tested58813 (pair tested58815 tested58816))) (pair (pair tested58817 (pair tested58819 tested58820)) (pair tested58821 (pair tested58822 tested58823)))) (pair (pair (pair tested58824 (pair tested58825 tested58826)) (pair tested58828 (pair tested58829 tested58830))) (pair (pair tested58831 (pair tested58832 tested58833)) (pair (pair tested58834 tested58835) (pair tested58836 tested58837))))) (pair (pair (pair (pair tested58839 (pair tested58840 tested58841)) (pair tested58842 (pair tested58843 tested58844))) (pair (pair tested58846 (pair tested58847 tested58848)) (pair (pair tested58849 tested58850) (pair tested58851 tested58852)))) (pair (pair (pair tested58853 (pair tested58855 tested58856)) (pair tested58857 (pair tested58858 tested58859))) (pair (pair tested58860 (pair tested58861 tested58862)) (pair (pair tested58864 tested58865) (pair tested58866 tested58867))))))) (pair (pair (pair (pair (pair (pair tested58869 (pair tested58870 tested58871)) (pair tested58872 (pair tested58873 tested58874))) (pair (pair tested58876 (pair tested58877 tested58879)) (pair tested58880 (pair tested58881 tested58882)))) (pair (pair (pair tested58884 (pair tested58885 tested58886)) (pair tested58888 (pair tested58889 tested58890))) (pair (pair tested58891 (pair tested58892 tested58894)) (pair (pair tested58895 tested58896) (pair tested58897 tested58898))))) (pair (pair (pair (pair tested58900 (pair tested58901 tested58903)) (pair tested58904 (pair tested58905 tested58906))) (pair (pair tested58907 (pair tested58909 tested58910)) (pair (pair tested58911 tested58912) (pair tested58913 tested58914)))) (pair (pair (pair tested58915 (pair tested58916 tested58918)) (pair tested58919 (pair tested58920 tested58921))) (pair (pair tested58922 (pair tested58924 tested58925)) (pair (pair tested58927 tested58928) (pair tested58929 tested58930)))))) (pair (pair (pair (pair (pair tested58931 (pair tested58932 tested58933)) (pair tested58935 (pair tested58936 tested58937))) (pair (pair tested58939 (pair tested58940 tested58942)) (pair (pair tested58943 tested58944) (pair tested58945 tested58946)))) (pair (pair (pair tested58948 (pair tested58949 tested58951)) (pair tested58952 (pair tested58953 tested58954))) (pair (pair tested58955 (pair tested58956 tested58957)) (pair (pair tested58960 tested58961) (pair tested58962 tested58963))))) (pair (pair (pair (pair tested58964 (pair tested58966 tested58967)) (pair tested58969 (pair tested58970 tested58972))) (pair (pair tested58973 (pair tested58974 tested58975)) (pair (pair tested58976 tested58977) (pair tested58978 tested58980)))) (pair (pair (pair tested58981 (pair tested58982 tested58984)) (pair tested58985 (pair tested58986 tested58987))) (pair (pair tested58989 (pair tested58990 tested58991)) (pair (pair tested58992 tested58993) (pair tested58994 tested58996))))))))

end A366724.Junco
#print axioms A366724.Junco.page58745
