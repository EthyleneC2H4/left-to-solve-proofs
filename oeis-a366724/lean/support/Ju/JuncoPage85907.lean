import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at85907 : batch kept 85907 4 = true := by decide +kernel
theorem tested85907 : Done 85907 85911 := lane at85907
theorem at85911 : job kept 85911 = true := by decide +kernel
theorem tested85911 : Done 85911 85912 := one at85911
theorem at85912 : job kept 85912 = true := by decide +kernel
theorem tested85912 : Done 85912 85913 := one at85912
theorem at85913 : batch kept 85913 3 = true := by decide +kernel
theorem tested85913 : Done 85913 85916 := lane at85913
theorem at85916 : batch kept 85916 4 = true := by decide +kernel
theorem tested85916 : Done 85916 85920 := lane at85916
theorem at85920 : job kept 85920 = true := by decide +kernel
theorem tested85920 : Done 85920 85921 := one at85920
theorem at85921 : job kept 85921 = true := by decide +kernel
theorem tested85921 : Done 85921 85922 := one at85921
theorem at85922 : batch kept 85922 2 = true := by decide +kernel
theorem tested85922 : Done 85922 85924 := lane at85922
theorem at85924p0 : part 85924 0 = true := by decide +kernel
theorem at85924p1 : part 85924 1 = true := by decide +kernel
theorem at85924p2 : part 85924 2 = true := by decide +kernel
theorem at85924p3 : part 85924 3 = true := by decide +kernel
theorem tested85924 : Done 85924 85925 := one (join at85924p0 at85924p1 at85924p2 at85924p3)
theorem at85925 : batch kept 85925 2 = true := by decide +kernel
theorem tested85925 : Done 85925 85927 := lane at85925
theorem at85927 : batch kept 85927 2 = true := by decide +kernel
theorem tested85927 : Done 85927 85929 := lane at85927
theorem at85929 : job kept 85929 = true := by decide +kernel
theorem tested85929 : Done 85929 85930 := one at85929
theorem at85930 : batch kept 85930 2 = true := by decide +kernel
theorem tested85930 : Done 85930 85932 := lane at85930
theorem at85932 : batch kept 85932 3 = true := by decide +kernel
theorem tested85932 : Done 85932 85935 := lane at85932
theorem at85935 : job kept 85935 = true := by decide +kernel
theorem tested85935 : Done 85935 85936 := one at85935
theorem at85936 : job kept 85936 = true := by decide +kernel
theorem tested85936 : Done 85936 85937 := one at85936
theorem at85937 : batch kept 85937 3 = true := by decide +kernel
theorem tested85937 : Done 85937 85940 := lane at85937
theorem at85940 : batch kept 85940 2 = true := by decide +kernel
theorem tested85940 : Done 85940 85942 := lane at85940
theorem at85942 : batch kept 85942 2 = true := by decide +kernel
theorem tested85942 : Done 85942 85944 := lane at85942
theorem at85944 : job kept 85944 = true := by decide +kernel
theorem tested85944 : Done 85944 85945 := one at85944
theorem at85945p0 : part 85945 0 = true := by decide +kernel
theorem at85945p1 : part 85945 1 = true := by decide +kernel
theorem at85945p2 : part 85945 2 = true := by decide +kernel
theorem at85945p3 : part 85945 3 = true := by decide +kernel
theorem tested85945 : Done 85945 85946 := one (join at85945p0 at85945p1 at85945p2 at85945p3)
theorem at85946 : batch kept 85946 2 = true := by decide +kernel
theorem tested85946 : Done 85946 85948 := lane at85946
theorem at85948 : job kept 85948 = true := by decide +kernel
theorem tested85948 : Done 85948 85949 := one at85948
theorem at85949 : batch kept 85949 4 = true := by decide +kernel
theorem tested85949 : Done 85949 85953 := lane at85949
theorem at85953 : job kept 85953 = true := by decide +kernel
theorem tested85953 : Done 85953 85954 := one at85953
theorem at85954 : job kept 85954 = true := by decide +kernel
theorem tested85954 : Done 85954 85955 := one at85954
theorem at85955 : job kept 85955 = true := by decide +kernel
theorem tested85955 : Done 85955 85956 := one at85955
theorem at85956 : job kept 85956 = true := by decide +kernel
theorem tested85956 : Done 85956 85957 := one at85956
theorem at85957 : batch kept 85957 3 = true := by decide +kernel
theorem tested85957 : Done 85957 85960 := lane at85957
theorem at85960 : job kept 85960 = true := by decide +kernel
theorem tested85960 : Done 85960 85961 := one at85960
theorem at85961 : batch kept 85961 2 = true := by decide +kernel
theorem tested85961 : Done 85961 85963 := lane at85961
theorem at85963 : batch kept 85963 3 = true := by decide +kernel
theorem tested85963 : Done 85963 85966 := lane at85963
theorem at85966 : job kept 85966 = true := by decide +kernel
theorem tested85966 : Done 85966 85967 := one at85966
theorem at85967 : batch kept 85967 2 = true := by decide +kernel
theorem tested85967 : Done 85967 85969 := lane at85967
theorem at85969p0 : part 85969 0 = true := by decide +kernel
theorem at85969p1 : part 85969 1 = true := by decide +kernel
theorem at85969p2 : part 85969 2 = true := by decide +kernel
theorem at85969p3 : part 85969 3 = true := by decide +kernel
theorem tested85969 : Done 85969 85970 := one (join at85969p0 at85969p1 at85969p2 at85969p3)
theorem at85970 : batch kept 85970 2 = true := by decide +kernel
theorem tested85970 : Done 85970 85972 := lane at85970
theorem at85972 : batch kept 85972 2 = true := by decide +kernel
theorem tested85972 : Done 85972 85974 := lane at85972
theorem at85974 : job kept 85974 = true := by decide +kernel
theorem tested85974 : Done 85974 85975 := one at85974
theorem at85975 : batch kept 85975 2 = true := by decide +kernel
theorem tested85975 : Done 85975 85977 := lane at85975
theorem at85977 : batch kept 85977 3 = true := by decide +kernel
theorem tested85977 : Done 85977 85980 := lane at85977
theorem at85980 : job kept 85980 = true := by decide +kernel
theorem tested85980 : Done 85980 85981 := one at85980
theorem at85981 : batch kept 85981 3 = true := by decide +kernel
theorem tested85981 : Done 85981 85984 := lane at85981
theorem at85984 : job kept 85984 = true := by decide +kernel
theorem tested85984 : Done 85984 85985 := one at85984
theorem at85985 : batch kept 85985 3 = true := by decide +kernel
theorem tested85985 : Done 85985 85988 := lane at85985
theorem at85988 : batch kept 85988 2 = true := by decide +kernel
theorem tested85988 : Done 85988 85990 := lane at85988
theorem at85990 : job kept 85990 = true := by decide +kernel
theorem tested85990 : Done 85990 85991 := one at85990
theorem at85991 : batch kept 85991 2 = true := by decide +kernel
theorem tested85991 : Done 85991 85993 := lane at85991
theorem at85993 : job kept 85993 = true := by decide +kernel
theorem tested85993 : Done 85993 85994 := one at85993
theorem at85994 : batch kept 85994 2 = true := by decide +kernel
theorem tested85994 : Done 85994 85996 := lane at85994
theorem at85996 : job kept 85996 = true := by decide +kernel
theorem tested85996 : Done 85996 85997 := one at85996
theorem at85997 : batch kept 85997 4 = true := by decide +kernel
theorem tested85997 : Done 85997 86001 := lane at85997
theorem at86001 : job kept 86001 = true := by decide +kernel
theorem tested86001 : Done 86001 86002 := one at86001
theorem at86002 : batch kept 86002 2 = true := by decide +kernel
theorem tested86002 : Done 86002 86004 := lane at86002
theorem at86004 : job kept 86004 = true := by decide +kernel
theorem tested86004 : Done 86004 86005 := one at86004
theorem at86005 : batch kept 86005 3 = true := by decide +kernel
theorem tested86005 : Done 86005 86008 := lane at86005
theorem at86008 : job kept 86008 = true := by decide +kernel
theorem tested86008 : Done 86008 86009 := one at86008
theorem at86009 : batch kept 86009 2 = true := by decide +kernel
theorem tested86009 : Done 86009 86011 := lane at86009
theorem at86011 : batch kept 86011 3 = true := by decide +kernel
theorem tested86011 : Done 86011 86014 := lane at86011
theorem at86014 : batch kept 86014 2 = true := by decide +kernel
theorem tested86014 : Done 86014 86016 := lane at86014
theorem at86016 : job kept 86016 = true := by decide +kernel
theorem tested86016 : Done 86016 86017 := one at86016
theorem at86017 : job kept 86017 = true := by decide +kernel
theorem tested86017 : Done 86017 86018 := one at86017
theorem at86018 : batch kept 86018 2 = true := by decide +kernel
theorem tested86018 : Done 86018 86020 := lane at86018
theorem at86020 : job kept 86020 = true := by decide +kernel
theorem tested86020 : Done 86020 86021 := one at86020
theorem at86021 : batch kept 86021 4 = true := by decide +kernel
theorem tested86021 : Done 86021 86025 := lane at86021
theorem at86025 : job kept 86025 = true := by decide +kernel
theorem tested86025 : Done 86025 86026 := one at86025
theorem at86026 : batch kept 86026 2 = true := by decide +kernel
theorem tested86026 : Done 86026 86028 := lane at86026
theorem at86028 : job kept 86028 = true := by decide +kernel
theorem tested86028 : Done 86028 86029 := one at86028
theorem at86029 : batch kept 86029 2 = true := by decide +kernel
theorem tested86029 : Done 86029 86031 := lane at86029
theorem at86031 : job kept 86031 = true := by decide +kernel
theorem tested86031 : Done 86031 86032 := one at86031
theorem at86032 : job kept 86032 = true := by decide +kernel
theorem tested86032 : Done 86032 86033 := one at86032
theorem at86033 : batch kept 86033 3 = true := by decide +kernel
theorem tested86033 : Done 86033 86036 := lane at86033
theorem at86036 : batch kept 86036 2 = true := by decide +kernel
theorem tested86036 : Done 86036 86038 := lane at86036
theorem at86038 : batch kept 86038 2 = true := by decide +kernel
theorem tested86038 : Done 86038 86040 := lane at86038
theorem at86040 : job kept 86040 = true := by decide +kernel
theorem tested86040 : Done 86040 86041 := one at86040
theorem at86041 : job kept 86041 = true := by decide +kernel
theorem tested86041 : Done 86041 86042 := one at86041
theorem at86042 : batch kept 86042 2 = true := by decide +kernel
theorem tested86042 : Done 86042 86044 := lane at86042
theorem at86044 : job kept 86044 = true := by decide +kernel
theorem tested86044 : Done 86044 86045 := one at86044
theorem at86045 : batch kept 86045 2 = true := by decide +kernel
theorem tested86045 : Done 86045 86047 := lane at86045
theorem at86047 : batch kept 86047 2 = true := by decide +kernel
theorem tested86047 : Done 86047 86049 := lane at86047
theorem at86049 : job kept 86049 = true := by decide +kernel
theorem tested86049 : Done 86049 86050 := one at86049
theorem at86050 : job kept 86050 = true := by decide +kernel
theorem tested86050 : Done 86050 86051 := one at86050
theorem at86051 : batch kept 86051 3 = true := by decide +kernel
theorem tested86051 : Done 86051 86054 := lane at86051
theorem at86054 : batch kept 86054 2 = true := by decide +kernel
theorem tested86054 : Done 86054 86056 := lane at86054
theorem at86056 : job kept 86056 = true := by decide +kernel
theorem tested86056 : Done 86056 86057 := one at86056
theorem at86057 : batch kept 86057 2 = true := by decide +kernel
theorem tested86057 : Done 86057 86059 := lane at86057
theorem at86059 : batch kept 86059 2 = true := by decide +kernel
theorem tested86059 : Done 86059 86061 := lane at86059
theorem at86061 : batch kept 86061 3 = true := by decide +kernel
theorem tested86061 : Done 86061 86064 := lane at86061
theorem at86064 : job kept 86064 = true := by decide +kernel
theorem tested86064 : Done 86064 86065 := one at86064
theorem at86065 : job kept 86065 = true := by decide +kernel
theorem tested86065 : Done 86065 86066 := one at86065
theorem at86066 : batch kept 86066 2 = true := by decide +kernel
theorem tested86066 : Done 86066 86068 := lane at86066
theorem at86068 : batch kept 86068 2 = true := by decide +kernel
theorem tested86068 : Done 86068 86070 := lane at86068
theorem at86070 : batch kept 86070 2 = true := by decide +kernel
theorem tested86070 : Done 86070 86072 := lane at86070
theorem at86072 : job kept 86072 = true := by decide +kernel
theorem tested86072 : Done 86072 86073 := one at86072
theorem at86073 : job kept 86073 = true := by decide +kernel
theorem tested86073 : Done 86073 86074 := one at86073
theorem at86074 : job kept 86074 = true := by decide +kernel
theorem tested86074 : Done 86074 86075 := one at86074
theorem at86075 : batch kept 86075 4 = true := by decide +kernel
theorem tested86075 : Done 86075 86079 := lane at86075
theorem at86079 : job kept 86079 = true := by decide +kernel
theorem tested86079 : Done 86079 86080 := one at86079
theorem at86080 : job kept 86080 = true := by decide +kernel
theorem tested86080 : Done 86080 86081 := one at86080
theorem at86081 : batch kept 86081 3 = true := by decide +kernel
theorem tested86081 : Done 86081 86084 := lane at86081
theorem at86084 : batch kept 86084 2 = true := by decide +kernel
theorem tested86084 : Done 86084 86086 := lane at86084
theorem at86086 : batch kept 86086 2 = true := by decide +kernel
theorem tested86086 : Done 86086 86088 := lane at86086
theorem at86088 : job kept 86088 = true := by decide +kernel
theorem tested86088 : Done 86088 86089 := one at86088
theorem at86089 : job kept 86089 = true := by decide +kernel
theorem tested86089 : Done 86089 86090 := one at86089
theorem at86090 : batch kept 86090 2 = true := by decide +kernel
theorem tested86090 : Done 86090 86092 := lane at86090
theorem at86092 : job kept 86092 = true := by decide +kernel
theorem tested86092 : Done 86092 86093 := one at86092
theorem at86093 : batch kept 86093 2 = true := by decide +kernel
theorem tested86093 : Done 86093 86095 := lane at86093
theorem at86095 : batch kept 86095 2 = true := by decide +kernel
theorem tested86095 : Done 86095 86097 := lane at86095
theorem at86097 : batch kept 86097 3 = true := by decide +kernel
theorem tested86097 : Done 86097 86100 := lane at86097
theorem at86100 : job kept 86100 = true := by decide +kernel
theorem tested86100 : Done 86100 86101 := one at86100
theorem at86101 : batch kept 86101 3 = true := by decide +kernel
theorem tested86101 : Done 86101 86104 := lane at86101
theorem at86104 : job kept 86104 = true := by decide +kernel
theorem tested86104 : Done 86104 86105 := one at86104
theorem at86105 : batch kept 86105 2 = true := by decide +kernel
theorem tested86105 : Done 86105 86107 := lane at86105
theorem at86107 : batch kept 86107 3 = true := by decide +kernel
theorem tested86107 : Done 86107 86110 := lane at86107
theorem at86110 : batch kept 86110 3 = true := by decide +kernel
theorem tested86110 : Done 86110 86113 := lane at86110
theorem at86113 : job kept 86113 = true := by decide +kernel
theorem tested86113 : Done 86113 86114 := one at86113
theorem at86114 : batch kept 86114 2 = true := by decide +kernel
theorem tested86114 : Done 86114 86116 := lane at86114
theorem at86116p0 : part 86116 0 = true := by decide +kernel
theorem at86116p1 : part 86116 1 = true := by decide +kernel
theorem at86116p2 : part 86116 2 = true := by decide +kernel
theorem at86116p3 : part 86116 3 = true := by decide +kernel
theorem tested86116 : Done 86116 86117 := one (join at86116p0 at86116p1 at86116p2 at86116p3)
theorem at86117 : batch kept 86117 4 = true := by decide +kernel
theorem tested86117 : Done 86117 86121 := lane at86117
theorem at86121 : job kept 86121 = true := by decide +kernel
theorem tested86121 : Done 86121 86122 := one at86121
theorem at86122 : batch kept 86122 2 = true := by decide +kernel
theorem tested86122 : Done 86122 86124 := lane at86122
theorem at86124 : batch kept 86124 2 = true := by decide +kernel
theorem tested86124 : Done 86124 86126 := lane at86124
theorem at86126 : batch kept 86126 3 = true := by decide +kernel
theorem tested86126 : Done 86126 86129 := lane at86126
theorem at86129 : batch kept 86129 2 = true := by decide +kernel
theorem tested86129 : Done 86129 86131 := lane at86129
theorem at86131 : batch kept 86131 3 = true := by decide +kernel
theorem tested86131 : Done 86131 86134 := lane at86131
theorem at86134 : job kept 86134 = true := by decide +kernel
theorem tested86134 : Done 86134 86135 := one at86134
theorem at86135 : job kept 86135 = true := by decide +kernel
theorem tested86135 : Done 86135 86136 := one at86135
theorem at86136 : job kept 86136 = true := by decide +kernel
theorem tested86136 : Done 86136 86137 := one at86136
theorem at86137 : job kept 86137 = true := by decide +kernel
theorem tested86137 : Done 86137 86138 := one at86137
theorem at86138 : batch kept 86138 2 = true := by decide +kernel
theorem tested86138 : Done 86138 86140 := lane at86138
theorem at86140 : job kept 86140 = true := by decide +kernel
theorem tested86140 : Done 86140 86141 := one at86140
theorem at86141 : batch kept 86141 4 = true := by decide +kernel
theorem tested86141 : Done 86141 86145 := lane at86141
theorem at86145 : job kept 86145 = true := by decide +kernel
theorem tested86145 : Done 86145 86146 := one at86145
theorem at86146 : batch kept 86146 2 = true := by decide +kernel
theorem tested86146 : Done 86146 86148 := lane at86146
theorem at86148 : batch kept 86148 2 = true := by decide +kernel
theorem tested86148 : Done 86148 86150 := lane at86148
theorem at86150 : batch kept 86150 2 = true := by decide +kernel
theorem tested86150 : Done 86150 86152 := lane at86150
theorem at86152 : batch kept 86152 2 = true := by decide +kernel
theorem tested86152 : Done 86152 86154 := lane at86152
theorem at86154 : job kept 86154 = true := by decide +kernel
theorem tested86154 : Done 86154 86155 := one at86154
theorem at86155 : batch kept 86155 3 = true := by decide +kernel
theorem tested86155 : Done 86155 86158 := lane at86155
theorem at86158 : batch kept 86158 2 = true := by decide +kernel
theorem tested86158 : Done 86158 86160 := lane at86158
theorem at86160 : job kept 86160 = true := by decide +kernel
theorem tested86160 : Done 86160 86161 := one at86160
theorem at86161 : job kept 86161 = true := by decide +kernel
theorem tested86161 : Done 86161 86162 := one at86161
theorem at86162 : batch kept 86162 2 = true := by decide +kernel
theorem tested86162 : Done 86162 86164 := lane at86162
theorem at86164p0 : part 86164 0 = true := by decide +kernel
theorem at86164p1 : part 86164 1 = true := by decide +kernel
theorem at86164p2 : part 86164 2 = true := by decide +kernel
theorem at86164p3 : part 86164 3 = true := by decide +kernel
theorem tested86164 : Done 86164 86165 := one (join at86164p0 at86164p1 at86164p2 at86164p3)
theorem at86165 : batch kept 86165 4 = true := by decide +kernel
theorem tested86165 : Done 86165 86169 := lane at86165
theorem at86169 : job kept 86169 = true := by decide +kernel
theorem tested86169 : Done 86169 86170 := one at86169
theorem at86170 : batch kept 86170 2 = true := by decide +kernel
theorem tested86170 : Done 86170 86172 := lane at86170
theorem at86172 : batch kept 86172 2 = true := by decide +kernel
theorem tested86172 : Done 86172 86174 := lane at86172
theorem at86174 : batch kept 86174 2 = true := by decide +kernel
theorem tested86174 : Done 86174 86176 := lane at86174
theorem at86176 : job kept 86176 = true := by decide +kernel
theorem tested86176 : Done 86176 86177 := one at86176
theorem at86177 : batch kept 86177 2 = true := by decide +kernel
theorem tested86177 : Done 86177 86179 := lane at86177
theorem at86179 : batch kept 86179 2 = true := by decide +kernel
theorem tested86179 : Done 86179 86181 := lane at86179
theorem at86181 : batch kept 86181 3 = true := by decide +kernel
theorem tested86181 : Done 86181 86184 := lane at86181
theorem at86184 : job kept 86184 = true := by decide +kernel
theorem tested86184 : Done 86184 86185 := one at86184
theorem at86185p0 : part 86185 0 = true := by decide +kernel
theorem at86185p1 : part 86185 1 = true := by decide +kernel
theorem at86185p2 : part 86185 2 = true := by decide +kernel
theorem at86185p3 : part 86185 3 = true := by decide +kernel
theorem tested86185 : Done 86185 86186 := one (join at86185p0 at86185p1 at86185p2 at86185p3)
theorem at86186 : batch kept 86186 4 = true := by decide +kernel
theorem tested86186 : Done 86186 86190 := lane at86186
theorem at86190 : job kept 86190 = true := by decide +kernel
theorem tested86190 : Done 86190 86191 := one at86190
theorem at86191 : batch kept 86191 2 = true := by decide +kernel
theorem tested86191 : Done 86191 86193 := lane at86191
theorem at86193 : job kept 86193 = true := by decide +kernel
theorem tested86193 : Done 86193 86194 := one at86193
theorem at86194 : batch kept 86194 2 = true := by decide +kernel
theorem tested86194 : Done 86194 86196 := lane at86194
theorem at86196 : job kept 86196 = true := by decide +kernel
theorem tested86196 : Done 86196 86197 := one at86196
theorem at86197 : batch kept 86197 3 = true := by decide +kernel
theorem tested86197 : Done 86197 86200 := lane at86197
theorem at86200 : job kept 86200 = true := by decide +kernel
theorem tested86200 : Done 86200 86201 := one at86200
theorem at86201 : batch kept 86201 3 = true := by decide +kernel
theorem tested86201 : Done 86201 86204 := lane at86201
theorem at86204 : batch kept 86204 2 = true := by decide +kernel
theorem tested86204 : Done 86204 86206 := lane at86204
theorem at86206 : job kept 86206 = true := by decide +kernel
theorem tested86206 : Done 86206 86207 := one at86206
theorem at86207 : batch kept 86207 2 = true := by decide +kernel
theorem tested86207 : Done 86207 86209 := lane at86207
theorem at86209 : job kept 86209 = true := by decide +kernel
theorem tested86209 : Done 86209 86210 := one at86209
theorem at86210 : batch kept 86210 2 = true := by decide +kernel
theorem tested86210 : Done 86210 86212 := lane at86210
theorem at86212 : batch kept 86212 2 = true := by decide +kernel
theorem tested86212 : Done 86212 86214 := lane at86212
theorem at86214 : batch kept 86214 2 = true := by decide +kernel
theorem tested86214 : Done 86214 86216 := lane at86214
theorem at86216 : batch kept 86216 2 = true := by decide +kernel
theorem tested86216 : Done 86216 86218 := lane at86216
theorem at86218 : batch kept 86218 2 = true := by decide +kernel
theorem tested86218 : Done 86218 86220 := lane at86218
theorem at86220 : job kept 86220 = true := by decide +kernel
theorem tested86220 : Done 86220 86221 := one at86220
theorem at86221 : batch kept 86221 3 = true := by decide +kernel
theorem tested86221 : Done 86221 86224 := lane at86221
theorem at86224 : job kept 86224 = true := by decide +kernel
theorem tested86224 : Done 86224 86225 := one at86224
theorem at86225 : batch kept 86225 2 = true := by decide +kernel
theorem tested86225 : Done 86225 86227 := lane at86225
theorem at86227 : batch kept 86227 3 = true := by decide +kernel
theorem tested86227 : Done 86227 86230 := lane at86227
theorem at86230 : batch kept 86230 2 = true := by decide +kernel
theorem tested86230 : Done 86230 86232 := lane at86230
theorem at86232 : job kept 86232 = true := by decide +kernel
theorem tested86232 : Done 86232 86233 := one at86232
theorem at86233 : job kept 86233 = true := by decide +kernel
theorem tested86233 : Done 86233 86234 := one at86233
theorem at86234 : batch kept 86234 2 = true := by decide +kernel
theorem tested86234 : Done 86234 86236 := lane at86234
theorem at86236 : job kept 86236 = true := by decide +kernel
theorem tested86236 : Done 86236 86237 := one at86236
theorem at86237 : batch kept 86237 3 = true := by decide +kernel
theorem tested86237 : Done 86237 86240 := lane at86237
theorem at86240 : job kept 86240 = true := by decide +kernel
theorem tested86240 : Done 86240 86241 := one at86240
theorem at86241 : job kept 86241 = true := by decide +kernel
theorem tested86241 : Done 86241 86242 := one at86241
theorem at86242 : batch kept 86242 2 = true := by decide +kernel
theorem tested86242 : Done 86242 86244 := lane at86242
theorem at86244 : job kept 86244 = true := by decide +kernel
theorem tested86244 : Done 86244 86245 := one at86244
theorem at86245 : batch kept 86245 3 = true := by decide +kernel
theorem tested86245 : Done 86245 86248 := lane at86245
theorem at86248 : job kept 86248 = true := by decide +kernel
theorem tested86248 : Done 86248 86249 := one at86248
theorem at86249 : batch kept 86249 2 = true := by decide +kernel
theorem tested86249 : Done 86249 86251 := lane at86249
theorem at86251 : batch kept 86251 3 = true := by decide +kernel
theorem tested86251 : Done 86251 86254 := lane at86251
theorem at86254 : batch kept 86254 2 = true := by decide +kernel
theorem tested86254 : Done 86254 86256 := lane at86254
theorem at86256 : job kept 86256 = true := by decide +kernel
theorem tested86256 : Done 86256 86257 := one at86256
theorem at86257 : batch kept 86257 2 = true := by decide +kernel
theorem tested86257 : Done 86257 86259 := lane at86257
theorem at86259 : job kept 86259 = true := by decide +kernel
theorem tested86259 : Done 86259 86260 := one at86259
theorem at86260 : job kept 86260 = true := by decide +kernel
theorem tested86260 : Done 86260 86261 := one at86260
theorem at86261 : batch kept 86261 3 = true := by decide +kernel
theorem tested86261 : Done 86261 86264 := lane at86261
theorem at86264 : batch kept 86264 2 = true := by decide +kernel
theorem tested86264 : Done 86264 86266 := lane at86264
theorem at86266 : batch kept 86266 2 = true := by decide +kernel
theorem tested86266 : Done 86266 86268 := lane at86266
theorem at86268 : batch kept 86268 2 = true := by decide +kernel
theorem tested86268 : Done 86268 86270 := lane at86268
theorem at86270 : batch kept 86270 2 = true := by decide +kernel
theorem tested86270 : Done 86270 86272 := lane at86270
theorem at86272 : batch kept 86272 2 = true := by decide +kernel
theorem tested86272 : Done 86272 86274 := lane at86272
theorem at86274 : batch kept 86274 2 = true := by decide +kernel
theorem tested86274 : Done 86274 86276 := lane at86274
theorem at86276 : batch kept 86276 3 = true := by decide +kernel
theorem tested86276 : Done 86276 86279 := lane at86276
theorem at86279 : batch kept 86279 2 = true := by decide +kernel
theorem tested86279 : Done 86279 86281 := lane at86279
theorem at86281p0 : part 86281 0 = true := by decide +kernel
theorem at86281p1 : part 86281 1 = true := by decide +kernel
theorem at86281p2 : part 86281 2 = true := by decide +kernel
theorem at86281p3 : part 86281 3 = true := by decide +kernel
theorem tested86281 : Done 86281 86282 := one (join at86281p0 at86281p1 at86281p2 at86281p3)
theorem at86282 : batch kept 86282 2 = true := by decide +kernel
theorem tested86282 : Done 86282 86284 := lane at86282
theorem at86284 : job kept 86284 = true := by decide +kernel
theorem tested86284 : Done 86284 86285 := one at86284
theorem at86285 : batch kept 86285 4 = true := by decide +kernel
theorem tested86285 : Done 86285 86289 := lane at86285
theorem at86289 : job kept 86289 = true := by decide +kernel
theorem tested86289 : Done 86289 86290 := one at86289
theorem at86290 : job kept 86290 = true := by decide +kernel
theorem tested86290 : Done 86290 86291 := one at86290
theorem at86291 : batch kept 86291 4 = true := by decide +kernel
theorem tested86291 : Done 86291 86295 := lane at86291
theorem at86295 : job kept 86295 = true := by decide +kernel
theorem tested86295 : Done 86295 86296 := one at86295
theorem at86296 : job kept 86296 = true := by decide +kernel
theorem tested86296 : Done 86296 86297 := one at86296
theorem at86297 : batch kept 86297 2 = true := by decide +kernel
theorem tested86297 : Done 86297 86299 := lane at86297
theorem at86299 : batch kept 86299 3 = true := by decide +kernel
theorem tested86299 : Done 86299 86302 := lane at86299
theorem at86302 : batch kept 86302 2 = true := by decide +kernel
theorem tested86302 : Done 86302 86304 := lane at86302
theorem at86304 : job kept 86304 = true := by decide +kernel
theorem tested86304 : Done 86304 86305 := one at86304
theorem at86305p0 : part 86305 0 = true := by decide +kernel
theorem at86305p1 : part 86305 1 = true := by decide +kernel
theorem at86305p2 : part 86305 2 = true := by decide +kernel
theorem at86305p3 : part 86305 3 = true := by decide +kernel
theorem tested86305 : Done 86305 86306 := one (join at86305p0 at86305p1 at86305p2 at86305p3)
theorem at86306 : batch kept 86306 3 = true := by decide +kernel
theorem tested86306 : Done 86306 86309 := lane at86306
theorem at86309 : batch kept 86309 2 = true := by decide +kernel
theorem tested86309 : Done 86309 86311 := lane at86309
theorem at86311 : batch kept 86311 2 = true := by decide +kernel
theorem tested86311 : Done 86311 86313 := lane at86311
theorem at86313 : job kept 86313 = true := by decide +kernel
theorem tested86313 : Done 86313 86314 := one at86313
theorem at86314 : batch kept 86314 2 = true := by decide +kernel
theorem tested86314 : Done 86314 86316 := lane at86314
theorem at86316 : job kept 86316 = true := by decide +kernel
theorem tested86316 : Done 86316 86317 := one at86316
theorem at86317 : batch kept 86317 3 = true := by decide +kernel
theorem tested86317 : Done 86317 86320 := lane at86317
theorem at86320 : job kept 86320 = true := by decide +kernel
theorem tested86320 : Done 86320 86321 := one at86320
theorem at86321 : batch kept 86321 3 = true := by decide +kernel
theorem tested86321 : Done 86321 86324 := lane at86321
theorem at86324 : batch kept 86324 2 = true := by decide +kernel
theorem tested86324 : Done 86324 86326 := lane at86324
theorem at86326 : job kept 86326 = true := by decide +kernel
theorem tested86326 : Done 86326 86327 := one at86326
theorem at86327 : batch kept 86327 2 = true := by decide +kernel
theorem tested86327 : Done 86327 86329 := lane at86327
theorem at86329 : job kept 86329 = true := by decide +kernel
theorem tested86329 : Done 86329 86330 := one at86329
theorem at86330 : batch kept 86330 2 = true := by decide +kernel
theorem tested86330 : Done 86330 86332 := lane at86330
theorem at86332 : job kept 86332 = true := by decide +kernel
theorem tested86332 : Done 86332 86333 := one at86332
theorem at86333 : batch kept 86333 3 = true := by decide +kernel
theorem tested86333 : Done 86333 86336 := lane at86333
theorem at86336 : batch kept 86336 2 = true := by decide +kernel
theorem tested86336 : Done 86336 86338 := lane at86336
theorem at86338 : batch kept 86338 2 = true := by decide +kernel
theorem tested86338 : Done 86338 86340 := lane at86338
theorem at86340 : job kept 86340 = true := by decide +kernel
theorem tested86340 : Done 86340 86341 := one at86340
theorem at86341 : batch kept 86341 3 = true := by decide +kernel
theorem tested86341 : Done 86341 86344 := lane at86341
theorem at86344 : job kept 86344 = true := by decide +kernel
theorem tested86344 : Done 86344 86345 := one at86344
theorem at86345 : batch kept 86345 2 = true := by decide +kernel
theorem tested86345 : Done 86345 86347 := lane at86345
theorem at86347 : batch kept 86347 3 = true := by decide +kernel
theorem tested86347 : Done 86347 86350 := lane at86347
theorem at86350 : batch kept 86350 2 = true := by decide +kernel
theorem tested86350 : Done 86350 86352 := lane at86350
theorem at86352 : job kept 86352 = true := by decide +kernel
theorem tested86352 : Done 86352 86353 := one at86352
theorem at86353 : job kept 86353 = true := by decide +kernel
theorem tested86353 : Done 86353 86354 := one at86353
theorem at86354 : batch kept 86354 2 = true := by decide +kernel
theorem tested86354 : Done 86354 86356 := lane at86354
theorem at86356 : job kept 86356 = true := by decide +kernel
theorem tested86356 : Done 86356 86357 := one at86356
theorem at86357 : batch kept 86357 3 = true := by decide +kernel
theorem tested86357 : Done 86357 86360 := lane at86357
theorem at86360 : job kept 86360 = true := by decide +kernel
theorem tested86360 : Done 86360 86361 := one at86360
theorem at86361 : job kept 86361 = true := by decide +kernel
theorem tested86361 : Done 86361 86362 := one at86361
theorem at86362 : batch kept 86362 2 = true := by decide +kernel
theorem tested86362 : Done 86362 86364 := lane at86362
theorem at86364 : job kept 86364 = true := by decide +kernel
theorem tested86364 : Done 86364 86365 := one at86364
theorem at86365 : batch kept 86365 3 = true := by decide +kernel
theorem tested86365 : Done 86365 86368 := lane at86365
theorem at86368 : job kept 86368 = true := by decide +kernel
theorem tested86368 : Done 86368 86369 := one at86368
theorem at86369 : batch kept 86369 2 = true := by decide +kernel
theorem tested86369 : Done 86369 86371 := lane at86369
theorem at86371 : batch kept 86371 3 = true := by decide +kernel
theorem tested86371 : Done 86371 86374 := lane at86371
theorem at86374 : job kept 86374 = true := by decide +kernel
theorem tested86374 : Done 86374 86375 := one at86374
theorem at86375 : batch kept 86375 2 = true := by decide +kernel
theorem tested86375 : Done 86375 86377 := lane at86375
theorem at86377 : batch kept 86377 2 = true := by decide +kernel
theorem tested86377 : Done 86377 86379 := lane at86377
theorem at86379 : job kept 86379 = true := by decide +kernel
theorem tested86379 : Done 86379 86380 := one at86379
theorem at86380 : job kept 86380 = true := by decide +kernel
theorem tested86380 : Done 86380 86381 := one at86380
theorem at86381 : batch kept 86381 4 = true := by decide +kernel
theorem tested86381 : Done 86381 86385 := lane at86381
theorem at86385 : job kept 86385 = true := by decide +kernel
theorem tested86385 : Done 86385 86386 := one at86385
theorem at86386 : job kept 86386 = true := by decide +kernel
theorem tested86386 : Done 86386 86387 := one at86386

