import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at51803 : job kept 51803 = true := by decide +kernel
theorem tested51803 : Done 51803 51804 := one at51803
theorem at51804 : job kept 51804 = true := by decide +kernel
theorem tested51804 : Done 51804 51805 := one at51804
theorem at51805 : job kept 51805 = true := by decide +kernel
theorem tested51805 : Done 51805 51806 := one at51805
theorem at51806 : batch kept 51806 2 = true := by decide +kernel
theorem tested51806 : Done 51806 51808 := lane at51806
theorem at51808p0 : part 51808 0 = true := by decide +kernel
theorem at51808p1 : part 51808 1 = true := by decide +kernel
theorem at51808p2 : part 51808 2 = true := by decide +kernel
theorem at51808p3 : part 51808 3 = true := by decide +kernel
theorem tested51808 : Done 51808 51809 := one (join at51808p0 at51808p1 at51808p2 at51808p3)
theorem at51809 : job kept 51809 = true := by decide +kernel
theorem tested51809 : Done 51809 51810 := one at51809
theorem at51810 : job kept 51810 = true := by decide +kernel
theorem tested51810 : Done 51810 51811 := one at51810
theorem at51811 : job kept 51811 = true := by decide +kernel
theorem tested51811 : Done 51811 51812 := one at51811
theorem at51812 : batch kept 51812 2 = true := by decide +kernel
theorem tested51812 : Done 51812 51814 := lane at51812
theorem at51814 : job kept 51814 = true := by decide +kernel
theorem tested51814 : Done 51814 51815 := one at51814
theorem at51815 : job kept 51815 = true := by decide +kernel
theorem tested51815 : Done 51815 51816 := one at51815
theorem at51816p0 : part 51816 0 = true := by decide +kernel
theorem at51816p1 : part 51816 1 = true := by decide +kernel
theorem at51816p2 : part 51816 2 = true := by decide +kernel
theorem at51816p3 : part 51816 3 = true := by decide +kernel
theorem tested51816 : Done 51816 51817 := one (join at51816p0 at51816p1 at51816p2 at51816p3)
theorem at51817 : job kept 51817 = true := by decide +kernel
theorem tested51817 : Done 51817 51818 := one at51817
theorem at51818 : batch kept 51818 2 = true := by decide +kernel
theorem tested51818 : Done 51818 51820 := lane at51818
theorem at51820p0 : part 51820 0 = true := by decide +kernel
theorem at51820p1 : part 51820 1 = true := by decide +kernel
theorem at51820p2 : part 51820 2 = true := by decide +kernel
theorem at51820p3 : part 51820 3 = true := by decide +kernel
theorem tested51820 : Done 51820 51821 := one (join at51820p0 at51820p1 at51820p2 at51820p3)
theorem at51821 : batch kept 51821 2 = true := by decide +kernel
theorem tested51821 : Done 51821 51823 := lane at51821
theorem at51823 : job kept 51823 = true := by decide +kernel
theorem tested51823 : Done 51823 51824 := one at51823
theorem at51824 : job kept 51824 = true := by decide +kernel
theorem tested51824 : Done 51824 51825 := one at51824
theorem at51825 : job kept 51825 = true := by decide +kernel
theorem tested51825 : Done 51825 51826 := one at51825
theorem at51826 : job kept 51826 = true := by decide +kernel
theorem tested51826 : Done 51826 51827 := one at51826
theorem at51827 : job kept 51827 = true := by decide +kernel
theorem tested51827 : Done 51827 51828 := one at51827
theorem at51828 : job kept 51828 = true := by decide +kernel
theorem tested51828 : Done 51828 51829 := one at51828
theorem at51829 : job kept 51829 = true := by decide +kernel
theorem tested51829 : Done 51829 51830 := one at51829
theorem at51830 : batch kept 51830 2 = true := by decide +kernel
theorem tested51830 : Done 51830 51832 := lane at51830
theorem at51832 : job kept 51832 = true := by decide +kernel
theorem tested51832 : Done 51832 51833 := one at51832
theorem at51833 : job kept 51833 = true := by decide +kernel
theorem tested51833 : Done 51833 51834 := one at51833
theorem at51834 : job kept 51834 = true := by decide +kernel
theorem tested51834 : Done 51834 51835 := one at51834
theorem at51835 : job kept 51835 = true := by decide +kernel
theorem tested51835 : Done 51835 51836 := one at51835
theorem at51836 : job kept 51836 = true := by decide +kernel
theorem tested51836 : Done 51836 51837 := one at51836
theorem at51837 : job kept 51837 = true := by decide +kernel
theorem tested51837 : Done 51837 51838 := one at51837
theorem at51838 : job kept 51838 = true := by decide +kernel
theorem tested51838 : Done 51838 51839 := one at51838
theorem at51839 : job kept 51839 = true := by decide +kernel
theorem tested51839 : Done 51839 51840 := one at51839
theorem at51840 : job kept 51840 = true := by decide +kernel
theorem tested51840 : Done 51840 51841 := one at51840
theorem at51841p0 : part 51841 0 = true := by decide +kernel
theorem at51841p1 : part 51841 1 = true := by decide +kernel
theorem at51841p2 : part 51841 2 = true := by decide +kernel
theorem at51841p3 : part 51841 3 = true := by decide +kernel
theorem tested51841 : Done 51841 51842 := one (join at51841p0 at51841p1 at51841p2 at51841p3)
theorem at51842 : batch kept 51842 2 = true := by decide +kernel
theorem tested51842 : Done 51842 51844 := lane at51842
theorem at51844p0 : part 51844 0 = true := by decide +kernel
theorem at51844p1 : part 51844 1 = true := by decide +kernel
theorem at51844p2 : part 51844 2 = true := by decide +kernel
theorem at51844p3 : part 51844 3 = true := by decide +kernel
theorem tested51844 : Done 51844 51845 := one (join at51844p0 at51844p1 at51844p2 at51844p3)
theorem at51845 : job kept 51845 = true := by decide +kernel
theorem tested51845 : Done 51845 51846 := one at51845
theorem at51846 : job kept 51846 = true := by decide +kernel
theorem tested51846 : Done 51846 51847 := one at51846
theorem at51847 : batch kept 51847 2 = true := by decide +kernel
theorem tested51847 : Done 51847 51849 := lane at51847
theorem at51849 : job kept 51849 = true := by decide +kernel
theorem tested51849 : Done 51849 51850 := one at51849
theorem at51850p0 : part 51850 0 = true := by decide +kernel
theorem at51850p1 : part 51850 1 = true := by decide +kernel
theorem at51850p2 : part 51850 2 = true := by decide +kernel
theorem at51850p3 : part 51850 3 = true := by decide +kernel
theorem tested51850 : Done 51850 51851 := one (join at51850p0 at51850p1 at51850p2 at51850p3)
theorem at51851 : batch kept 51851 2 = true := by decide +kernel
theorem tested51851 : Done 51851 51853 := lane at51851
theorem at51853 : batch kept 51853 2 = true := by decide +kernel
theorem tested51853 : Done 51853 51855 := lane at51853
theorem at51855 : job kept 51855 = true := by decide +kernel
theorem tested51855 : Done 51855 51856 := one at51855
theorem at51856p0 : part 51856 0 = true := by decide +kernel
theorem at51856p1 : part 51856 1 = true := by decide +kernel
theorem at51856p2 : part 51856 2 = true := by decide +kernel
theorem at51856p3 : part 51856 3 = true := by decide +kernel
theorem tested51856 : Done 51856 51857 := one (join at51856p0 at51856p1 at51856p2 at51856p3)
theorem at51857 : job kept 51857 = true := by decide +kernel
theorem tested51857 : Done 51857 51858 := one at51857
theorem at51858 : job kept 51858 = true := by decide +kernel
theorem tested51858 : Done 51858 51859 := one at51858
theorem at51859 : job kept 51859 = true := by decide +kernel
theorem tested51859 : Done 51859 51860 := one at51859
theorem at51860 : batch kept 51860 2 = true := by decide +kernel
theorem tested51860 : Done 51860 51862 := lane at51860
theorem at51862 : job kept 51862 = true := by decide +kernel
theorem tested51862 : Done 51862 51863 := one at51862
theorem at51863 : job kept 51863 = true := by decide +kernel
theorem tested51863 : Done 51863 51864 := one at51863
theorem at51864p0 : part 51864 0 = true := by decide +kernel
theorem at51864p1 : part 51864 1 = true := by decide +kernel
theorem at51864p2 : part 51864 2 = true := by decide +kernel
theorem at51864p3 : part 51864 3 = true := by decide +kernel
theorem tested51864 : Done 51864 51865 := one (join at51864p0 at51864p1 at51864p2 at51864p3)
theorem at51865p0 : part 51865 0 = true := by decide +kernel
theorem at51865p1 : part 51865 1 = true := by decide +kernel
theorem at51865p2 : part 51865 2 = true := by decide +kernel
theorem at51865p3 : part 51865 3 = true := by decide +kernel
theorem tested51865 : Done 51865 51866 := one (join at51865p0 at51865p1 at51865p2 at51865p3)
theorem at51866 : batch kept 51866 2 = true := by decide +kernel
theorem tested51866 : Done 51866 51868 := lane at51866
theorem at51868 : job kept 51868 = true := by decide +kernel
theorem tested51868 : Done 51868 51869 := one at51868
theorem at51869 : batch kept 51869 2 = true := by decide +kernel
theorem tested51869 : Done 51869 51871 := lane at51869
theorem at51871 : job kept 51871 = true := by decide +kernel
theorem tested51871 : Done 51871 51872 := one at51871
theorem at51872 : job kept 51872 = true := by decide +kernel
theorem tested51872 : Done 51872 51873 := one at51872
theorem at51873 : job kept 51873 = true := by decide +kernel
theorem tested51873 : Done 51873 51874 := one at51873
theorem at51874 : job kept 51874 = true := by decide +kernel
theorem tested51874 : Done 51874 51875 := one at51874
theorem at51875 : job kept 51875 = true := by decide +kernel
theorem tested51875 : Done 51875 51876 := one at51875
theorem at51876p0 : part 51876 0 = true := by decide +kernel
theorem at51876p1 : part 51876 1 = true := by decide +kernel
theorem at51876p2 : part 51876 2 = true := by decide +kernel
theorem at51876p3 : part 51876 3 = true := by decide +kernel
theorem tested51876 : Done 51876 51877 := one (join at51876p0 at51876p1 at51876p2 at51876p3)
theorem at51877 : batch kept 51877 2 = true := by decide +kernel
theorem tested51877 : Done 51877 51879 := lane at51877
theorem at51879 : job kept 51879 = true := by decide +kernel
theorem tested51879 : Done 51879 51880 := one at51879
theorem at51880 : job kept 51880 = true := by decide +kernel
theorem tested51880 : Done 51880 51881 := one at51880
theorem at51881 : job kept 51881 = true := by decide +kernel
theorem tested51881 : Done 51881 51882 := one at51881
theorem at51882 : job kept 51882 = true := by decide +kernel
theorem tested51882 : Done 51882 51883 := one at51882
theorem at51883 : job kept 51883 = true := by decide +kernel
theorem tested51883 : Done 51883 51884 := one at51883
theorem at51884 : job kept 51884 = true := by decide +kernel
theorem tested51884 : Done 51884 51885 := one at51884
theorem at51885 : job kept 51885 = true := by decide +kernel
theorem tested51885 : Done 51885 51886 := one at51885
theorem at51886p0 : part 51886 0 = true := by decide +kernel
theorem at51886p1 : part 51886 1 = true := by decide +kernel
theorem at51886p2 : part 51886 2 = true := by decide +kernel
theorem at51886p3 : part 51886 3 = true := by decide +kernel
theorem tested51886 : Done 51886 51887 := one (join at51886p0 at51886p1 at51886p2 at51886p3)
theorem at51887 : batch kept 51887 2 = true := by decide +kernel
theorem tested51887 : Done 51887 51889 := lane at51887
theorem at51889p0 : part 51889 0 = true := by decide +kernel
theorem at51889p1 : part 51889 1 = true := by decide +kernel
theorem at51889p2 : part 51889 2 = true := by decide +kernel
theorem at51889p3 : part 51889 3 = true := by decide +kernel
theorem tested51889 : Done 51889 51890 := one (join at51889p0 at51889p1 at51889p2 at51889p3)
theorem at51890 : batch kept 51890 2 = true := by decide +kernel
theorem tested51890 : Done 51890 51892 := lane at51890
theorem at51892p0 : part 51892 0 = true := by decide +kernel
theorem at51892p1 : part 51892 1 = true := by decide +kernel
theorem at51892p2 : part 51892 2 = true := by decide +kernel
theorem at51892p3 : part 51892 3 = true := by decide +kernel
theorem tested51892 : Done 51892 51893 := one (join at51892p0 at51892p1 at51892p2 at51892p3)
theorem at51893 : job kept 51893 = true := by decide +kernel
theorem tested51893 : Done 51893 51894 := one at51893
theorem at51894 : job kept 51894 = true := by decide +kernel
theorem tested51894 : Done 51894 51895 := one at51894
theorem at51895 : job kept 51895 = true := by decide +kernel
theorem tested51895 : Done 51895 51896 := one at51895
theorem at51896 : job kept 51896 = true := by decide +kernel
theorem tested51896 : Done 51896 51897 := one at51896
theorem at51897 : job kept 51897 = true := by decide +kernel
theorem tested51897 : Done 51897 51898 := one at51897
theorem at51898 : job kept 51898 = true := by decide +kernel
theorem tested51898 : Done 51898 51899 := one at51898
theorem at51899 : job kept 51899 = true := by decide +kernel
theorem tested51899 : Done 51899 51900 := one at51899
theorem at51900p0 : part 51900 0 = true := by decide +kernel
theorem at51900p1 : part 51900 1 = true := by decide +kernel
theorem at51900p2 : part 51900 2 = true := by decide +kernel
theorem at51900p3 : part 51900 3 = true := by decide +kernel
theorem tested51900 : Done 51900 51901 := one (join at51900p0 at51900p1 at51900p2 at51900p3)
theorem at51901 : job kept 51901 = true := by decide +kernel
theorem tested51901 : Done 51901 51902 := one at51901
theorem at51902 : batch kept 51902 2 = true := by decide +kernel
theorem tested51902 : Done 51902 51904 := lane at51902
theorem at51904p0 : part 51904 0 = true := by decide +kernel
theorem at51904p1 : part 51904 1 = true := by decide +kernel
theorem at51904p2 : part 51904 2 = true := by decide +kernel
theorem at51904p3 : part 51904 3 = true := by decide +kernel
theorem tested51904 : Done 51904 51905 := one (join at51904p0 at51904p1 at51904p2 at51904p3)
theorem at51905 : job kept 51905 = true := by decide +kernel
theorem tested51905 : Done 51905 51906 := one at51905
theorem at51906 : job kept 51906 = true := by decide +kernel
theorem tested51906 : Done 51906 51907 := one at51906
theorem at51907 : job kept 51907 = true := by decide +kernel
theorem tested51907 : Done 51907 51908 := one at51907
theorem at51908 : batch kept 51908 2 = true := by decide +kernel
theorem tested51908 : Done 51908 51910 := lane at51908
theorem at51910 : job kept 51910 = true := by decide +kernel
theorem tested51910 : Done 51910 51911 := one at51910
theorem at51911 : batch kept 51911 2 = true := by decide +kernel
theorem tested51911 : Done 51911 51913 := lane at51911
theorem at51913p0 : part 51913 0 = true := by decide +kernel
theorem at51913p1 : part 51913 1 = true := by decide +kernel
theorem at51913p2 : part 51913 2 = true := by decide +kernel
theorem at51913p3 : part 51913 3 = true := by decide +kernel
theorem tested51913 : Done 51913 51914 := one (join at51913p0 at51913p1 at51913p2 at51913p3)
theorem at51914 : batch kept 51914 2 = true := by decide +kernel
theorem tested51914 : Done 51914 51916 := lane at51914
theorem at51916p0 : part 51916 0 = true := by decide +kernel
theorem at51916p1 : part 51916 1 = true := by decide +kernel
theorem at51916p2 : part 51916 2 = true := by decide +kernel
theorem at51916p3 : part 51916 3 = true := by decide +kernel
theorem tested51916 : Done 51916 51917 := one (join at51916p0 at51916p1 at51916p2 at51916p3)
theorem at51917 : job kept 51917 = true := by decide +kernel
theorem tested51917 : Done 51917 51918 := one at51917
theorem at51918 : job kept 51918 = true := by decide +kernel
theorem tested51918 : Done 51918 51919 := one at51918
theorem at51919 : job kept 51919 = true := by decide +kernel
theorem tested51919 : Done 51919 51920 := one at51919
theorem at51920 : job kept 51920 = true := by decide +kernel
theorem tested51920 : Done 51920 51921 := one at51920
theorem at51921p0 : part 51921 0 = true := by decide +kernel
theorem at51921p1 : part 51921 1 = true := by decide +kernel
theorem at51921p2 : part 51921 2 = true := by decide +kernel
theorem at51921p3 : part 51921 3 = true := by decide +kernel
theorem tested51921 : Done 51921 51922 := one (join at51921p0 at51921p1 at51921p2 at51921p3)
theorem at51922 : batch kept 51922 2 = true := by decide +kernel
theorem tested51922 : Done 51922 51924 := lane at51922
theorem at51924 : job kept 51924 = true := by decide +kernel
theorem tested51924 : Done 51924 51925 := one at51924
theorem at51925 : job kept 51925 = true := by decide +kernel
theorem tested51925 : Done 51925 51926 := one at51925
theorem at51926 : batch kept 51926 2 = true := by decide +kernel
theorem tested51926 : Done 51926 51928 := lane at51926
theorem at51928p0 : part 51928 0 = true := by decide +kernel
theorem at51928p1 : part 51928 1 = true := by decide +kernel
theorem at51928p2 : part 51928 2 = true := by decide +kernel
theorem at51928p3 : part 51928 3 = true := by decide +kernel
theorem tested51928 : Done 51928 51929 := one (join at51928p0 at51928p1 at51928p2 at51928p3)
theorem at51929 : job kept 51929 = true := by decide +kernel
theorem tested51929 : Done 51929 51930 := one at51929
theorem at51930 : job kept 51930 = true := by decide +kernel
theorem tested51930 : Done 51930 51931 := one at51930
theorem at51931 : job kept 51931 = true := by decide +kernel
theorem tested51931 : Done 51931 51932 := one at51931
theorem at51932 : batch kept 51932 2 = true := by decide +kernel
theorem tested51932 : Done 51932 51934 := lane at51932
theorem at51934p0 : part 51934 0 = true := by decide +kernel
theorem at51934p1 : part 51934 1 = true := by decide +kernel
theorem at51934p2 : part 51934 2 = true := by decide +kernel
theorem at51934p3 : part 51934 3 = true := by decide +kernel
theorem tested51934 : Done 51934 51935 := one (join at51934p0 at51934p1 at51934p2 at51934p3)
theorem at51935 : job kept 51935 = true := by decide +kernel
theorem tested51935 : Done 51935 51936 := one at51935
theorem at51936 : job kept 51936 = true := by decide +kernel
theorem tested51936 : Done 51936 51937 := one at51936
theorem at51937 : job kept 51937 = true := by decide +kernel
theorem tested51937 : Done 51937 51938 := one at51937
theorem at51938 : batch kept 51938 2 = true := by decide +kernel
theorem tested51938 : Done 51938 51940 := lane at51938
theorem at51940p0 : part 51940 0 = true := by decide +kernel
theorem at51940p1 : part 51940 1 = true := by decide +kernel
theorem at51940p2 : part 51940 2 = true := by decide +kernel
theorem at51940p3 : part 51940 3 = true := by decide +kernel
theorem tested51940 : Done 51940 51941 := one (join at51940p0 at51940p1 at51940p2 at51940p3)
theorem at51941 : job kept 51941 = true := by decide +kernel
theorem tested51941 : Done 51941 51942 := one at51941
theorem at51942 : job kept 51942 = true := by decide +kernel
theorem tested51942 : Done 51942 51943 := one at51942
theorem at51943 : batch kept 51943 2 = true := by decide +kernel
theorem tested51943 : Done 51943 51945 := lane at51943
theorem at51945 : job kept 51945 = true := by decide +kernel
theorem tested51945 : Done 51945 51946 := one at51945
theorem at51946p0 : part 51946 0 = true := by decide +kernel
theorem at51946p1 : part 51946 1 = true := by decide +kernel
theorem at51946p2 : part 51946 2 = true := by decide +kernel
theorem at51946p3 : part 51946 3 = true := by decide +kernel
theorem tested51946 : Done 51946 51947 := one (join at51946p0 at51946p1 at51946p2 at51946p3)
theorem at51947 : job kept 51947 = true := by decide +kernel
theorem tested51947 : Done 51947 51948 := one at51947
theorem at51948 : job kept 51948 = true := by decide +kernel
theorem tested51948 : Done 51948 51949 := one at51948
theorem at51949 : job kept 51949 = true := by decide +kernel
theorem tested51949 : Done 51949 51950 := one at51949
theorem at51950 : batch kept 51950 2 = true := by decide +kernel
theorem tested51950 : Done 51950 51952 := lane at51950
theorem at51952 : job kept 51952 = true := by decide +kernel
theorem tested51952 : Done 51952 51953 := one at51952
theorem at51953 : job kept 51953 = true := by decide +kernel
theorem tested51953 : Done 51953 51954 := one at51953
theorem at51954 : job kept 51954 = true := by decide +kernel
theorem tested51954 : Done 51954 51955 := one at51954
theorem at51955 : job kept 51955 = true := by decide +kernel
theorem tested51955 : Done 51955 51956 := one at51955
theorem at51956 : job kept 51956 = true := by decide +kernel
theorem tested51956 : Done 51956 51957 := one at51956
theorem at51957 : job kept 51957 = true := by decide +kernel
theorem tested51957 : Done 51957 51958 := one at51957
theorem at51958 : job kept 51958 = true := by decide +kernel
theorem tested51958 : Done 51958 51959 := one at51958
theorem at51959 : job kept 51959 = true := by decide +kernel
theorem tested51959 : Done 51959 51960 := one at51959
theorem at51960 : job kept 51960 = true := by decide +kernel
theorem tested51960 : Done 51960 51961 := one at51960
theorem at51961p0 : part 51961 0 = true := by decide +kernel
theorem at51961p1 : part 51961 1 = true := by decide +kernel
theorem at51961p2 : part 51961 2 = true := by decide +kernel
theorem at51961p3 : part 51961 3 = true := by decide +kernel
theorem tested51961 : Done 51961 51962 := one (join at51961p0 at51961p1 at51961p2 at51961p3)
theorem at51962 : batch kept 51962 2 = true := by decide +kernel
theorem tested51962 : Done 51962 51964 := lane at51962
theorem at51964p0 : part 51964 0 = true := by decide +kernel
theorem at51964p1 : part 51964 1 = true := by decide +kernel
theorem at51964p2 : part 51964 2 = true := by decide +kernel
theorem at51964p3 : part 51964 3 = true := by decide +kernel
theorem tested51964 : Done 51964 51965 := one (join at51964p0 at51964p1 at51964p2 at51964p3)
theorem at51965 : job kept 51965 = true := by decide +kernel
theorem tested51965 : Done 51965 51966 := one at51965
theorem at51966 : job kept 51966 = true := by decide +kernel
theorem tested51966 : Done 51966 51967 := one at51966
theorem at51967 : batch kept 51967 2 = true := by decide +kernel
theorem tested51967 : Done 51967 51969 := lane at51967
theorem at51969p0 : part 51969 0 = true := by decide +kernel
theorem at51969p1 : part 51969 1 = true := by decide +kernel
theorem at51969p2 : part 51969 2 = true := by decide +kernel
theorem at51969p3 : part 51969 3 = true := by decide +kernel
theorem tested51969 : Done 51969 51970 := one (join at51969p0 at51969p1 at51969p2 at51969p3)
theorem at51970p0 : part 51970 0 = true := by decide +kernel
theorem at51970p1 : part 51970 1 = true := by decide +kernel
theorem at51970p2 : part 51970 2 = true := by decide +kernel
theorem at51970p3 : part 51970 3 = true := by decide +kernel
theorem tested51970 : Done 51970 51971 := one (join at51970p0 at51970p1 at51970p2 at51970p3)
theorem at51971 : job kept 51971 = true := by decide +kernel
theorem tested51971 : Done 51971 51972 := one at51971
theorem at51972 : job kept 51972 = true := by decide +kernel
theorem tested51972 : Done 51972 51973 := one at51972
theorem at51973 : batch kept 51973 2 = true := by decide +kernel
theorem tested51973 : Done 51973 51975 := lane at51973
theorem at51975 : job kept 51975 = true := by decide +kernel
theorem tested51975 : Done 51975 51976 := one at51975
theorem at51976p0 : part 51976 0 = true := by decide +kernel
theorem at51976p1 : part 51976 1 = true := by decide +kernel
theorem at51976p2 : part 51976 2 = true := by decide +kernel
theorem at51976p3 : part 51976 3 = true := by decide +kernel
theorem tested51976 : Done 51976 51977 := one (join at51976p0 at51976p1 at51976p2 at51976p3)
theorem at51977 : batch kept 51977 2 = true := by decide +kernel
theorem tested51977 : Done 51977 51979 := lane at51977
theorem at51979 : job kept 51979 = true := by decide +kernel
theorem tested51979 : Done 51979 51980 := one at51979
theorem at51980 : job kept 51980 = true := by decide +kernel
theorem tested51980 : Done 51980 51981 := one at51980
theorem at51981 : job kept 51981 = true := by decide +kernel
theorem tested51981 : Done 51981 51982 := one at51981
theorem at51982 : job kept 51982 = true := by decide +kernel
theorem tested51982 : Done 51982 51983 := one at51982
theorem at51983 : job kept 51983 = true := by decide +kernel
theorem tested51983 : Done 51983 51984 := one at51983
theorem at51984p0 : part 51984 0 = true := by decide +kernel
theorem at51984p1 : part 51984 1 = true := by decide +kernel
theorem at51984p2 : part 51984 2 = true := by decide +kernel
theorem at51984p3 : part 51984 3 = true := by decide +kernel
theorem tested51984 : Done 51984 51985 := one (join at51984p0 at51984p1 at51984p2 at51984p3)
theorem at51985p0 : part 51985 0 = true := by decide +kernel
theorem at51985p1 : part 51985 1 = true := by decide +kernel
theorem at51985p2 : part 51985 2 = true := by decide +kernel
theorem at51985p3 : part 51985 3 = true := by decide +kernel
theorem tested51985 : Done 51985 51986 := one (join at51985p0 at51985p1 at51985p2 at51985p3)
theorem at51986 : batch kept 51986 2 = true := by decide +kernel
theorem tested51986 : Done 51986 51988 := lane at51986
theorem at51988p0 : part 51988 0 = true := by decide +kernel
theorem at51988p1 : part 51988 1 = true := by decide +kernel
theorem at51988p2 : part 51988 2 = true := by decide +kernel
theorem at51988p3 : part 51988 3 = true := by decide +kernel
theorem tested51988 : Done 51988 51989 := one (join at51988p0 at51988p1 at51988p2 at51988p3)
theorem at51989 : job kept 51989 = true := by decide +kernel
theorem tested51989 : Done 51989 51990 := one at51989
theorem at51990 : job kept 51990 = true := by decide +kernel
theorem tested51990 : Done 51990 51991 := one at51990
theorem at51991 : job kept 51991 = true := by decide +kernel
theorem tested51991 : Done 51991 51992 := one at51991
theorem at51992 : job kept 51992 = true := by decide +kernel
theorem tested51992 : Done 51992 51993 := one at51992
theorem at51993 : job kept 51993 = true := by decide +kernel
theorem tested51993 : Done 51993 51994 := one at51993
theorem at51994 : job kept 51994 = true := by decide +kernel
theorem tested51994 : Done 51994 51995 := one at51994
theorem at51995 : job kept 51995 = true := by decide +kernel
theorem tested51995 : Done 51995 51996 := one at51995
theorem at51996 : job kept 51996 = true := by decide +kernel
theorem tested51996 : Done 51996 51997 := one at51996
theorem at51997 : job kept 51997 = true := by decide +kernel
theorem tested51997 : Done 51997 51998 := one at51997
theorem at51998 : batch kept 51998 2 = true := by decide +kernel
theorem tested51998 : Done 51998 52000 := lane at51998
theorem at52000 : job kept 52000 = true := by decide +kernel
theorem tested52000 : Done 52000 52001 := one at52000
theorem at52001 : job kept 52001 = true := by decide +kernel
theorem tested52001 : Done 52001 52002 := one at52001
theorem at52002 : job kept 52002 = true := by decide +kernel
theorem tested52002 : Done 52002 52003 := one at52002
theorem at52003 : job kept 52003 = true := by decide +kernel
theorem tested52003 : Done 52003 52004 := one at52003
theorem at52004 : job kept 52004 = true := by decide +kernel
theorem tested52004 : Done 52004 52005 := one at52004
theorem at52005 : job kept 52005 = true := by decide +kernel
theorem tested52005 : Done 52005 52006 := one at52005
theorem at52006 : job kept 52006 = true := by decide +kernel
theorem tested52006 : Done 52006 52007 := one at52006
theorem at52007 : batch kept 52007 2 = true := by decide +kernel
theorem tested52007 : Done 52007 52009 := lane at52007
theorem at52009p0 : part 52009 0 = true := by decide +kernel
theorem at52009p1 : part 52009 1 = true := by decide +kernel
theorem at52009p2 : part 52009 2 = true := by decide +kernel
theorem at52009p3 : part 52009 3 = true := by decide +kernel
theorem tested52009 : Done 52009 52010 := one (join at52009p0 at52009p1 at52009p2 at52009p3)
theorem at52010 : batch kept 52010 2 = true := by decide +kernel
theorem tested52010 : Done 52010 52012 := lane at52010
theorem at52012p0 : part 52012 0 = true := by decide +kernel
theorem at52012p1 : part 52012 1 = true := by decide +kernel
theorem at52012p2 : part 52012 2 = true := by decide +kernel
theorem at52012p3 : part 52012 3 = true := by decide +kernel
theorem tested52012 : Done 52012 52013 := one (join at52012p0 at52012p1 at52012p2 at52012p3)
theorem at52013 : batch kept 52013 2 = true := by decide +kernel
theorem tested52013 : Done 52013 52015 := lane at52013
theorem at52015 : job kept 52015 = true := by decide +kernel
theorem tested52015 : Done 52015 52016 := one at52015
theorem at52016 : job kept 52016 = true := by decide +kernel
theorem tested52016 : Done 52016 52017 := one at52016
theorem at52017 : job kept 52017 = true := by decide +kernel
theorem tested52017 : Done 52017 52018 := one at52017
theorem at52018 : job kept 52018 = true := by decide +kernel
theorem tested52018 : Done 52018 52019 := one at52018
theorem at52019 : job kept 52019 = true := by decide +kernel
theorem tested52019 : Done 52019 52020 := one at52019
theorem at52020 : job kept 52020 = true := by decide +kernel
theorem tested52020 : Done 52020 52021 := one at52020
theorem at52021 : job kept 52021 = true := by decide +kernel
theorem tested52021 : Done 52021 52022 := one at52021
theorem at52022 : batch kept 52022 2 = true := by decide +kernel
theorem tested52022 : Done 52022 52024 := lane at52022
theorem at52024p0 : part 52024 0 = true := by decide +kernel
theorem at52024p1 : part 52024 1 = true := by decide +kernel
theorem at52024p2 : part 52024 2 = true := by decide +kernel
theorem at52024p3 : part 52024 3 = true := by decide +kernel
theorem tested52024 : Done 52024 52025 := one (join at52024p0 at52024p1 at52024p2 at52024p3)
theorem at52025 : job kept 52025 = true := by decide +kernel
theorem tested52025 : Done 52025 52026 := one at52025
theorem at52026 : job kept 52026 = true := by decide +kernel
theorem tested52026 : Done 52026 52027 := one at52026
theorem at52027 : batch kept 52027 2 = true := by decide +kernel
theorem tested52027 : Done 52027 52029 := lane at52027
theorem at52029 : job kept 52029 = true := by decide +kernel
theorem tested52029 : Done 52029 52030 := one at52029
theorem at52030p0 : part 52030 0 = true := by decide +kernel
theorem at52030p1 : part 52030 1 = true := by decide +kernel
theorem at52030p2 : part 52030 2 = true := by decide +kernel
theorem at52030p3 : part 52030 3 = true := by decide +kernel
theorem tested52030 : Done 52030 52031 := one (join at52030p0 at52030p1 at52030p2 at52030p3)
theorem at52031 : job kept 52031 = true := by decide +kernel
theorem tested52031 : Done 52031 52032 := one at52031
theorem at52032 : job kept 52032 = true := by decide +kernel
theorem tested52032 : Done 52032 52033 := one at52032

