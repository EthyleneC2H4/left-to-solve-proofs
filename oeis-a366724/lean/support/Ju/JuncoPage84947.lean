import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at84947 : batch kept 84947 3 = true := by decide +kernel
theorem tested84947 : Done 84947 84950 := lane at84947
theorem at84950 : batch kept 84950 2 = true := by decide +kernel
theorem tested84950 : Done 84950 84952 := lane at84950
theorem at84952 : batch kept 84952 2 = true := by decide +kernel
theorem tested84952 : Done 84952 84954 := lane at84952
theorem at84954 : job kept 84954 = true := by decide +kernel
theorem tested84954 : Done 84954 84955 := one at84954
theorem at84955 : batch kept 84955 3 = true := by decide +kernel
theorem tested84955 : Done 84955 84958 := lane at84955
theorem at84958 : batch kept 84958 2 = true := by decide +kernel
theorem tested84958 : Done 84958 84960 := lane at84958
theorem at84960 : job kept 84960 = true := by decide +kernel
theorem tested84960 : Done 84960 84961 := one at84960
theorem at84961p0 : part 84961 0 = true := by decide +kernel
theorem at84961p1 : part 84961 1 = true := by decide +kernel
theorem at84961p2 : part 84961 2 = true := by decide +kernel
theorem at84961p3 : part 84961 3 = true := by decide +kernel
theorem tested84961 : Done 84961 84962 := one (join at84961p0 at84961p1 at84961p2 at84961p3)
theorem at84962 : batch kept 84962 2 = true := by decide +kernel
theorem tested84962 : Done 84962 84964 := lane at84962
theorem at84964 : job kept 84964 = true := by decide +kernel
theorem tested84964 : Done 84964 84965 := one at84964
theorem at84965 : batch kept 84965 2 = true := by decide +kernel
theorem tested84965 : Done 84965 84967 := lane at84965
theorem at84967 : batch kept 84967 2 = true := by decide +kernel
theorem tested84967 : Done 84967 84969 := lane at84967
theorem at84969 : job kept 84969 = true := by decide +kernel
theorem tested84969 : Done 84969 84970 := one at84969
theorem at84970 : batch kept 84970 2 = true := by decide +kernel
theorem tested84970 : Done 84970 84972 := lane at84970
theorem at84972 : batch kept 84972 3 = true := by decide +kernel
theorem tested84972 : Done 84972 84975 := lane at84972
theorem at84975 : job kept 84975 = true := by decide +kernel
theorem tested84975 : Done 84975 84976 := one at84975
theorem at84976 : job kept 84976 = true := by decide +kernel
theorem tested84976 : Done 84976 84977 := one at84976
theorem at84977 : batch kept 84977 2 = true := by decide +kernel
theorem tested84977 : Done 84977 84979 := lane at84977
theorem at84979 : batch kept 84979 2 = true := by decide +kernel
theorem tested84979 : Done 84979 84981 := lane at84979
theorem at84981 : job kept 84981 = true := by decide +kernel
theorem tested84981 : Done 84981 84982 := one at84981
theorem at84982 : batch kept 84982 2 = true := by decide +kernel
theorem tested84982 : Done 84982 84984 := lane at84982
theorem at84984 : job kept 84984 = true := by decide +kernel
theorem tested84984 : Done 84984 84985 := one at84984
theorem at84985 : job kept 84985 = true := by decide +kernel
theorem tested84985 : Done 84985 84986 := one at84985
theorem at84986 : batch kept 84986 2 = true := by decide +kernel
theorem tested84986 : Done 84986 84988 := lane at84986
theorem at84988 : job kept 84988 = true := by decide +kernel
theorem tested84988 : Done 84988 84989 := one at84988
theorem at84989 : batch kept 84989 4 = true := by decide +kernel
theorem tested84989 : Done 84989 84993 := lane at84989
theorem at84993 : job kept 84993 = true := by decide +kernel
theorem tested84993 : Done 84993 84994 := one at84993
theorem at84994 : batch kept 84994 2 = true := by decide +kernel
theorem tested84994 : Done 84994 84996 := lane at84994
theorem at84996 : job kept 84996 = true := by decide +kernel
theorem tested84996 : Done 84996 84997 := one at84996
theorem at84997 : batch kept 84997 3 = true := by decide +kernel
theorem tested84997 : Done 84997 85000 := lane at84997
theorem at85000 : job kept 85000 = true := by decide +kernel
theorem tested85000 : Done 85000 85001 := one at85000
theorem at85001 : batch kept 85001 2 = true := by decide +kernel
theorem tested85001 : Done 85001 85003 := lane at85001
theorem at85003 : batch kept 85003 3 = true := by decide +kernel
theorem tested85003 : Done 85003 85006 := lane at85003
theorem at85006 : batch kept 85006 2 = true := by decide +kernel
theorem tested85006 : Done 85006 85008 := lane at85006
theorem at85008 : job kept 85008 = true := by decide +kernel
theorem tested85008 : Done 85008 85009 := one at85008
theorem at85009p0 : part 85009 0 = true := by decide +kernel
theorem at85009p1 : part 85009 1 = true := by decide +kernel
theorem at85009p2 : part 85009 2 = true := by decide +kernel
theorem at85009p3 : part 85009 3 = true := by decide +kernel
theorem tested85009 : Done 85009 85010 := one (join at85009p0 at85009p1 at85009p2 at85009p3)
theorem at85010 : batch kept 85010 2 = true := by decide +kernel
theorem tested85010 : Done 85010 85012 := lane at85010
theorem at85012 : batch kept 85012 2 = true := by decide +kernel
theorem tested85012 : Done 85012 85014 := lane at85012
theorem at85014 : job kept 85014 = true := by decide +kernel
theorem tested85014 : Done 85014 85015 := one at85014
theorem at85015 : batch kept 85015 2 = true := by decide +kernel
theorem tested85015 : Done 85015 85017 := lane at85015
theorem at85017 : job kept 85017 = true := by decide +kernel
theorem tested85017 : Done 85017 85018 := one at85017
theorem at85018 : batch kept 85018 2 = true := by decide +kernel
theorem tested85018 : Done 85018 85020 := lane at85018
theorem at85020 : job kept 85020 = true := by decide +kernel
theorem tested85020 : Done 85020 85021 := one at85020
theorem at85021 : batch kept 85021 3 = true := by decide +kernel
theorem tested85021 : Done 85021 85024 := lane at85021
theorem at85024p0 : part 85024 0 = true := by decide +kernel
theorem at85024p1 : part 85024 1 = true := by decide +kernel
theorem at85024p2 : part 85024 2 = true := by decide +kernel
theorem at85024p3 : part 85024 3 = true := by decide +kernel
theorem tested85024 : Done 85024 85025 := one (join at85024p0 at85024p1 at85024p2 at85024p3)
theorem at85025 : batch kept 85025 3 = true := by decide +kernel
theorem tested85025 : Done 85025 85028 := lane at85025
theorem at85028 : batch kept 85028 2 = true := by decide +kernel
theorem tested85028 : Done 85028 85030 := lane at85028
theorem at85030 : job kept 85030 = true := by decide +kernel
theorem tested85030 : Done 85030 85031 := one at85030
theorem at85031 : batch kept 85031 2 = true := by decide +kernel
theorem tested85031 : Done 85031 85033 := lane at85031
theorem at85033 : job kept 85033 = true := by decide +kernel
theorem tested85033 : Done 85033 85034 := one at85033
theorem at85034 : batch kept 85034 2 = true := by decide +kernel
theorem tested85034 : Done 85034 85036 := lane at85034
theorem at85036 : job kept 85036 = true := by decide +kernel
theorem tested85036 : Done 85036 85037 := one at85036
theorem at85037 : batch kept 85037 3 = true := by decide +kernel
theorem tested85037 : Done 85037 85040 := lane at85037
theorem at85040 : job kept 85040 = true := by decide +kernel
theorem tested85040 : Done 85040 85041 := one at85040
theorem at85041 : job kept 85041 = true := by decide +kernel
theorem tested85041 : Done 85041 85042 := one at85041
theorem at85042 : batch kept 85042 2 = true := by decide +kernel
theorem tested85042 : Done 85042 85044 := lane at85042
theorem at85044 : job kept 85044 = true := by decide +kernel
theorem tested85044 : Done 85044 85045 := one at85044
theorem at85045 : batch kept 85045 3 = true := by decide +kernel
theorem tested85045 : Done 85045 85048 := lane at85045
theorem at85048 : job kept 85048 = true := by decide +kernel
theorem tested85048 : Done 85048 85049 := one at85048
theorem at85049 : batch kept 85049 2 = true := by decide +kernel
theorem tested85049 : Done 85049 85051 := lane at85049
theorem at85051 : batch kept 85051 3 = true := by decide +kernel
theorem tested85051 : Done 85051 85054 := lane at85051
theorem at85054 : batch kept 85054 2 = true := by decide +kernel
theorem tested85054 : Done 85054 85056 := lane at85054
theorem at85056 : job kept 85056 = true := by decide +kernel
theorem tested85056 : Done 85056 85057 := one at85056
theorem at85057 : job kept 85057 = true := by decide +kernel
theorem tested85057 : Done 85057 85058 := one at85057
theorem at85058 : batch kept 85058 2 = true := by decide +kernel
theorem tested85058 : Done 85058 85060 := lane at85058
theorem at85060 : job kept 85060 = true := by decide +kernel
theorem tested85060 : Done 85060 85061 := one at85060
theorem at85061 : batch kept 85061 4 = true := by decide +kernel
theorem tested85061 : Done 85061 85065 := lane at85061
theorem at85065 : job kept 85065 = true := by decide +kernel
theorem tested85065 : Done 85065 85066 := one at85065
theorem at85066 : job kept 85066 = true := by decide +kernel
theorem tested85066 : Done 85066 85067 := one at85066
theorem at85067 : batch kept 85067 4 = true := by decide +kernel
theorem tested85067 : Done 85067 85071 := lane at85067
theorem at85071 : job kept 85071 = true := by decide +kernel
theorem tested85071 : Done 85071 85072 := one at85071
theorem at85072 : job kept 85072 = true := by decide +kernel
theorem tested85072 : Done 85072 85073 := one at85072
theorem at85073 : batch kept 85073 2 = true := by decide +kernel
theorem tested85073 : Done 85073 85075 := lane at85073
theorem at85075 : batch kept 85075 3 = true := by decide +kernel
theorem tested85075 : Done 85075 85078 := lane at85075
theorem at85078 : batch kept 85078 2 = true := by decide +kernel
theorem tested85078 : Done 85078 85080 := lane at85078
theorem at85080 : job kept 85080 = true := by decide +kernel
theorem tested85080 : Done 85080 85081 := one at85080
theorem at85081 : job kept 85081 = true := by decide +kernel
theorem tested85081 : Done 85081 85082 := one at85081
theorem at85082 : batch kept 85082 2 = true := by decide +kernel
theorem tested85082 : Done 85082 85084 := lane at85082
theorem at85084p0 : part 85084 0 = true := by decide +kernel
theorem at85084p1 : part 85084 1 = true := by decide +kernel
theorem at85084p2 : part 85084 2 = true := by decide +kernel
theorem at85084p3 : part 85084 3 = true := by decide +kernel
theorem tested85084 : Done 85084 85085 := one (join at85084p0 at85084p1 at85084p2 at85084p3)
theorem at85085 : batch kept 85085 2 = true := by decide +kernel
theorem tested85085 : Done 85085 85087 := lane at85085
theorem at85087 : batch kept 85087 2 = true := by decide +kernel
theorem tested85087 : Done 85087 85089 := lane at85087
theorem at85089 : job kept 85089 = true := by decide +kernel
theorem tested85089 : Done 85089 85090 := one at85089
theorem at85090 : batch kept 85090 2 = true := by decide +kernel
theorem tested85090 : Done 85090 85092 := lane at85090
theorem at85092 : batch kept 85092 2 = true := by decide +kernel
theorem tested85092 : Done 85092 85094 := lane at85092
theorem at85094 : batch kept 85094 2 = true := by decide +kernel
theorem tested85094 : Done 85094 85096 := lane at85094
theorem at85096 : job kept 85096 = true := by decide +kernel
theorem tested85096 : Done 85096 85097 := one at85096
theorem at85097 : batch kept 85097 3 = true := by decide +kernel
theorem tested85097 : Done 85097 85100 := lane at85097
theorem at85100 : batch kept 85100 2 = true := by decide +kernel
theorem tested85100 : Done 85100 85102 := lane at85100
theorem at85102 : batch kept 85102 2 = true := by decide +kernel
theorem tested85102 : Done 85102 85104 := lane at85102
theorem at85104 : job kept 85104 = true := by decide +kernel
theorem tested85104 : Done 85104 85105 := one at85104
theorem at85105p0 : part 85105 0 = true := by decide +kernel
theorem at85105p1 : part 85105 1 = true := by decide +kernel
theorem at85105p2 : part 85105 2 = true := by decide +kernel
theorem at85105p3 : part 85105 3 = true := by decide +kernel
theorem tested85105 : Done 85105 85106 := one (join at85105p0 at85105p1 at85105p2 at85105p3)
theorem at85106 : batch kept 85106 2 = true := by decide +kernel
theorem tested85106 : Done 85106 85108 := lane at85106
theorem at85108 : job kept 85108 = true := by decide +kernel
theorem tested85108 : Done 85108 85109 := one at85108
theorem at85109 : batch kept 85109 3 = true := by decide +kernel
theorem tested85109 : Done 85109 85112 := lane at85109
theorem at85112 : batch kept 85112 2 = true := by decide +kernel
theorem tested85112 : Done 85112 85114 := lane at85112
theorem at85114 : job kept 85114 = true := by decide +kernel
theorem tested85114 : Done 85114 85115 := one at85114
theorem at85115 : batch kept 85115 4 = true := by decide +kernel
theorem tested85115 : Done 85115 85119 := lane at85115
theorem at85119 : job kept 85119 = true := by decide +kernel
theorem tested85119 : Done 85119 85120 := one at85119
theorem at85120 : job kept 85120 = true := by decide +kernel
theorem tested85120 : Done 85120 85121 := one at85120
theorem at85121 : batch kept 85121 2 = true := by decide +kernel
theorem tested85121 : Done 85121 85123 := lane at85121
theorem at85123 : batch kept 85123 3 = true := by decide +kernel
theorem tested85123 : Done 85123 85126 := lane at85123
theorem at85126 : job kept 85126 = true := by decide +kernel
theorem tested85126 : Done 85126 85127 := one at85126
theorem at85127 : batch kept 85127 2 = true := by decide +kernel
theorem tested85127 : Done 85127 85129 := lane at85127
theorem at85129p0 : part 85129 0 = true := by decide +kernel
theorem at85129p1 : part 85129 1 = true := by decide +kernel
theorem at85129p2 : part 85129 2 = true := by decide +kernel
theorem at85129p3 : part 85129 3 = true := by decide +kernel
theorem tested85129 : Done 85129 85130 := one (join at85129p0 at85129p1 at85129p2 at85129p3)
theorem at85130 : batch kept 85130 3 = true := by decide +kernel
theorem tested85130 : Done 85130 85133 := lane at85130
theorem at85133 : batch kept 85133 3 = true := by decide +kernel
theorem tested85133 : Done 85133 85136 := lane at85133
theorem at85136 : batch kept 85136 2 = true := by decide +kernel
theorem tested85136 : Done 85136 85138 := lane at85136
theorem at85138 : batch kept 85138 2 = true := by decide +kernel
theorem tested85138 : Done 85138 85140 := lane at85138
theorem at85140 : job kept 85140 = true := by decide +kernel
theorem tested85140 : Done 85140 85141 := one at85140
theorem at85141 : batch kept 85141 3 = true := by decide +kernel
theorem tested85141 : Done 85141 85144 := lane at85141
theorem at85144 : job kept 85144 = true := by decide +kernel
theorem tested85144 : Done 85144 85145 := one at85144
theorem at85145 : batch kept 85145 2 = true := by decide +kernel
theorem tested85145 : Done 85145 85147 := lane at85145
theorem at85147 : batch kept 85147 3 = true := by decide +kernel
theorem tested85147 : Done 85147 85150 := lane at85147
theorem at85150 : job kept 85150 = true := by decide +kernel
theorem tested85150 : Done 85150 85151 := one at85150
theorem at85151 : batch kept 85151 2 = true := by decide +kernel
theorem tested85151 : Done 85151 85153 := lane at85151
theorem at85153 : job kept 85153 = true := by decide +kernel
theorem tested85153 : Done 85153 85154 := one at85153
theorem at85154 : batch kept 85154 2 = true := by decide +kernel
theorem tested85154 : Done 85154 85156 := lane at85154
theorem at85156p0 : part 85156 0 = true := by decide +kernel
theorem at85156p1 : part 85156 1 = true := by decide +kernel
theorem at85156p2 : part 85156 2 = true := by decide +kernel
theorem at85156p3 : part 85156 3 = true := by decide +kernel
theorem tested85156 : Done 85156 85157 := one (join at85156p0 at85156p1 at85156p2 at85156p3)
theorem at85157 : batch kept 85157 4 = true := by decide +kernel
theorem tested85157 : Done 85157 85161 := lane at85157
theorem at85161 : job kept 85161 = true := by decide +kernel
theorem tested85161 : Done 85161 85162 := one at85161
theorem at85162 : batch kept 85162 2 = true := by decide +kernel
theorem tested85162 : Done 85162 85164 := lane at85162
theorem at85164 : job kept 85164 = true := by decide +kernel
theorem tested85164 : Done 85164 85165 := one at85164
theorem at85165 : batch kept 85165 3 = true := by decide +kernel
theorem tested85165 : Done 85165 85168 := lane at85165
theorem at85168 : job kept 85168 = true := by decide +kernel
theorem tested85168 : Done 85168 85169 := one at85168
theorem at85169 : batch kept 85169 2 = true := by decide +kernel
theorem tested85169 : Done 85169 85171 := lane at85169
theorem at85171 : batch kept 85171 3 = true := by decide +kernel
theorem tested85171 : Done 85171 85174 := lane at85171
theorem at85174 : batch kept 85174 2 = true := by decide +kernel
theorem tested85174 : Done 85174 85176 := lane at85174
theorem at85176 : job kept 85176 = true := by decide +kernel
theorem tested85176 : Done 85176 85177 := one at85176
theorem at85177 : job kept 85177 = true := by decide +kernel
theorem tested85177 : Done 85177 85178 := one at85177
theorem at85178 : batch kept 85178 2 = true := by decide +kernel
theorem tested85178 : Done 85178 85180 := lane at85178
theorem at85180 : job kept 85180 = true := by decide +kernel
theorem tested85180 : Done 85180 85181 := one at85180
theorem at85181 : batch kept 85181 3 = true := by decide +kernel
theorem tested85181 : Done 85181 85184 := lane at85181
theorem at85184 : job kept 85184 = true := by decide +kernel
theorem tested85184 : Done 85184 85185 := one at85184
theorem at85185 : job kept 85185 = true := by decide +kernel
theorem tested85185 : Done 85185 85186 := one at85185
theorem at85186 : batch kept 85186 2 = true := by decide +kernel
theorem tested85186 : Done 85186 85188 := lane at85186
theorem at85188 : job kept 85188 = true := by decide +kernel
theorem tested85188 : Done 85188 85189 := one at85188
theorem at85189 : batch kept 85189 2 = true := by decide +kernel
theorem tested85189 : Done 85189 85191 := lane at85189
theorem at85191 : job kept 85191 = true := by decide +kernel
theorem tested85191 : Done 85191 85192 := one at85191
theorem at85192 : job kept 85192 = true := by decide +kernel
theorem tested85192 : Done 85192 85193 := one at85192
theorem at85193 : batch kept 85193 3 = true := by decide +kernel
theorem tested85193 : Done 85193 85196 := lane at85193
theorem at85196 : batch kept 85196 2 = true := by decide +kernel
theorem tested85196 : Done 85196 85198 := lane at85196
theorem at85198 : batch kept 85198 2 = true := by decide +kernel
theorem tested85198 : Done 85198 85200 := lane at85198
theorem at85200 : job kept 85200 = true := by decide +kernel
theorem tested85200 : Done 85200 85201 := one at85200
theorem at85201 : job kept 85201 = true := by decide +kernel
theorem tested85201 : Done 85201 85202 := one at85201
theorem at85202 : batch kept 85202 2 = true := by decide +kernel
theorem tested85202 : Done 85202 85204 := lane at85202
theorem at85204 : job kept 85204 = true := by decide +kernel
theorem tested85204 : Done 85204 85205 := one at85204
theorem at85205 : batch kept 85205 3 = true := by decide +kernel
theorem tested85205 : Done 85205 85208 := lane at85205
theorem at85208 : job kept 85208 = true := by decide +kernel
theorem tested85208 : Done 85208 85209 := one at85208
theorem at85209 : job kept 85209 = true := by decide +kernel
theorem tested85209 : Done 85209 85210 := one at85209
theorem at85210 : job kept 85210 = true := by decide +kernel
theorem tested85210 : Done 85210 85211 := one at85210
theorem at85211 : batch kept 85211 3 = true := by decide +kernel
theorem tested85211 : Done 85211 85214 := lane at85211
theorem at85214 : batch kept 85214 2 = true := by decide +kernel
theorem tested85214 : Done 85214 85216 := lane at85214
theorem at85216 : job kept 85216 = true := by decide +kernel
theorem tested85216 : Done 85216 85217 := one at85216
theorem at85217 : batch kept 85217 2 = true := by decide +kernel
theorem tested85217 : Done 85217 85219 := lane at85217
theorem at85219 : batch kept 85219 2 = true := by decide +kernel
theorem tested85219 : Done 85219 85221 := lane at85219
theorem at85221 : batch kept 85221 3 = true := by decide +kernel
theorem tested85221 : Done 85221 85224 := lane at85221
theorem at85224 : job kept 85224 = true := by decide +kernel
theorem tested85224 : Done 85224 85225 := one at85224
theorem at85225 : job kept 85225 = true := by decide +kernel
theorem tested85225 : Done 85225 85226 := one at85225
theorem at85226 : batch kept 85226 2 = true := by decide +kernel
theorem tested85226 : Done 85226 85228 := lane at85226
theorem at85228 : batch kept 85228 2 = true := by decide +kernel
theorem tested85228 : Done 85228 85230 := lane at85228
theorem at85230 : job kept 85230 = true := by decide +kernel
theorem tested85230 : Done 85230 85231 := one at85230
theorem at85231 : batch kept 85231 2 = true := by decide +kernel
theorem tested85231 : Done 85231 85233 := lane at85231
theorem at85233 : job kept 85233 = true := by decide +kernel
theorem tested85233 : Done 85233 85234 := one at85233
theorem at85234 : job kept 85234 = true := by decide +kernel
theorem tested85234 : Done 85234 85235 := one at85234
theorem at85235 : job kept 85235 = true := by decide +kernel
theorem tested85235 : Done 85235 85236 := one at85235
theorem at85236 : job kept 85236 = true := by decide +kernel
theorem tested85236 : Done 85236 85237 := one at85236
theorem at85237 : batch kept 85237 3 = true := by decide +kernel
theorem tested85237 : Done 85237 85240 := lane at85237
theorem at85240 : job kept 85240 = true := by decide +kernel
theorem tested85240 : Done 85240 85241 := one at85240
theorem at85241 : batch kept 85241 3 = true := by decide +kernel
theorem tested85241 : Done 85241 85244 := lane at85241
theorem at85244 : batch kept 85244 2 = true := by decide +kernel
theorem tested85244 : Done 85244 85246 := lane at85244
theorem at85246 : batch kept 85246 2 = true := by decide +kernel
theorem tested85246 : Done 85246 85248 := lane at85246
theorem at85248 : job kept 85248 = true := by decide +kernel
theorem tested85248 : Done 85248 85249 := one at85248
theorem at85249 : job kept 85249 = true := by decide +kernel
theorem tested85249 : Done 85249 85250 := one at85249
theorem at85250 : batch kept 85250 2 = true := by decide +kernel
theorem tested85250 : Done 85250 85252 := lane at85250
theorem at85252 : job kept 85252 = true := by decide +kernel
theorem tested85252 : Done 85252 85253 := one at85252
theorem at85253 : batch kept 85253 2 = true := by decide +kernel
theorem tested85253 : Done 85253 85255 := lane at85253
theorem at85255 : batch kept 85255 2 = true := by decide +kernel
theorem tested85255 : Done 85255 85257 := lane at85255
theorem at85257 : batch kept 85257 3 = true := by decide +kernel
theorem tested85257 : Done 85257 85260 := lane at85257
theorem at85260 : job kept 85260 = true := by decide +kernel
theorem tested85260 : Done 85260 85261 := one at85260
theorem at85261 : batch kept 85261 3 = true := by decide +kernel
theorem tested85261 : Done 85261 85264 := lane at85261
theorem at85264 : job kept 85264 = true := by decide +kernel
theorem tested85264 : Done 85264 85265 := one at85264
theorem at85265 : batch kept 85265 2 = true := by decide +kernel
theorem tested85265 : Done 85265 85267 := lane at85265
theorem at85267 : batch kept 85267 3 = true := by decide +kernel
theorem tested85267 : Done 85267 85270 := lane at85267
theorem at85270 : batch kept 85270 2 = true := by decide +kernel
theorem tested85270 : Done 85270 85272 := lane at85270
theorem at85272 : job kept 85272 = true := by decide +kernel
theorem tested85272 : Done 85272 85273 := one at85272
theorem at85273 : job kept 85273 = true := by decide +kernel
theorem tested85273 : Done 85273 85274 := one at85273
theorem at85274 : batch kept 85274 2 = true := by decide +kernel
theorem tested85274 : Done 85274 85276 := lane at85274
theorem at85276 : job kept 85276 = true := by decide +kernel
theorem tested85276 : Done 85276 85277 := one at85276
theorem at85277 : batch kept 85277 4 = true := by decide +kernel
theorem tested85277 : Done 85277 85281 := lane at85277
theorem at85281 : job kept 85281 = true := by decide +kernel
theorem tested85281 : Done 85281 85282 := one at85281
theorem at85282 : batch kept 85282 2 = true := by decide +kernel
theorem tested85282 : Done 85282 85284 := lane at85282
theorem at85284 : job kept 85284 = true := by decide +kernel
theorem tested85284 : Done 85284 85285 := one at85284
theorem at85285 : batch kept 85285 3 = true := by decide +kernel
theorem tested85285 : Done 85285 85288 := lane at85285
theorem at85288 : job kept 85288 = true := by decide +kernel
theorem tested85288 : Done 85288 85289 := one at85288
theorem at85289 : job kept 85289 = true := by decide +kernel
theorem tested85289 : Done 85289 85290 := one at85289
theorem at85290 : job kept 85290 = true := by decide +kernel
theorem tested85290 : Done 85290 85291 := one at85290
theorem at85291 : batch kept 85291 3 = true := by decide +kernel
theorem tested85291 : Done 85291 85294 := lane at85291
theorem at85294 : job kept 85294 = true := by decide +kernel
theorem tested85294 : Done 85294 85295 := one at85294
theorem at85295 : job kept 85295 = true := by decide +kernel
theorem tested85295 : Done 85295 85296 := one at85295
theorem at85296 : job kept 85296 = true := by decide +kernel
theorem tested85296 : Done 85296 85297 := one at85296
theorem at85297 : job kept 85297 = true := by decide +kernel
theorem tested85297 : Done 85297 85298 := one at85297
theorem at85298 : batch kept 85298 2 = true := by decide +kernel
theorem tested85298 : Done 85298 85300 := lane at85298
theorem at85300 : job kept 85300 = true := by decide +kernel
theorem tested85300 : Done 85300 85301 := one at85300
theorem at85301 : batch kept 85301 3 = true := by decide +kernel
theorem tested85301 : Done 85301 85304 := lane at85301
theorem at85304 : job kept 85304 = true := by decide +kernel
theorem tested85304 : Done 85304 85305 := one at85304
theorem at85305 : job kept 85305 = true := by decide +kernel
theorem tested85305 : Done 85305 85306 := one at85305
theorem at85306 : batch kept 85306 2 = true := by decide +kernel
theorem tested85306 : Done 85306 85308 := lane at85306
theorem at85308 : job kept 85308 = true := by decide +kernel
theorem tested85308 : Done 85308 85309 := one at85308
theorem at85309 : batch kept 85309 3 = true := by decide +kernel
theorem tested85309 : Done 85309 85312 := lane at85309
theorem at85312 : batch kept 85312 2 = true := by decide +kernel
theorem tested85312 : Done 85312 85314 := lane at85312
theorem at85314 : batch kept 85314 2 = true := by decide +kernel
theorem tested85314 : Done 85314 85316 := lane at85314
theorem at85316 : batch kept 85316 2 = true := by decide +kernel
theorem tested85316 : Done 85316 85318 := lane at85316
theorem at85318 : batch kept 85318 2 = true := by decide +kernel
theorem tested85318 : Done 85318 85320 := lane at85318
theorem at85320 : job kept 85320 = true := by decide +kernel
theorem tested85320 : Done 85320 85321 := one at85320
theorem at85321 : job kept 85321 = true := by decide +kernel
theorem tested85321 : Done 85321 85322 := one at85321
theorem at85322 : batch kept 85322 2 = true := by decide +kernel
theorem tested85322 : Done 85322 85324 := lane at85322
theorem at85324 : job kept 85324 = true := by decide +kernel
theorem tested85324 : Done 85324 85325 := one at85324
theorem at85325 : batch kept 85325 4 = true := by decide +kernel
theorem tested85325 : Done 85325 85329 := lane at85325
theorem at85329 : job kept 85329 = true := by decide +kernel
theorem tested85329 : Done 85329 85330 := one at85329
theorem at85330 : batch kept 85330 2 = true := by decide +kernel
theorem tested85330 : Done 85330 85332 := lane at85330
theorem at85332 : batch kept 85332 3 = true := by decide +kernel
theorem tested85332 : Done 85332 85335 := lane at85332
theorem at85335 : job kept 85335 = true := by decide +kernel
theorem tested85335 : Done 85335 85336 := one at85335
theorem at85336 : job kept 85336 = true := by decide +kernel
theorem tested85336 : Done 85336 85337 := one at85336
theorem at85337 : batch kept 85337 2 = true := by decide +kernel
theorem tested85337 : Done 85337 85339 := lane at85337
theorem at85339 : batch kept 85339 2 = true := by decide +kernel
theorem tested85339 : Done 85339 85341 := lane at85339
theorem at85341 : batch kept 85341 3 = true := by decide +kernel
theorem tested85341 : Done 85341 85344 := lane at85341
theorem at85344 : job kept 85344 = true := by decide +kernel
theorem tested85344 : Done 85344 85345 := one at85344
theorem at85345p0 : part 85345 0 = true := by decide +kernel
theorem at85345p1 : part 85345 1 = true := by decide +kernel
theorem at85345p2 : part 85345 2 = true := by decide +kernel
theorem at85345p3 : part 85345 3 = true := by decide +kernel
theorem tested85345 : Done 85345 85346 := one (join at85345p0 at85345p1 at85345p2 at85345p3)
theorem at85346 : batch kept 85346 2 = true := by decide +kernel
theorem tested85346 : Done 85346 85348 := lane at85346
theorem at85348 : batch kept 85348 2 = true := by decide +kernel
theorem tested85348 : Done 85348 85350 := lane at85348
theorem at85350 : batch kept 85350 2 = true := by decide +kernel
theorem tested85350 : Done 85350 85352 := lane at85350
theorem at85352 : job kept 85352 = true := by decide +kernel
theorem tested85352 : Done 85352 85353 := one at85352
theorem at85353 : job kept 85353 = true := by decide +kernel
theorem tested85353 : Done 85353 85354 := one at85353
theorem at85354 : batch kept 85354 2 = true := by decide +kernel
theorem tested85354 : Done 85354 85356 := lane at85354
theorem at85356 : batch kept 85356 2 = true := by decide +kernel
theorem tested85356 : Done 85356 85358 := lane at85356
theorem at85358 : batch kept 85358 2 = true := by decide +kernel
theorem tested85358 : Done 85358 85360 := lane at85358
theorem at85360 : job kept 85360 = true := by decide +kernel
theorem tested85360 : Done 85360 85361 := one at85360
theorem at85361 : batch kept 85361 3 = true := by decide +kernel
theorem tested85361 : Done 85361 85364 := lane at85361
theorem at85364 : batch kept 85364 2 = true := by decide +kernel
theorem tested85364 : Done 85364 85366 := lane at85364
theorem at85366 : job kept 85366 = true := by decide +kernel
theorem tested85366 : Done 85366 85367 := one at85366
theorem at85367 : batch kept 85367 2 = true := by decide +kernel
theorem tested85367 : Done 85367 85369 := lane at85367
theorem at85369 : job kept 85369 = true := by decide +kernel
theorem tested85369 : Done 85369 85370 := one at85369
theorem at85370 : batch kept 85370 2 = true := by decide +kernel
theorem tested85370 : Done 85370 85372 := lane at85370
theorem at85372 : batch kept 85372 2 = true := by decide +kernel
theorem tested85372 : Done 85372 85374 := lane at85372
theorem at85374 : job kept 85374 = true := by decide +kernel
theorem tested85374 : Done 85374 85375 := one at85374
theorem at85375 : batch kept 85375 3 = true := by decide +kernel
theorem tested85375 : Done 85375 85378 := lane at85375
theorem at85378 : batch kept 85378 2 = true := by decide +kernel
theorem tested85378 : Done 85378 85380 := lane at85378
theorem at85380 : job kept 85380 = true := by decide +kernel
theorem tested85380 : Done 85380 85381 := one at85380
theorem at85381 : batch kept 85381 3 = true := by decide +kernel
theorem tested85381 : Done 85381 85384 := lane at85381
theorem at85384 : job kept 85384 = true := by decide +kernel
theorem tested85384 : Done 85384 85385 := one at85384
theorem at85385 : batch kept 85385 2 = true := by decide +kernel
theorem tested85385 : Done 85385 85387 := lane at85385
theorem at85387 : batch kept 85387 3 = true := by decide +kernel
theorem tested85387 : Done 85387 85390 := lane at85387
theorem at85390 : batch kept 85390 2 = true := by decide +kernel
theorem tested85390 : Done 85390 85392 := lane at85390
theorem at85392 : job kept 85392 = true := by decide +kernel
theorem tested85392 : Done 85392 85393 := one at85392
theorem at85393 : job kept 85393 = true := by decide +kernel
theorem tested85393 : Done 85393 85394 := one at85393
theorem at85394 : batch kept 85394 2 = true := by decide +kernel
theorem tested85394 : Done 85394 85396 := lane at85394
theorem at85396 : job kept 85396 = true := by decide +kernel
theorem tested85396 : Done 85396 85397 := one at85396
theorem at85397 : batch kept 85397 2 = true := by decide +kernel
theorem tested85397 : Done 85397 85399 := lane at85397
theorem at85399 : batch kept 85399 2 = true := by decide +kernel
theorem tested85399 : Done 85399 85401 := lane at85399
theorem at85401 : job kept 85401 = true := by decide +kernel
theorem tested85401 : Done 85401 85402 := one at85401
theorem at85402 : batch kept 85402 2 = true := by decide +kernel
theorem tested85402 : Done 85402 85404 := lane at85402
theorem at85404 : batch kept 85404 2 = true := by decide +kernel
theorem tested85404 : Done 85404 85406 := lane at85404
theorem at85406 : batch kept 85406 2 = true := by decide +kernel
theorem tested85406 : Done 85406 85408 := lane at85406
theorem at85408 : job kept 85408 = true := by decide +kernel
theorem tested85408 : Done 85408 85409 := one at85408
theorem at85409 : batch kept 85409 2 = true := by decide +kernel
theorem tested85409 : Done 85409 85411 := lane at85409
theorem at85411 : batch kept 85411 3 = true := by decide +kernel
theorem tested85411 : Done 85411 85414 := lane at85411
theorem at85414 : batch kept 85414 2 = true := by decide +kernel
theorem tested85414 : Done 85414 85416 := lane at85414
theorem at85416 : job kept 85416 = true := by decide +kernel
theorem tested85416 : Done 85416 85417 := one at85416
theorem at85417 : batch kept 85417 2 = true := by decide +kernel
theorem tested85417 : Done 85417 85419 := lane at85417
theorem at85419 : job kept 85419 = true := by decide +kernel
theorem tested85419 : Done 85419 85420 := one at85419
theorem at85420 : job kept 85420 = true := by decide +kernel
theorem tested85420 : Done 85420 85421 := one at85420
theorem at85421 : batch kept 85421 4 = true := by decide +kernel
theorem tested85421 : Done 85421 85425 := lane at85421
theorem at85425 : job kept 85425 = true := by decide +kernel
theorem tested85425 : Done 85425 85426 := one at85425
theorem at85426 : job kept 85426 = true := by decide +kernel
theorem tested85426 : Done 85426 85427 := one at85426

