import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at80852 : batch kept 80852 2 = true := by decide +kernel
theorem tested80852 : Done 80852 80854 := lane at80852
theorem at80854 : job kept 80854 = true := by decide +kernel
theorem tested80854 : Done 80854 80855 := one at80854
theorem at80855 : job kept 80855 = true := by decide +kernel
theorem tested80855 : Done 80855 80856 := one at80855
theorem at80856 : job kept 80856 = true := by decide +kernel
theorem tested80856 : Done 80856 80857 := one at80856
theorem at80857 : job kept 80857 = true := by decide +kernel
theorem tested80857 : Done 80857 80858 := one at80857
theorem at80858 : batch kept 80858 2 = true := by decide +kernel
theorem tested80858 : Done 80858 80860 := lane at80858
theorem at80860 : job kept 80860 = true := by decide +kernel
theorem tested80860 : Done 80860 80861 := one at80860
theorem at80861 : batch kept 80861 3 = true := by decide +kernel
theorem tested80861 : Done 80861 80864 := lane at80861
theorem at80864 : job kept 80864 = true := by decide +kernel
theorem tested80864 : Done 80864 80865 := one at80864
theorem at80865 : job kept 80865 = true := by decide +kernel
theorem tested80865 : Done 80865 80866 := one at80865
theorem at80866 : job kept 80866 = true := by decide +kernel
theorem tested80866 : Done 80866 80867 := one at80866
theorem at80867 : batch kept 80867 3 = true := by decide +kernel
theorem tested80867 : Done 80867 80870 := lane at80867
theorem at80870 : batch kept 80870 2 = true := by decide +kernel
theorem tested80870 : Done 80870 80872 := lane at80870
theorem at80872 : job kept 80872 = true := by decide +kernel
theorem tested80872 : Done 80872 80873 := one at80872
theorem at80873 : batch kept 80873 2 = true := by decide +kernel
theorem tested80873 : Done 80873 80875 := lane at80873
theorem at80875 : batch kept 80875 3 = true := by decide +kernel
theorem tested80875 : Done 80875 80878 := lane at80875
theorem at80878 : batch kept 80878 2 = true := by decide +kernel
theorem tested80878 : Done 80878 80880 := lane at80878
theorem at80880 : job kept 80880 = true := by decide +kernel
theorem tested80880 : Done 80880 80881 := one at80880
theorem at80881 : job kept 80881 = true := by decide +kernel
theorem tested80881 : Done 80881 80882 := one at80881
theorem at80882 : batch kept 80882 2 = true := by decide +kernel
theorem tested80882 : Done 80882 80884 := lane at80882
theorem at80884p0 : part 80884 0 = true := by decide +kernel
theorem at80884p1 : part 80884 1 = true := by decide +kernel
theorem at80884p2 : part 80884 2 = true := by decide +kernel
theorem at80884p3 : part 80884 3 = true := by decide +kernel
theorem tested80884 : Done 80884 80885 := one (join at80884p0 at80884p1 at80884p2 at80884p3)
theorem at80885 : batch kept 80885 2 = true := by decide +kernel
theorem tested80885 : Done 80885 80887 := lane at80885
theorem at80887 : batch kept 80887 2 = true := by decide +kernel
theorem tested80887 : Done 80887 80889 := lane at80887
theorem at80889 : job kept 80889 = true := by decide +kernel
theorem tested80889 : Done 80889 80890 := one at80889
theorem at80890 : batch kept 80890 2 = true := by decide +kernel
theorem tested80890 : Done 80890 80892 := lane at80890
theorem at80892 : batch kept 80892 2 = true := by decide +kernel
theorem tested80892 : Done 80892 80894 := lane at80892
theorem at80894 : batch kept 80894 2 = true := by decide +kernel
theorem tested80894 : Done 80894 80896 := lane at80894
theorem at80896 : job kept 80896 = true := by decide +kernel
theorem tested80896 : Done 80896 80897 := one at80896
theorem at80897 : batch kept 80897 2 = true := by decide +kernel
theorem tested80897 : Done 80897 80899 := lane at80897
theorem at80899 : batch kept 80899 2 = true := by decide +kernel
theorem tested80899 : Done 80899 80901 := lane at80899
theorem at80901 : batch kept 80901 3 = true := by decide +kernel
theorem tested80901 : Done 80901 80904 := lane at80901
theorem at80904 : job kept 80904 = true := by decide +kernel
theorem tested80904 : Done 80904 80905 := one at80904
theorem at80905p0 : part 80905 0 = true := by decide +kernel
theorem at80905p1 : part 80905 1 = true := by decide +kernel
theorem at80905p2 : part 80905 2 = true := by decide +kernel
theorem at80905p3 : part 80905 3 = true := by decide +kernel
theorem tested80905 : Done 80905 80906 := one (join at80905p0 at80905p1 at80905p2 at80905p3)
theorem at80906 : batch kept 80906 2 = true := by decide +kernel
theorem tested80906 : Done 80906 80908 := lane at80906
theorem at80908 : job kept 80908 = true := by decide +kernel
theorem tested80908 : Done 80908 80909 := one at80908
theorem at80909 : batch kept 80909 3 = true := by decide +kernel
theorem tested80909 : Done 80909 80912 := lane at80909
theorem at80912 : batch kept 80912 2 = true := by decide +kernel
theorem tested80912 : Done 80912 80914 := lane at80912
theorem at80914 : job kept 80914 = true := by decide +kernel
theorem tested80914 : Done 80914 80915 := one at80914
theorem at80915 : job kept 80915 = true := by decide +kernel
theorem tested80915 : Done 80915 80916 := one at80915
theorem at80916 : job kept 80916 = true := by decide +kernel
theorem tested80916 : Done 80916 80917 := one at80916
theorem at80917 : batch kept 80917 3 = true := by decide +kernel
theorem tested80917 : Done 80917 80920 := lane at80917
theorem at80920 : job kept 80920 = true := by decide +kernel
theorem tested80920 : Done 80920 80921 := one at80920
theorem at80921 : batch kept 80921 2 = true := by decide +kernel
theorem tested80921 : Done 80921 80923 := lane at80921
theorem at80923 : batch kept 80923 3 = true := by decide +kernel
theorem tested80923 : Done 80923 80926 := lane at80923
theorem at80926 : job kept 80926 = true := by decide +kernel
theorem tested80926 : Done 80926 80927 := one at80926
theorem at80927 : batch kept 80927 2 = true := by decide +kernel
theorem tested80927 : Done 80927 80929 := lane at80927
theorem at80929p0 : part 80929 0 = true := by decide +kernel
theorem at80929p1 : part 80929 1 = true := by decide +kernel
theorem at80929p2 : part 80929 2 = true := by decide +kernel
theorem at80929p3 : part 80929 3 = true := by decide +kernel
theorem tested80929 : Done 80929 80930 := one (join at80929p0 at80929p1 at80929p2 at80929p3)
theorem at80930 : batch kept 80930 2 = true := by decide +kernel
theorem tested80930 : Done 80930 80932 := lane at80930
theorem at80932 : batch kept 80932 2 = true := by decide +kernel
theorem tested80932 : Done 80932 80934 := lane at80932
theorem at80934 : job kept 80934 = true := by decide +kernel
theorem tested80934 : Done 80934 80935 := one at80934
theorem at80935 : job kept 80935 = true := by decide +kernel
theorem tested80935 : Done 80935 80936 := one at80935
theorem at80936 : batch kept 80936 2 = true := by decide +kernel
theorem tested80936 : Done 80936 80938 := lane at80936
theorem at80938 : batch kept 80938 2 = true := by decide +kernel
theorem tested80938 : Done 80938 80940 := lane at80938
theorem at80940 : job kept 80940 = true := by decide +kernel
theorem tested80940 : Done 80940 80941 := one at80940
theorem at80941 : batch kept 80941 3 = true := by decide +kernel
theorem tested80941 : Done 80941 80944 := lane at80941
theorem at80944 : job kept 80944 = true := by decide +kernel
theorem tested80944 : Done 80944 80945 := one at80944
theorem at80945 : batch kept 80945 2 = true := by decide +kernel
theorem tested80945 : Done 80945 80947 := lane at80945
theorem at80947 : batch kept 80947 3 = true := by decide +kernel
theorem tested80947 : Done 80947 80950 := lane at80947
theorem at80950 : job kept 80950 = true := by decide +kernel
theorem tested80950 : Done 80950 80951 := one at80950
theorem at80951 : batch kept 80951 2 = true := by decide +kernel
theorem tested80951 : Done 80951 80953 := lane at80951
theorem at80953 : job kept 80953 = true := by decide +kernel
theorem tested80953 : Done 80953 80954 := one at80953
theorem at80954 : batch kept 80954 2 = true := by decide +kernel
theorem tested80954 : Done 80954 80956 := lane at80954
theorem at80956p0 : part 80956 0 = true := by decide +kernel
theorem at80956p1 : part 80956 1 = true := by decide +kernel
theorem at80956p2 : part 80956 2 = true := by decide +kernel
theorem at80956p3 : part 80956 3 = true := by decide +kernel
theorem tested80956 : Done 80956 80957 := one (join at80956p0 at80956p1 at80956p2 at80956p3)
theorem at80957 : batch kept 80957 4 = true := by decide +kernel
theorem tested80957 : Done 80957 80961 := lane at80957
theorem at80961p0 : part 80961 0 = true := by decide +kernel
theorem at80961p1 : part 80961 1 = true := by decide +kernel
theorem at80961p2 : part 80961 2 = true := by decide +kernel
theorem at80961p3 : part 80961 3 = true := by decide +kernel
theorem tested80961 : Done 80961 80962 := one (join at80961p0 at80961p1 at80961p2 at80961p3)
theorem at80962 : batch kept 80962 2 = true := by decide +kernel
theorem tested80962 : Done 80962 80964 := lane at80962
theorem at80964 : job kept 80964 = true := by decide +kernel
theorem tested80964 : Done 80964 80965 := one at80964
theorem at80965 : batch kept 80965 3 = true := by decide +kernel
theorem tested80965 : Done 80965 80968 := lane at80965
theorem at80968 : job kept 80968 = true := by decide +kernel
theorem tested80968 : Done 80968 80969 := one at80968
theorem at80969 : job kept 80969 = true := by decide +kernel
theorem tested80969 : Done 80969 80970 := one at80969
theorem at80970 : job kept 80970 = true := by decide +kernel
theorem tested80970 : Done 80970 80971 := one at80970
theorem at80971 : batch kept 80971 2 = true := by decide +kernel
theorem tested80971 : Done 80971 80973 := lane at80971
theorem at80973 : job kept 80973 = true := by decide +kernel
theorem tested80973 : Done 80973 80974 := one at80973
theorem at80974 : job kept 80974 = true := by decide +kernel
theorem tested80974 : Done 80974 80975 := one at80974
theorem at80975 : batch kept 80975 2 = true := by decide +kernel
theorem tested80975 : Done 80975 80977 := lane at80975
theorem at80977 : job kept 80977 = true := by decide +kernel
theorem tested80977 : Done 80977 80978 := one at80977
theorem at80978 : batch kept 80978 2 = true := by decide +kernel
theorem tested80978 : Done 80978 80980 := lane at80978
theorem at80980 : job kept 80980 = true := by decide +kernel
theorem tested80980 : Done 80980 80981 := one at80980
theorem at80981 : batch kept 80981 3 = true := by decide +kernel
theorem tested80981 : Done 80981 80984 := lane at80981
theorem at80984 : job kept 80984 = true := by decide +kernel
theorem tested80984 : Done 80984 80985 := one at80984
theorem at80985 : job kept 80985 = true := by decide +kernel
theorem tested80985 : Done 80985 80986 := one at80985
theorem at80986 : job kept 80986 = true := by decide +kernel
theorem tested80986 : Done 80986 80987 := one at80986
theorem at80987 : batch kept 80987 2 = true := by decide +kernel
theorem tested80987 : Done 80987 80989 := lane at80987
theorem at80989 : batch kept 80989 2 = true := by decide +kernel
theorem tested80989 : Done 80989 80991 := lane at80989
theorem at80991 : job kept 80991 = true := by decide +kernel
theorem tested80991 : Done 80991 80992 := one at80991
theorem at80992 : job kept 80992 = true := by decide +kernel
theorem tested80992 : Done 80992 80993 := one at80992
theorem at80993 : batch kept 80993 2 = true := by decide +kernel
theorem tested80993 : Done 80993 80995 := lane at80993
theorem at80995 : batch kept 80995 3 = true := by decide +kernel
theorem tested80995 : Done 80995 80998 := lane at80995
theorem at80998 : batch kept 80998 2 = true := by decide +kernel
theorem tested80998 : Done 80998 81000 := lane at80998
theorem at81000 : job kept 81000 = true := by decide +kernel
theorem tested81000 : Done 81000 81001 := one at81000
theorem at81001 : job kept 81001 = true := by decide +kernel
theorem tested81001 : Done 81001 81002 := one at81001
theorem at81002 : batch kept 81002 2 = true := by decide +kernel
theorem tested81002 : Done 81002 81004 := lane at81002
theorem at81004 : job kept 81004 = true := by decide +kernel
theorem tested81004 : Done 81004 81005 := one at81004
theorem at81005 : job kept 81005 = true := by decide +kernel
theorem tested81005 : Done 81005 81006 := one at81005
theorem at81006 : job kept 81006 = true := by decide +kernel
theorem tested81006 : Done 81006 81007 := one at81006
theorem at81007 : batch kept 81007 2 = true := by decide +kernel
theorem tested81007 : Done 81007 81009 := lane at81007
theorem at81009 : job kept 81009 = true := by decide +kernel
theorem tested81009 : Done 81009 81010 := one at81009
theorem at81010 : job kept 81010 = true := by decide +kernel
theorem tested81010 : Done 81010 81011 := one at81010
theorem at81011 : batch kept 81011 2 = true := by decide +kernel
theorem tested81011 : Done 81011 81013 := lane at81011
theorem at81013 : batch kept 81013 3 = true := by decide +kernel
theorem tested81013 : Done 81013 81016 := lane at81013
theorem at81016 : job kept 81016 = true := by decide +kernel
theorem tested81016 : Done 81016 81017 := one at81016
theorem at81017 : batch kept 81017 2 = true := by decide +kernel
theorem tested81017 : Done 81017 81019 := lane at81017
theorem at81019 : job kept 81019 = true := by decide +kernel
theorem tested81019 : Done 81019 81020 := one at81019
theorem at81020 : batch kept 81020 2 = true := by decide +kernel
theorem tested81020 : Done 81020 81022 := lane at81020
theorem at81022 : batch kept 81022 2 = true := by decide +kernel
theorem tested81022 : Done 81022 81024 := lane at81022
theorem at81024 : job kept 81024 = true := by decide +kernel
theorem tested81024 : Done 81024 81025 := one at81024
theorem at81025 : job kept 81025 = true := by decide +kernel
theorem tested81025 : Done 81025 81026 := one at81025
theorem at81026 : batch kept 81026 2 = true := by decide +kernel
theorem tested81026 : Done 81026 81028 := lane at81026
theorem at81028 : batch kept 81028 2 = true := by decide +kernel
theorem tested81028 : Done 81028 81030 := lane at81028
theorem at81030 : job kept 81030 = true := by decide +kernel
theorem tested81030 : Done 81030 81031 := one at81030
theorem at81031 : batch kept 81031 2 = true := by decide +kernel
theorem tested81031 : Done 81031 81033 := lane at81031
theorem at81033 : job kept 81033 = true := by decide +kernel
theorem tested81033 : Done 81033 81034 := one at81033
theorem at81034 : job kept 81034 = true := by decide +kernel
theorem tested81034 : Done 81034 81035 := one at81034
theorem at81035 : batch kept 81035 2 = true := by decide +kernel
theorem tested81035 : Done 81035 81037 := lane at81035
theorem at81037 : batch kept 81037 3 = true := by decide +kernel
theorem tested81037 : Done 81037 81040 := lane at81037
theorem at81040 : job kept 81040 = true := by decide +kernel
theorem tested81040 : Done 81040 81041 := one at81040
theorem at81041 : batch kept 81041 2 = true := by decide +kernel
theorem tested81041 : Done 81041 81043 := lane at81041
theorem at81043 : batch kept 81043 3 = true := by decide +kernel
theorem tested81043 : Done 81043 81046 := lane at81043
theorem at81046 : job kept 81046 = true := by decide +kernel
theorem tested81046 : Done 81046 81047 := one at81046
theorem at81047 : batch kept 81047 2 = true := by decide +kernel
theorem tested81047 : Done 81047 81049 := lane at81047
theorem at81049 : job kept 81049 = true := by decide +kernel
theorem tested81049 : Done 81049 81050 := one at81049
theorem at81050 : batch kept 81050 2 = true := by decide +kernel
theorem tested81050 : Done 81050 81052 := lane at81050
theorem at81052 : job kept 81052 = true := by decide +kernel
theorem tested81052 : Done 81052 81053 := one at81052
theorem at81053 : batch kept 81053 2 = true := by decide +kernel
theorem tested81053 : Done 81053 81055 := lane at81053
theorem at81055 : batch kept 81055 2 = true := by decide +kernel
theorem tested81055 : Done 81055 81057 := lane at81055
theorem at81057 : batch kept 81057 2 = true := by decide +kernel
theorem tested81057 : Done 81057 81059 := lane at81057
theorem at81059 : batch kept 81059 2 = true := by decide +kernel
theorem tested81059 : Done 81059 81061 := lane at81059
theorem at81061 : batch kept 81061 2 = true := by decide +kernel
theorem tested81061 : Done 81061 81063 := lane at81061
theorem at81063 : job kept 81063 = true := by decide +kernel
theorem tested81063 : Done 81063 81064 := one at81063
theorem at81064 : job kept 81064 = true := by decide +kernel
theorem tested81064 : Done 81064 81065 := one at81064
theorem at81065 : job kept 81065 = true := by decide +kernel
theorem tested81065 : Done 81065 81066 := one at81065
theorem at81066 : job kept 81066 = true := by decide +kernel
theorem tested81066 : Done 81066 81067 := one at81066
theorem at81067 : batch kept 81067 3 = true := by decide +kernel
theorem tested81067 : Done 81067 81070 := lane at81067
theorem at81070 : batch kept 81070 2 = true := by decide +kernel
theorem tested81070 : Done 81070 81072 := lane at81070
theorem at81072 : job kept 81072 = true := by decide +kernel
theorem tested81072 : Done 81072 81073 := one at81072
theorem at81073 : job kept 81073 = true := by decide +kernel
theorem tested81073 : Done 81073 81074 := one at81073
theorem at81074 : batch kept 81074 2 = true := by decide +kernel
theorem tested81074 : Done 81074 81076 := lane at81074
theorem at81076p0 : part 81076 0 = true := by decide +kernel
theorem at81076p1 : part 81076 1 = true := by decide +kernel
theorem at81076p2 : part 81076 2 = true := by decide +kernel
theorem at81076p3 : part 81076 3 = true := by decide +kernel
theorem tested81076 : Done 81076 81077 := one (join at81076p0 at81076p1 at81076p2 at81076p3)
theorem at81077 : batch kept 81077 3 = true := by decide +kernel
theorem tested81077 : Done 81077 81080 := lane at81077
theorem at81080 : job kept 81080 = true := by decide +kernel
theorem tested81080 : Done 81080 81081 := one at81080
theorem at81081 : job kept 81081 = true := by decide +kernel
theorem tested81081 : Done 81081 81082 := one at81081
theorem at81082 : batch kept 81082 2 = true := by decide +kernel
theorem tested81082 : Done 81082 81084 := lane at81082
theorem at81084 : job kept 81084 = true := by decide +kernel
theorem tested81084 : Done 81084 81085 := one at81084
theorem at81085 : batch kept 81085 3 = true := by decide +kernel
theorem tested81085 : Done 81085 81088 := lane at81085
theorem at81088 : job kept 81088 = true := by decide +kernel
theorem tested81088 : Done 81088 81089 := one at81088
theorem at81089 : job kept 81089 = true := by decide +kernel
theorem tested81089 : Done 81089 81090 := one at81089
theorem at81090 : job kept 81090 = true := by decide +kernel
theorem tested81090 : Done 81090 81091 := one at81090
theorem at81091 : batch kept 81091 3 = true := by decide +kernel
theorem tested81091 : Done 81091 81094 := lane at81091
theorem at81094 : job kept 81094 = true := by decide +kernel
theorem tested81094 : Done 81094 81095 := one at81094
theorem at81095 : job kept 81095 = true := by decide +kernel
theorem tested81095 : Done 81095 81096 := one at81095
theorem at81096 : job kept 81096 = true := by decide +kernel
theorem tested81096 : Done 81096 81097 := one at81096
theorem at81097 : job kept 81097 = true := by decide +kernel
theorem tested81097 : Done 81097 81098 := one at81097
theorem at81098 : batch kept 81098 2 = true := by decide +kernel
theorem tested81098 : Done 81098 81100 := lane at81098
theorem at81100 : job kept 81100 = true := by decide +kernel
theorem tested81100 : Done 81100 81101 := one at81100
theorem at81101 : batch kept 81101 3 = true := by decide +kernel
theorem tested81101 : Done 81101 81104 := lane at81101
theorem at81104 : job kept 81104 = true := by decide +kernel
theorem tested81104 : Done 81104 81105 := one at81104
theorem at81105 : job kept 81105 = true := by decide +kernel
theorem tested81105 : Done 81105 81106 := one at81105
theorem at81106 : job kept 81106 = true := by decide +kernel
theorem tested81106 : Done 81106 81107 := one at81106
theorem at81107 : batch kept 81107 2 = true := by decide +kernel
theorem tested81107 : Done 81107 81109 := lane at81107
theorem at81109 : batch kept 81109 2 = true := by decide +kernel
theorem tested81109 : Done 81109 81111 := lane at81109
theorem at81111 : job kept 81111 = true := by decide +kernel
theorem tested81111 : Done 81111 81112 := one at81111
theorem at81112 : batch kept 81112 2 = true := by decide +kernel
theorem tested81112 : Done 81112 81114 := lane at81112
theorem at81114 : job kept 81114 = true := by decide +kernel
theorem tested81114 : Done 81114 81115 := one at81114
theorem at81115 : batch kept 81115 2 = true := by decide +kernel
theorem tested81115 : Done 81115 81117 := lane at81115
theorem at81117 : job kept 81117 = true := by decide +kernel
theorem tested81117 : Done 81117 81118 := one at81117
theorem at81118 : batch kept 81118 2 = true := by decide +kernel
theorem tested81118 : Done 81118 81120 := lane at81118
theorem at81120 : job kept 81120 = true := by decide +kernel
theorem tested81120 : Done 81120 81121 := one at81120
theorem at81121 : job kept 81121 = true := by decide +kernel
theorem tested81121 : Done 81121 81122 := one at81121
theorem at81122 : batch kept 81122 2 = true := by decide +kernel
theorem tested81122 : Done 81122 81124 := lane at81122
theorem at81124p0 : part 81124 0 = true := by decide +kernel
theorem at81124p1 : part 81124 1 = true := by decide +kernel
theorem at81124p2 : part 81124 2 = true := by decide +kernel
theorem at81124p3 : part 81124 3 = true := by decide +kernel
theorem tested81124 : Done 81124 81125 := one (join at81124p0 at81124p1 at81124p2 at81124p3)
theorem at81125 : batch kept 81125 4 = true := by decide +kernel
theorem tested81125 : Done 81125 81129 := lane at81125
theorem at81129 : job kept 81129 = true := by decide +kernel
theorem tested81129 : Done 81129 81130 := one at81129
theorem at81130 : batch kept 81130 2 = true := by decide +kernel
theorem tested81130 : Done 81130 81132 := lane at81130
theorem at81132 : job kept 81132 = true := by decide +kernel
theorem tested81132 : Done 81132 81133 := one at81132
theorem at81133 : batch kept 81133 3 = true := by decide +kernel
theorem tested81133 : Done 81133 81136 := lane at81133
theorem at81136p0 : part 81136 0 = true := by decide +kernel
theorem at81136p1 : part 81136 1 = true := by decide +kernel
theorem at81136p2 : part 81136 2 = true := by decide +kernel
theorem at81136p3 : part 81136 3 = true := by decide +kernel
theorem tested81136 : Done 81136 81137 := one (join at81136p0 at81136p1 at81136p2 at81136p3)
theorem at81137 : batch kept 81137 2 = true := by decide +kernel
theorem tested81137 : Done 81137 81139 := lane at81137
theorem at81139 : job kept 81139 = true := by decide +kernel
theorem tested81139 : Done 81139 81140 := one at81139
theorem at81140 : batch kept 81140 2 = true := by decide +kernel
theorem tested81140 : Done 81140 81142 := lane at81140
theorem at81142 : batch kept 81142 2 = true := by decide +kernel
theorem tested81142 : Done 81142 81144 := lane at81142
theorem at81144 : job kept 81144 = true := by decide +kernel
theorem tested81144 : Done 81144 81145 := one at81144
theorem at81145p0 : part 81145 0 = true := by decide +kernel
theorem at81145p1 : part 81145 1 = true := by decide +kernel
theorem at81145p2 : part 81145 2 = true := by decide +kernel
theorem at81145p3 : part 81145 3 = true := by decide +kernel
theorem tested81145 : Done 81145 81146 := one (join at81145p0 at81145p1 at81145p2 at81145p3)
theorem at81146 : batch kept 81146 2 = true := by decide +kernel
theorem tested81146 : Done 81146 81148 := lane at81146
theorem at81148 : batch kept 81148 2 = true := by decide +kernel
theorem tested81148 : Done 81148 81150 := lane at81148
theorem at81150 : job kept 81150 = true := by decide +kernel
theorem tested81150 : Done 81150 81151 := one at81150
theorem at81151 : batch kept 81151 2 = true := by decide +kernel
theorem tested81151 : Done 81151 81153 := lane at81151
theorem at81153 : job kept 81153 = true := by decide +kernel
theorem tested81153 : Done 81153 81154 := one at81153
theorem at81154 : job kept 81154 = true := by decide +kernel
theorem tested81154 : Done 81154 81155 := one at81154
theorem at81155 : batch kept 81155 2 = true := by decide +kernel
theorem tested81155 : Done 81155 81157 := lane at81155
theorem at81157 : batch kept 81157 2 = true := by decide +kernel
theorem tested81157 : Done 81157 81159 := lane at81157
theorem at81159 : job kept 81159 = true := by decide +kernel
theorem tested81159 : Done 81159 81160 := one at81159
theorem at81160 : job kept 81160 = true := by decide +kernel
theorem tested81160 : Done 81160 81161 := one at81160
theorem at81161 : batch kept 81161 3 = true := by decide +kernel
theorem tested81161 : Done 81161 81164 := lane at81161
theorem at81164 : batch kept 81164 2 = true := by decide +kernel
theorem tested81164 : Done 81164 81166 := lane at81164
theorem at81166 : job kept 81166 = true := by decide +kernel
theorem tested81166 : Done 81166 81167 := one at81166
theorem at81167 : batch kept 81167 2 = true := by decide +kernel
theorem tested81167 : Done 81167 81169 := lane at81167
theorem at81169 : job kept 81169 = true := by decide +kernel
theorem tested81169 : Done 81169 81170 := one at81169
theorem at81170 : batch kept 81170 2 = true := by decide +kernel
theorem tested81170 : Done 81170 81172 := lane at81170
theorem at81172 : batch kept 81172 2 = true := by decide +kernel
theorem tested81172 : Done 81172 81174 := lane at81172
theorem at81174 : job kept 81174 = true := by decide +kernel
theorem tested81174 : Done 81174 81175 := one at81174
theorem at81175 : batch kept 81175 2 = true := by decide +kernel
theorem tested81175 : Done 81175 81177 := lane at81175
theorem at81177 : job kept 81177 = true := by decide +kernel
theorem tested81177 : Done 81177 81178 := one at81177
theorem at81178 : batch kept 81178 2 = true := by decide +kernel
theorem tested81178 : Done 81178 81180 := lane at81178
theorem at81180 : job kept 81180 = true := by decide +kernel
theorem tested81180 : Done 81180 81181 := one at81180
theorem at81181 : batch kept 81181 2 = true := by decide +kernel
theorem tested81181 : Done 81181 81183 := lane at81181
theorem at81183 : job kept 81183 = true := by decide +kernel
theorem tested81183 : Done 81183 81184 := one at81183
theorem at81184 : job kept 81184 = true := by decide +kernel
theorem tested81184 : Done 81184 81185 := one at81184
theorem at81185 : job kept 81185 = true := by decide +kernel
theorem tested81185 : Done 81185 81186 := one at81185
theorem at81186 : job kept 81186 = true := by decide +kernel
theorem tested81186 : Done 81186 81187 := one at81186
theorem at81187 : batch kept 81187 3 = true := by decide +kernel
theorem tested81187 : Done 81187 81190 := lane at81187
theorem at81190 : batch kept 81190 2 = true := by decide +kernel
theorem tested81190 : Done 81190 81192 := lane at81190
theorem at81192 : job kept 81192 = true := by decide +kernel
theorem tested81192 : Done 81192 81193 := one at81192
theorem at81193 : job kept 81193 = true := by decide +kernel
theorem tested81193 : Done 81193 81194 := one at81193
theorem at81194 : batch kept 81194 2 = true := by decide +kernel
theorem tested81194 : Done 81194 81196 := lane at81194
theorem at81196 : job kept 81196 = true := by decide +kernel
theorem tested81196 : Done 81196 81197 := one at81196
theorem at81197 : batch kept 81197 2 = true := by decide +kernel
theorem tested81197 : Done 81197 81199 := lane at81197
theorem at81199 : batch kept 81199 2 = true := by decide +kernel
theorem tested81199 : Done 81199 81201 := lane at81199
theorem at81201 : job kept 81201 = true := by decide +kernel
theorem tested81201 : Done 81201 81202 := one at81201
theorem at81202 : batch kept 81202 2 = true := by decide +kernel
theorem tested81202 : Done 81202 81204 := lane at81202
theorem at81204 : job kept 81204 = true := by decide +kernel
theorem tested81204 : Done 81204 81205 := one at81204
theorem at81205 : batch kept 81205 3 = true := by decide +kernel
theorem tested81205 : Done 81205 81208 := lane at81205
theorem at81208 : job kept 81208 = true := by decide +kernel
theorem tested81208 : Done 81208 81209 := one at81208
theorem at81209 : batch kept 81209 2 = true := by decide +kernel
theorem tested81209 : Done 81209 81211 := lane at81209
theorem at81211 : batch kept 81211 3 = true := by decide +kernel
theorem tested81211 : Done 81211 81214 := lane at81211
theorem at81214 : job kept 81214 = true := by decide +kernel
theorem tested81214 : Done 81214 81215 := one at81214
theorem at81215 : job kept 81215 = true := by decide +kernel
theorem tested81215 : Done 81215 81216 := one at81215
theorem at81216 : job kept 81216 = true := by decide +kernel
theorem tested81216 : Done 81216 81217 := one at81216
theorem at81217 : job kept 81217 = true := by decide +kernel
theorem tested81217 : Done 81217 81218 := one at81217
theorem at81218 : batch kept 81218 2 = true := by decide +kernel
theorem tested81218 : Done 81218 81220 := lane at81218
theorem at81220p0 : part 81220 0 = true := by decide +kernel
theorem at81220p1 : part 81220 1 = true := by decide +kernel
theorem at81220p2 : part 81220 2 = true := by decide +kernel
theorem at81220p3 : part 81220 3 = true := by decide +kernel
theorem tested81220 : Done 81220 81221 := one (join at81220p0 at81220p1 at81220p2 at81220p3)
theorem at81221 : batch kept 81221 2 = true := by decide +kernel
theorem tested81221 : Done 81221 81223 := lane at81221
theorem at81223 : batch kept 81223 2 = true := by decide +kernel
theorem tested81223 : Done 81223 81225 := lane at81223
theorem at81225 : job kept 81225 = true := by decide +kernel
theorem tested81225 : Done 81225 81226 := one at81225
theorem at81226 : job kept 81226 = true := by decide +kernel
theorem tested81226 : Done 81226 81227 := one at81226
theorem at81227 : batch kept 81227 2 = true := by decide +kernel
theorem tested81227 : Done 81227 81229 := lane at81227
theorem at81229 : job kept 81229 = true := by decide +kernel
theorem tested81229 : Done 81229 81230 := one at81229
theorem at81230 : batch kept 81230 2 = true := by decide +kernel
theorem tested81230 : Done 81230 81232 := lane at81230
theorem at81232 : batch kept 81232 2 = true := by decide +kernel
theorem tested81232 : Done 81232 81234 := lane at81232
theorem at81234 : job kept 81234 = true := by decide +kernel
theorem tested81234 : Done 81234 81235 := one at81234
theorem at81235 : batch kept 81235 2 = true := by decide +kernel
theorem tested81235 : Done 81235 81237 := lane at81235
theorem at81237 : batch kept 81237 3 = true := by decide +kernel
theorem tested81237 : Done 81237 81240 := lane at81237
theorem at81240 : job kept 81240 = true := by decide +kernel
theorem tested81240 : Done 81240 81241 := one at81240
theorem at81241p0 : part 81241 0 = true := by decide +kernel
theorem at81241p1 : part 81241 1 = true := by decide +kernel
theorem at81241p2 : part 81241 2 = true := by decide +kernel
theorem at81241p3 : part 81241 3 = true := by decide +kernel
theorem tested81241 : Done 81241 81242 := one (join at81241p0 at81241p1 at81241p2 at81241p3)
theorem at81242 : batch kept 81242 2 = true := by decide +kernel
theorem tested81242 : Done 81242 81244 := lane at81242
theorem at81244p0 : part 81244 0 = true := by decide +kernel
theorem at81244p1 : part 81244 1 = true := by decide +kernel
theorem at81244p2 : part 81244 2 = true := by decide +kernel
theorem at81244p3 : part 81244 3 = true := by decide +kernel
theorem tested81244 : Done 81244 81245 := one (join at81244p0 at81244p1 at81244p2 at81244p3)
theorem at81245 : batch kept 81245 4 = true := by decide +kernel
theorem tested81245 : Done 81245 81249 := lane at81245
theorem at81249 : job kept 81249 = true := by decide +kernel
theorem tested81249 : Done 81249 81250 := one at81249
theorem at81250 : job kept 81250 = true := by decide +kernel
theorem tested81250 : Done 81250 81251 := one at81250
theorem at81251 : batch kept 81251 4 = true := by decide +kernel
theorem tested81251 : Done 81251 81255 := lane at81251
theorem at81255 : job kept 81255 = true := by decide +kernel
theorem tested81255 : Done 81255 81256 := one at81255
theorem at81256 : job kept 81256 = true := by decide +kernel
theorem tested81256 : Done 81256 81257 := one at81256
theorem at81257 : batch kept 81257 2 = true := by decide +kernel
theorem tested81257 : Done 81257 81259 := lane at81257
theorem at81259 : batch kept 81259 3 = true := by decide +kernel
theorem tested81259 : Done 81259 81262 := lane at81259
theorem at81262 : batch kept 81262 2 = true := by decide +kernel
theorem tested81262 : Done 81262 81264 := lane at81262
theorem at81264 : job kept 81264 = true := by decide +kernel
theorem tested81264 : Done 81264 81265 := one at81264
theorem at81265p0 : part 81265 0 = true := by decide +kernel
theorem at81265p1 : part 81265 1 = true := by decide +kernel
theorem at81265p2 : part 81265 2 = true := by decide +kernel
theorem at81265p3 : part 81265 3 = true := by decide +kernel
theorem tested81265 : Done 81265 81266 := one (join at81265p0 at81265p1 at81265p2 at81265p3)
theorem at81266 : batch kept 81266 2 = true := by decide +kernel
theorem tested81266 : Done 81266 81268 := lane at81266
theorem at81268 : batch kept 81268 2 = true := by decide +kernel
theorem tested81268 : Done 81268 81270 := lane at81268
theorem at81270 : job kept 81270 = true := by decide +kernel
theorem tested81270 : Done 81270 81271 := one at81270
theorem at81271 : job kept 81271 = true := by decide +kernel
theorem tested81271 : Done 81271 81272 := one at81271
theorem at81272 : batch kept 81272 2 = true := by decide +kernel
theorem tested81272 : Done 81272 81274 := lane at81272
theorem at81274 : job kept 81274 = true := by decide +kernel
theorem tested81274 : Done 81274 81275 := one at81274
theorem at81275 : job kept 81275 = true := by decide +kernel
theorem tested81275 : Done 81275 81276 := one at81275
theorem at81276 : job kept 81276 = true := by decide +kernel
theorem tested81276 : Done 81276 81277 := one at81276
theorem at81277 : batch kept 81277 2 = true := by decide +kernel
theorem tested81277 : Done 81277 81279 := lane at81277