theorem page51803 : Done 51803 52033 :=
  (pair (pair (pair (pair (pair (pair (pair tested51803 (pair tested51804 tested51805)) (pair tested51806 (pair tested51808 tested51809))) (pair (pair tested51810 (pair tested51811 tested51812)) (pair tested51814 (pair tested51815 tested51816)))) (pair (pair (pair tested51817 (pair tested51818 tested51820)) (pair tested51821 (pair tested51823 tested51824))) (pair (pair tested51825 (pair tested51826 tested51827)) (pair tested51828 (pair tested51829 tested51830))))) (pair (pair (pair (pair tested51832 (pair tested51833 tested51834)) (pair tested51835 (pair tested51836 tested51837))) (pair (pair tested51838 (pair tested51839 tested51840)) (pair tested51841 (pair tested51842 tested51844)))) (pair (pair (pair tested51845 (pair tested51846 tested51847)) (pair tested51849 (pair tested51850 tested51851))) (pair (pair tested51853 (pair tested51855 tested51856)) (pair tested51857 (pair tested51858 tested51859)))))) (pair (pair (pair (pair (pair tested51860 (pair tested51862 tested51863)) (pair tested51864 (pair tested51865 tested51866))) (pair (pair tested51868 (pair tested51869 tested51871)) (pair tested51872 (pair tested51873 tested51874)))) (pair (pair (pair tested51875 (pair tested51876 tested51877)) (pair tested51879 (pair tested51880 tested51881))) (pair (pair tested51882 (pair tested51883 tested51884)) (pair tested51885 (pair tested51886 tested51887))))) (pair (pair (pair (pair tested51889 (pair tested51890 tested51892)) (pair tested51893 (pair tested51894 tested51895))) (pair (pair tested51896 (pair tested51897 tested51898)) (pair tested51899 (pair tested51900 tested51901)))) (pair (pair (pair tested51902 (pair tested51904 tested51905)) (pair tested51906 (pair tested51907 tested51908))) (pair (pair tested51910 (pair tested51911 tested51913)) (pair (pair tested51914 tested51916) (pair tested51917 tested51918))))))) (pair (pair (pair (pair (pair (pair tested51919 (pair tested51920 tested51921)) (pair tested51922 (pair tested51924 tested51925))) (pair (pair tested51926 (pair tested51928 tested51929)) (pair tested51930 (pair tested51931 tested51932)))) (pair (pair (pair tested51934 (pair tested51935 tested51936)) (pair tested51937 (pair tested51938 tested51940))) (pair (pair tested51941 (pair tested51942 tested51943)) (pair tested51945 (pair tested51946 tested51947))))) (pair (pair (pair (pair tested51948 (pair tested51949 tested51950)) (pair tested51952 (pair tested51953 tested51954))) (pair (pair tested51955 (pair tested51956 tested51957)) (pair tested51958 (pair tested51959 tested51960)))) (pair (pair (pair tested51961 (pair tested51962 tested51964)) (pair tested51965 (pair tested51966 tested51967))) (pair (pair tested51969 (pair tested51970 tested51971)) (pair tested51972 (pair tested51973 tested51975)))))) (pair (pair (pair (pair (pair tested51976 (pair tested51977 tested51979)) (pair tested51980 (pair tested51981 tested51982))) (pair (pair tested51983 (pair tested51984 tested51985)) (pair tested51986 (pair tested51988 tested51989)))) (pair (pair (pair tested51990 (pair tested51991 tested51992)) (pair tested51993 (pair tested51994 tested51995))) (pair (pair tested51996 (pair tested51997 tested51998)) (pair tested52000 (pair tested52001 tested52002))))) (pair (pair (pair (pair tested52003 (pair tested52004 tested52005)) (pair tested52006 (pair tested52007 tested52009))) (pair (pair tested52010 (pair tested52012 tested52013)) (pair tested52015 (pair tested52016 tested52017)))) (pair (pair (pair tested52018 (pair tested52019 tested52020)) (pair tested52021 (pair tested52022 tested52024))) (pair (pair tested52025 (pair tested52026 tested52027)) (pair (pair tested52029 tested52030) (pair tested52031 tested52032))))))))

end A366724.Junco
#print axioms A366724.Junco.page51803
