import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at87827 : batch kept 87827 2 = true := by decide +kernel
theorem tested87827 : Done 87827 87829 := lane at87827
theorem at87829 : batch kept 87829 3 = true := by decide +kernel
theorem tested87829 : Done 87829 87832 := lane at87829
theorem at87832 : batch kept 87832 2 = true := by decide +kernel
theorem tested87832 : Done 87832 87834 := lane at87832
theorem at87834 : batch kept 87834 2 = true := by decide +kernel
theorem tested87834 : Done 87834 87836 := lane at87834
theorem at87836 : batch kept 87836 2 = true := by decide +kernel
theorem tested87836 : Done 87836 87838 := lane at87836
theorem at87838 : batch kept 87838 2 = true := by decide +kernel
theorem tested87838 : Done 87838 87840 := lane at87838
theorem at87840 : job kept 87840 = true := by decide +kernel
theorem tested87840 : Done 87840 87841 := one at87840
theorem at87841 : job kept 87841 = true := by decide +kernel
theorem tested87841 : Done 87841 87842 := one at87841
theorem at87842 : batch kept 87842 2 = true := by decide +kernel
theorem tested87842 : Done 87842 87844 := lane at87842
theorem at87844p0 : part 87844 0 = true := by decide +kernel
theorem at87844p1 : part 87844 1 = true := by decide +kernel
theorem at87844p2 : part 87844 2 = true := by decide +kernel
theorem at87844p3 : part 87844 3 = true := by decide +kernel
theorem tested87844 : Done 87844 87845 := one (join at87844p0 at87844p1 at87844p2 at87844p3)
theorem at87845 : batch kept 87845 4 = true := by decide +kernel
theorem tested87845 : Done 87845 87849 := lane at87845
theorem at87849 : job kept 87849 = true := by decide +kernel
theorem tested87849 : Done 87849 87850 := one at87849
theorem at87850 : batch kept 87850 2 = true := by decide +kernel
theorem tested87850 : Done 87850 87852 := lane at87850
theorem at87852 : batch kept 87852 4 = true := by decide +kernel
theorem tested87852 : Done 87852 87856 := lane at87852
theorem at87856 : job kept 87856 = true := by decide +kernel
theorem tested87856 : Done 87856 87857 := one at87856
theorem at87857 : batch kept 87857 2 = true := by decide +kernel
theorem tested87857 : Done 87857 87859 := lane at87857
theorem at87859 : batch kept 87859 3 = true := by decide +kernel
theorem tested87859 : Done 87859 87862 := lane at87859
theorem at87862 : batch kept 87862 2 = true := by decide +kernel
theorem tested87862 : Done 87862 87864 := lane at87862
theorem at87864 : job kept 87864 = true := by decide +kernel
theorem tested87864 : Done 87864 87865 := one at87864
theorem at87865 : job kept 87865 = true := by decide +kernel
theorem tested87865 : Done 87865 87866 := one at87865
theorem at87866 : batch kept 87866 4 = true := by decide +kernel
theorem tested87866 : Done 87866 87870 := lane at87866
theorem at87870 : batch kept 87870 3 = true := by decide +kernel
theorem tested87870 : Done 87870 87873 := lane at87870
theorem at87873 : job kept 87873 = true := by decide +kernel
theorem tested87873 : Done 87873 87874 := one at87873
theorem at87874 : batch kept 87874 2 = true := by decide +kernel
theorem tested87874 : Done 87874 87876 := lane at87874
theorem at87876 : batch kept 87876 2 = true := by decide +kernel
theorem tested87876 : Done 87876 87878 := lane at87876
theorem at87878 : batch kept 87878 2 = true := by decide +kernel
theorem tested87878 : Done 87878 87880 := lane at87878
theorem at87880 : job kept 87880 = true := by decide +kernel
theorem tested87880 : Done 87880 87881 := one at87880
theorem at87881 : batch kept 87881 3 = true := by decide +kernel
theorem tested87881 : Done 87881 87884 := lane at87881
theorem at87884 : batch kept 87884 2 = true := by decide +kernel
theorem tested87884 : Done 87884 87886 := lane at87884
theorem at87886 : job kept 87886 = true := by decide +kernel
theorem tested87886 : Done 87886 87887 := one at87886
theorem at87887 : batch kept 87887 2 = true := by decide +kernel
theorem tested87887 : Done 87887 87889 := lane at87887
theorem at87889 : job kept 87889 = true := by decide +kernel
theorem tested87889 : Done 87889 87890 := one at87889
theorem at87890 : batch kept 87890 2 = true := by decide +kernel
theorem tested87890 : Done 87890 87892 := lane at87890
theorem at87892 : batch kept 87892 2 = true := by decide +kernel
theorem tested87892 : Done 87892 87894 := lane at87892
theorem at87894 : batch kept 87894 2 = true := by decide +kernel
theorem tested87894 : Done 87894 87896 := lane at87894
theorem at87896 : batch kept 87896 2 = true := by decide +kernel
theorem tested87896 : Done 87896 87898 := lane at87896
theorem at87898 : batch kept 87898 2 = true := by decide +kernel
theorem tested87898 : Done 87898 87900 := lane at87898
theorem at87900 : job kept 87900 = true := by decide +kernel
theorem tested87900 : Done 87900 87901 := one at87900
theorem at87901 : batch kept 87901 3 = true := by decide +kernel
theorem tested87901 : Done 87901 87904 := lane at87901
theorem at87904 : job kept 87904 = true := by decide +kernel
theorem tested87904 : Done 87904 87905 := one at87904
theorem at87905 : batch kept 87905 2 = true := by decide +kernel
theorem tested87905 : Done 87905 87907 := lane at87905
theorem at87907 : batch kept 87907 3 = true := by decide +kernel
theorem tested87907 : Done 87907 87910 := lane at87907
theorem at87910 : batch kept 87910 2 = true := by decide +kernel
theorem tested87910 : Done 87910 87912 := lane at87910
theorem at87912 : job kept 87912 = true := by decide +kernel
theorem tested87912 : Done 87912 87913 := one at87912
theorem at87913 : job kept 87913 = true := by decide +kernel
theorem tested87913 : Done 87913 87914 := one at87913
theorem at87914 : batch kept 87914 2 = true := by decide +kernel
theorem tested87914 : Done 87914 87916 := lane at87914
theorem at87916 : job kept 87916 = true := by decide +kernel
theorem tested87916 : Done 87916 87917 := one at87916
theorem at87917 : batch kept 87917 3 = true := by decide +kernel
theorem tested87917 : Done 87917 87920 := lane at87917
theorem at87920 : job kept 87920 = true := by decide +kernel
theorem tested87920 : Done 87920 87921 := one at87920
theorem at87921 : job kept 87921 = true := by decide +kernel
theorem tested87921 : Done 87921 87922 := one at87921
theorem at87922 : batch kept 87922 2 = true := by decide +kernel
theorem tested87922 : Done 87922 87924 := lane at87922
theorem at87924 : batch kept 87924 2 = true := by decide +kernel
theorem tested87924 : Done 87924 87926 := lane at87924
theorem at87926 : batch kept 87926 2 = true := by decide +kernel
theorem tested87926 : Done 87926 87928 := lane at87926
theorem at87928 : job kept 87928 = true := by decide +kernel
theorem tested87928 : Done 87928 87929 := one at87928
theorem at87929 : batch kept 87929 2 = true := by decide +kernel
theorem tested87929 : Done 87929 87931 := lane at87929
theorem at87931 : batch kept 87931 3 = true := by decide +kernel
theorem tested87931 : Done 87931 87934 := lane at87931
theorem at87934 : batch kept 87934 2 = true := by decide +kernel
theorem tested87934 : Done 87934 87936 := lane at87934
theorem at87936 : job kept 87936 = true := by decide +kernel
theorem tested87936 : Done 87936 87937 := one at87936
theorem at87937 : batch kept 87937 2 = true := by decide +kernel
theorem tested87937 : Done 87937 87939 := lane at87937
theorem at87939 : job kept 87939 = true := by decide +kernel
theorem tested87939 : Done 87939 87940 := one at87939
theorem at87940 : job kept 87940 = true := by decide +kernel
theorem tested87940 : Done 87940 87941 := one at87940
theorem at87941 : batch kept 87941 4 = true := by decide +kernel
theorem tested87941 : Done 87941 87945 := lane at87941
theorem at87945 : job kept 87945 = true := by decide +kernel
theorem tested87945 : Done 87945 87946 := one at87945
theorem at87946 : batch kept 87946 2 = true := by decide +kernel
theorem tested87946 : Done 87946 87948 := lane at87946
theorem at87948 : batch kept 87948 2 = true := by decide +kernel
theorem tested87948 : Done 87948 87950 := lane at87948
theorem at87950 : batch kept 87950 3 = true := by decide +kernel
theorem tested87950 : Done 87950 87953 := lane at87950
theorem at87953 : batch kept 87953 2 = true := by decide +kernel
theorem tested87953 : Done 87953 87955 := lane at87953
theorem at87955 : batch kept 87955 3 = true := by decide +kernel
theorem tested87955 : Done 87955 87958 := lane at87955
theorem at87958 : batch kept 87958 3 = true := by decide +kernel
theorem tested87958 : Done 87958 87961 := lane at87958
theorem at87961p0 : part 87961 0 = true := by decide +kernel
theorem at87961p1 : part 87961 1 = true := by decide +kernel
theorem at87961p2 : part 87961 2 = true := by decide +kernel
theorem at87961p3 : part 87961 3 = true := by decide +kernel
theorem tested87961 : Done 87961 87962 := one (join at87961p0 at87961p1 at87961p2 at87961p3)
theorem at87962 : batch kept 87962 2 = true := by decide +kernel
theorem tested87962 : Done 87962 87964 := lane at87962
theorem at87964 : job kept 87964 = true := by decide +kernel
theorem tested87964 : Done 87964 87965 := one at87964
theorem at87965 : batch kept 87965 4 = true := by decide +kernel
theorem tested87965 : Done 87965 87969 := lane at87965
theorem at87969 : job kept 87969 = true := by decide +kernel
theorem tested87969 : Done 87969 87970 := one at87969
theorem at87970 : job kept 87970 = true := by decide +kernel
theorem tested87970 : Done 87970 87971 := one at87970
theorem at87971 : batch kept 87971 4 = true := by decide +kernel
theorem tested87971 : Done 87971 87975 := lane at87971
theorem at87975 : job kept 87975 = true := by decide +kernel
theorem tested87975 : Done 87975 87976 := one at87975
theorem at87976 : job kept 87976 = true := by decide +kernel
theorem tested87976 : Done 87976 87977 := one at87976
theorem at87977 : batch kept 87977 3 = true := by decide +kernel
theorem tested87977 : Done 87977 87980 := lane at87977
theorem at87980 : batch kept 87980 2 = true := by decide +kernel
theorem tested87980 : Done 87980 87982 := lane at87980
theorem at87982 : batch kept 87982 2 = true := by decide +kernel
theorem tested87982 : Done 87982 87984 := lane at87982
theorem at87984 : job kept 87984 = true := by decide +kernel
theorem tested87984 : Done 87984 87985 := one at87984
theorem at87985 : job kept 87985 = true := by decide +kernel
theorem tested87985 : Done 87985 87986 := one at87985
theorem at87986 : batch kept 87986 4 = true := by decide +kernel
theorem tested87986 : Done 87986 87990 := lane at87986
theorem at87990 : batch kept 87990 2 = true := by decide +kernel
theorem tested87990 : Done 87990 87992 := lane at87990
theorem at87992 : batch kept 87992 2 = true := by decide +kernel
theorem tested87992 : Done 87992 87994 := lane at87992
theorem at87994 : batch kept 87994 2 = true := by decide +kernel
theorem tested87994 : Done 87994 87996 := lane at87994
theorem at87996 : job kept 87996 = true := by decide +kernel
theorem tested87996 : Done 87996 87997 := one at87996
theorem at87997 : batch kept 87997 3 = true := by decide +kernel
theorem tested87997 : Done 87997 88000 := lane at87997
theorem at88000 : job kept 88000 = true := by decide +kernel
theorem tested88000 : Done 88000 88001 := one at88000
theorem at88001 : batch kept 88001 4 = true := by decide +kernel
theorem tested88001 : Done 88001 88005 := lane at88001
theorem at88005 : job kept 88005 = true := by decide +kernel
theorem tested88005 : Done 88005 88006 := one at88005
theorem at88006 : job kept 88006 = true := by decide +kernel
theorem tested88006 : Done 88006 88007 := one at88006
theorem at88007 : batch kept 88007 2 = true := by decide +kernel
theorem tested88007 : Done 88007 88009 := lane at88007
theorem at88009 : job kept 88009 = true := by decide +kernel
theorem tested88009 : Done 88009 88010 := one at88009
theorem at88010 : batch kept 88010 2 = true := by decide +kernel
theorem tested88010 : Done 88010 88012 := lane at88010
theorem at88012 : batch kept 88012 2 = true := by decide +kernel
theorem tested88012 : Done 88012 88014 := lane at88012
theorem at88014 : batch kept 88014 3 = true := by decide +kernel
theorem tested88014 : Done 88014 88017 := lane at88014
theorem at88017 : job kept 88017 = true := by decide +kernel
theorem tested88017 : Done 88017 88018 := one at88017
theorem at88018 : batch kept 88018 2 = true := by decide +kernel
theorem tested88018 : Done 88018 88020 := lane at88018
theorem at88020 : job kept 88020 = true := by decide +kernel
theorem tested88020 : Done 88020 88021 := one at88020
theorem at88021 : batch kept 88021 3 = true := by decide +kernel
theorem tested88021 : Done 88021 88024 := lane at88021
theorem at88024 : job kept 88024 = true := by decide +kernel
theorem tested88024 : Done 88024 88025 := one at88024
theorem at88025 : job kept 88025 = true := by decide +kernel
theorem tested88025 : Done 88025 88026 := one at88025
theorem at88026 : job kept 88026 = true := by decide +kernel
theorem tested88026 : Done 88026 88027 := one at88026
theorem at88027 : batch kept 88027 3 = true := by decide +kernel
theorem tested88027 : Done 88027 88030 := lane at88027
theorem at88030 : batch kept 88030 3 = true := by decide +kernel
theorem tested88030 : Done 88030 88033 := lane at88030
theorem at88033 : job kept 88033 = true := by decide +kernel
theorem tested88033 : Done 88033 88034 := one at88033
theorem at88034 : batch kept 88034 2 = true := by decide +kernel
theorem tested88034 : Done 88034 88036 := lane at88034
theorem at88036 : job kept 88036 = true := by decide +kernel
theorem tested88036 : Done 88036 88037 := one at88036
theorem at88037 : batch kept 88037 4 = true := by decide +kernel
theorem tested88037 : Done 88037 88041 := lane at88037
theorem at88041 : job kept 88041 = true := by decide +kernel
theorem tested88041 : Done 88041 88042 := one at88041
theorem at88042 : batch kept 88042 2 = true := by decide +kernel
theorem tested88042 : Done 88042 88044 := lane at88042
theorem at88044 : job kept 88044 = true := by decide +kernel
theorem tested88044 : Done 88044 88045 := one at88044
theorem at88045 : batch kept 88045 3 = true := by decide +kernel
theorem tested88045 : Done 88045 88048 := lane at88045
theorem at88048 : job kept 88048 = true := by decide +kernel
theorem tested88048 : Done 88048 88049 := one at88048
theorem at88049 : batch kept 88049 3 = true := by decide +kernel
theorem tested88049 : Done 88049 88052 := lane at88049
theorem at88052 : batch kept 88052 2 = true := by decide +kernel
theorem tested88052 : Done 88052 88054 := lane at88052
theorem at88054 : job kept 88054 = true := by decide +kernel
theorem tested88054 : Done 88054 88055 := one at88054
theorem at88055 : batch kept 88055 2 = true := by decide +kernel
theorem tested88055 : Done 88055 88057 := lane at88055
theorem at88057 : batch kept 88057 2 = true := by decide +kernel
theorem tested88057 : Done 88057 88059 := lane at88057
theorem at88059 : job kept 88059 = true := by decide +kernel
theorem tested88059 : Done 88059 88060 := one at88059
theorem at88060 : batch kept 88060 2 = true := by decide +kernel
theorem tested88060 : Done 88060 88062 := lane at88060
theorem at88062 : batch kept 88062 3 = true := by decide +kernel
theorem tested88062 : Done 88062 88065 := lane at88062
theorem at88065 : job kept 88065 = true := by decide +kernel
theorem tested88065 : Done 88065 88066 := one at88065
theorem at88066 : job kept 88066 = true := by decide +kernel
theorem tested88066 : Done 88066 88067 := one at88066
theorem at88067 : batch kept 88067 2 = true := by decide +kernel
theorem tested88067 : Done 88067 88069 := lane at88067
theorem at88069 : batch kept 88069 3 = true := by decide +kernel
theorem tested88069 : Done 88069 88072 := lane at88069
theorem at88072 : batch kept 88072 2 = true := by decide +kernel
theorem tested88072 : Done 88072 88074 := lane at88072
theorem at88074 : batch kept 88074 2 = true := by decide +kernel
theorem tested88074 : Done 88074 88076 := lane at88074
theorem at88076 : batch kept 88076 4 = true := by decide +kernel
theorem tested88076 : Done 88076 88080 := lane at88076
theorem at88080 : job kept 88080 = true := by decide +kernel
theorem tested88080 : Done 88080 88081 := one at88080
theorem at88081 : job kept 88081 = true := by decide +kernel
theorem tested88081 : Done 88081 88082 := one at88081
theorem at88082 : batch kept 88082 2 = true := by decide +kernel
theorem tested88082 : Done 88082 88084 := lane at88082
theorem at88084 : job kept 88084 = true := by decide +kernel
theorem tested88084 : Done 88084 88085 := one at88084
theorem at88085 : batch kept 88085 4 = true := by decide +kernel
theorem tested88085 : Done 88085 88089 := lane at88085
theorem at88089 : job kept 88089 = true := by decide +kernel
theorem tested88089 : Done 88089 88090 := one at88089
theorem at88090 : batch kept 88090 2 = true := by decide +kernel
theorem tested88090 : Done 88090 88092 := lane at88090
theorem at88092 : batch kept 88092 4 = true := by decide +kernel
theorem tested88092 : Done 88092 88096 := lane at88092
theorem at88096 : job kept 88096 = true := by decide +kernel
theorem tested88096 : Done 88096 88097 := one at88096
theorem at88097 : batch kept 88097 4 = true := by decide +kernel
theorem tested88097 : Done 88097 88101 := lane at88097
theorem at88101 : batch kept 88101 3 = true := by decide +kernel
theorem tested88101 : Done 88101 88104 := lane at88101
theorem at88104 : job kept 88104 = true := by decide +kernel
theorem tested88104 : Done 88104 88105 := one at88104
theorem at88105 : job kept 88105 = true := by decide +kernel
theorem tested88105 : Done 88105 88106 := one at88105
theorem at88106 : batch kept 88106 2 = true := by decide +kernel
theorem tested88106 : Done 88106 88108 := lane at88106
theorem at88108 : batch kept 88108 2 = true := by decide +kernel
theorem tested88108 : Done 88108 88110 := lane at88108
theorem at88110 : job kept 88110 = true := by decide +kernel
theorem tested88110 : Done 88110 88111 := one at88110
theorem at88111 : batch kept 88111 2 = true := by decide +kernel
theorem tested88111 : Done 88111 88113 := lane at88111
theorem at88113 : job kept 88113 = true := by decide +kernel
theorem tested88113 : Done 88113 88114 := one at88113
theorem at88114 : batch kept 88114 2 = true := by decide +kernel
theorem tested88114 : Done 88114 88116 := lane at88114
theorem at88116 : job kept 88116 = true := by decide +kernel
theorem tested88116 : Done 88116 88117 := one at88116
theorem at88117 : batch kept 88117 3 = true := by decide +kernel
theorem tested88117 : Done 88117 88120 := lane at88117
theorem at88120 : job kept 88120 = true := by decide +kernel
theorem tested88120 : Done 88120 88121 := one at88120
theorem at88121 : batch kept 88121 3 = true := by decide +kernel
theorem tested88121 : Done 88121 88124 := lane at88121
theorem at88124 : batch kept 88124 2 = true := by decide +kernel
theorem tested88124 : Done 88124 88126 := lane at88124
theorem at88126 : batch kept 88126 2 = true := by decide +kernel
theorem tested88126 : Done 88126 88128 := lane at88126
theorem at88128 : job kept 88128 = true := by decide +kernel
theorem tested88128 : Done 88128 88129 := one at88128
theorem at88129p0 : part 88129 0 = true := by decide +kernel
theorem at88129p1 : part 88129 1 = true := by decide +kernel
theorem at88129p2 : part 88129 2 = true := by decide +kernel
theorem at88129p3 : part 88129 3 = true := by decide +kernel
theorem tested88129 : Done 88129 88130 := one (join at88129p0 at88129p1 at88129p2 at88129p3)
theorem at88130 : batch kept 88130 2 = true := by decide +kernel
theorem tested88130 : Done 88130 88132 := lane at88130
theorem at88132 : job kept 88132 = true := by decide +kernel
theorem tested88132 : Done 88132 88133 := one at88132
theorem at88133 : batch kept 88133 3 = true := by decide +kernel
theorem tested88133 : Done 88133 88136 := lane at88133
theorem at88136 : batch kept 88136 2 = true := by decide +kernel
theorem tested88136 : Done 88136 88138 := lane at88136
theorem at88138 : batch kept 88138 2 = true := by decide +kernel
theorem tested88138 : Done 88138 88140 := lane at88138
theorem at88140 : batch kept 88140 3 = true := by decide +kernel
theorem tested88140 : Done 88140 88143 := lane at88140
theorem at88143 : job kept 88143 = true := by decide +kernel
theorem tested88143 : Done 88143 88144 := one at88143
theorem at88144 : job kept 88144 = true := by decide +kernel
theorem tested88144 : Done 88144 88145 := one at88144
theorem at88145 : batch kept 88145 2 = true := by decide +kernel
theorem tested88145 : Done 88145 88147 := lane at88145
theorem at88147 : batch kept 88147 3 = true := by decide +kernel
theorem tested88147 : Done 88147 88150 := lane at88147
theorem at88150 : batch kept 88150 2 = true := by decide +kernel
theorem tested88150 : Done 88150 88152 := lane at88150
theorem at88152 : job kept 88152 = true := by decide +kernel
theorem tested88152 : Done 88152 88153 := one at88152
theorem at88153 : job kept 88153 = true := by decide +kernel
theorem tested88153 : Done 88153 88154 := one at88153
theorem at88154 : batch kept 88154 2 = true := by decide +kernel
theorem tested88154 : Done 88154 88156 := lane at88154
theorem at88156 : job kept 88156 = true := by decide +kernel
theorem tested88156 : Done 88156 88157 := one at88156
theorem at88157 : batch kept 88157 3 = true := by decide +kernel
theorem tested88157 : Done 88157 88160 := lane at88157
theorem at88160 : job kept 88160 = true := by decide +kernel
theorem tested88160 : Done 88160 88161 := one at88160
theorem at88161 : job kept 88161 = true := by decide +kernel
theorem tested88161 : Done 88161 88162 := one at88161
theorem at88162 : batch kept 88162 2 = true := by decide +kernel
theorem tested88162 : Done 88162 88164 := lane at88162
theorem at88164 : job kept 88164 = true := by decide +kernel
theorem tested88164 : Done 88164 88165 := one at88164
theorem at88165 : batch kept 88165 3 = true := by decide +kernel
theorem tested88165 : Done 88165 88168 := lane at88165
theorem at88168 : batch kept 88168 2 = true := by decide +kernel
theorem tested88168 : Done 88168 88170 := lane at88168
theorem at88170 : batch kept 88170 2 = true := by decide +kernel
theorem tested88170 : Done 88170 88172 := lane at88170
theorem at88172 : batch kept 88172 2 = true := by decide +kernel
theorem tested88172 : Done 88172 88174 := lane at88172
theorem at88174 : job kept 88174 = true := by decide +kernel
theorem tested88174 : Done 88174 88175 := one at88174
theorem at88175 : batch kept 88175 2 = true := by decide +kernel
theorem tested88175 : Done 88175 88177 := lane at88175
theorem at88177 : batch kept 88177 2 = true := by decide +kernel
theorem tested88177 : Done 88177 88179 := lane at88177
theorem at88179 : job kept 88179 = true := by decide +kernel
theorem tested88179 : Done 88179 88180 := one at88179
theorem at88180 : job kept 88180 = true := by decide +kernel
theorem tested88180 : Done 88180 88181 := one at88180
theorem at88181 : batch kept 88181 4 = true := by decide +kernel
theorem tested88181 : Done 88181 88185 := lane at88181
theorem at88185 : job kept 88185 = true := by decide +kernel
theorem tested88185 : Done 88185 88186 := one at88185
theorem at88186 : batch kept 88186 2 = true := by decide +kernel
theorem tested88186 : Done 88186 88188 := lane at88186
theorem at88188 : batch kept 88188 2 = true := by decide +kernel
theorem tested88188 : Done 88188 88190 := lane at88188
theorem at88190 : batch kept 88190 2 = true := by decide +kernel
theorem tested88190 : Done 88190 88192 := lane at88190
theorem at88192 : job kept 88192 = true := by decide +kernel
theorem tested88192 : Done 88192 88193 := one at88192
theorem at88193 : batch kept 88193 2 = true := by decide +kernel
theorem tested88193 : Done 88193 88195 := lane at88193
theorem at88195 : batch kept 88195 3 = true := by decide +kernel
theorem tested88195 : Done 88195 88198 := lane at88195
theorem at88198 : batch kept 88198 3 = true := by decide +kernel
theorem tested88198 : Done 88198 88201 := lane at88198
theorem at88201p0 : part 88201 0 = true := by decide +kernel
theorem at88201p1 : part 88201 1 = true := by decide +kernel
theorem at88201p2 : part 88201 2 = true := by decide +kernel
theorem at88201p3 : part 88201 3 = true := by decide +kernel
theorem tested88201 : Done 88201 88202 := one (join at88201p0 at88201p1 at88201p2 at88201p3)
theorem at88202 : batch kept 88202 2 = true := by decide +kernel
theorem tested88202 : Done 88202 88204 := lane at88202
theorem at88204 : job kept 88204 = true := by decide +kernel
theorem tested88204 : Done 88204 88205 := one at88204
theorem at88205 : batch kept 88205 2 = true := by decide +kernel
theorem tested88205 : Done 88205 88207 := lane at88205
theorem at88207 : batch kept 88207 2 = true := by decide +kernel
theorem tested88207 : Done 88207 88209 := lane at88207
theorem at88209 : job kept 88209 = true := by decide +kernel
theorem tested88209 : Done 88209 88210 := one at88209
theorem at88210 : batch kept 88210 3 = true := by decide +kernel
theorem tested88210 : Done 88210 88213 := lane at88210
theorem at88213 : batch kept 88213 3 = true := by decide +kernel
theorem tested88213 : Done 88213 88216 := lane at88213
theorem at88216 : job kept 88216 = true := by decide +kernel
theorem tested88216 : Done 88216 88217 := one at88216
theorem at88217 : batch kept 88217 4 = true := by decide +kernel
theorem tested88217 : Done 88217 88221 := lane at88217
theorem at88221 : batch kept 88221 3 = true := by decide +kernel
theorem tested88221 : Done 88221 88224 := lane at88221
theorem at88224 : job kept 88224 = true := by decide +kernel
theorem tested88224 : Done 88224 88225 := one at88224
theorem at88225 : job kept 88225 = true := by decide +kernel
theorem tested88225 : Done 88225 88226 := one at88225
theorem at88226 : batch kept 88226 3 = true := by decide +kernel
theorem tested88226 : Done 88226 88229 := lane at88226
theorem at88229 : batch kept 88229 3 = true := by decide +kernel
theorem tested88229 : Done 88229 88232 := lane at88229
theorem at88232 : batch kept 88232 2 = true := by decide +kernel
theorem tested88232 : Done 88232 88234 := lane at88232
theorem at88234 : job kept 88234 = true := by decide +kernel
theorem tested88234 : Done 88234 88235 := one at88234
theorem at88235 : batch kept 88235 2 = true := by decide +kernel
theorem tested88235 : Done 88235 88237 := lane at88235
theorem at88237 : batch kept 88237 3 = true := by decide +kernel
theorem tested88237 : Done 88237 88240 := lane at88237
theorem at88240 : job kept 88240 = true := by decide +kernel
theorem tested88240 : Done 88240 88241 := one at88240
theorem at88241 : batch kept 88241 3 = true := by decide +kernel
theorem tested88241 : Done 88241 88244 := lane at88241
theorem at88244 : batch kept 88244 2 = true := by decide +kernel
theorem tested88244 : Done 88244 88246 := lane at88244
theorem at88246 : batch kept 88246 2 = true := by decide +kernel
theorem tested88246 : Done 88246 88248 := lane at88246
theorem at88248 : job kept 88248 = true := by decide +kernel
theorem tested88248 : Done 88248 88249 := one at88248
theorem at88249 : job kept 88249 = true := by decide +kernel
theorem tested88249 : Done 88249 88250 := one at88249
theorem at88250 : batch kept 88250 2 = true := by decide +kernel
theorem tested88250 : Done 88250 88252 := lane at88250
theorem at88252 : batch kept 88252 3 = true := by decide +kernel
theorem tested88252 : Done 88252 88255 := lane at88252
theorem at88255 : batch kept 88255 2 = true := by decide +kernel
theorem tested88255 : Done 88255 88257 := lane at88255
theorem at88257 : job kept 88257 = true := by decide +kernel
theorem tested88257 : Done 88257 88258 := one at88257
theorem at88258 : batch kept 88258 2 = true := by decide +kernel
theorem tested88258 : Done 88258 88260 := lane at88258
theorem at88260 : job kept 88260 = true := by decide +kernel
theorem tested88260 : Done 88260 88261 := one at88260
theorem at88261 : batch kept 88261 3 = true := by decide +kernel
theorem tested88261 : Done 88261 88264 := lane at88261
theorem at88264 : job kept 88264 = true := by decide +kernel
theorem tested88264 : Done 88264 88265 := one at88264
theorem at88265 : batch kept 88265 4 = true := by decide +kernel
theorem tested88265 : Done 88265 88269 := lane at88265
theorem at88269 : batch kept 88269 2 = true := by decide +kernel
theorem tested88269 : Done 88269 88271 := lane at88269
theorem at88271 : batch kept 88271 2 = true := by decide +kernel
theorem tested88271 : Done 88271 88273 := lane at88271
theorem at88273 : batch kept 88273 2 = true := by decide +kernel
theorem tested88273 : Done 88273 88275 := lane at88273
theorem at88275 : job kept 88275 = true := by decide +kernel
theorem tested88275 : Done 88275 88276 := one at88275
theorem at88276p0 : part 88276 0 = true := by decide +kernel
theorem at88276p1 : part 88276 1 = true := by decide +kernel
theorem at88276p2 : part 88276 2 = true := by decide +kernel
theorem at88276p3 : part 88276 3 = true := by decide +kernel
theorem tested88276 : Done 88276 88277 := one (join at88276p0 at88276p1 at88276p2 at88276p3)
theorem at88277 : batch kept 88277 2 = true := by decide +kernel
theorem tested88277 : Done 88277 88279 := lane at88277
theorem at88279 : batch kept 88279 2 = true := by decide +kernel
theorem tested88279 : Done 88279 88281 := lane at88279
theorem at88281 : job kept 88281 = true := by decide +kernel
theorem tested88281 : Done 88281 88282 := one at88281
theorem at88282 : batch kept 88282 3 = true := by decide +kernel
theorem tested88282 : Done 88282 88285 := lane at88282
theorem at88285 : batch kept 88285 3 = true := by decide +kernel
theorem tested88285 : Done 88285 88288 := lane at88285
theorem at88288 : batch kept 88288 2 = true := by decide +kernel
theorem tested88288 : Done 88288 88290 := lane at88288
theorem at88290 : batch kept 88290 2 = true := by decide +kernel
theorem tested88290 : Done 88290 88292 := lane at88290
theorem at88292 : batch kept 88292 2 = true := by decide +kernel
theorem tested88292 : Done 88292 88294 := lane at88292
theorem at88294 : batch kept 88294 2 = true := by decide +kernel
theorem tested88294 : Done 88294 88296 := lane at88294
theorem at88296 : job kept 88296 = true := by decide +kernel
theorem tested88296 : Done 88296 88297 := one at88296
theorem at88297 : job kept 88297 = true := by decide +kernel
theorem tested88297 : Done 88297 88298 := one at88297
theorem at88298 : batch kept 88298 2 = true := by decide +kernel
theorem tested88298 : Done 88298 88300 := lane at88298
theorem at88300 : job kept 88300 = true := by decide +kernel
theorem tested88300 : Done 88300 88301 := one at88300
theorem at88301 : batch kept 88301 4 = true := by decide +kernel
theorem tested88301 : Done 88301 88305 := lane at88301
theorem at88305 : job kept 88305 = true := by decide +kernel
theorem tested88305 : Done 88305 88306 := one at88305
theorem at88306 : job kept 88306 = true := by decide +kernel
theorem tested88306 : Done 88306 88307 := one at88306

