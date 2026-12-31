import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at13778 : batch kept 13778 2 = true := by decide +kernel
theorem tested13778 : Done 13778 13780 := lane at13778
theorem at13780p0 : part 13780 0 = true := by decide +kernel
theorem at13780p1 : part 13780 1 = true := by decide +kernel
theorem at13780p2 : part 13780 2 = true := by decide +kernel
theorem at13780p3 : part 13780 3 = true := by decide +kernel
theorem tested13780 : Done 13780 13781 := one (join at13780p0 at13780p1 at13780p2 at13780p3)
theorem at13781 : job kept 13781 = true := by decide +kernel
theorem tested13781 : Done 13781 13782 := one at13781
theorem at13782 : job kept 13782 = true := by decide +kernel
theorem tested13782 : Done 13782 13783 := one at13782
theorem at13783 : job kept 13783 = true := by decide +kernel
theorem tested13783 : Done 13783 13784 := one at13783
theorem at13784 : job kept 13784 = true := by decide +kernel
theorem tested13784 : Done 13784 13785 := one at13784
theorem at13785p0 : part 13785 0 = true := by decide +kernel
theorem at13785p1 : part 13785 1 = true := by decide +kernel
theorem at13785p2 : part 13785 2 = true := by decide +kernel
theorem at13785p3 : part 13785 3 = true := by decide +kernel
theorem tested13785 : Done 13785 13786 := one (join at13785p0 at13785p1 at13785p2 at13785p3)
theorem at13786p0 : part 13786 0 = true := by decide +kernel
theorem at13786p1 : part 13786 1 = true := by decide +kernel
theorem at13786p2 : part 13786 2 = true := by decide +kernel
theorem at13786p3 : part 13786 3 = true := by decide +kernel
theorem tested13786 : Done 13786 13787 := one (join at13786p0 at13786p1 at13786p2 at13786p3)
theorem at13787 : job kept 13787 = true := by decide +kernel
theorem tested13787 : Done 13787 13788 := one at13787
theorem at13788 : job kept 13788 = true := by decide +kernel
theorem tested13788 : Done 13788 13789 := one at13788
theorem at13789 : job kept 13789 = true := by decide +kernel
theorem tested13789 : Done 13789 13790 := one at13789
theorem at13790 : job kept 13790 = true := by decide +kernel
theorem tested13790 : Done 13790 13791 := one at13790
theorem at13791 : job kept 13791 = true := by decide +kernel
theorem tested13791 : Done 13791 13792 := one at13791
theorem at13792p0 : part 13792 0 = true := by decide +kernel
theorem at13792p1 : part 13792 1 = true := by decide +kernel
theorem at13792p2 : part 13792 2 = true := by decide +kernel
theorem at13792p3 : part 13792 3 = true := by decide +kernel
theorem tested13792 : Done 13792 13793 := one (join at13792p0 at13792p1 at13792p2 at13792p3)
theorem at13793 : job kept 13793 = true := by decide +kernel
theorem tested13793 : Done 13793 13794 := one at13793
theorem at13794 : job kept 13794 = true := by decide +kernel
theorem tested13794 : Done 13794 13795 := one at13794
theorem at13795 : job kept 13795 = true := by decide +kernel
theorem tested13795 : Done 13795 13796 := one at13795
theorem at13796 : job kept 13796 = true := by decide +kernel
theorem tested13796 : Done 13796 13797 := one at13796
theorem at13797 : job kept 13797 = true := by decide +kernel
theorem tested13797 : Done 13797 13798 := one at13797
theorem at13798 : job kept 13798 = true := by decide +kernel
theorem tested13798 : Done 13798 13799 := one at13798
theorem at13799 : job kept 13799 = true := by decide +kernel
theorem tested13799 : Done 13799 13800 := one at13799
theorem at13800 : job kept 13800 = true := by decide +kernel
theorem tested13800 : Done 13800 13801 := one at13800
theorem at13801p0 : part 13801 0 = true := by decide +kernel
theorem at13801p1 : part 13801 1 = true := by decide +kernel
theorem at13801p2 : part 13801 2 = true := by decide +kernel
theorem at13801p3 : part 13801 3 = true := by decide +kernel
theorem tested13801 : Done 13801 13802 := one (join at13801p0 at13801p1 at13801p2 at13801p3)
theorem at13802 : batch kept 13802 2 = true := by decide +kernel
theorem tested13802 : Done 13802 13804 := lane at13802
theorem at13804p0 : part 13804 0 = true := by decide +kernel
theorem at13804p1 : part 13804 1 = true := by decide +kernel
theorem at13804p2 : part 13804 2 = true := by decide +kernel
theorem at13804p3 : part 13804 3 = true := by decide +kernel
theorem tested13804 : Done 13804 13805 := one (join at13804p0 at13804p1 at13804p2 at13804p3)
theorem at13805 : job kept 13805 = true := by decide +kernel
theorem tested13805 : Done 13805 13806 := one at13805
theorem at13806 : job kept 13806 = true := by decide +kernel
theorem tested13806 : Done 13806 13807 := one at13806
theorem at13807 : batch kept 13807 2 = true := by decide +kernel
theorem tested13807 : Done 13807 13809 := lane at13807
theorem at13809p0 : part 13809 0 = true := by decide +kernel
theorem at13809p1 : part 13809 1 = true := by decide +kernel
theorem at13809p2 : part 13809 2 = true := by decide +kernel
theorem at13809p3 : part 13809 3 = true := by decide +kernel
theorem tested13809 : Done 13809 13810 := one (join at13809p0 at13809p1 at13809p2 at13809p3)
theorem at13810p0 : part 13810 0 = true := by decide +kernel
theorem at13810p1 : part 13810 1 = true := by decide +kernel
theorem at13810p2 : part 13810 2 = true := by decide +kernel
theorem at13810p3 : part 13810 3 = true := by decide +kernel
theorem tested13810 : Done 13810 13811 := one (join at13810p0 at13810p1 at13810p2 at13810p3)
theorem at13811 : job kept 13811 = true := by decide +kernel
theorem tested13811 : Done 13811 13812 := one at13811
theorem at13812p0 : part 13812 0 = true := by decide +kernel
theorem at13812p1 : part 13812 1 = true := by decide +kernel
theorem at13812p2 : part 13812 2 = true := by decide +kernel
theorem at13812p3 : part 13812 3 = true := by decide +kernel
theorem tested13812 : Done 13812 13813 := one (join at13812p0 at13812p1 at13812p2 at13812p3)
theorem at13813 : job kept 13813 = true := by decide +kernel
theorem tested13813 : Done 13813 13814 := one at13813
theorem at13814 : batch kept 13814 2 = true := by decide +kernel
theorem tested13814 : Done 13814 13816 := lane at13814
theorem at13816p0 : part 13816 0 = true := by decide +kernel
theorem at13816p1 : part 13816 1 = true := by decide +kernel
theorem at13816p2 : part 13816 2 = true := by decide +kernel
theorem at13816p3 : part 13816 3 = true := by decide +kernel
theorem tested13816 : Done 13816 13817 := one (join at13816p0 at13816p1 at13816p2 at13816p3)
theorem at13817 : job kept 13817 = true := by decide +kernel
theorem tested13817 : Done 13817 13818 := one at13817
theorem at13818 : job kept 13818 = true := by decide +kernel
theorem tested13818 : Done 13818 13819 := one at13818
theorem at13819 : job kept 13819 = true := by decide +kernel
theorem tested13819 : Done 13819 13820 := one at13819
theorem at13820 : job kept 13820 = true := by decide +kernel
theorem tested13820 : Done 13820 13821 := one at13820
theorem at13821 : job kept 13821 = true := by decide +kernel
theorem tested13821 : Done 13821 13822 := one at13821
theorem at13822 : job kept 13822 = true := by decide +kernel
theorem tested13822 : Done 13822 13823 := one at13822
theorem at13823 : job kept 13823 = true := by decide +kernel
theorem tested13823 : Done 13823 13824 := one at13823
theorem at13824p0 : part 13824 0 = true := by decide +kernel
theorem at13824p1 : part 13824 1 = true := by decide +kernel
theorem at13824p2 : part 13824 2 = true := by decide +kernel
theorem at13824p3 : part 13824 3 = true := by decide +kernel
theorem tested13824 : Done 13824 13825 := one (join at13824p0 at13824p1 at13824p2 at13824p3)
theorem at13825p0 : part 13825 0 = true := by decide +kernel
theorem at13825p1 : part 13825 1 = true := by decide +kernel
theorem at13825p2 : part 13825 2 = true := by decide +kernel
theorem at13825p3 : part 13825 3 = true := by decide +kernel
theorem tested13825 : Done 13825 13826 := one (join at13825p0 at13825p1 at13825p2 at13825p3)
theorem at13826 : job kept 13826 = true := by decide +kernel
theorem tested13826 : Done 13826 13827 := one at13826
theorem at13827 : job kept 13827 = true := by decide +kernel
theorem tested13827 : Done 13827 13828 := one at13827
theorem at13828p0 : part 13828 0 = true := by decide +kernel
theorem at13828p1 : part 13828 1 = true := by decide +kernel
theorem at13828p2 : part 13828 2 = true := by decide +kernel
theorem at13828p3 : part 13828 3 = true := by decide +kernel
theorem tested13828 : Done 13828 13829 := one (join at13828p0 at13828p1 at13828p2 at13828p3)
theorem at13829 : job kept 13829 = true := by decide +kernel
theorem tested13829 : Done 13829 13830 := one at13829
theorem at13830 : job kept 13830 = true := by decide +kernel
theorem tested13830 : Done 13830 13831 := one at13830
theorem at13831 : job kept 13831 = true := by decide +kernel
theorem tested13831 : Done 13831 13832 := one at13831
theorem at13832 : job kept 13832 = true := by decide +kernel
theorem tested13832 : Done 13832 13833 := one at13832
theorem at13833p0 : part 13833 0 = true := by decide +kernel
theorem at13833p1 : part 13833 1 = true := by decide +kernel
theorem at13833p2 : part 13833 2 = true := by decide +kernel
theorem at13833p3 : part 13833 3 = true := by decide +kernel
theorem tested13833 : Done 13833 13834 := one (join at13833p0 at13833p1 at13833p2 at13833p3)
theorem at13834p0 : part 13834 0 = true := by decide +kernel
theorem at13834p1 : part 13834 1 = true := by decide +kernel
theorem at13834p2 : part 13834 2 = true := by decide +kernel
theorem at13834p3 : part 13834 3 = true := by decide +kernel
theorem tested13834 : Done 13834 13835 := one (join at13834p0 at13834p1 at13834p2 at13834p3)
theorem at13835 : job kept 13835 = true := by decide +kernel
theorem tested13835 : Done 13835 13836 := one at13835
theorem at13836 : job kept 13836 = true := by decide +kernel
theorem tested13836 : Done 13836 13837 := one at13836
theorem at13837 : batch kept 13837 2 = true := by decide +kernel
theorem tested13837 : Done 13837 13839 := lane at13837
theorem at13839 : job kept 13839 = true := by decide +kernel
theorem tested13839 : Done 13839 13840 := one at13839
theorem at13840p0 : part 13840 0 = true := by decide +kernel
theorem at13840p1 : part 13840 1 = true := by decide +kernel
theorem at13840p2 : part 13840 2 = true := by decide +kernel
theorem at13840p3 : part 13840 3 = true := by decide +kernel
theorem tested13840 : Done 13840 13841 := one (join at13840p0 at13840p1 at13840p2 at13840p3)
theorem at13841 : job kept 13841 = true := by decide +kernel
theorem tested13841 : Done 13841 13842 := one at13841
theorem at13842 : job kept 13842 = true := by decide +kernel
theorem tested13842 : Done 13842 13843 := one at13842
theorem at13843 : job kept 13843 = true := by decide +kernel
theorem tested13843 : Done 13843 13844 := one at13843
theorem at13844 : job kept 13844 = true := by decide +kernel
theorem tested13844 : Done 13844 13845 := one at13844
theorem at13845 : job kept 13845 = true := by decide +kernel
theorem tested13845 : Done 13845 13846 := one at13845
theorem at13846p0 : part 13846 0 = true := by decide +kernel
theorem at13846p1 : part 13846 1 = true := by decide +kernel
theorem at13846p2 : part 13846 2 = true := by decide +kernel
theorem at13846p3 : part 13846 3 = true := by decide +kernel
theorem tested13846 : Done 13846 13847 := one (join at13846p0 at13846p1 at13846p2 at13846p3)
theorem at13847 : job kept 13847 = true := by decide +kernel
theorem tested13847 : Done 13847 13848 := one at13847
theorem at13848 : job kept 13848 = true := by decide +kernel
theorem tested13848 : Done 13848 13849 := one at13848
theorem at13849p0 : part 13849 0 = true := by decide +kernel
theorem at13849p1 : part 13849 1 = true := by decide +kernel
theorem at13849p2 : part 13849 2 = true := by decide +kernel
theorem at13849p3 : part 13849 3 = true := by decide +kernel
theorem tested13849 : Done 13849 13850 := one (join at13849p0 at13849p1 at13849p2 at13849p3)
theorem at13850 : batch kept 13850 2 = true := by decide +kernel
theorem tested13850 : Done 13850 13852 := lane at13850
theorem at13852p0 : part 13852 0 = true := by decide +kernel
theorem at13852p1 : part 13852 1 = true := by decide +kernel
theorem at13852p2 : part 13852 2 = true := by decide +kernel
theorem at13852p3 : part 13852 3 = true := by decide +kernel
theorem tested13852 : Done 13852 13853 := one (join at13852p0 at13852p1 at13852p2 at13852p3)
theorem at13853 : job kept 13853 = true := by decide +kernel
theorem tested13853 : Done 13853 13854 := one at13853
theorem at13854 : job kept 13854 = true := by decide +kernel
theorem tested13854 : Done 13854 13855 := one at13854
theorem at13855 : job kept 13855 = true := by decide +kernel
theorem tested13855 : Done 13855 13856 := one at13855
theorem at13856 : job kept 13856 = true := by decide +kernel
theorem tested13856 : Done 13856 13857 := one at13856
theorem at13857 : job kept 13857 = true := by decide +kernel
theorem tested13857 : Done 13857 13858 := one at13857
theorem at13858 : job kept 13858 = true := by decide +kernel
theorem tested13858 : Done 13858 13859 := one at13858
theorem at13859 : job kept 13859 = true := by decide +kernel
theorem tested13859 : Done 13859 13860 := one at13859
theorem at13860 : job kept 13860 = true := by decide +kernel
theorem tested13860 : Done 13860 13861 := one at13860
theorem at13861 : job kept 13861 = true := by decide +kernel
theorem tested13861 : Done 13861 13862 := one at13861
theorem at13862 : batch kept 13862 2 = true := by decide +kernel
theorem tested13862 : Done 13862 13864 := lane at13862
theorem at13864p0 : part 13864 0 = true := by decide +kernel
theorem at13864p1 : part 13864 1 = true := by decide +kernel
theorem at13864p2 : part 13864 2 = true := by decide +kernel
theorem at13864p3 : part 13864 3 = true := by decide +kernel
theorem tested13864 : Done 13864 13865 := one (join at13864p0 at13864p1 at13864p2 at13864p3)
theorem at13865 : job kept 13865 = true := by decide +kernel
theorem tested13865 : Done 13865 13866 := one at13865
theorem at13866p0 : part 13866 0 = true := by decide +kernel
theorem at13866p1 : part 13866 1 = true := by decide +kernel
theorem at13866p2 : part 13866 2 = true := by decide +kernel
theorem at13866p3 : part 13866 3 = true := by decide +kernel
theorem tested13866 : Done 13866 13867 := one (join at13866p0 at13866p1 at13866p2 at13866p3)
theorem at13867 : job kept 13867 = true := by decide +kernel
theorem tested13867 : Done 13867 13868 := one at13867
theorem at13868 : job kept 13868 = true := by decide +kernel
theorem tested13868 : Done 13868 13869 := one at13868
theorem at13869 : job kept 13869 = true := by decide +kernel
theorem tested13869 : Done 13869 13870 := one at13869
theorem at13870 : job kept 13870 = true := by decide +kernel
theorem tested13870 : Done 13870 13871 := one at13870
theorem at13871 : job kept 13871 = true := by decide +kernel
theorem tested13871 : Done 13871 13872 := one at13871
theorem at13872 : job kept 13872 = true := by decide +kernel
theorem tested13872 : Done 13872 13873 := one at13872
theorem at13873p0 : part 13873 0 = true := by decide +kernel
theorem at13873p1 : part 13873 1 = true := by decide +kernel
theorem at13873p2 : part 13873 2 = true := by decide +kernel
theorem at13873p3 : part 13873 3 = true := by decide +kernel
theorem tested13873 : Done 13873 13874 := one (join at13873p0 at13873p1 at13873p2 at13873p3)
theorem at13874 : job kept 13874 = true := by decide +kernel
theorem tested13874 : Done 13874 13875 := one at13874
theorem at13875 : job kept 13875 = true := by decide +kernel
theorem tested13875 : Done 13875 13876 := one at13875
theorem at13876p0 : part 13876 0 = true := by decide +kernel
theorem at13876p1 : part 13876 1 = true := by decide +kernel
theorem at13876p2 : part 13876 2 = true := by decide +kernel
theorem at13876p3 : part 13876 3 = true := by decide +kernel
theorem tested13876 : Done 13876 13877 := one (join at13876p0 at13876p1 at13876p2 at13876p3)
theorem at13877 : batch kept 13877 2 = true := by decide +kernel
theorem tested13877 : Done 13877 13879 := lane at13877
theorem at13879 : job kept 13879 = true := by decide +kernel
theorem tested13879 : Done 13879 13880 := one at13879
theorem at13880 : job kept 13880 = true := by decide +kernel
theorem tested13880 : Done 13880 13881 := one at13880
theorem at13881p0 : part 13881 0 = true := by decide +kernel
theorem at13881p1 : part 13881 1 = true := by decide +kernel
theorem at13881p2 : part 13881 2 = true := by decide +kernel
theorem at13881p3 : part 13881 3 = true := by decide +kernel
theorem tested13881 : Done 13881 13882 := one (join at13881p0 at13881p1 at13881p2 at13881p3)
theorem at13882 : job kept 13882 = true := by decide +kernel
theorem tested13882 : Done 13882 13883 := one at13882
theorem at13883 : job kept 13883 = true := by decide +kernel
theorem tested13883 : Done 13883 13884 := one at13883
theorem at13884p0 : part 13884 0 = true := by decide +kernel
theorem at13884p1 : part 13884 1 = true := by decide +kernel
theorem at13884p2 : part 13884 2 = true := by decide +kernel
theorem at13884p3 : part 13884 3 = true := by decide +kernel
theorem tested13884 : Done 13884 13885 := one (join at13884p0 at13884p1 at13884p2 at13884p3)
theorem at13885 : job kept 13885 = true := by decide +kernel
theorem tested13885 : Done 13885 13886 := one at13885
theorem at13886 : batch kept 13886 2 = true := by decide +kernel
theorem tested13886 : Done 13886 13888 := lane at13886
theorem at13888 : job kept 13888 = true := by decide +kernel
theorem tested13888 : Done 13888 13889 := one at13888
theorem at13889 : job kept 13889 = true := by decide +kernel
theorem tested13889 : Done 13889 13890 := one at13889
theorem at13890 : job kept 13890 = true := by decide +kernel
theorem tested13890 : Done 13890 13891 := one at13890
theorem at13891 : job kept 13891 = true := by decide +kernel
theorem tested13891 : Done 13891 13892 := one at13891
theorem at13892 : batch kept 13892 2 = true := by decide +kernel
theorem tested13892 : Done 13892 13894 := lane at13892
theorem at13894p0 : part 13894 0 = true := by decide +kernel
theorem at13894p1 : part 13894 1 = true := by decide +kernel
theorem at13894p2 : part 13894 2 = true := by decide +kernel
theorem at13894p3 : part 13894 3 = true := by decide +kernel
theorem tested13894 : Done 13894 13895 := one (join at13894p0 at13894p1 at13894p2 at13894p3)
theorem at13895 : job kept 13895 = true := by decide +kernel
theorem tested13895 : Done 13895 13896 := one at13895
theorem at13896p0 : part 13896 0 = true := by decide +kernel
theorem at13896p1 : part 13896 1 = true := by decide +kernel
theorem at13896p2 : part 13896 2 = true := by decide +kernel
theorem at13896p3 : part 13896 3 = true := by decide +kernel
theorem tested13896 : Done 13896 13897 := one (join at13896p0 at13896p1 at13896p2 at13896p3)
theorem at13897p0 : part 13897 0 = true := by decide +kernel
theorem at13897p1 : part 13897 1 = true := by decide +kernel
theorem at13897p2 : part 13897 2 = true := by decide +kernel
theorem at13897p3 : part 13897 3 = true := by decide +kernel
theorem tested13897 : Done 13897 13898 := one (join at13897p0 at13897p1 at13897p2 at13897p3)
theorem at13898 : batch kept 13898 2 = true := by decide +kernel
theorem tested13898 : Done 13898 13900 := lane at13898
theorem at13900p0 : part 13900 0 = true := by decide +kernel
theorem at13900p1 : part 13900 1 = true := by decide +kernel
theorem at13900p2 : part 13900 2 = true := by decide +kernel
theorem at13900p3 : part 13900 3 = true := by decide +kernel
theorem tested13900 : Done 13900 13901 := one (join at13900p0 at13900p1 at13900p2 at13900p3)
theorem at13901 : job kept 13901 = true := by decide +kernel
theorem tested13901 : Done 13901 13902 := one at13901
theorem at13902 : job kept 13902 = true := by decide +kernel
theorem tested13902 : Done 13902 13903 := one at13902
theorem at13903 : job kept 13903 = true := by decide +kernel
theorem tested13903 : Done 13903 13904 := one at13903
theorem at13904 : job kept 13904 = true := by decide +kernel
theorem tested13904 : Done 13904 13905 := one at13904
theorem at13905 : job kept 13905 = true := by decide +kernel
theorem tested13905 : Done 13905 13906 := one at13905
theorem at13906p0 : part 13906 0 = true := by decide +kernel
theorem at13906p1 : part 13906 1 = true := by decide +kernel
theorem at13906p2 : part 13906 2 = true := by decide +kernel
theorem at13906p3 : part 13906 3 = true := by decide +kernel
theorem tested13906 : Done 13906 13907 := one (join at13906p0 at13906p1 at13906p2 at13906p3)
theorem at13907 : job kept 13907 = true := by decide +kernel
theorem tested13907 : Done 13907 13908 := one at13907
theorem at13908 : job kept 13908 = true := by decide +kernel
theorem tested13908 : Done 13908 13909 := one at13908
theorem at13909 : job kept 13909 = true := by decide +kernel
theorem tested13909 : Done 13909 13910 := one at13909
theorem at13910 : job kept 13910 = true := by decide +kernel
theorem tested13910 : Done 13910 13911 := one at13910
theorem at13911 : job kept 13911 = true := by decide +kernel
theorem tested13911 : Done 13911 13912 := one at13911
theorem at13912 : job kept 13912 = true := by decide +kernel
theorem tested13912 : Done 13912 13913 := one at13912
theorem at13913 : job kept 13913 = true := by decide +kernel
theorem tested13913 : Done 13913 13914 := one at13913
theorem at13914 : job kept 13914 = true := by decide +kernel
theorem tested13914 : Done 13914 13915 := one at13914
theorem at13915 : job kept 13915 = true := by decide +kernel
theorem tested13915 : Done 13915 13916 := one at13915
theorem at13916 : job kept 13916 = true := by decide +kernel
theorem tested13916 : Done 13916 13917 := one at13916
theorem at13917 : job kept 13917 = true := by decide +kernel
theorem tested13917 : Done 13917 13918 := one at13917
theorem at13918 : job kept 13918 = true := by decide +kernel
theorem tested13918 : Done 13918 13919 := one at13918
theorem at13919 : job kept 13919 = true := by decide +kernel
theorem tested13919 : Done 13919 13920 := one at13919
theorem at13920 : job kept 13920 = true := by decide +kernel
theorem tested13920 : Done 13920 13921 := one at13920
theorem at13921p0 : part 13921 0 = true := by decide +kernel
theorem at13921p1 : part 13921 1 = true := by decide +kernel
theorem at13921p2 : part 13921 2 = true := by decide +kernel
theorem at13921p3 : part 13921 3 = true := by decide +kernel
theorem tested13921 : Done 13921 13922 := one (join at13921p0 at13921p1 at13921p2 at13921p3)
theorem at13922 : batch kept 13922 2 = true := by decide +kernel
theorem tested13922 : Done 13922 13924 := lane at13922
theorem at13924p0 : part 13924 0 = true := by decide +kernel
theorem at13924p1 : part 13924 1 = true := by decide +kernel
theorem at13924p2 : part 13924 2 = true := by decide +kernel
theorem at13924p3 : part 13924 3 = true := by decide +kernel
theorem tested13924 : Done 13924 13925 := one (join at13924p0 at13924p1 at13924p2 at13924p3)
theorem at13925 : job kept 13925 = true := by decide +kernel
theorem tested13925 : Done 13925 13926 := one at13925
theorem at13926 : job kept 13926 = true := by decide +kernel
theorem tested13926 : Done 13926 13927 := one at13926
theorem at13927 : batch kept 13927 2 = true := by decide +kernel
theorem tested13927 : Done 13927 13929 := lane at13927
theorem at13929p0 : part 13929 0 = true := by decide +kernel
theorem at13929p1 : part 13929 1 = true := by decide +kernel
theorem at13929p2 : part 13929 2 = true := by decide +kernel
theorem at13929p3 : part 13929 3 = true := by decide +kernel
theorem tested13929 : Done 13929 13930 := one (join at13929p0 at13929p1 at13929p2 at13929p3)
theorem at13930 : job kept 13930 = true := by decide +kernel
theorem tested13930 : Done 13930 13931 := one at13930
theorem at13931 : job kept 13931 = true := by decide +kernel
theorem tested13931 : Done 13931 13932 := one at13931
theorem at13932 : job kept 13932 = true := by decide +kernel
theorem tested13932 : Done 13932 13933 := one at13932
theorem at13933 : job kept 13933 = true := by decide +kernel
theorem tested13933 : Done 13933 13934 := one at13933
theorem at13934 : batch kept 13934 2 = true := by decide +kernel
theorem tested13934 : Done 13934 13936 := lane at13934
theorem at13936p0 : part 13936 0 = true := by decide +kernel
theorem at13936p1 : part 13936 1 = true := by decide +kernel
theorem at13936p2 : part 13936 2 = true := by decide +kernel
theorem at13936p3 : part 13936 3 = true := by decide +kernel
theorem tested13936 : Done 13936 13937 := one (join at13936p0 at13936p1 at13936p2 at13936p3)
theorem at13937 : job kept 13937 = true := by decide +kernel
theorem tested13937 : Done 13937 13938 := one at13937
theorem at13938 : job kept 13938 = true := by decide +kernel
theorem tested13938 : Done 13938 13939 := one at13938
theorem at13939 : job kept 13939 = true := by decide +kernel
theorem tested13939 : Done 13939 13940 := one at13939
theorem at13940 : job kept 13940 = true := by decide +kernel
theorem tested13940 : Done 13940 13941 := one at13940
theorem at13941 : job kept 13941 = true := by decide +kernel
theorem tested13941 : Done 13941 13942 := one at13941
theorem at13942 : job kept 13942 = true := by decide +kernel
theorem tested13942 : Done 13942 13943 := one at13942
theorem at13943 : job kept 13943 = true := by decide +kernel
theorem tested13943 : Done 13943 13944 := one at13943
theorem at13944 : job kept 13944 = true := by decide +kernel
theorem tested13944 : Done 13944 13945 := one at13944
theorem at13945p0 : part 13945 0 = true := by decide +kernel
theorem at13945p1 : part 13945 1 = true := by decide +kernel
theorem at13945p2 : part 13945 2 = true := by decide +kernel
theorem at13945p3 : part 13945 3 = true := by decide +kernel
theorem tested13945 : Done 13945 13946 := one (join at13945p0 at13945p1 at13945p2 at13945p3)