theorem page80852 : Done 80852 81279 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested80852 tested80854) (pair tested80855 tested80856)) (pair (pair tested80857 tested80858) (pair tested80860 tested80861))) (pair (pair (pair tested80864 tested80865) (pair tested80866 tested80867)) (pair (pair tested80870 tested80872) (pair tested80873 tested80875)))) (pair (pair (pair (pair tested80878 tested80880) (pair tested80881 tested80882)) (pair (pair tested80884 tested80885) (pair tested80887 tested80889))) (pair (pair (pair tested80890 tested80892) (pair tested80894 tested80896)) (pair (pair tested80897 tested80899) (pair tested80901 (pair tested80904 tested80905)))))) (pair (pair (pair (pair (pair tested80906 tested80908) (pair tested80909 tested80912)) (pair (pair tested80914 tested80915) (pair tested80916 tested80917))) (pair (pair (pair tested80920 tested80921) (pair tested80923 tested80926)) (pair (pair tested80927 tested80929) (pair tested80930 tested80932)))) (pair (pair (pair (pair tested80934 tested80935) (pair tested80936 tested80938)) (pair (pair tested80940 tested80941) (pair tested80944 tested80945))) (pair (pair (pair tested80947 tested80950) (pair tested80951 tested80953)) (pair (pair tested80954 tested80956) (pair tested80957 (pair tested80961 tested80962))))))) (pair (pair (pair (pair (pair (pair tested80964 tested80965) (pair tested80968 tested80969)) (pair (pair tested80970 tested80971) (pair tested80973 tested80974))) (pair (pair (pair tested80975 tested80977) (pair tested80978 tested80980)) (pair (pair tested80981 tested80984) (pair tested80985 tested80986)))) (pair (pair (pair (pair tested80987 tested80989) (pair tested80991 tested80992)) (pair (pair tested80993 tested80995) (pair tested80998 tested81000))) (pair (pair (pair tested81001 tested81002) (pair tested81004 tested81005)) (pair (pair tested81006 tested81007) (pair tested81009 (pair tested81010 tested81011)))))) (pair (pair (pair (pair (pair tested81013 tested81016) (pair tested81017 tested81019)) (pair (pair tested81020 tested81022) (pair tested81024 tested81025))) (pair (pair (pair tested81026 tested81028) (pair tested81030 tested81031)) (pair (pair tested81033 tested81034) (pair tested81035 tested81037)))) (pair (pair (pair (pair tested81040 tested81041) (pair tested81043 tested81046)) (pair (pair tested81047 tested81049) (pair tested81050 tested81052))) (pair (pair (pair tested81053 tested81055) (pair tested81057 tested81059)) (pair (pair tested81061 tested81063) (pair tested81064 (pair tested81065 tested81066)))))))) (pair (pair (pair (pair (pair (pair (pair tested81067 tested81070) (pair tested81072 tested81073)) (pair (pair tested81074 tested81076) (pair tested81077 tested81080))) (pair (pair (pair tested81081 tested81082) (pair tested81084 tested81085)) (pair (pair tested81088 tested81089) (pair tested81090 tested81091)))) (pair (pair (pair (pair tested81094 tested81095) (pair tested81096 tested81097)) (pair (pair tested81098 tested81100) (pair tested81101 tested81104))) (pair (pair (pair tested81105 tested81106) (pair tested81107 tested81109)) (pair (pair tested81111 tested81112) (pair tested81114 (pair tested81115 tested81117)))))) (pair (pair (pair (pair (pair tested81118 tested81120) (pair tested81121 tested81122)) (pair (pair tested81124 tested81125) (pair tested81129 tested81130))) (pair (pair (pair tested81132 tested81133) (pair tested81136 tested81137)) (pair (pair tested81139 tested81140) (pair tested81142 tested81144)))) (pair (pair (pair (pair tested81145 tested81146) (pair tested81148 tested81150)) (pair (pair tested81151 tested81153) (pair tested81154 tested81155))) (pair (pair (pair tested81157 tested81159) (pair tested81160 tested81161)) (pair (pair tested81164 tested81166) (pair tested81167 (pair tested81169 tested81170))))))) (pair (pair (pair (pair (pair (pair tested81172 tested81174) (pair tested81175 tested81177)) (pair (pair tested81178 tested81180) (pair tested81181 tested81183))) (pair (pair (pair tested81184 tested81185) (pair tested81186 tested81187)) (pair (pair tested81190 tested81192) (pair tested81193 tested81194)))) (pair (pair (pair (pair tested81196 tested81197) (pair tested81199 tested81201)) (pair (pair tested81202 tested81204) (pair tested81205 tested81208))) (pair (pair (pair tested81209 tested81211) (pair tested81214 tested81215)) (pair (pair tested81216 tested81217) (pair tested81218 (pair tested81220 tested81221)))))) (pair (pair (pair (pair (pair tested81223 tested81225) (pair tested81226 tested81227)) (pair (pair tested81229 tested81230) (pair tested81232 tested81234))) (pair (pair (pair tested81235 tested81237) (pair tested81240 tested81241)) (pair (pair tested81242 tested81244) (pair tested81245 (pair tested81249 tested81250))))) (pair (pair (pair (pair tested81251 tested81255) (pair tested81256 tested81257)) (pair (pair tested81259 tested81262) (pair tested81264 tested81265))) (pair (pair (pair tested81266 tested81268) (pair tested81270 tested81271)) (pair (pair tested81272 tested81274) (pair tested81275 (pair tested81276 tested81277)))))))))

end A366724.Junco
#print axioms A366724.Junco.page80852