theorem page84947 : Done 84947 85427 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested84947 tested84950) (pair tested84952 tested84954)) (pair (pair tested84955 tested84958) (pair tested84960 tested84961))) (pair (pair (pair tested84962 tested84964) (pair tested84965 tested84967)) (pair (pair tested84969 tested84970) (pair tested84972 (pair tested84975 tested84976))))) (pair (pair (pair (pair tested84977 tested84979) (pair tested84981 tested84982)) (pair (pair tested84984 tested84985) (pair tested84986 tested84988))) (pair (pair (pair tested84989 tested84993) (pair tested84994 tested84996)) (pair (pair tested84997 tested85000) (pair tested85001 (pair tested85003 tested85006)))))) (pair (pair (pair (pair (pair tested85008 tested85009) (pair tested85010 tested85012)) (pair (pair tested85014 tested85015) (pair tested85017 tested85018))) (pair (pair (pair tested85020 tested85021) (pair tested85024 tested85025)) (pair (pair tested85028 tested85030) (pair tested85031 (pair tested85033 tested85034))))) (pair (pair (pair (pair tested85036 tested85037) (pair tested85040 tested85041)) (pair (pair tested85042 tested85044) (pair tested85045 tested85048))) (pair (pair (pair tested85049 tested85051) (pair tested85054 tested85056)) (pair (pair tested85057 tested85058) (pair tested85060 (pair tested85061 tested85065))))))) (pair (pair (pair (pair (pair (pair tested85066 tested85067) (pair tested85071 tested85072)) (pair (pair tested85073 tested85075) (pair tested85078 tested85080))) (pair (pair (pair tested85081 tested85082) (pair tested85084 tested85085)) (pair (pair tested85087 tested85089) (pair tested85090 (pair tested85092 tested85094))))) (pair (pair (pair (pair tested85096 tested85097) (pair tested85100 tested85102)) (pair (pair tested85104 tested85105) (pair tested85106 tested85108))) (pair (pair (pair tested85109 tested85112) (pair tested85114 tested85115)) (pair (pair tested85119 tested85120) (pair tested85121 (pair tested85123 tested85126)))))) (pair (pair (pair (pair (pair tested85127 tested85129) (pair tested85130 tested85133)) (pair (pair tested85136 tested85138) (pair tested85140 tested85141))) (pair (pair (pair tested85144 tested85145) (pair tested85147 tested85150)) (pair (pair tested85151 tested85153) (pair tested85154 (pair tested85156 tested85157))))) (pair (pair (pair (pair tested85161 tested85162) (pair tested85164 tested85165)) (pair (pair tested85168 tested85169) (pair tested85171 (pair tested85174 tested85176)))) (pair (pair (pair tested85177 tested85178) (pair tested85180 tested85181)) (pair (pair tested85184 tested85185) (pair tested85186 (pair tested85188 tested85189)))))))) (pair (pair (pair (pair (pair (pair (pair tested85191 tested85192) (pair tested85193 tested85196)) (pair (pair tested85198 tested85200) (pair tested85201 tested85202))) (pair (pair (pair tested85204 tested85205) (pair tested85208 tested85209)) (pair (pair tested85210 tested85211) (pair tested85214 (pair tested85216 tested85217))))) (pair (pair (pair (pair tested85219 tested85221) (pair tested85224 tested85225)) (pair (pair tested85226 tested85228) (pair tested85230 tested85231))) (pair (pair (pair tested85233 tested85234) (pair tested85235 tested85236)) (pair (pair tested85237 tested85240) (pair tested85241 (pair tested85244 tested85246)))))) (pair (pair (pair (pair (pair tested85248 tested85249) (pair tested85250 tested85252)) (pair (pair tested85253 tested85255) (pair tested85257 tested85260))) (pair (pair (pair tested85261 tested85264) (pair tested85265 tested85267)) (pair (pair tested85270 tested85272) (pair tested85273 (pair tested85274 tested85276))))) (pair (pair (pair (pair tested85277 tested85281) (pair tested85282 tested85284)) (pair (pair tested85285 tested85288) (pair tested85289 tested85290))) (pair (pair (pair tested85291 tested85294) (pair tested85295 tested85296)) (pair (pair tested85297 tested85298) (pair tested85300 (pair tested85301 tested85304))))))) (pair (pair (pair (pair (pair (pair tested85305 tested85306) (pair tested85308 tested85309)) (pair (pair tested85312 tested85314) (pair tested85316 tested85318))) (pair (pair (pair tested85320 tested85321) (pair tested85322 tested85324)) (pair (pair tested85325 tested85329) (pair tested85330 (pair tested85332 tested85335))))) (pair (pair (pair (pair tested85336 tested85337) (pair tested85339 tested85341)) (pair (pair tested85344 tested85345) (pair tested85346 tested85348))) (pair (pair (pair tested85350 tested85352) (pair tested85353 tested85354)) (pair (pair tested85356 tested85358) (pair tested85360 (pair tested85361 tested85364)))))) (pair (pair (pair (pair (pair tested85366 tested85367) (pair tested85369 tested85370)) (pair (pair tested85372 tested85374) (pair tested85375 tested85378))) (pair (pair (pair tested85380 tested85381) (pair tested85384 tested85385)) (pair (pair tested85387 tested85390) (pair tested85392 (pair tested85393 tested85394))))) (pair (pair (pair (pair tested85396 tested85397) (pair tested85399 tested85401)) (pair (pair tested85402 tested85404) (pair tested85406 (pair tested85408 tested85409)))) (pair (pair (pair tested85411 tested85414) (pair tested85416 tested85417)) (pair (pair tested85419 tested85420) (pair tested85421 (pair tested85425 tested85426)))))))))

end A366724.Junco
#print axioms A366724.Junco.page84947