theorem page13778 : Done 13778 13946 :=
  (pair (pair (pair (pair (pair (pair (pair tested13778 tested13780) (pair tested13781 tested13782)) (pair (pair tested13783 tested13784) (pair tested13785 (pair tested13786 tested13787)))) (pair (pair (pair tested13788 tested13789) (pair tested13790 (pair tested13791 tested13792))) (pair (pair tested13793 tested13794) (pair tested13795 (pair tested13796 tested13797))))) (pair (pair (pair (pair tested13798 tested13799) (pair tested13800 tested13801)) (pair (pair tested13802 tested13804) (pair tested13805 (pair tested13806 tested13807)))) (pair (pair (pair tested13809 tested13810) (pair tested13811 (pair tested13812 tested13813))) (pair (pair tested13814 tested13816) (pair tested13817 (pair tested13818 tested13819)))))) (pair (pair (pair (pair (pair tested13820 tested13821) (pair tested13822 tested13823)) (pair (pair tested13824 tested13825) (pair tested13826 (pair tested13827 tested13828)))) (pair (pair (pair tested13829 tested13830) (pair tested13831 (pair tested13832 tested13833))) (pair (pair tested13834 tested13835) (pair tested13836 (pair tested13837 tested13839))))) (pair (pair (pair (pair tested13840 tested13841) (pair tested13842 (pair tested13843 tested13844))) (pair (pair tested13845 tested13846) (pair tested13847 (pair tested13848 tested13849)))) (pair (pair (pair tested13850 tested13852) (pair tested13853 (pair tested13854 tested13855))) (pair (pair tested13856 tested13857) (pair tested13858 (pair tested13859 tested13860))))))) (pair (pair (pair (pair (pair (pair tested13861 tested13862) (pair tested13864 tested13865)) (pair (pair tested13866 tested13867) (pair tested13868 (pair tested13869 tested13870)))) (pair (pair (pair tested13871 tested13872) (pair tested13873 (pair tested13874 tested13875))) (pair (pair tested13876 tested13877) (pair tested13879 (pair tested13880 tested13881))))) (pair (pair (pair (pair tested13882 tested13883) (pair tested13884 tested13885)) (pair (pair tested13886 tested13888) (pair tested13889 (pair tested13890 tested13891)))) (pair (pair (pair tested13892 tested13894) (pair tested13895 (pair tested13896 tested13897))) (pair (pair tested13898 tested13900) (pair tested13901 (pair tested13902 tested13903)))))) (pair (pair (pair (pair (pair tested13904 tested13905) (pair tested13906 tested13907)) (pair (pair tested13908 tested13909) (pair tested13910 (pair tested13911 tested13912)))) (pair (pair (pair tested13913 tested13914) (pair tested13915 (pair tested13916 tested13917))) (pair (pair tested13918 tested13919) (pair tested13920 (pair tested13921 tested13922))))) (pair (pair (pair (pair tested13924 tested13925) (pair tested13926 (pair tested13927 tested13929))) (pair (pair tested13930 tested13931) (pair tested13932 (pair tested13933 tested13934)))) (pair (pair (pair tested13936 tested13937) (pair tested13938 (pair tested13939 tested13940))) (pair (pair tested13941 tested13942) (pair tested13943 (pair tested13944 tested13945))))))))

end A366724.Junco
#print axioms A366724.Junco.page13778
