import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at55778 : batch kept 55778 2 = true := by decide +kernel
theorem tested55778 : Done 55778 55780 := lane at55778
theorem at55780p0 : part 55780 0 = true := by decide +kernel
theorem at55780p1 : part 55780 1 = true := by decide +kernel
theorem at55780p2 : part 55780 2 = true := by decide +kernel
theorem at55780p3 : part 55780 3 = true := by decide +kernel
theorem tested55780 : Done 55780 55781 := one (join at55780p0 at55780p1 at55780p2 at55780p3)
theorem at55781 : batch kept 55781 2 = true := by decide +kernel
theorem tested55781 : Done 55781 55783 := lane at55781
theorem at55783 : job kept 55783 = true := by decide +kernel
theorem tested55783 : Done 55783 55784 := one at55783
theorem at55784 : job kept 55784 = true := by decide +kernel
theorem tested55784 : Done 55784 55785 := one at55784
theorem at55785p0 : part 55785 0 = true := by decide +kernel
theorem at55785p1 : part 55785 1 = true := by decide +kernel
theorem at55785p2 : part 55785 2 = true := by decide +kernel
theorem at55785p3 : part 55785 3 = true := by decide +kernel
theorem tested55785 : Done 55785 55786 := one (join at55785p0 at55785p1 at55785p2 at55785p3)
theorem at55786 : job kept 55786 = true := by decide +kernel
theorem tested55786 : Done 55786 55787 := one at55786
theorem at55787 : batch kept 55787 2 = true := by decide +kernel
theorem tested55787 : Done 55787 55789 := lane at55787
theorem at55789 : job kept 55789 = true := by decide +kernel
theorem tested55789 : Done 55789 55790 := one at55789
theorem at55790 : batch kept 55790 2 = true := by decide +kernel
theorem tested55790 : Done 55790 55792 := lane at55790
theorem at55792p0 : part 55792 0 = true := by decide +kernel
theorem at55792p1 : part 55792 1 = true := by decide +kernel
theorem at55792p2 : part 55792 2 = true := by decide +kernel
theorem at55792p3 : part 55792 3 = true := by decide +kernel
theorem tested55792 : Done 55792 55793 := one (join at55792p0 at55792p1 at55792p2 at55792p3)
theorem at55793 : job kept 55793 = true := by decide +kernel
theorem tested55793 : Done 55793 55794 := one at55793
theorem at55794 : job kept 55794 = true := by decide +kernel
theorem tested55794 : Done 55794 55795 := one at55794
theorem at55795 : job kept 55795 = true := by decide +kernel
theorem tested55795 : Done 55795 55796 := one at55795
theorem at55796 : job kept 55796 = true := by decide +kernel
theorem tested55796 : Done 55796 55797 := one at55796
theorem at55797 : job kept 55797 = true := by decide +kernel
theorem tested55797 : Done 55797 55798 := one at55797
theorem at55798 : job kept 55798 = true := by decide +kernel
theorem tested55798 : Done 55798 55799 := one at55798
theorem at55799 : job kept 55799 = true := by decide +kernel
theorem tested55799 : Done 55799 55800 := one at55799
theorem at55800 : job kept 55800 = true := by decide +kernel
theorem tested55800 : Done 55800 55801 := one at55800
theorem at55801p0 : part 55801 0 = true := by decide +kernel
theorem at55801p1 : part 55801 1 = true := by decide +kernel
theorem at55801p2 : part 55801 2 = true := by decide +kernel
theorem at55801p3 : part 55801 3 = true := by decide +kernel
theorem tested55801 : Done 55801 55802 := one (join at55801p0 at55801p1 at55801p2 at55801p3)
theorem at55802 : batch kept 55802 2 = true := by decide +kernel
theorem tested55802 : Done 55802 55804 := lane at55802
theorem at55804p0 : part 55804 0 = true := by decide +kernel
theorem at55804p1 : part 55804 1 = true := by decide +kernel
theorem at55804p2 : part 55804 2 = true := by decide +kernel
theorem at55804p3 : part 55804 3 = true := by decide +kernel
theorem tested55804 : Done 55804 55805 := one (join at55804p0 at55804p1 at55804p2 at55804p3)
theorem at55805 : job kept 55805 = true := by decide +kernel
theorem tested55805 : Done 55805 55806 := one at55805
theorem at55806 : job kept 55806 = true := by decide +kernel
theorem tested55806 : Done 55806 55807 := one at55806
theorem at55807 : batch kept 55807 2 = true := by decide +kernel
theorem tested55807 : Done 55807 55809 := lane at55807
theorem at55809 : job kept 55809 = true := by decide +kernel
theorem tested55809 : Done 55809 55810 := one at55809
theorem at55810p0 : part 55810 0 = true := by decide +kernel
theorem at55810p1 : part 55810 1 = true := by decide +kernel
theorem at55810p2 : part 55810 2 = true := by decide +kernel
theorem at55810p3 : part 55810 3 = true := by decide +kernel
theorem tested55810 : Done 55810 55811 := one (join at55810p0 at55810p1 at55810p2 at55810p3)
theorem at55811 : job kept 55811 = true := by decide +kernel
theorem tested55811 : Done 55811 55812 := one at55811
theorem at55812 : job kept 55812 = true := by decide +kernel
theorem tested55812 : Done 55812 55813 := one at55812
theorem at55813 : job kept 55813 = true := by decide +kernel
theorem tested55813 : Done 55813 55814 := one at55813
theorem at55814 : batch kept 55814 2 = true := by decide +kernel
theorem tested55814 : Done 55814 55816 := lane at55814
theorem at55816p0 : part 55816 0 = true := by decide +kernel
theorem at55816p1 : part 55816 1 = true := by decide +kernel
theorem at55816p2 : part 55816 2 = true := by decide +kernel
theorem at55816p3 : part 55816 3 = true := by decide +kernel
theorem tested55816 : Done 55816 55817 := one (join at55816p0 at55816p1 at55816p2 at55816p3)
theorem at55817 : batch kept 55817 2 = true := by decide +kernel
theorem tested55817 : Done 55817 55819 := lane at55817
theorem at55819 : job kept 55819 = true := by decide +kernel
theorem tested55819 : Done 55819 55820 := one at55819
theorem at55820 : batch kept 55820 2 = true := by decide +kernel
theorem tested55820 : Done 55820 55822 := lane at55820
theorem at55822 : batch kept 55822 2 = true := by decide +kernel
theorem tested55822 : Done 55822 55824 := lane at55822
theorem at55824p0 : part 55824 0 = true := by decide +kernel
theorem at55824p1 : part 55824 1 = true := by decide +kernel
theorem at55824p2 : part 55824 2 = true := by decide +kernel
theorem at55824p3 : part 55824 3 = true := by decide +kernel
theorem tested55824 : Done 55824 55825 := one (join at55824p0 at55824p1 at55824p2 at55824p3)
theorem at55825p0 : part 55825 0 = true := by decide +kernel
theorem at55825p1 : part 55825 1 = true := by decide +kernel
theorem at55825p2 : part 55825 2 = true := by decide +kernel
theorem at55825p3 : part 55825 3 = true := by decide +kernel
theorem tested55825 : Done 55825 55826 := one (join at55825p0 at55825p1 at55825p2 at55825p3)
theorem at55826 : batch kept 55826 2 = true := by decide +kernel
theorem tested55826 : Done 55826 55828 := lane at55826
theorem at55828 : job kept 55828 = true := by decide +kernel
theorem tested55828 : Done 55828 55829 := one at55828
theorem at55829 : batch kept 55829 2 = true := by decide +kernel
theorem tested55829 : Done 55829 55831 := lane at55829
theorem at55831 : job kept 55831 = true := by decide +kernel
theorem tested55831 : Done 55831 55832 := one at55831
theorem at55832 : job kept 55832 = true := by decide +kernel
theorem tested55832 : Done 55832 55833 := one at55832
theorem at55833 : job kept 55833 = true := by decide +kernel
theorem tested55833 : Done 55833 55834 := one at55833
theorem at55834p0 : part 55834 0 = true := by decide +kernel
theorem at55834p1 : part 55834 1 = true := by decide +kernel
theorem at55834p2 : part 55834 2 = true := by decide +kernel
theorem at55834p3 : part 55834 3 = true := by decide +kernel
theorem tested55834 : Done 55834 55835 := one (join at55834p0 at55834p1 at55834p2 at55834p3)
theorem at55835 : job kept 55835 = true := by decide +kernel
theorem tested55835 : Done 55835 55836 := one at55835
theorem at55836 : job kept 55836 = true := by decide +kernel
theorem tested55836 : Done 55836 55837 := one at55836
theorem at55837 : batch kept 55837 2 = true := by decide +kernel
theorem tested55837 : Done 55837 55839 := lane at55837
theorem at55839 : job kept 55839 = true := by decide +kernel
theorem tested55839 : Done 55839 55840 := one at55839
theorem at55840p0 : part 55840 0 = true := by decide +kernel
theorem at55840p1 : part 55840 1 = true := by decide +kernel
theorem at55840p2 : part 55840 2 = true := by decide +kernel
theorem at55840p3 : part 55840 3 = true := by decide +kernel
theorem tested55840 : Done 55840 55841 := one (join at55840p0 at55840p1 at55840p2 at55840p3)
theorem at55841 : job kept 55841 = true := by decide +kernel
theorem tested55841 : Done 55841 55842 := one at55841
theorem at55842 : job kept 55842 = true := by decide +kernel
theorem tested55842 : Done 55842 55843 := one at55842
theorem at55843 : batch kept 55843 2 = true := by decide +kernel
theorem tested55843 : Done 55843 55845 := lane at55843
theorem at55845 : job kept 55845 = true := by decide +kernel
theorem tested55845 : Done 55845 55846 := one at55845
theorem at55846 : job kept 55846 = true := by decide +kernel
theorem tested55846 : Done 55846 55847 := one at55846
theorem at55847 : job kept 55847 = true := by decide +kernel
theorem tested55847 : Done 55847 55848 := one at55847
theorem at55848 : job kept 55848 = true := by decide +kernel
theorem tested55848 : Done 55848 55849 := one at55848
theorem at55849p0 : part 55849 0 = true := by decide +kernel
theorem at55849p1 : part 55849 1 = true := by decide +kernel
theorem at55849p2 : part 55849 2 = true := by decide +kernel
theorem at55849p3 : part 55849 3 = true := by decide +kernel
theorem tested55849 : Done 55849 55850 := one (join at55849p0 at55849p1 at55849p2 at55849p3)
theorem at55850 : batch kept 55850 2 = true := by decide +kernel
theorem tested55850 : Done 55850 55852 := lane at55850
theorem at55852p0 : part 55852 0 = true := by decide +kernel
theorem at55852p1 : part 55852 1 = true := by decide +kernel
theorem at55852p2 : part 55852 2 = true := by decide +kernel
theorem at55852p3 : part 55852 3 = true := by decide +kernel
theorem tested55852 : Done 55852 55853 := one (join at55852p0 at55852p1 at55852p2 at55852p3)
theorem at55853 : job kept 55853 = true := by decide +kernel
theorem tested55853 : Done 55853 55854 := one at55853
theorem at55854 : job kept 55854 = true := by decide +kernel
theorem tested55854 : Done 55854 55855 := one at55854
theorem at55855 : job kept 55855 = true := by decide +kernel
theorem tested55855 : Done 55855 55856 := one at55855
theorem at55856 : job kept 55856 = true := by decide +kernel
theorem tested55856 : Done 55856 55857 := one at55856
theorem at55857 : job kept 55857 = true := by decide +kernel
theorem tested55857 : Done 55857 55858 := one at55857
theorem at55858 : job kept 55858 = true := by decide +kernel
theorem tested55858 : Done 55858 55859 := one at55858
theorem at55859 : job kept 55859 = true := by decide +kernel
theorem tested55859 : Done 55859 55860 := one at55859
theorem at55860 : job kept 55860 = true := by decide +kernel
theorem tested55860 : Done 55860 55861 := one at55860
theorem at55861 : job kept 55861 = true := by decide +kernel
theorem tested55861 : Done 55861 55862 := one at55861
theorem at55862 : batch kept 55862 2 = true := by decide +kernel
theorem tested55862 : Done 55862 55864 := lane at55862
theorem at55864p0 : part 55864 0 = true := by decide +kernel
theorem at55864p1 : part 55864 1 = true := by decide +kernel
theorem at55864p2 : part 55864 2 = true := by decide +kernel
theorem at55864p3 : part 55864 3 = true := by decide +kernel
theorem tested55864 : Done 55864 55865 := one (join at55864p0 at55864p1 at55864p2 at55864p3)
theorem at55865 : job kept 55865 = true := by decide +kernel
theorem tested55865 : Done 55865 55866 := one at55865
theorem at55866 : job kept 55866 = true := by decide +kernel
theorem tested55866 : Done 55866 55867 := one at55866
theorem at55867 : batch kept 55867 2 = true := by decide +kernel
theorem tested55867 : Done 55867 55869 := lane at55867
theorem at55869 : job kept 55869 = true := by decide +kernel
theorem tested55869 : Done 55869 55870 := one at55869
theorem at55870 : job kept 55870 = true := by decide +kernel
theorem tested55870 : Done 55870 55871 := one at55870
theorem at55871 : batch kept 55871 2 = true := by decide +kernel
theorem tested55871 : Done 55871 55873 := lane at55871
theorem at55873p0 : part 55873 0 = true := by decide +kernel
theorem at55873p1 : part 55873 1 = true := by decide +kernel
theorem at55873p2 : part 55873 2 = true := by decide +kernel
theorem at55873p3 : part 55873 3 = true := by decide +kernel
theorem tested55873 : Done 55873 55874 := one (join at55873p0 at55873p1 at55873p2 at55873p3)
theorem at55874 : batch kept 55874 2 = true := by decide +kernel
theorem tested55874 : Done 55874 55876 := lane at55874
theorem at55876p0 : part 55876 0 = true := by decide +kernel
theorem at55876p1 : part 55876 1 = true := by decide +kernel
theorem at55876p2 : part 55876 2 = true := by decide +kernel
theorem at55876p3 : part 55876 3 = true := by decide +kernel
theorem tested55876 : Done 55876 55877 := one (join at55876p0 at55876p1 at55876p2 at55876p3)
theorem at55877 : batch kept 55877 2 = true := by decide +kernel
theorem tested55877 : Done 55877 55879 := lane at55877
theorem at55879 : job kept 55879 = true := by decide +kernel
theorem tested55879 : Done 55879 55880 := one at55879
theorem at55880 : job kept 55880 = true := by decide +kernel
theorem tested55880 : Done 55880 55881 := one at55880
theorem at55881 : job kept 55881 = true := by decide +kernel
theorem tested55881 : Done 55881 55882 := one at55881
theorem at55882 : job kept 55882 = true := by decide +kernel
theorem tested55882 : Done 55882 55883 := one at55882
theorem at55883 : job kept 55883 = true := by decide +kernel
theorem tested55883 : Done 55883 55884 := one at55883
theorem at55884 : job kept 55884 = true := by decide +kernel
theorem tested55884 : Done 55884 55885 := one at55884
theorem at55885 : batch kept 55885 2 = true := by decide +kernel
theorem tested55885 : Done 55885 55887 := lane at55885
theorem at55887 : job kept 55887 = true := by decide +kernel
theorem tested55887 : Done 55887 55888 := one at55887
theorem at55888 : job kept 55888 = true := by decide +kernel
theorem tested55888 : Done 55888 55889 := one at55888
theorem at55889 : job kept 55889 = true := by decide +kernel
theorem tested55889 : Done 55889 55890 := one at55889
theorem at55890 : job kept 55890 = true := by decide +kernel
theorem tested55890 : Done 55890 55891 := one at55890
theorem at55891 : job kept 55891 = true := by decide +kernel
theorem tested55891 : Done 55891 55892 := one at55891
theorem at55892 : batch kept 55892 2 = true := by decide +kernel
theorem tested55892 : Done 55892 55894 := lane at55892
theorem at55894p0 : part 55894 0 = true := by decide +kernel
theorem at55894p1 : part 55894 1 = true := by decide +kernel
theorem at55894p2 : part 55894 2 = true := by decide +kernel
theorem at55894p3 : part 55894 3 = true := by decide +kernel
theorem tested55894 : Done 55894 55895 := one (join at55894p0 at55894p1 at55894p2 at55894p3)
theorem at55895 : job kept 55895 = true := by decide +kernel
theorem tested55895 : Done 55895 55896 := one at55895
theorem at55896p0 : part 55896 0 = true := by decide +kernel
theorem at55896p1 : part 55896 1 = true := by decide +kernel
theorem at55896p2 : part 55896 2 = true := by decide +kernel
theorem at55896p3 : part 55896 3 = true := by decide +kernel
theorem tested55896 : Done 55896 55897 := one (join at55896p0 at55896p1 at55896p2 at55896p3)
theorem at55897p0 : part 55897 0 = true := by decide +kernel
theorem at55897p1 : part 55897 1 = true := by decide +kernel
theorem at55897p2 : part 55897 2 = true := by decide +kernel
theorem at55897p3 : part 55897 3 = true := by decide +kernel
theorem tested55897 : Done 55897 55898 := one (join at55897p0 at55897p1 at55897p2 at55897p3)
theorem at55898 : batch kept 55898 2 = true := by decide +kernel
theorem tested55898 : Done 55898 55900 := lane at55898
theorem at55900 : job kept 55900 = true := by decide +kernel
theorem tested55900 : Done 55900 55901 := one at55900
theorem at55901 : batch kept 55901 2 = true := by decide +kernel
theorem tested55901 : Done 55901 55903 := lane at55901
theorem at55903 : job kept 55903 = true := by decide +kernel
theorem tested55903 : Done 55903 55904 := one at55903
theorem at55904 : job kept 55904 = true := by decide +kernel
theorem tested55904 : Done 55904 55905 := one at55904
theorem at55905 : job kept 55905 = true := by decide +kernel
theorem tested55905 : Done 55905 55906 := one at55905
theorem at55906 : job kept 55906 = true := by decide +kernel
theorem tested55906 : Done 55906 55907 := one at55906
theorem at55907 : job kept 55907 = true := by decide +kernel
theorem tested55907 : Done 55907 55908 := one at55907
theorem at55908 : job kept 55908 = true := by decide +kernel
theorem tested55908 : Done 55908 55909 := one at55908
theorem at55909 : job kept 55909 = true := by decide +kernel
theorem tested55909 : Done 55909 55910 := one at55909
theorem at55910 : job kept 55910 = true := by decide +kernel
theorem tested55910 : Done 55910 55911 := one at55910
theorem at55911 : job kept 55911 = true := by decide +kernel
theorem tested55911 : Done 55911 55912 := one at55911
theorem at55912 : job kept 55912 = true := by decide +kernel
theorem tested55912 : Done 55912 55913 := one at55912
theorem at55913 : job kept 55913 = true := by decide +kernel
theorem tested55913 : Done 55913 55914 := one at55913
theorem at55914 : job kept 55914 = true := by decide +kernel
theorem tested55914 : Done 55914 55915 := one at55914
theorem at55915 : job kept 55915 = true := by decide +kernel
theorem tested55915 : Done 55915 55916 := one at55915
theorem at55916 : batch kept 55916 2 = true := by decide +kernel
theorem tested55916 : Done 55916 55918 := lane at55916
theorem at55918 : job kept 55918 = true := by decide +kernel
theorem tested55918 : Done 55918 55919 := one at55918
theorem at55919 : job kept 55919 = true := by decide +kernel
theorem tested55919 : Done 55919 55920 := one at55919
theorem at55920 : job kept 55920 = true := by decide +kernel
theorem tested55920 : Done 55920 55921 := one at55920
theorem at55921p0 : part 55921 0 = true := by decide +kernel
theorem at55921p1 : part 55921 1 = true := by decide +kernel
theorem at55921p2 : part 55921 2 = true := by decide +kernel
theorem at55921p3 : part 55921 3 = true := by decide +kernel
theorem tested55921 : Done 55921 55922 := one (join at55921p0 at55921p1 at55921p2 at55921p3)
theorem at55922 : batch kept 55922 2 = true := by decide +kernel
theorem tested55922 : Done 55922 55924 := lane at55922
theorem at55924p0 : part 55924 0 = true := by decide +kernel
theorem at55924p1 : part 55924 1 = true := by decide +kernel
theorem at55924p2 : part 55924 2 = true := by decide +kernel
theorem at55924p3 : part 55924 3 = true := by decide +kernel
theorem tested55924 : Done 55924 55925 := one (join at55924p0 at55924p1 at55924p2 at55924p3)
theorem at55925 : job kept 55925 = true := by decide +kernel
theorem tested55925 : Done 55925 55926 := one at55925
theorem at55926 : job kept 55926 = true := by decide +kernel
theorem tested55926 : Done 55926 55927 := one at55926
theorem at55927 : batch kept 55927 2 = true := by decide +kernel
theorem tested55927 : Done 55927 55929 := lane at55927
theorem at55929p0 : part 55929 0 = true := by decide +kernel
theorem at55929p1 : part 55929 1 = true := by decide +kernel
theorem at55929p2 : part 55929 2 = true := by decide +kernel
theorem at55929p3 : part 55929 3 = true := by decide +kernel
theorem tested55929 : Done 55929 55930 := one (join at55929p0 at55929p1 at55929p2 at55929p3)
theorem at55930 : job kept 55930 = true := by decide +kernel
theorem tested55930 : Done 55930 55931 := one at55930
theorem at55931 : job kept 55931 = true := by decide +kernel
theorem tested55931 : Done 55931 55932 := one at55931
theorem at55932 : job kept 55932 = true := by decide +kernel
theorem tested55932 : Done 55932 55933 := one at55932
theorem at55933 : batch kept 55933 2 = true := by decide +kernel
theorem tested55933 : Done 55933 55935 := lane at55933
theorem at55935 : job kept 55935 = true := by decide +kernel
theorem tested55935 : Done 55935 55936 := one at55935
theorem at55936p0 : part 55936 0 = true := by decide +kernel
theorem at55936p1 : part 55936 1 = true := by decide +kernel
theorem at55936p2 : part 55936 2 = true := by decide +kernel
theorem at55936p3 : part 55936 3 = true := by decide +kernel
theorem tested55936 : Done 55936 55937 := one (join at55936p0 at55936p1 at55936p2 at55936p3)
theorem at55937 : job kept 55937 = true := by decide +kernel
theorem tested55937 : Done 55937 55938 := one at55937
theorem at55938 : job kept 55938 = true := by decide +kernel
theorem tested55938 : Done 55938 55939 := one at55938
theorem at55939 : job kept 55939 = true := by decide +kernel
theorem tested55939 : Done 55939 55940 := one at55939
theorem at55940 : batch kept 55940 2 = true := by decide +kernel
theorem tested55940 : Done 55940 55942 := lane at55940
theorem at55942 : batch kept 55942 2 = true := by decide +kernel
theorem tested55942 : Done 55942 55944 := lane at55942
theorem at55944 : job kept 55944 = true := by decide +kernel
theorem tested55944 : Done 55944 55945 := one at55944
theorem at55945p0 : part 55945 0 = true := by decide +kernel
theorem at55945p1 : part 55945 1 = true := by decide +kernel
theorem at55945p2 : part 55945 2 = true := by decide +kernel
theorem at55945p3 : part 55945 3 = true := by decide +kernel
theorem tested55945 : Done 55945 55946 := one (join at55945p0 at55945p1 at55945p2 at55945p3)
theorem at55946 : batch kept 55946 2 = true := by decide +kernel
theorem tested55946 : Done 55946 55948 := lane at55946
theorem at55948 : job kept 55948 = true := by decide +kernel
theorem tested55948 : Done 55948 55949 := one at55948
theorem at55949 : job kept 55949 = true := by decide +kernel
theorem tested55949 : Done 55949 55950 := one at55949
theorem at55950 : job kept 55950 = true := by decide +kernel
theorem tested55950 : Done 55950 55951 := one at55950
theorem at55951 : job kept 55951 = true := by decide +kernel
theorem tested55951 : Done 55951 55952 := one at55951
theorem at55952 : job kept 55952 = true := by decide +kernel
theorem tested55952 : Done 55952 55953 := one at55952
theorem at55953 : job kept 55953 = true := by decide +kernel
theorem tested55953 : Done 55953 55954 := one at55953
theorem at55954 : job kept 55954 = true := by decide +kernel
theorem tested55954 : Done 55954 55955 := one at55954
theorem at55955 : job kept 55955 = true := by decide +kernel
theorem tested55955 : Done 55955 55956 := one at55955
theorem at55956 : job kept 55956 = true := by decide +kernel
theorem tested55956 : Done 55956 55957 := one at55956
theorem at55957 : batch kept 55957 2 = true := by decide +kernel
theorem tested55957 : Done 55957 55959 := lane at55957
theorem at55959 : job kept 55959 = true := by decide +kernel
theorem tested55959 : Done 55959 55960 := one at55959
theorem at55960p0 : part 55960 0 = true := by decide +kernel
theorem at55960p1 : part 55960 1 = true := by decide +kernel
theorem at55960p2 : part 55960 2 = true := by decide +kernel
theorem at55960p3 : part 55960 3 = true := by decide +kernel
theorem tested55960 : Done 55960 55961 := one (join at55960p0 at55960p1 at55960p2 at55960p3)
theorem at55961 : job kept 55961 = true := by decide +kernel
theorem tested55961 : Done 55961 55962 := one at55961
theorem at55962 : batch kept 55962 2 = true := by decide +kernel
theorem tested55962 : Done 55962 55964 := lane at55962
theorem at55964 : job kept 55964 = true := by decide +kernel
theorem tested55964 : Done 55964 55965 := one at55964
theorem at55965 : job kept 55965 = true := by decide +kernel
theorem tested55965 : Done 55965 55966 := one at55965
theorem at55966p0 : part 55966 0 = true := by decide +kernel
theorem at55966p1 : part 55966 1 = true := by decide +kernel
theorem at55966p2 : part 55966 2 = true := by decide +kernel
theorem at55966p3 : part 55966 3 = true := by decide +kernel
theorem tested55966 : Done 55966 55967 := one (join at55966p0 at55966p1 at55966p2 at55966p3)
theorem at55967 : batch kept 55967 2 = true := by decide +kernel
theorem tested55967 : Done 55967 55969 := lane at55967
theorem at55969p0 : part 55969 0 = true := by decide +kernel
theorem at55969p1 : part 55969 1 = true := by decide +kernel
theorem at55969p2 : part 55969 2 = true := by decide +kernel
theorem at55969p3 : part 55969 3 = true := by decide +kernel
theorem tested55969 : Done 55969 55970 := one (join at55969p0 at55969p1 at55969p2 at55969p3)
theorem at55970 : batch kept 55970 2 = true := by decide +kernel
theorem tested55970 : Done 55970 55972 := lane at55970
theorem at55972 : job kept 55972 = true := by decide +kernel
theorem tested55972 : Done 55972 55973 := one at55972
theorem at55973 : job kept 55973 = true := by decide +kernel
theorem tested55973 : Done 55973 55974 := one at55973
theorem at55974 : job kept 55974 = true := by decide +kernel
theorem tested55974 : Done 55974 55975 := one at55974
theorem at55975 : job kept 55975 = true := by decide +kernel
theorem tested55975 : Done 55975 55976 := one at55975
theorem at55976 : job kept 55976 = true := by decide +kernel
theorem tested55976 : Done 55976 55977 := one at55976
theorem at55977 : job kept 55977 = true := by decide +kernel
theorem tested55977 : Done 55977 55978 := one at55977
theorem at55978 : job kept 55978 = true := by decide +kernel
theorem tested55978 : Done 55978 55979 := one at55978
theorem at55979 : job kept 55979 = true := by decide +kernel
theorem tested55979 : Done 55979 55980 := one at55979
theorem at55980 : job kept 55980 = true := by decide +kernel
theorem tested55980 : Done 55980 55981 := one at55980
theorem at55981 : job kept 55981 = true := by decide +kernel
theorem tested55981 : Done 55981 55982 := one at55981
theorem at55982 : batch kept 55982 2 = true := by decide +kernel
theorem tested55982 : Done 55982 55984 := lane at55982
theorem at55984p0 : part 55984 0 = true := by decide +kernel
theorem at55984p1 : part 55984 1 = true := by decide +kernel
theorem at55984p2 : part 55984 2 = true := by decide +kernel
theorem at55984p3 : part 55984 3 = true := by decide +kernel
theorem tested55984 : Done 55984 55985 := one (join at55984p0 at55984p1 at55984p2 at55984p3)
theorem at55985 : job kept 55985 = true := by decide +kernel
theorem tested55985 : Done 55985 55986 := one at55985
theorem at55986 : job kept 55986 = true := by decide +kernel
theorem tested55986 : Done 55986 55987 := one at55986
theorem at55987 : job kept 55987 = true := by decide +kernel
theorem tested55987 : Done 55987 55988 := one at55987
theorem at55988 : batch kept 55988 2 = true := by decide +kernel
theorem tested55988 : Done 55988 55990 := lane at55988
theorem at55990 : job kept 55990 = true := by decide +kernel
theorem tested55990 : Done 55990 55991 := one at55990
theorem at55991 : job kept 55991 = true := by decide +kernel
theorem tested55991 : Done 55991 55992 := one at55991
theorem at55992 : job kept 55992 = true := by decide +kernel
theorem tested55992 : Done 55992 55993 := one at55992
theorem at55993 : job kept 55993 = true := by decide +kernel
theorem tested55993 : Done 55993 55994 := one at55993
theorem at55994 : job kept 55994 = true := by decide +kernel
theorem tested55994 : Done 55994 55995 := one at55994
theorem at55995 : job kept 55995 = true := by decide +kernel
theorem tested55995 : Done 55995 55996 := one at55995
theorem at55996p0 : part 55996 0 = true := by decide +kernel
theorem at55996p1 : part 55996 1 = true := by decide +kernel
theorem at55996p2 : part 55996 2 = true := by decide +kernel
theorem at55996p3 : part 55996 3 = true := by decide +kernel
theorem tested55996 : Done 55996 55997 := one (join at55996p0 at55996p1 at55996p2 at55996p3)
theorem at55997 : batch kept 55997 2 = true := by decide +kernel
theorem tested55997 : Done 55997 55999 := lane at55997
theorem at55999 : job kept 55999 = true := by decide +kernel
theorem tested55999 : Done 55999 56000 := one at55999
theorem at56000 : job kept 56000 = true := by decide +kernel
theorem tested56000 : Done 56000 56001 := one at56000
theorem at56001p0 : part 56001 0 = true := by decide +kernel
theorem at56001p1 : part 56001 1 = true := by decide +kernel
theorem at56001p2 : part 56001 2 = true := by decide +kernel
theorem at56001p3 : part 56001 3 = true := by decide +kernel
theorem tested56001 : Done 56001 56002 := one (join at56001p0 at56001p1 at56001p2 at56001p3)
theorem at56002 : job kept 56002 = true := by decide +kernel
theorem tested56002 : Done 56002 56003 := one at56002
theorem at56003 : job kept 56003 = true := by decide +kernel
theorem tested56003 : Done 56003 56004 := one at56003
theorem at56004 : job kept 56004 = true := by decide +kernel
theorem tested56004 : Done 56004 56005 := one at56004
theorem at56005 : job kept 56005 = true := by decide +kernel
theorem tested56005 : Done 56005 56006 := one at56005
theorem at56006 : batch kept 56006 2 = true := by decide +kernel
theorem tested56006 : Done 56006 56008 := lane at56006
theorem at56008p0 : part 56008 0 = true := by decide +kernel
theorem at56008p1 : part 56008 1 = true := by decide +kernel
theorem at56008p2 : part 56008 2 = true := by decide +kernel
theorem at56008p3 : part 56008 3 = true := by decide +kernel
theorem tested56008 : Done 56008 56009 := one (join at56008p0 at56008p1 at56008p2 at56008p3)
theorem at56009 : job kept 56009 = true := by decide +kernel
theorem tested56009 : Done 56009 56010 := one at56009
theorem at56010 : job kept 56010 = true := by decide +kernel
theorem tested56010 : Done 56010 56011 := one at56010
theorem at56011 : job kept 56011 = true := by decide +kernel
theorem tested56011 : Done 56011 56012 := one at56011
theorem at56012 : batch kept 56012 2 = true := by decide +kernel
theorem tested56012 : Done 56012 56014 := lane at56012
theorem at56014 : job kept 56014 = true := by decide +kernel
theorem tested56014 : Done 56014 56015 := one at56014
theorem at56015 : job kept 56015 = true := by decide +kernel
theorem tested56015 : Done 56015 56016 := one at56015
theorem at56016p0 : part 56016 0 = true := by decide +kernel
theorem at56016p1 : part 56016 1 = true := by decide +kernel
theorem at56016p2 : part 56016 2 = true := by decide +kernel
theorem at56016p3 : part 56016 3 = true := by decide +kernel
theorem tested56016 : Done 56016 56017 := one (join at56016p0 at56016p1 at56016p2 at56016p3)
theorem at56017 : job kept 56017 = true := by decide +kernel
theorem tested56017 : Done 56017 56018 := one at56017
theorem at56018 : batch kept 56018 2 = true := by decide +kernel
theorem tested56018 : Done 56018 56020 := lane at56018
theorem at56020p0 : part 56020 0 = true := by decide +kernel
theorem at56020p1 : part 56020 1 = true := by decide +kernel
theorem at56020p2 : part 56020 2 = true := by decide +kernel
theorem at56020p3 : part 56020 3 = true := by decide +kernel
theorem tested56020 : Done 56020 56021 := one (join at56020p0 at56020p1 at56020p2 at56020p3)