theorem page87827 : Done 87827 88307 :=
  (pair (pair (pair (pair (pair (pair (pair tested87827 (pair tested87829 tested87832)) (pair (pair tested87834 tested87836) (pair tested87838 tested87840))) (pair (pair (pair tested87841 tested87842) (pair tested87844 tested87845)) (pair (pair tested87849 tested87850) (pair tested87852 tested87856)))) (pair (pair (pair (pair tested87857 tested87859) (pair tested87862 tested87864)) (pair (pair tested87865 tested87866) (pair tested87870 tested87873))) (pair (pair (pair tested87874 tested87876) (pair tested87878 tested87880)) (pair (pair tested87881 tested87884) (pair tested87886 tested87887))))) (pair (pair (pair (pair tested87889 (pair tested87890 tested87892)) (pair (pair tested87894 tested87896) (pair tested87898 tested87900))) (pair (pair (pair tested87901 tested87904) (pair tested87905 tested87907)) (pair (pair tested87910 tested87912) (pair tested87913 tested87914)))) (pair (pair (pair (pair tested87916 tested87917) (pair tested87920 tested87921)) (pair (pair tested87922 tested87924) (pair tested87926 tested87928))) (pair (pair (pair tested87929 tested87931) (pair tested87934 tested87936)) (pair (pair tested87937 tested87939) (pair tested87940 tested87941)))))) (pair (pair (pair (pair (pair tested87945 (pair tested87946 tested87948)) (pair (pair tested87950 tested87953) (pair tested87955 tested87958))) (pair (pair (pair tested87961 tested87962) (pair tested87964 tested87965)) (pair (pair tested87969 tested87970) (pair tested87971 tested87975)))) (pair (pair (pair (pair tested87976 tested87977) (pair tested87980 tested87982)) (pair (pair tested87984 tested87985) (pair tested87986 tested87990))) (pair (pair (pair tested87992 tested87994) (pair tested87996 tested87997)) (pair (pair tested88000 tested88001) (pair tested88005 tested88006))))) (pair (pair (pair (pair (pair tested88007 tested88009) (pair tested88010 tested88012)) (pair (pair tested88014 tested88017) (pair tested88018 tested88020))) (pair (pair (pair tested88021 tested88024) (pair tested88025 tested88026)) (pair (pair tested88027 tested88030) (pair tested88033 tested88034)))) (pair (pair (pair (pair tested88036 tested88037) (pair tested88041 tested88042)) (pair (pair tested88044 tested88045) (pair tested88048 tested88049))) (pair (pair (pair tested88052 tested88054) (pair tested88055 tested88057)) (pair (pair tested88059 tested88060) (pair tested88062 tested88065))))))) (pair (pair (pair (pair (pair (pair tested88066 (pair tested88067 tested88069)) (pair (pair tested88072 tested88074) (pair tested88076 tested88080))) (pair (pair (pair tested88081 tested88082) (pair tested88084 tested88085)) (pair (pair tested88089 tested88090) (pair tested88092 tested88096)))) (pair (pair (pair (pair tested88097 tested88101) (pair tested88104 tested88105)) (pair (pair tested88106 tested88108) (pair tested88110 tested88111))) (pair (pair (pair tested88113 tested88114) (pair tested88116 tested88117)) (pair (pair tested88120 tested88121) (pair tested88124 tested88126))))) (pair (pair (pair (pair (pair tested88128 tested88129) (pair tested88130 tested88132)) (pair (pair tested88133 tested88136) (pair tested88138 tested88140))) (pair (pair (pair tested88143 tested88144) (pair tested88145 tested88147)) (pair (pair tested88150 tested88152) (pair tested88153 tested88154)))) (pair (pair (pair (pair tested88156 tested88157) (pair tested88160 tested88161)) (pair (pair tested88162 tested88164) (pair tested88165 tested88168))) (pair (pair (pair tested88170 tested88172) (pair tested88174 tested88175)) (pair (pair tested88177 tested88179) (pair tested88180 tested88181)))))) (pair (pair (pair (pair (pair tested88185 (pair tested88186 tested88188)) (pair (pair tested88190 tested88192) (pair tested88193 tested88195))) (pair (pair (pair tested88198 tested88201) (pair tested88202 tested88204)) (pair (pair tested88205 tested88207) (pair tested88209 tested88210)))) (pair (pair (pair (pair tested88213 tested88216) (pair tested88217 tested88221)) (pair (pair tested88224 tested88225) (pair tested88226 tested88229))) (pair (pair (pair tested88232 tested88234) (pair tested88235 tested88237)) (pair (pair tested88240 tested88241) (pair tested88244 tested88246))))) (pair (pair (pair (pair (pair tested88248 tested88249) (pair tested88250 tested88252)) (pair (pair tested88255 tested88257) (pair tested88258 tested88260))) (pair (pair (pair tested88261 tested88264) (pair tested88265 tested88269)) (pair (pair tested88271 tested88273) (pair tested88275 tested88276)))) (pair (pair (pair (pair tested88277 tested88279) (pair tested88281 tested88282)) (pair (pair tested88285 tested88288) (pair tested88290 tested88292))) (pair (pair (pair tested88294 tested88296) (pair tested88297 tested88298)) (pair (pair tested88300 tested88301) (pair tested88305 tested88306))))))))

end A366724.Junco
#print axioms A366724.Junco.page87827
