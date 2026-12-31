import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at54823 : job kept 54823 = true := by decide +kernel
theorem tested54823 : Done 54823 54824 := one at54823
theorem at54824 : job kept 54824 = true := by decide +kernel
theorem tested54824 : Done 54824 54825 := one at54824
theorem at54825p0 : part 54825 0 = true := by decide +kernel
theorem at54825p1 : part 54825 1 = true := by decide +kernel
theorem at54825p2 : part 54825 2 = true := by decide +kernel
theorem at54825p3 : part 54825 3 = true := by decide +kernel
theorem tested54825 : Done 54825 54826 := one (join at54825p0 at54825p1 at54825p2 at54825p3)
theorem at54826p0 : part 54826 0 = true := by decide +kernel
theorem at54826p1 : part 54826 1 = true := by decide +kernel
theorem at54826p2 : part 54826 2 = true := by decide +kernel
theorem at54826p3 : part 54826 3 = true := by decide +kernel
theorem tested54826 : Done 54826 54827 := one (join at54826p0 at54826p1 at54826p2 at54826p3)
theorem at54827 : batch kept 54827 2 = true := by decide +kernel
theorem tested54827 : Done 54827 54829 := lane at54827
theorem at54829 : job kept 54829 = true := by decide +kernel
theorem tested54829 : Done 54829 54830 := one at54829
theorem at54830 : batch kept 54830 2 = true := by decide +kernel
theorem tested54830 : Done 54830 54832 := lane at54830
theorem at54832p0 : part 54832 0 = true := by decide +kernel
theorem at54832p1 : part 54832 1 = true := by decide +kernel
theorem at54832p2 : part 54832 2 = true := by decide +kernel
theorem at54832p3 : part 54832 3 = true := by decide +kernel
theorem tested54832 : Done 54832 54833 := one (join at54832p0 at54832p1 at54832p2 at54832p3)
theorem at54833 : job kept 54833 = true := by decide +kernel
theorem tested54833 : Done 54833 54834 := one at54833
theorem at54834 : job kept 54834 = true := by decide +kernel
theorem tested54834 : Done 54834 54835 := one at54834
theorem at54835 : job kept 54835 = true := by decide +kernel
theorem tested54835 : Done 54835 54836 := one at54835
theorem at54836 : batch kept 54836 2 = true := by decide +kernel
theorem tested54836 : Done 54836 54838 := lane at54836
theorem at54838 : job kept 54838 = true := by decide +kernel
theorem tested54838 : Done 54838 54839 := one at54838
theorem at54839 : job kept 54839 = true := by decide +kernel
theorem tested54839 : Done 54839 54840 := one at54839
theorem at54840 : job kept 54840 = true := by decide +kernel
theorem tested54840 : Done 54840 54841 := one at54840
theorem at54841p0 : part 54841 0 = true := by decide +kernel
theorem at54841p1 : part 54841 1 = true := by decide +kernel
theorem at54841p2 : part 54841 2 = true := by decide +kernel
theorem at54841p3 : part 54841 3 = true := by decide +kernel
theorem tested54841 : Done 54841 54842 := one (join at54841p0 at54841p1 at54841p2 at54841p3)
theorem at54842 : batch kept 54842 2 = true := by decide +kernel
theorem tested54842 : Done 54842 54844 := lane at54842
theorem at54844p0 : part 54844 0 = true := by decide +kernel
theorem at54844p1 : part 54844 1 = true := by decide +kernel
theorem at54844p2 : part 54844 2 = true := by decide +kernel
theorem at54844p3 : part 54844 3 = true := by decide +kernel
theorem tested54844 : Done 54844 54845 := one (join at54844p0 at54844p1 at54844p2 at54844p3)
theorem at54845 : job kept 54845 = true := by decide +kernel
theorem tested54845 : Done 54845 54846 := one at54845
theorem at54846 : job kept 54846 = true := by decide +kernel
theorem tested54846 : Done 54846 54847 := one at54846
theorem at54847 : batch kept 54847 2 = true := by decide +kernel
theorem tested54847 : Done 54847 54849 := lane at54847
theorem at54849 : job kept 54849 = true := by decide +kernel
theorem tested54849 : Done 54849 54850 := one at54849
theorem at54850 : job kept 54850 = true := by decide +kernel
theorem tested54850 : Done 54850 54851 := one at54850
theorem at54851 : job kept 54851 = true := by decide +kernel
theorem tested54851 : Done 54851 54852 := one at54851
theorem at54852 : job kept 54852 = true := by decide +kernel
theorem tested54852 : Done 54852 54853 := one at54852
theorem at54853 : job kept 54853 = true := by decide +kernel
theorem tested54853 : Done 54853 54854 := one at54853
theorem at54854 : batch kept 54854 2 = true := by decide +kernel
theorem tested54854 : Done 54854 54856 := lane at54854
theorem at54856p0 : part 54856 0 = true := by decide +kernel
theorem at54856p1 : part 54856 1 = true := by decide +kernel
theorem at54856p2 : part 54856 2 = true := by decide +kernel
theorem at54856p3 : part 54856 3 = true := by decide +kernel
theorem tested54856 : Done 54856 54857 := one (join at54856p0 at54856p1 at54856p2 at54856p3)
theorem at54857 : job kept 54857 = true := by decide +kernel
theorem tested54857 : Done 54857 54858 := one at54857
theorem at54858 : job kept 54858 = true := by decide +kernel
theorem tested54858 : Done 54858 54859 := one at54858
theorem at54859 : job kept 54859 = true := by decide +kernel
theorem tested54859 : Done 54859 54860 := one at54859
theorem at54860 : job kept 54860 = true := by decide +kernel
theorem tested54860 : Done 54860 54861 := one at54860
theorem at54861 : job kept 54861 = true := by decide +kernel
theorem tested54861 : Done 54861 54862 := one at54861
theorem at54862 : batch kept 54862 2 = true := by decide +kernel
theorem tested54862 : Done 54862 54864 := lane at54862
theorem at54864 : job kept 54864 = true := by decide +kernel
theorem tested54864 : Done 54864 54865 := one at54864
theorem at54865p0 : part 54865 0 = true := by decide +kernel
theorem at54865p1 : part 54865 1 = true := by decide +kernel
theorem at54865p2 : part 54865 2 = true := by decide +kernel
theorem at54865p3 : part 54865 3 = true := by decide +kernel
theorem tested54865 : Done 54865 54866 := one (join at54865p0 at54865p1 at54865p2 at54865p3)
theorem at54866 : batch kept 54866 2 = true := by decide +kernel
theorem tested54866 : Done 54866 54868 := lane at54866
theorem at54868p0 : part 54868 0 = true := by decide +kernel
theorem at54868p1 : part 54868 1 = true := by decide +kernel
theorem at54868p2 : part 54868 2 = true := by decide +kernel
theorem at54868p3 : part 54868 3 = true := by decide +kernel
theorem tested54868 : Done 54868 54869 := one (join at54868p0 at54868p1 at54868p2 at54868p3)
theorem at54869 : job kept 54869 = true := by decide +kernel
theorem tested54869 : Done 54869 54870 := one at54869
theorem at54870 : job kept 54870 = true := by decide +kernel
theorem tested54870 : Done 54870 54871 := one at54870
theorem at54871 : job kept 54871 = true := by decide +kernel
theorem tested54871 : Done 54871 54872 := one at54871
theorem at54872 : job kept 54872 = true := by decide +kernel
theorem tested54872 : Done 54872 54873 := one at54872
theorem at54873 : job kept 54873 = true := by decide +kernel
theorem tested54873 : Done 54873 54874 := one at54873
theorem at54874p0 : part 54874 0 = true := by decide +kernel
theorem at54874p1 : part 54874 1 = true := by decide +kernel
theorem at54874p2 : part 54874 2 = true := by decide +kernel
theorem at54874p3 : part 54874 3 = true := by decide +kernel
theorem tested54874 : Done 54874 54875 := one (join at54874p0 at54874p1 at54874p2 at54874p3)
theorem at54875 : job kept 54875 = true := by decide +kernel
theorem tested54875 : Done 54875 54876 := one at54875
theorem at54876 : job kept 54876 = true := by decide +kernel
theorem tested54876 : Done 54876 54877 := one at54876
theorem at54877 : batch kept 54877 2 = true := by decide +kernel
theorem tested54877 : Done 54877 54879 := lane at54877
theorem at54879 : job kept 54879 = true := by decide +kernel
theorem tested54879 : Done 54879 54880 := one at54879
theorem at54880 : job kept 54880 = true := by decide +kernel
theorem tested54880 : Done 54880 54881 := one at54880
theorem at54881 : job kept 54881 = true := by decide +kernel
theorem tested54881 : Done 54881 54882 := one at54881
theorem at54882 : job kept 54882 = true := by decide +kernel
theorem tested54882 : Done 54882 54883 := one at54882
theorem at54883 : batch kept 54883 2 = true := by decide +kernel
theorem tested54883 : Done 54883 54885 := lane at54883
theorem at54885 : job kept 54885 = true := by decide +kernel
theorem tested54885 : Done 54885 54886 := one at54885
theorem at54886p0 : part 54886 0 = true := by decide +kernel
theorem at54886p1 : part 54886 1 = true := by decide +kernel
theorem at54886p2 : part 54886 2 = true := by decide +kernel
theorem at54886p3 : part 54886 3 = true := by decide +kernel
theorem tested54886 : Done 54886 54887 := one (join at54886p0 at54886p1 at54886p2 at54886p3)
theorem at54887 : job kept 54887 = true := by decide +kernel
theorem tested54887 : Done 54887 54888 := one at54887
theorem at54888 : job kept 54888 = true := by decide +kernel
theorem tested54888 : Done 54888 54889 := one at54888
theorem at54889p0 : part 54889 0 = true := by decide +kernel
theorem at54889p1 : part 54889 1 = true := by decide +kernel
theorem at54889p2 : part 54889 2 = true := by decide +kernel
theorem at54889p3 : part 54889 3 = true := by decide +kernel
theorem tested54889 : Done 54889 54890 := one (join at54889p0 at54889p1 at54889p2 at54889p3)
theorem at54890 : batch kept 54890 2 = true := by decide +kernel
theorem tested54890 : Done 54890 54892 := lane at54890
theorem at54892 : job kept 54892 = true := by decide +kernel
theorem tested54892 : Done 54892 54893 := one at54892
theorem at54893 : batch kept 54893 2 = true := by decide +kernel
theorem tested54893 : Done 54893 54895 := lane at54893
theorem at54895 : job kept 54895 = true := by decide +kernel
theorem tested54895 : Done 54895 54896 := one at54895
theorem at54896 : job kept 54896 = true := by decide +kernel
theorem tested54896 : Done 54896 54897 := one at54896
theorem at54897 : job kept 54897 = true := by decide +kernel
theorem tested54897 : Done 54897 54898 := one at54897
theorem at54898 : job kept 54898 = true := by decide +kernel
theorem tested54898 : Done 54898 54899 := one at54898
theorem at54899 : job kept 54899 = true := by decide +kernel
theorem tested54899 : Done 54899 54900 := one at54899
theorem at54900 : job kept 54900 = true := by decide +kernel
theorem tested54900 : Done 54900 54901 := one at54900
theorem at54901 : job kept 54901 = true := by decide +kernel
theorem tested54901 : Done 54901 54902 := one at54901
theorem at54902 : batch kept 54902 2 = true := by decide +kernel
theorem tested54902 : Done 54902 54904 := lane at54902
theorem at54904p0 : part 54904 0 = true := by decide +kernel
theorem at54904p1 : part 54904 1 = true := by decide +kernel
theorem at54904p2 : part 54904 2 = true := by decide +kernel
theorem at54904p3 : part 54904 3 = true := by decide +kernel
theorem tested54904 : Done 54904 54905 := one (join at54904p0 at54904p1 at54904p2 at54904p3)
theorem at54905 : job kept 54905 = true := by decide +kernel
theorem tested54905 : Done 54905 54906 := one at54905
theorem at54906 : job kept 54906 = true := by decide +kernel
theorem tested54906 : Done 54906 54907 := one at54906
theorem at54907 : batch kept 54907 2 = true := by decide +kernel
theorem tested54907 : Done 54907 54909 := lane at54907
theorem at54909 : job kept 54909 = true := by decide +kernel
theorem tested54909 : Done 54909 54910 := one at54909
theorem at54910p0 : part 54910 0 = true := by decide +kernel
theorem at54910p1 : part 54910 1 = true := by decide +kernel
theorem at54910p2 : part 54910 2 = true := by decide +kernel
theorem at54910p3 : part 54910 3 = true := by decide +kernel
theorem tested54910 : Done 54910 54911 := one (join at54910p0 at54910p1 at54910p2 at54910p3)
theorem at54911 : batch kept 54911 2 = true := by decide +kernel
theorem tested54911 : Done 54911 54913 := lane at54911
theorem at54913 : job kept 54913 = true := by decide +kernel
theorem tested54913 : Done 54913 54914 := one at54913
theorem at54914 : batch kept 54914 2 = true := by decide +kernel
theorem tested54914 : Done 54914 54916 := lane at54914
theorem at54916p0 : part 54916 0 = true := by decide +kernel
theorem at54916p1 : part 54916 1 = true := by decide +kernel
theorem at54916p2 : part 54916 2 = true := by decide +kernel
theorem at54916p3 : part 54916 3 = true := by decide +kernel
theorem tested54916 : Done 54916 54917 := one (join at54916p0 at54916p1 at54916p2 at54916p3)
theorem at54917 : batch kept 54917 2 = true := by decide +kernel
theorem tested54917 : Done 54917 54919 := lane at54917
theorem at54919 : job kept 54919 = true := by decide +kernel
theorem tested54919 : Done 54919 54920 := one at54919
theorem at54920 : job kept 54920 = true := by decide +kernel
theorem tested54920 : Done 54920 54921 := one at54920
theorem at54921p0 : part 54921 0 = true := by decide +kernel
theorem at54921p1 : part 54921 1 = true := by decide +kernel
theorem at54921p2 : part 54921 2 = true := by decide +kernel
theorem at54921p3 : part 54921 3 = true := by decide +kernel
theorem tested54921 : Done 54921 54922 := one (join at54921p0 at54921p1 at54921p2 at54921p3)
theorem at54922 : batch kept 54922 2 = true := by decide +kernel
theorem tested54922 : Done 54922 54924 := lane at54922
theorem at54924p0 : part 54924 0 = true := by decide +kernel
theorem at54924p1 : part 54924 1 = true := by decide +kernel
theorem at54924p2 : part 54924 2 = true := by decide +kernel
theorem at54924p3 : part 54924 3 = true := by decide +kernel
theorem tested54924 : Done 54924 54925 := one (join at54924p0 at54924p1 at54924p2 at54924p3)
theorem at54925 : batch kept 54925 2 = true := by decide +kernel
theorem tested54925 : Done 54925 54927 := lane at54925
theorem at54927 : job kept 54927 = true := by decide +kernel
theorem tested54927 : Done 54927 54928 := one at54927
theorem at54928p0 : part 54928 0 = true := by decide +kernel
theorem at54928p1 : part 54928 1 = true := by decide +kernel
theorem at54928p2 : part 54928 2 = true := by decide +kernel
theorem at54928p3 : part 54928 3 = true := by decide +kernel
theorem tested54928 : Done 54928 54929 := one (join at54928p0 at54928p1 at54928p2 at54928p3)
theorem at54929 : job kept 54929 = true := by decide +kernel
theorem tested54929 : Done 54929 54930 := one at54929
theorem at54930 : job kept 54930 = true := by decide +kernel
theorem tested54930 : Done 54930 54931 := one at54930
theorem at54931 : job kept 54931 = true := by decide +kernel
theorem tested54931 : Done 54931 54932 := one at54931
theorem at54932 : batch kept 54932 2 = true := by decide +kernel
theorem tested54932 : Done 54932 54934 := lane at54932
theorem at54934 : job kept 54934 = true := by decide +kernel
theorem tested54934 : Done 54934 54935 := one at54934
theorem at54935 : job kept 54935 = true := by decide +kernel
theorem tested54935 : Done 54935 54936 := one at54935
theorem at54936 : job kept 54936 = true := by decide +kernel
theorem tested54936 : Done 54936 54937 := one at54936
theorem at54937p0 : part 54937 0 = true := by decide +kernel
theorem at54937p1 : part 54937 1 = true := by decide +kernel
theorem at54937p2 : part 54937 2 = true := by decide +kernel
theorem at54937p3 : part 54937 3 = true := by decide +kernel
theorem tested54937 : Done 54937 54938 := one (join at54937p0 at54937p1 at54937p2 at54937p3)
theorem at54938 : batch kept 54938 2 = true := by decide +kernel
theorem tested54938 : Done 54938 54940 := lane at54938
theorem at54940 : job kept 54940 = true := by decide +kernel
theorem tested54940 : Done 54940 54941 := one at54940
theorem at54941 : job kept 54941 = true := by decide +kernel
theorem tested54941 : Done 54941 54942 := one at54941
theorem at54942 : job kept 54942 = true := by decide +kernel
theorem tested54942 : Done 54942 54943 := one at54942
theorem at54943 : job kept 54943 = true := by decide +kernel
theorem tested54943 : Done 54943 54944 := one at54943
theorem at54944 : job kept 54944 = true := by decide +kernel
theorem tested54944 : Done 54944 54945 := one at54944
theorem at54945p0 : part 54945 0 = true := by decide +kernel
theorem at54945p1 : part 54945 1 = true := by decide +kernel
theorem at54945p2 : part 54945 2 = true := by decide +kernel
theorem at54945p3 : part 54945 3 = true := by decide +kernel
theorem tested54945 : Done 54945 54946 := one (join at54945p0 at54945p1 at54945p2 at54945p3)
theorem at54946 : job kept 54946 = true := by decide +kernel
theorem tested54946 : Done 54946 54947 := one at54946
theorem at54947 : batch kept 54947 2 = true := by decide +kernel
theorem tested54947 : Done 54947 54949 := lane at54947
theorem at54949 : job kept 54949 = true := by decide +kernel
theorem tested54949 : Done 54949 54950 := one at54949
theorem at54950 : job kept 54950 = true := by decide +kernel
theorem tested54950 : Done 54950 54951 := one at54950
theorem at54951 : job kept 54951 = true := by decide +kernel
theorem tested54951 : Done 54951 54952 := one at54951
theorem at54952p0 : part 54952 0 = true := by decide +kernel
theorem at54952p1 : part 54952 1 = true := by decide +kernel
theorem at54952p2 : part 54952 2 = true := by decide +kernel
theorem at54952p3 : part 54952 3 = true := by decide +kernel
theorem tested54952 : Done 54952 54953 := one (join at54952p0 at54952p1 at54952p2 at54952p3)
theorem at54953 : job kept 54953 = true := by decide +kernel
theorem tested54953 : Done 54953 54954 := one at54953
theorem at54954 : job kept 54954 = true := by decide +kernel
theorem tested54954 : Done 54954 54955 := one at54954
theorem at54955 : job kept 54955 = true := by decide +kernel
theorem tested54955 : Done 54955 54956 := one at54955
theorem at54956 : batch kept 54956 2 = true := by decide +kernel
theorem tested54956 : Done 54956 54958 := lane at54956
theorem at54958 : job kept 54958 = true := by decide +kernel
theorem tested54958 : Done 54958 54959 := one at54958
theorem at54959 : job kept 54959 = true := by decide +kernel
theorem tested54959 : Done 54959 54960 := one at54959
theorem at54960 : job kept 54960 = true := by decide +kernel
theorem tested54960 : Done 54960 54961 := one at54960
theorem at54961p0 : part 54961 0 = true := by decide +kernel
theorem at54961p1 : part 54961 1 = true := by decide +kernel
theorem at54961p2 : part 54961 2 = true := by decide +kernel
theorem at54961p3 : part 54961 3 = true := by decide +kernel
theorem tested54961 : Done 54961 54962 := one (join at54961p0 at54961p1 at54961p2 at54961p3)
theorem at54962 : batch kept 54962 2 = true := by decide +kernel
theorem tested54962 : Done 54962 54964 := lane at54962
theorem at54964p0 : part 54964 0 = true := by decide +kernel
theorem at54964p1 : part 54964 1 = true := by decide +kernel
theorem at54964p2 : part 54964 2 = true := by decide +kernel
theorem at54964p3 : part 54964 3 = true := by decide +kernel
theorem tested54964 : Done 54964 54965 := one (join at54964p0 at54964p1 at54964p2 at54964p3)
theorem at54965 : job kept 54965 = true := by decide +kernel
theorem tested54965 : Done 54965 54966 := one at54965
theorem at54966 : job kept 54966 = true := by decide +kernel
theorem tested54966 : Done 54966 54967 := one at54966
theorem at54967 : batch kept 54967 2 = true := by decide +kernel
theorem tested54967 : Done 54967 54969 := lane at54967
theorem at54969p0 : part 54969 0 = true := by decide +kernel
theorem at54969p1 : part 54969 1 = true := by decide +kernel
theorem at54969p2 : part 54969 2 = true := by decide +kernel
theorem at54969p3 : part 54969 3 = true := by decide +kernel
theorem tested54969 : Done 54969 54970 := one (join at54969p0 at54969p1 at54969p2 at54969p3)
theorem at54970p0 : part 54970 0 = true := by decide +kernel
theorem at54970p1 : part 54970 1 = true := by decide +kernel
theorem at54970p2 : part 54970 2 = true := by decide +kernel
theorem at54970p3 : part 54970 3 = true := by decide +kernel
theorem tested54970 : Done 54970 54971 := one (join at54970p0 at54970p1 at54970p2 at54970p3)
theorem at54971 : job kept 54971 = true := by decide +kernel
theorem tested54971 : Done 54971 54972 := one at54971
theorem at54972 : job kept 54972 = true := by decide +kernel
theorem tested54972 : Done 54972 54973 := one at54972
theorem at54973 : job kept 54973 = true := by decide +kernel
theorem tested54973 : Done 54973 54974 := one at54973
theorem at54974 : batch kept 54974 2 = true := by decide +kernel
theorem tested54974 : Done 54974 54976 := lane at54974
theorem at54976p0 : part 54976 0 = true := by decide +kernel
theorem at54976p1 : part 54976 1 = true := by decide +kernel
theorem at54976p2 : part 54976 2 = true := by decide +kernel
theorem at54976p3 : part 54976 3 = true := by decide +kernel
theorem tested54976 : Done 54976 54977 := one (join at54976p0 at54976p1 at54976p2 at54976p3)
theorem at54977 : job kept 54977 = true := by decide +kernel
theorem tested54977 : Done 54977 54978 := one at54977
theorem at54978 : job kept 54978 = true := by decide +kernel
theorem tested54978 : Done 54978 54979 := one at54978
theorem at54979 : job kept 54979 = true := by decide +kernel
theorem tested54979 : Done 54979 54980 := one at54979
theorem at54980 : job kept 54980 = true := by decide +kernel
theorem tested54980 : Done 54980 54981 := one at54980
theorem at54981 : job kept 54981 = true := by decide +kernel
theorem tested54981 : Done 54981 54982 := one at54981
theorem at54982 : batch kept 54982 2 = true := by decide +kernel
theorem tested54982 : Done 54982 54984 := lane at54982
theorem at54984p0 : part 54984 0 = true := by decide +kernel
theorem at54984p1 : part 54984 1 = true := by decide +kernel
theorem at54984p2 : part 54984 2 = true := by decide +kernel
theorem at54984p3 : part 54984 3 = true := by decide +kernel
theorem tested54984 : Done 54984 54985 := one (join at54984p0 at54984p1 at54984p2 at54984p3)
theorem at54985p0 : part 54985 0 = true := by decide +kernel
theorem at54985p1 : part 54985 1 = true := by decide +kernel
theorem at54985p2 : part 54985 2 = true := by decide +kernel
theorem at54985p3 : part 54985 3 = true := by decide +kernel
theorem tested54985 : Done 54985 54986 := one (join at54985p0 at54985p1 at54985p2 at54985p3)
theorem at54986 : batch kept 54986 2 = true := by decide +kernel
theorem tested54986 : Done 54986 54988 := lane at54986
theorem at54988 : job kept 54988 = true := by decide +kernel
theorem tested54988 : Done 54988 54989 := one at54988
theorem at54989 : batch kept 54989 2 = true := by decide +kernel
theorem tested54989 : Done 54989 54991 := lane at54989
theorem at54991 : job kept 54991 = true := by decide +kernel
theorem tested54991 : Done 54991 54992 := one at54991
theorem at54992 : job kept 54992 = true := by decide +kernel
theorem tested54992 : Done 54992 54993 := one at54992
theorem at54993 : job kept 54993 = true := by decide +kernel
theorem tested54993 : Done 54993 54994 := one at54993
theorem at54994p0 : part 54994 0 = true := by decide +kernel
theorem at54994p1 : part 54994 1 = true := by decide +kernel
theorem at54994p2 : part 54994 2 = true := by decide +kernel
theorem at54994p3 : part 54994 3 = true := by decide +kernel
theorem tested54994 : Done 54994 54995 := one (join at54994p0 at54994p1 at54994p2 at54994p3)
theorem at54995 : job kept 54995 = true := by decide +kernel
theorem tested54995 : Done 54995 54996 := one at54995
theorem at54996 : job kept 54996 = true := by decide +kernel
theorem tested54996 : Done 54996 54997 := one at54996
theorem at54997 : batch kept 54997 2 = true := by decide +kernel
theorem tested54997 : Done 54997 54999 := lane at54997
theorem at54999 : job kept 54999 = true := by decide +kernel
theorem tested54999 : Done 54999 55000 := one at54999
theorem at55000p0 : part 55000 0 = true := by decide +kernel
theorem at55000p1 : part 55000 1 = true := by decide +kernel
theorem at55000p2 : part 55000 2 = true := by decide +kernel
theorem at55000p3 : part 55000 3 = true := by decide +kernel
theorem tested55000 : Done 55000 55001 := one (join at55000p0 at55000p1 at55000p2 at55000p3)
theorem at55001 : job kept 55001 = true := by decide +kernel
theorem tested55001 : Done 55001 55002 := one at55001
theorem at55002 : batch kept 55002 2 = true := by decide +kernel
theorem tested55002 : Done 55002 55004 := lane at55002
theorem at55004 : job kept 55004 = true := by decide +kernel
theorem tested55004 : Done 55004 55005 := one at55004
theorem at55005 : job kept 55005 = true := by decide +kernel
theorem tested55005 : Done 55005 55006 := one at55005
theorem at55006 : job kept 55006 = true := by decide +kernel
theorem tested55006 : Done 55006 55007 := one at55006
theorem at55007 : job kept 55007 = true := by decide +kernel
theorem tested55007 : Done 55007 55008 := one at55007
theorem at55008 : job kept 55008 = true := by decide +kernel
theorem tested55008 : Done 55008 55009 := one at55008
theorem at55009p0 : part 55009 0 = true := by decide +kernel
theorem at55009p1 : part 55009 1 = true := by decide +kernel
theorem at55009p2 : part 55009 2 = true := by decide +kernel
theorem at55009p3 : part 55009 3 = true := by decide +kernel
theorem tested55009 : Done 55009 55010 := one (join at55009p0 at55009p1 at55009p2 at55009p3)
theorem at55010 : batch kept 55010 2 = true := by decide +kernel
theorem tested55010 : Done 55010 55012 := lane at55010
theorem at55012p0 : part 55012 0 = true := by decide +kernel
theorem at55012p1 : part 55012 1 = true := by decide +kernel
theorem at55012p2 : part 55012 2 = true := by decide +kernel
theorem at55012p3 : part 55012 3 = true := by decide +kernel
theorem tested55012 : Done 55012 55013 := one (join at55012p0 at55012p1 at55012p2 at55012p3)
theorem at55013 : job kept 55013 = true := by decide +kernel
theorem tested55013 : Done 55013 55014 := one at55013
theorem at55014 : job kept 55014 = true := by decide +kernel
theorem tested55014 : Done 55014 55015 := one at55014
theorem at55015 : job kept 55015 = true := by decide +kernel
theorem tested55015 : Done 55015 55016 := one at55015
theorem at55016 : job kept 55016 = true := by decide +kernel
theorem tested55016 : Done 55016 55017 := one at55016
theorem at55017 : job kept 55017 = true := by decide +kernel
theorem tested55017 : Done 55017 55018 := one at55017
theorem at55018 : job kept 55018 = true := by decide +kernel
theorem tested55018 : Done 55018 55019 := one at55018
theorem at55019 : job kept 55019 = true := by decide +kernel
theorem tested55019 : Done 55019 55020 := one at55019
theorem at55020 : job kept 55020 = true := by decide +kernel
theorem tested55020 : Done 55020 55021 := one at55020
theorem at55021 : job kept 55021 = true := by decide +kernel
theorem tested55021 : Done 55021 55022 := one at55021
theorem at55022 : batch kept 55022 2 = true := by decide +kernel
theorem tested55022 : Done 55022 55024 := lane at55022
theorem at55024p0 : part 55024 0 = true := by decide +kernel
theorem at55024p1 : part 55024 1 = true := by decide +kernel
theorem at55024p2 : part 55024 2 = true := by decide +kernel
theorem at55024p3 : part 55024 3 = true := by decide +kernel
theorem tested55024 : Done 55024 55025 := one (join at55024p0 at55024p1 at55024p2 at55024p3)
theorem at55025 : job kept 55025 = true := by decide +kernel
theorem tested55025 : Done 55025 55026 := one at55025
theorem at55026 : job kept 55026 = true := by decide +kernel
theorem tested55026 : Done 55026 55027 := one at55026
theorem at55027 : batch kept 55027 2 = true := by decide +kernel
theorem tested55027 : Done 55027 55029 := lane at55027
theorem at55029 : job kept 55029 = true := by decide +kernel
theorem tested55029 : Done 55029 55030 := one at55029
theorem at55030 : job kept 55030 = true := by decide +kernel
theorem tested55030 : Done 55030 55031 := one at55030
theorem at55031 : job kept 55031 = true := by decide +kernel
theorem tested55031 : Done 55031 55032 := one at55031
theorem at55032 : job kept 55032 = true := by decide +kernel
theorem tested55032 : Done 55032 55033 := one at55032
theorem at55033p0 : part 55033 0 = true := by decide +kernel
theorem at55033p1 : part 55033 1 = true := by decide +kernel
theorem at55033p2 : part 55033 2 = true := by decide +kernel
theorem at55033p3 : part 55033 3 = true := by decide +kernel
theorem tested55033 : Done 55033 55034 := one (join at55033p0 at55033p1 at55033p2 at55033p3)
theorem at55034 : batch kept 55034 2 = true := by decide +kernel
theorem tested55034 : Done 55034 55036 := lane at55034
theorem at55036p0 : part 55036 0 = true := by decide +kernel
theorem at55036p1 : part 55036 1 = true := by decide +kernel
theorem at55036p2 : part 55036 2 = true := by decide +kernel
theorem at55036p3 : part 55036 3 = true := by decide +kernel
theorem tested55036 : Done 55036 55037 := one (join at55036p0 at55036p1 at55036p2 at55036p3)
theorem at55037 : batch kept 55037 2 = true := by decide +kernel
theorem tested55037 : Done 55037 55039 := lane at55037
theorem at55039 : job kept 55039 = true := by decide +kernel
theorem tested55039 : Done 55039 55040 := one at55039
theorem at55040 : job kept 55040 = true := by decide +kernel
theorem tested55040 : Done 55040 55041 := one at55040
theorem at55041p0 : part 55041 0 = true := by decide +kernel
theorem at55041p1 : part 55041 1 = true := by decide +kernel
theorem at55041p2 : part 55041 2 = true := by decide +kernel
theorem at55041p3 : part 55041 3 = true := by decide +kernel
theorem tested55041 : Done 55041 55042 := one (join at55041p0 at55041p1 at55041p2 at55041p3)
theorem at55042 : job kept 55042 = true := by decide +kernel
theorem tested55042 : Done 55042 55043 := one at55042
theorem at55043 : job kept 55043 = true := by decide +kernel
theorem tested55043 : Done 55043 55044 := one at55043
theorem at55044 : job kept 55044 = true := by decide +kernel
theorem tested55044 : Done 55044 55045 := one at55044
theorem at55045 : batch kept 55045 2 = true := by decide +kernel
theorem tested55045 : Done 55045 55047 := lane at55045
theorem at55047 : job kept 55047 = true := by decide +kernel
theorem tested55047 : Done 55047 55048 := one at55047
theorem at55048 : job kept 55048 = true := by decide +kernel
theorem tested55048 : Done 55048 55049 := one at55048
theorem at55049 : job kept 55049 = true := by decide +kernel
theorem tested55049 : Done 55049 55050 := one at55049
theorem at55050 : job kept 55050 = true := by decide +kernel
theorem tested55050 : Done 55050 55051 := one at55050
theorem at55051 : job kept 55051 = true := by decide +kernel
theorem tested55051 : Done 55051 55052 := one at55051
theorem at55052 : batch kept 55052 2 = true := by decide +kernel
theorem tested55052 : Done 55052 55054 := lane at55052
theorem at55054p0 : part 55054 0 = true := by decide +kernel
theorem at55054p1 : part 55054 1 = true := by decide +kernel
theorem at55054p2 : part 55054 2 = true := by decide +kernel
theorem at55054p3 : part 55054 3 = true := by decide +kernel
theorem tested55054 : Done 55054 55055 := one (join at55054p0 at55054p1 at55054p2 at55054p3)
theorem at55055 : job kept 55055 = true := by decide +kernel
theorem tested55055 : Done 55055 55056 := one at55055
theorem at55056p0 : part 55056 0 = true := by decide +kernel
theorem at55056p1 : part 55056 1 = true := by decide +kernel
theorem at55056p2 : part 55056 2 = true := by decide +kernel
theorem at55056p3 : part 55056 3 = true := by decide +kernel
theorem tested55056 : Done 55056 55057 := one (join at55056p0 at55056p1 at55056p2 at55056p3)
theorem at55057p0 : part 55057 0 = true := by decide +kernel
theorem at55057p1 : part 55057 1 = true := by decide +kernel
theorem at55057p2 : part 55057 2 = true := by decide +kernel
theorem at55057p3 : part 55057 3 = true := by decide +kernel
theorem tested55057 : Done 55057 55058 := one (join at55057p0 at55057p1 at55057p2 at55057p3)
theorem at55058 : batch kept 55058 2 = true := by decide +kernel
theorem tested55058 : Done 55058 55060 := lane at55058