theorem page55778 : Done 55778 56021 :=
  (pair (pair (pair (pair (pair (pair (pair tested55778 (pair tested55780 tested55781)) (pair tested55783 (pair tested55784 tested55785))) (pair (pair tested55786 (pair tested55787 tested55789)) (pair tested55790 (pair tested55792 tested55793)))) (pair (pair (pair tested55794 (pair tested55795 tested55796)) (pair tested55797 (pair tested55798 tested55799))) (pair (pair tested55800 (pair tested55801 tested55802)) (pair (pair tested55804 tested55805) (pair tested55806 tested55807))))) (pair (pair (pair (pair tested55809 (pair tested55810 tested55811)) (pair tested55812 (pair tested55813 tested55814))) (pair (pair tested55816 (pair tested55817 tested55819)) (pair tested55820 (pair tested55822 tested55824)))) (pair (pair (pair tested55825 (pair tested55826 tested55828)) (pair tested55829 (pair tested55831 tested55832))) (pair (pair tested55833 (pair tested55834 tested55835)) (pair (pair tested55836 tested55837) (pair tested55839 tested55840)))))) (pair (pair (pair (pair (pair tested55841 (pair tested55842 tested55843)) (pair tested55845 (pair tested55846 tested55847))) (pair (pair tested55848 (pair tested55849 tested55850)) (pair tested55852 (pair tested55853 tested55854)))) (pair (pair (pair tested55855 (pair tested55856 tested55857)) (pair tested55858 (pair tested55859 tested55860))) (pair (pair tested55861 (pair tested55862 tested55864)) (pair (pair tested55865 tested55866) (pair tested55867 tested55869))))) (pair (pair (pair (pair tested55870 (pair tested55871 tested55873)) (pair tested55874 (pair tested55876 tested55877))) (pair (pair tested55879 (pair tested55880 tested55881)) (pair (pair tested55882 tested55883) (pair tested55884 tested55885)))) (pair (pair (pair tested55887 (pair tested55888 tested55889)) (pair tested55890 (pair tested55891 tested55892))) (pair (pair tested55894 (pair tested55895 tested55896)) (pair (pair tested55897 tested55898) (pair tested55900 tested55901))))))) (pair (pair (pair (pair (pair (pair tested55903 (pair tested55904 tested55905)) (pair tested55906 (pair tested55907 tested55908))) (pair (pair tested55909 (pair tested55910 tested55911)) (pair tested55912 (pair tested55913 tested55914)))) (pair (pair (pair tested55915 (pair tested55916 tested55918)) (pair tested55919 (pair tested55920 tested55921))) (pair (pair tested55922 (pair tested55924 tested55925)) (pair (pair tested55926 tested55927) (pair tested55929 tested55930))))) (pair (pair (pair (pair tested55931 (pair tested55932 tested55933)) (pair tested55935 (pair tested55936 tested55937))) (pair (pair tested55938 (pair tested55939 tested55940)) (pair tested55942 (pair tested55944 tested55945)))) (pair (pair (pair tested55946 (pair tested55948 tested55949)) (pair tested55950 (pair tested55951 tested55952))) (pair (pair tested55953 (pair tested55954 tested55955)) (pair (pair tested55956 tested55957) (pair tested55959 tested55960)))))) (pair (pair (pair (pair (pair tested55961 (pair tested55962 tested55964)) (pair tested55965 (pair tested55966 tested55967))) (pair (pair tested55969 (pair tested55970 tested55972)) (pair tested55973 (pair tested55974 tested55975)))) (pair (pair (pair tested55976 (pair tested55977 tested55978)) (pair tested55979 (pair tested55980 tested55981))) (pair (pair tested55982 (pair tested55984 tested55985)) (pair (pair tested55986 tested55987) (pair tested55988 tested55990))))) (pair (pair (pair (pair tested55991 (pair tested55992 tested55993)) (pair tested55994 (pair tested55995 tested55996))) (pair (pair tested55997 (pair tested55999 tested56000)) (pair (pair tested56001 tested56002) (pair tested56003 tested56004)))) (pair (pair (pair tested56005 (pair tested56006 tested56008)) (pair tested56009 (pair tested56010 tested56011))) (pair (pair tested56012 (pair tested56014 tested56015)) (pair (pair tested56016 tested56017) (pair tested56018 tested56020))))))))

end A366724.Junco
#print axioms A366724.Junco.page55778