theorem page85907 : Done 85907 86387 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested85907 tested85911) (pair tested85912 tested85913)) (pair (pair tested85916 tested85920) (pair tested85921 tested85922))) (pair (pair (pair tested85924 tested85925) (pair tested85927 tested85929)) (pair (pair tested85930 tested85932) (pair tested85935 tested85936)))) (pair (pair (pair (pair tested85937 tested85940) (pair tested85942 tested85944)) (pair (pair tested85945 tested85946) (pair tested85948 tested85949))) (pair (pair (pair tested85953 tested85954) (pair tested85955 tested85956)) (pair (pair tested85957 tested85960) (pair tested85961 (pair tested85963 tested85966)))))) (pair (pair (pair (pair (pair tested85967 tested85969) (pair tested85970 tested85972)) (pair (pair tested85974 tested85975) (pair tested85977 tested85980))) (pair (pair (pair tested85981 tested85984) (pair tested85985 tested85988)) (pair (pair tested85990 tested85991) (pair tested85993 tested85994)))) (pair (pair (pair (pair tested85996 tested85997) (pair tested86001 tested86002)) (pair (pair tested86004 tested86005) (pair tested86008 tested86009))) (pair (pair (pair tested86011 tested86014) (pair tested86016 tested86017)) (pair (pair tested86018 tested86020) (pair tested86021 (pair tested86025 tested86026))))))) (pair (pair (pair (pair (pair (pair tested86028 tested86029) (pair tested86031 tested86032)) (pair (pair tested86033 tested86036) (pair tested86038 tested86040))) (pair (pair (pair tested86041 tested86042) (pair tested86044 tested86045)) (pair (pair tested86047 tested86049) (pair tested86050 tested86051)))) (pair (pair (pair (pair tested86054 tested86056) (pair tested86057 tested86059)) (pair (pair tested86061 tested86064) (pair tested86065 tested86066))) (pair (pair (pair tested86068 tested86070) (pair tested86072 tested86073)) (pair (pair tested86074 tested86075) (pair tested86079 (pair tested86080 tested86081)))))) (pair (pair (pair (pair (pair tested86084 tested86086) (pair tested86088 tested86089)) (pair (pair tested86090 tested86092) (pair tested86093 tested86095))) (pair (pair (pair tested86097 tested86100) (pair tested86101 tested86104)) (pair (pair tested86105 tested86107) (pair tested86110 tested86113)))) (pair (pair (pair (pair tested86114 tested86116) (pair tested86117 tested86121)) (pair (pair tested86122 tested86124) (pair tested86126 tested86129))) (pair (pair (pair tested86131 tested86134) (pair tested86135 tested86136)) (pair (pair tested86137 tested86138) (pair tested86140 (pair tested86141 tested86145)))))))) (pair (pair (pair (pair (pair (pair (pair tested86146 tested86148) (pair tested86150 tested86152)) (pair (pair tested86154 tested86155) (pair tested86158 tested86160))) (pair (pair (pair tested86161 tested86162) (pair tested86164 tested86165)) (pair (pair tested86169 tested86170) (pair tested86172 tested86174)))) (pair (pair (pair (pair tested86176 tested86177) (pair tested86179 tested86181)) (pair (pair tested86184 tested86185) (pair tested86186 tested86190))) (pair (pair (pair tested86191 tested86193) (pair tested86194 tested86196)) (pair (pair tested86197 tested86200) (pair tested86201 (pair tested86204 tested86206)))))) (pair (pair (pair (pair (pair tested86207 tested86209) (pair tested86210 tested86212)) (pair (pair tested86214 tested86216) (pair tested86218 tested86220))) (pair (pair (pair tested86221 tested86224) (pair tested86225 tested86227)) (pair (pair tested86230 tested86232) (pair tested86233 tested86234)))) (pair (pair (pair (pair tested86236 tested86237) (pair tested86240 tested86241)) (pair (pair tested86242 tested86244) (pair tested86245 tested86248))) (pair (pair (pair tested86249 tested86251) (pair tested86254 tested86256)) (pair (pair tested86257 tested86259) (pair tested86260 (pair tested86261 tested86264))))))) (pair (pair (pair (pair (pair (pair tested86266 tested86268) (pair tested86270 tested86272)) (pair (pair tested86274 tested86276) (pair tested86279 tested86281))) (pair (pair (pair tested86282 tested86284) (pair tested86285 tested86289)) (pair (pair tested86290 tested86291) (pair tested86295 tested86296)))) (pair (pair (pair (pair tested86297 tested86299) (pair tested86302 tested86304)) (pair (pair tested86305 tested86306) (pair tested86309 tested86311))) (pair (pair (pair tested86313 tested86314) (pair tested86316 tested86317)) (pair (pair tested86320 tested86321) (pair tested86324 (pair tested86326 tested86327)))))) (pair (pair (pair (pair (pair tested86329 tested86330) (pair tested86332 tested86333)) (pair (pair tested86336 tested86338) (pair tested86340 tested86341))) (pair (pair (pair tested86344 tested86345) (pair tested86347 tested86350)) (pair (pair tested86352 tested86353) (pair tested86354 tested86356)))) (pair (pair (pair (pair tested86357 tested86360) (pair tested86361 tested86362)) (pair (pair tested86364 tested86365) (pair tested86368 tested86369))) (pair (pair (pair tested86371 tested86374) (pair tested86375 tested86377)) (pair (pair tested86379 tested86380) (pair tested86381 (pair tested86385 tested86386)))))))))

end A366724.Junco
#print axioms A366724.Junco.page85907