theorem page54823 : Done 54823 55060 :=
  (pair (pair (pair (pair (pair (pair (pair tested54823 (pair tested54824 tested54825)) (pair tested54826 (pair tested54827 tested54829))) (pair (pair tested54830 (pair tested54832 tested54833)) (pair tested54834 (pair tested54835 tested54836)))) (pair (pair (pair tested54838 (pair tested54839 tested54840)) (pair tested54841 (pair tested54842 tested54844))) (pair (pair tested54845 (pair tested54846 tested54847)) (pair tested54849 (pair tested54850 tested54851))))) (pair (pair (pair (pair tested54852 (pair tested54853 tested54854)) (pair tested54856 (pair tested54857 tested54858))) (pair (pair tested54859 (pair tested54860 tested54861)) (pair tested54862 (pair tested54864 tested54865)))) (pair (pair (pair tested54866 (pair tested54868 tested54869)) (pair tested54870 (pair tested54871 tested54872))) (pair (pair tested54873 (pair tested54874 tested54875)) (pair (pair tested54876 tested54877) (pair tested54879 tested54880)))))) (pair (pair (pair (pair (pair tested54881 (pair tested54882 tested54883)) (pair tested54885 (pair tested54886 tested54887))) (pair (pair tested54888 (pair tested54889 tested54890)) (pair tested54892 (pair tested54893 tested54895)))) (pair (pair (pair tested54896 (pair tested54897 tested54898)) (pair tested54899 (pair tested54900 tested54901))) (pair (pair tested54902 (pair tested54904 tested54905)) (pair (pair tested54906 tested54907) (pair tested54909 tested54910))))) (pair (pair (pair (pair tested54911 (pair tested54913 tested54914)) (pair tested54916 (pair tested54917 tested54919))) (pair (pair tested54920 (pair tested54921 tested54922)) (pair tested54924 (pair tested54925 tested54927)))) (pair (pair (pair tested54928 (pair tested54929 tested54930)) (pair tested54931 (pair tested54932 tested54934))) (pair (pair tested54935 (pair tested54936 tested54937)) (pair (pair tested54938 tested54940) (pair tested54941 tested54942))))))) (pair (pair (pair (pair (pair (pair tested54943 (pair tested54944 tested54945)) (pair tested54946 (pair tested54947 tested54949))) (pair (pair tested54950 (pair tested54951 tested54952)) (pair tested54953 (pair tested54954 tested54955)))) (pair (pair (pair tested54956 (pair tested54958 tested54959)) (pair tested54960 (pair tested54961 tested54962))) (pair (pair tested54964 (pair tested54965 tested54966)) (pair tested54967 (pair tested54969 tested54970))))) (pair (pair (pair (pair tested54971 (pair tested54972 tested54973)) (pair tested54974 (pair tested54976 tested54977))) (pair (pair tested54978 (pair tested54979 tested54980)) (pair tested54981 (pair tested54982 tested54984)))) (pair (pair (pair tested54985 (pair tested54986 tested54988)) (pair tested54989 (pair tested54991 tested54992))) (pair (pair tested54993 (pair tested54994 tested54995)) (pair (pair tested54996 tested54997) (pair tested54999 tested55000)))))) (pair (pair (pair (pair (pair tested55001 (pair tested55002 tested55004)) (pair tested55005 (pair tested55006 tested55007))) (pair (pair tested55008 (pair tested55009 tested55010)) (pair tested55012 (pair tested55013 tested55014)))) (pair (pair (pair tested55015 (pair tested55016 tested55017)) (pair tested55018 (pair tested55019 tested55020))) (pair (pair tested55021 (pair tested55022 tested55024)) (pair (pair tested55025 tested55026) (pair tested55027 tested55029))))) (pair (pair (pair (pair tested55030 (pair tested55031 tested55032)) (pair tested55033 (pair tested55034 tested55036))) (pair (pair tested55037 (pair tested55039 tested55040)) (pair tested55041 (pair tested55042 tested55043)))) (pair (pair (pair tested55044 (pair tested55045 tested55047)) (pair tested55048 (pair tested55049 tested55050))) (pair (pair tested55051 (pair tested55052 tested55054)) (pair (pair tested55055 tested55056) (pair tested55057 tested55058))))))))

end A366724.Junco
#print axioms A366724.Junco.page54823
