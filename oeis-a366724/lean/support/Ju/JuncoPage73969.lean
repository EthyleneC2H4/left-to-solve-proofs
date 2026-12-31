import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at73969p0 : part 73969 0 = true := by decide +kernel
theorem at73969p1 : part 73969 1 = true := by decide +kernel
theorem at73969p2 : part 73969 2 = true := by decide +kernel
theorem at73969p3 : part 73969 3 = true := by decide +kernel
theorem tested73969 : Done 73969 73970 := one (join at73969p0 at73969p1 at73969p2 at73969p3)
theorem at73970 : batch kept 73970 2 = true := by decide +kernel
theorem tested73970 : Done 73970 73972 := lane at73970
theorem at73972 : job kept 73972 = true := by decide +kernel
theorem tested73972 : Done 73972 73973 := one at73972
theorem at73973 : batch kept 73973 2 = true := by decide +kernel
theorem tested73973 : Done 73973 73975 := lane at73973
theorem at73975 : job kept 73975 = true := by decide +kernel
theorem tested73975 : Done 73975 73976 := one at73975
theorem at73976 : job kept 73976 = true := by decide +kernel
theorem tested73976 : Done 73976 73977 := one at73976
theorem at73977 : job kept 73977 = true := by decide +kernel
theorem tested73977 : Done 73977 73978 := one at73977
theorem at73978 : job kept 73978 = true := by decide +kernel
theorem tested73978 : Done 73978 73979 := one at73978
theorem at73979 : batch kept 73979 2 = true := by decide +kernel
theorem tested73979 : Done 73979 73981 := lane at73979
theorem at73981 : batch kept 73981 3 = true := by decide +kernel
theorem tested73981 : Done 73981 73984 := lane at73981
theorem at73984p0 : part 73984 0 = true := by decide +kernel
theorem at73984p1 : part 73984 1 = true := by decide +kernel
theorem at73984p2 : part 73984 2 = true := by decide +kernel
theorem at73984p3 : part 73984 3 = true := by decide +kernel
theorem tested73984 : Done 73984 73985 := one (join at73984p0 at73984p1 at73984p2 at73984p3)
theorem at73985 : job kept 73985 = true := by decide +kernel
theorem tested73985 : Done 73985 73986 := one at73985
theorem at73986 : job kept 73986 = true := by decide +kernel
theorem tested73986 : Done 73986 73987 := one at73986
theorem at73987 : batch kept 73987 3 = true := by decide +kernel
theorem tested73987 : Done 73987 73990 := lane at73987
theorem at73990 : job kept 73990 = true := by decide +kernel
theorem tested73990 : Done 73990 73991 := one at73990
theorem at73991 : batch kept 73991 2 = true := by decide +kernel
theorem tested73991 : Done 73991 73993 := lane at73991
theorem at73993 : job kept 73993 = true := by decide +kernel
theorem tested73993 : Done 73993 73994 := one at73993
theorem at73994 : batch kept 73994 2 = true := by decide +kernel
theorem tested73994 : Done 73994 73996 := lane at73994
theorem at73996p0 : part 73996 0 = true := by decide +kernel
theorem at73996p1 : part 73996 1 = true := by decide +kernel
theorem at73996p2 : part 73996 2 = true := by decide +kernel
theorem at73996p3 : part 73996 3 = true := by decide +kernel
theorem tested73996 : Done 73996 73997 := one (join at73996p0 at73996p1 at73996p2 at73996p3)
theorem at73997 : batch kept 73997 2 = true := by decide +kernel
theorem tested73997 : Done 73997 73999 := lane at73997
theorem at73999 : job kept 73999 = true := by decide +kernel
theorem tested73999 : Done 73999 74000 := one at73999
theorem at74000 : job kept 74000 = true := by decide +kernel
theorem tested74000 : Done 74000 74001 := one at74000
theorem at74001 : job kept 74001 = true := by decide +kernel
theorem tested74001 : Done 74001 74002 := one at74001
theorem at74002 : batch kept 74002 2 = true := by decide +kernel
theorem tested74002 : Done 74002 74004 := lane at74002
theorem at74004 : job kept 74004 = true := by decide +kernel
theorem tested74004 : Done 74004 74005 := one at74004
theorem at74005 : job kept 74005 = true := by decide +kernel
theorem tested74005 : Done 74005 74006 := one at74005
theorem at74006 : batch kept 74006 2 = true := by decide +kernel
theorem tested74006 : Done 74006 74008 := lane at74006
theorem at74008 : job kept 74008 = true := by decide +kernel
theorem tested74008 : Done 74008 74009 := one at74008
theorem at74009 : job kept 74009 = true := by decide +kernel
theorem tested74009 : Done 74009 74010 := one at74009
theorem at74010 : job kept 74010 = true := by decide +kernel
theorem tested74010 : Done 74010 74011 := one at74010
theorem at74011 : batch kept 74011 2 = true := by decide +kernel
theorem tested74011 : Done 74011 74013 := lane at74011
theorem at74013 : job kept 74013 = true := by decide +kernel
theorem tested74013 : Done 74013 74014 := one at74013
theorem at74014 : job kept 74014 = true := by decide +kernel
theorem tested74014 : Done 74014 74015 := one at74014
theorem at74015 : batch kept 74015 2 = true := by decide +kernel
theorem tested74015 : Done 74015 74017 := lane at74015
theorem at74017p0 : part 74017 0 = true := by decide +kernel
theorem at74017p1 : part 74017 1 = true := by decide +kernel
theorem at74017p2 : part 74017 2 = true := by decide +kernel
theorem at74017p3 : part 74017 3 = true := by decide +kernel
theorem tested74017 : Done 74017 74018 := one (join at74017p0 at74017p1 at74017p2 at74017p3)
theorem at74018 : batch kept 74018 2 = true := by decide +kernel
theorem tested74018 : Done 74018 74020 := lane at74018
theorem at74020p0 : part 74020 0 = true := by decide +kernel
theorem at74020p1 : part 74020 1 = true := by decide +kernel
theorem at74020p2 : part 74020 2 = true := by decide +kernel
theorem at74020p3 : part 74020 3 = true := by decide +kernel
theorem tested74020 : Done 74020 74021 := one (join at74020p0 at74020p1 at74020p2 at74020p3)
theorem at74021 : batch kept 74021 3 = true := by decide +kernel
theorem tested74021 : Done 74021 74024 := lane at74021
theorem at74024 : job kept 74024 = true := by decide +kernel
theorem tested74024 : Done 74024 74025 := one at74024
theorem at74025 : job kept 74025 = true := by decide +kernel
theorem tested74025 : Done 74025 74026 := one at74025
theorem at74026 : job kept 74026 = true := by decide +kernel
theorem tested74026 : Done 74026 74027 := one at74026
theorem at74027 : batch kept 74027 2 = true := by decide +kernel
theorem tested74027 : Done 74027 74029 := lane at74027
theorem at74029 : batch kept 74029 2 = true := by decide +kernel
theorem tested74029 : Done 74029 74031 := lane at74029
theorem at74031 : job kept 74031 = true := by decide +kernel
theorem tested74031 : Done 74031 74032 := one at74031
theorem at74032 : job kept 74032 = true := by decide +kernel
theorem tested74032 : Done 74032 74033 := one at74032
theorem at74033 : job kept 74033 = true := by decide +kernel
theorem tested74033 : Done 74033 74034 := one at74033
theorem at74034 : job kept 74034 = true := by decide +kernel
theorem tested74034 : Done 74034 74035 := one at74034
theorem at74035 : batch kept 74035 3 = true := by decide +kernel
theorem tested74035 : Done 74035 74038 := lane at74035
theorem at74038 : job kept 74038 = true := by decide +kernel
theorem tested74038 : Done 74038 74039 := one at74038
theorem at74039 : job kept 74039 = true := by decide +kernel
theorem tested74039 : Done 74039 74040 := one at74039
theorem at74040 : job kept 74040 = true := by decide +kernel
theorem tested74040 : Done 74040 74041 := one at74040
theorem at74041p0 : part 74041 0 = true := by decide +kernel
theorem at74041p1 : part 74041 1 = true := by decide +kernel
theorem at74041p2 : part 74041 2 = true := by decide +kernel
theorem at74041p3 : part 74041 3 = true := by decide +kernel
theorem tested74041 : Done 74041 74042 := one (join at74041p0 at74041p1 at74041p2 at74041p3)
theorem at74042 : batch kept 74042 2 = true := by decide +kernel
theorem tested74042 : Done 74042 74044 := lane at74042
theorem at74044 : job kept 74044 = true := by decide +kernel
theorem tested74044 : Done 74044 74045 := one at74044
theorem at74045 : batch kept 74045 2 = true := by decide +kernel
theorem tested74045 : Done 74045 74047 := lane at74045
theorem at74047 : batch kept 74047 2 = true := by decide +kernel
theorem tested74047 : Done 74047 74049 := lane at74047
theorem at74049 : job kept 74049 = true := by decide +kernel
theorem tested74049 : Done 74049 74050 := one at74049
theorem at74050 : batch kept 74050 2 = true := by decide +kernel
theorem tested74050 : Done 74050 74052 := lane at74050
theorem at74052 : job kept 74052 = true := by decide +kernel
theorem tested74052 : Done 74052 74053 := one at74052
theorem at74053 : batch kept 74053 3 = true := by decide +kernel
theorem tested74053 : Done 74053 74056 := lane at74053
theorem at74056 : job kept 74056 = true := by decide +kernel
theorem tested74056 : Done 74056 74057 := one at74056
theorem at74057 : batch kept 74057 2 = true := by decide +kernel
theorem tested74057 : Done 74057 74059 := lane at74057
theorem at74059 : job kept 74059 = true := by decide +kernel
theorem tested74059 : Done 74059 74060 := one at74059
theorem at74060 : batch kept 74060 2 = true := by decide +kernel
theorem tested74060 : Done 74060 74062 := lane at74060
theorem at74062 : job kept 74062 = true := by decide +kernel
theorem tested74062 : Done 74062 74063 := one at74062
theorem at74063 : batch kept 74063 2 = true := by decide +kernel
theorem tested74063 : Done 74063 74065 := lane at74063
theorem at74065 : job kept 74065 = true := by decide +kernel
theorem tested74065 : Done 74065 74066 := one at74065
theorem at74066 : batch kept 74066 2 = true := by decide +kernel
theorem tested74066 : Done 74066 74068 := lane at74066
theorem at74068 : job kept 74068 = true := by decide +kernel
theorem tested74068 : Done 74068 74069 := one at74068
theorem at74069 : batch kept 74069 2 = true := by decide +kernel
theorem tested74069 : Done 74069 74071 := lane at74069
theorem at74071 : batch kept 74071 2 = true := by decide +kernel
theorem tested74071 : Done 74071 74073 := lane at74071
theorem at74073 : job kept 74073 = true := by decide +kernel
theorem tested74073 : Done 74073 74074 := one at74073
theorem at74074 : job kept 74074 = true := by decide +kernel
theorem tested74074 : Done 74074 74075 := one at74074
theorem at74075 : job kept 74075 = true := by decide +kernel
theorem tested74075 : Done 74075 74076 := one at74075
theorem at74076 : job kept 74076 = true := by decide +kernel
theorem tested74076 : Done 74076 74077 := one at74076
theorem at74077 : batch kept 74077 3 = true := by decide +kernel
theorem tested74077 : Done 74077 74080 := lane at74077
theorem at74080p0 : part 74080 0 = true := by decide +kernel
theorem at74080p1 : part 74080 1 = true := by decide +kernel
theorem at74080p2 : part 74080 2 = true := by decide +kernel
theorem at74080p3 : part 74080 3 = true := by decide +kernel
theorem tested74080 : Done 74080 74081 := one (join at74080p0 at74080p1 at74080p2 at74080p3)
theorem at74081 : batch kept 74081 2 = true := by decide +kernel
theorem tested74081 : Done 74081 74083 := lane at74081
theorem at74083 : batch kept 74083 2 = true := by decide +kernel
theorem tested74083 : Done 74083 74085 := lane at74083
theorem at74085 : job kept 74085 = true := by decide +kernel
theorem tested74085 : Done 74085 74086 := one at74085
theorem at74086 : job kept 74086 = true := by decide +kernel
theorem tested74086 : Done 74086 74087 := one at74086
theorem at74087 : batch kept 74087 2 = true := by decide +kernel
theorem tested74087 : Done 74087 74089 := lane at74087
theorem at74089p0 : part 74089 0 = true := by decide +kernel
theorem at74089p1 : part 74089 1 = true := by decide +kernel
theorem at74089p2 : part 74089 2 = true := by decide +kernel
theorem at74089p3 : part 74089 3 = true := by decide +kernel
theorem tested74089 : Done 74089 74090 := one (join at74089p0 at74089p1 at74089p2 at74089p3)
theorem at74090 : batch kept 74090 2 = true := by decide +kernel
theorem tested74090 : Done 74090 74092 := lane at74090
theorem at74092 : batch kept 74092 2 = true := by decide +kernel
theorem tested74092 : Done 74092 74094 := lane at74092
theorem at74094 : job kept 74094 = true := by decide +kernel
theorem tested74094 : Done 74094 74095 := one at74094
theorem at74095 : batch kept 74095 2 = true := by decide +kernel
theorem tested74095 : Done 74095 74097 := lane at74095
theorem at74097 : job kept 74097 = true := by decide +kernel
theorem tested74097 : Done 74097 74098 := one at74097
theorem at74098 : batch kept 74098 2 = true := by decide +kernel
theorem tested74098 : Done 74098 74100 := lane at74098
theorem at74100 : job kept 74100 = true := by decide +kernel
theorem tested74100 : Done 74100 74101 := one at74100
theorem at74101 : job kept 74101 = true := by decide +kernel
theorem tested74101 : Done 74101 74102 := one at74101
theorem at74102 : batch kept 74102 2 = true := by decide +kernel
theorem tested74102 : Done 74102 74104 := lane at74102
theorem at74104p0 : part 74104 0 = true := by decide +kernel
theorem at74104p1 : part 74104 1 = true := by decide +kernel
theorem at74104p2 : part 74104 2 = true := by decide +kernel
theorem at74104p3 : part 74104 3 = true := by decide +kernel
theorem tested74104 : Done 74104 74105 := one (join at74104p0 at74104p1 at74104p2 at74104p3)
theorem at74105 : batch kept 74105 2 = true := by decide +kernel
theorem tested74105 : Done 74105 74107 := lane at74105
theorem at74107 : batch kept 74107 3 = true := by decide +kernel
theorem tested74107 : Done 74107 74110 := lane at74107
theorem at74110 : job kept 74110 = true := by decide +kernel
theorem tested74110 : Done 74110 74111 := one at74110
theorem at74111 : batch kept 74111 2 = true := by decide +kernel
theorem tested74111 : Done 74111 74113 := lane at74111
theorem at74113 : job kept 74113 = true := by decide +kernel
theorem tested74113 : Done 74113 74114 := one at74113
theorem at74114 : batch kept 74114 2 = true := by decide +kernel
theorem tested74114 : Done 74114 74116 := lane at74114
theorem at74116 : job kept 74116 = true := by decide +kernel
theorem tested74116 : Done 74116 74117 := one at74116
theorem at74117 : batch kept 74117 2 = true := by decide +kernel
theorem tested74117 : Done 74117 74119 := lane at74117
theorem at74119 : batch kept 74119 2 = true := by decide +kernel
theorem tested74119 : Done 74119 74121 := lane at74119
theorem at74121 : job kept 74121 = true := by decide +kernel
theorem tested74121 : Done 74121 74122 := one at74121
theorem at74122 : job kept 74122 = true := by decide +kernel
theorem tested74122 : Done 74122 74123 := one at74122
theorem at74123 : job kept 74123 = true := by decide +kernel
theorem tested74123 : Done 74123 74124 := one at74123
theorem at74124 : job kept 74124 = true := by decide +kernel
theorem tested74124 : Done 74124 74125 := one at74124
theorem at74125 : batch kept 74125 2 = true := by decide +kernel
theorem tested74125 : Done 74125 74127 := lane at74125
theorem at74127 : job kept 74127 = true := by decide +kernel
theorem tested74127 : Done 74127 74128 := one at74127
theorem at74128 : job kept 74128 = true := by decide +kernel
theorem tested74128 : Done 74128 74129 := one at74128
theorem at74129 : job kept 74129 = true := by decide +kernel
theorem tested74129 : Done 74129 74130 := one at74129
theorem at74130 : job kept 74130 = true := by decide +kernel
theorem tested74130 : Done 74130 74131 := one at74130
theorem at74131 : job kept 74131 = true := by decide +kernel
theorem tested74131 : Done 74131 74132 := one at74131
theorem at74132 : batch kept 74132 2 = true := by decide +kernel
theorem tested74132 : Done 74132 74134 := lane at74132
theorem at74134 : job kept 74134 = true := by decide +kernel
theorem tested74134 : Done 74134 74135 := one at74134
theorem at74135 : job kept 74135 = true := by decide +kernel
theorem tested74135 : Done 74135 74136 := one at74135
theorem at74136 : job kept 74136 = true := by decide +kernel
theorem tested74136 : Done 74136 74137 := one at74136
theorem at74137 : job kept 74137 = true := by decide +kernel
theorem tested74137 : Done 74137 74138 := one at74137
theorem at74138 : batch kept 74138 2 = true := by decide +kernel
theorem tested74138 : Done 74138 74140 := lane at74138
theorem at74140 : job kept 74140 = true := by decide +kernel
theorem tested74140 : Done 74140 74141 := one at74140
theorem at74141 : batch kept 74141 3 = true := by decide +kernel
theorem tested74141 : Done 74141 74144 := lane at74141
theorem at74144 : job kept 74144 = true := by decide +kernel
theorem tested74144 : Done 74144 74145 := one at74144
theorem at74145 : job kept 74145 = true := by decide +kernel
theorem tested74145 : Done 74145 74146 := one at74145
theorem at74146 : job kept 74146 = true := by decide +kernel
theorem tested74146 : Done 74146 74147 := one at74146
theorem at74147 : batch kept 74147 2 = true := by decide +kernel
theorem tested74147 : Done 74147 74149 := lane at74147
theorem at74149 : batch kept 74149 2 = true := by decide +kernel
theorem tested74149 : Done 74149 74151 := lane at74149
theorem at74151 : job kept 74151 = true := by decide +kernel
theorem tested74151 : Done 74151 74152 := one at74151
theorem at74152 : job kept 74152 = true := by decide +kernel
theorem tested74152 : Done 74152 74153 := one at74152
theorem at74153 : batch kept 74153 2 = true := by decide +kernel
theorem tested74153 : Done 74153 74155 := lane at74153
theorem at74155 : batch kept 74155 2 = true := by decide +kernel
theorem tested74155 : Done 74155 74157 := lane at74155
theorem at74157 : batch kept 74157 2 = true := by decide +kernel
theorem tested74157 : Done 74157 74159 := lane at74157
theorem at74159 : job kept 74159 = true := by decide +kernel
theorem tested74159 : Done 74159 74160 := one at74159
theorem at74160 : job kept 74160 = true := by decide +kernel
theorem tested74160 : Done 74160 74161 := one at74160
theorem at74161p0 : part 74161 0 = true := by decide +kernel
theorem at74161p1 : part 74161 1 = true := by decide +kernel
theorem at74161p2 : part 74161 2 = true := by decide +kernel
theorem at74161p3 : part 74161 3 = true := by decide +kernel
theorem tested74161 : Done 74161 74162 := one (join at74161p0 at74161p1 at74161p2 at74161p3)
theorem at74162 : batch kept 74162 2 = true := by decide +kernel
theorem tested74162 : Done 74162 74164 := lane at74162
theorem at74164p0 : part 74164 0 = true := by decide +kernel
theorem at74164p1 : part 74164 1 = true := by decide +kernel
theorem at74164p2 : part 74164 2 = true := by decide +kernel
theorem at74164p3 : part 74164 3 = true := by decide +kernel
theorem tested74164 : Done 74164 74165 := one (join at74164p0 at74164p1 at74164p2 at74164p3)
theorem at74165 : job kept 74165 = true := by decide +kernel
theorem tested74165 : Done 74165 74166 := one at74165
theorem at74166 : job kept 74166 = true := by decide +kernel
theorem tested74166 : Done 74166 74167 := one at74166
theorem at74167 : batch kept 74167 2 = true := by decide +kernel
theorem tested74167 : Done 74167 74169 := lane at74167
theorem at74169 : job kept 74169 = true := by decide +kernel
theorem tested74169 : Done 74169 74170 := one at74169
theorem at74170 : job kept 74170 = true := by decide +kernel
theorem tested74170 : Done 74170 74171 := one at74170
theorem at74171 : batch kept 74171 2 = true := by decide +kernel
theorem tested74171 : Done 74171 74173 := lane at74171
theorem at74173 : batch kept 74173 2 = true := by decide +kernel
theorem tested74173 : Done 74173 74175 := lane at74173
theorem at74175 : job kept 74175 = true := by decide +kernel
theorem tested74175 : Done 74175 74176 := one at74175
theorem at74176 : job kept 74176 = true := by decide +kernel
theorem tested74176 : Done 74176 74177 := one at74176
theorem at74177 : batch kept 74177 2 = true := by decide +kernel
theorem tested74177 : Done 74177 74179 := lane at74177
theorem at74179 : job kept 74179 = true := by decide +kernel
theorem tested74179 : Done 74179 74180 := one at74179
theorem at74180 : batch kept 74180 2 = true := by decide +kernel
theorem tested74180 : Done 74180 74182 := lane at74180
theorem at74182 : batch kept 74182 2 = true := by decide +kernel
theorem tested74182 : Done 74182 74184 := lane at74182
theorem at74184 : job kept 74184 = true := by decide +kernel
theorem tested74184 : Done 74184 74185 := one at74184
theorem at74185p0 : part 74185 0 = true := by decide +kernel
theorem at74185p1 : part 74185 1 = true := by decide +kernel
theorem at74185p2 : part 74185 2 = true := by decide +kernel
theorem at74185p3 : part 74185 3 = true := by decide +kernel
theorem tested74185 : Done 74185 74186 := one (join at74185p0 at74185p1 at74185p2 at74185p3)
theorem at74186 : batch kept 74186 2 = true := by decide +kernel
theorem tested74186 : Done 74186 74188 := lane at74186
theorem at74188 : job kept 74188 = true := by decide +kernel
theorem tested74188 : Done 74188 74189 := one at74188
theorem at74189 : batch kept 74189 2 = true := by decide +kernel
theorem tested74189 : Done 74189 74191 := lane at74189
theorem at74191 : batch kept 74191 2 = true := by decide +kernel
theorem tested74191 : Done 74191 74193 := lane at74191
theorem at74193 : job kept 74193 = true := by decide +kernel
theorem tested74193 : Done 74193 74194 := one at74193
theorem at74194 : job kept 74194 = true := by decide +kernel
theorem tested74194 : Done 74194 74195 := one at74194
theorem at74195 : job kept 74195 = true := by decide +kernel
theorem tested74195 : Done 74195 74196 := one at74195
theorem at74196 : job kept 74196 = true := by decide +kernel
theorem tested74196 : Done 74196 74197 := one at74196
theorem at74197 : batch kept 74197 3 = true := by decide +kernel
theorem tested74197 : Done 74197 74200 := lane at74197
theorem at74200 : job kept 74200 = true := by decide +kernel
theorem tested74200 : Done 74200 74201 := one at74200
theorem at74201 : job kept 74201 = true := by decide +kernel
theorem tested74201 : Done 74201 74202 := one at74201
theorem at74202 : batch kept 74202 2 = true := by decide +kernel
theorem tested74202 : Done 74202 74204 := lane at74202
theorem at74204 : batch kept 74204 2 = true := by decide +kernel
theorem tested74204 : Done 74204 74206 := lane at74204
theorem at74206 : job kept 74206 = true := by decide +kernel
theorem tested74206 : Done 74206 74207 := one at74206
theorem at74207 : batch kept 74207 2 = true := by decide +kernel
theorem tested74207 : Done 74207 74209 := lane at74207
theorem at74209p0 : part 74209 0 = true := by decide +kernel
theorem at74209p1 : part 74209 1 = true := by decide +kernel
theorem at74209p2 : part 74209 2 = true := by decide +kernel
theorem at74209p3 : part 74209 3 = true := by decide +kernel
theorem tested74209 : Done 74209 74210 := one (join at74209p0 at74209p1 at74209p2 at74209p3)
theorem at74210 : batch kept 74210 2 = true := by decide +kernel
theorem tested74210 : Done 74210 74212 := lane at74210
theorem at74212 : job kept 74212 = true := by decide +kernel
theorem tested74212 : Done 74212 74213 := one at74212
theorem at74213 : batch kept 74213 2 = true := by decide +kernel
theorem tested74213 : Done 74213 74215 := lane at74213
theorem at74215 : job kept 74215 = true := by decide +kernel
theorem tested74215 : Done 74215 74216 := one at74215
theorem at74216 : job kept 74216 = true := by decide +kernel
theorem tested74216 : Done 74216 74217 := one at74216
theorem at74217 : job kept 74217 = true := by decide +kernel
theorem tested74217 : Done 74217 74218 := one at74217
theorem at74218 : batch kept 74218 2 = true := by decide +kernel
theorem tested74218 : Done 74218 74220 := lane at74218
theorem at74220 : job kept 74220 = true := by decide +kernel
theorem tested74220 : Done 74220 74221 := one at74220
theorem at74221 : batch kept 74221 2 = true := by decide +kernel
theorem tested74221 : Done 74221 74223 := lane at74221
theorem at74223 : job kept 74223 = true := by decide +kernel
theorem tested74223 : Done 74223 74224 := one at74223
theorem at74224 : job kept 74224 = true := by decide +kernel
theorem tested74224 : Done 74224 74225 := one at74224
theorem at74225 : batch kept 74225 2 = true := by decide +kernel
theorem tested74225 : Done 74225 74227 := lane at74225
theorem at74227 : batch kept 74227 2 = true := by decide +kernel
theorem tested74227 : Done 74227 74229 := lane at74227
theorem at74229 : job kept 74229 = true := by decide +kernel
theorem tested74229 : Done 74229 74230 := one at74229
theorem at74230 : job kept 74230 = true := by decide +kernel
theorem tested74230 : Done 74230 74231 := one at74230
theorem at74231 : batch kept 74231 2 = true := by decide +kernel
theorem tested74231 : Done 74231 74233 := lane at74231
theorem at74233 : job kept 74233 = true := by decide +kernel
theorem tested74233 : Done 74233 74234 := one at74233
theorem at74234 : batch kept 74234 2 = true := by decide +kernel
theorem tested74234 : Done 74234 74236 := lane at74234
theorem at74236p0 : part 74236 0 = true := by decide +kernel
theorem at74236p1 : part 74236 1 = true := by decide +kernel
theorem at74236p2 : part 74236 2 = true := by decide +kernel
theorem at74236p3 : part 74236 3 = true := by decide +kernel
theorem tested74236 : Done 74236 74237 := one (join at74236p0 at74236p1 at74236p2 at74236p3)
theorem at74237 : batch kept 74237 2 = true := by decide +kernel
theorem tested74237 : Done 74237 74239 := lane at74237
theorem at74239 : batch kept 74239 2 = true := by decide +kernel
theorem tested74239 : Done 74239 74241 := lane at74239
theorem at74241p0 : part 74241 0 = true := by decide +kernel
theorem at74241p1 : part 74241 1 = true := by decide +kernel
theorem at74241p2 : part 74241 2 = true := by decide +kernel
theorem at74241p3 : part 74241 3 = true := by decide +kernel
theorem tested74241 : Done 74241 74242 := one (join at74241p0 at74241p1 at74241p2 at74241p3)
theorem at74242 : batch kept 74242 2 = true := by decide +kernel
theorem tested74242 : Done 74242 74244 := lane at74242
theorem at74244 : job kept 74244 = true := by decide +kernel
theorem tested74244 : Done 74244 74245 := one at74244
theorem at74245 : batch kept 74245 3 = true := by decide +kernel
theorem tested74245 : Done 74245 74248 := lane at74245
theorem at74248 : job kept 74248 = true := by decide +kernel
theorem tested74248 : Done 74248 74249 := one at74248
theorem at74249 : job kept 74249 = true := by decide +kernel
theorem tested74249 : Done 74249 74250 := one at74249
theorem at74250 : job kept 74250 = true := by decide +kernel
theorem tested74250 : Done 74250 74251 := one at74250
theorem at74251 : job kept 74251 = true := by decide +kernel
theorem tested74251 : Done 74251 74252 := one at74251
theorem at74252 : batch kept 74252 2 = true := by decide +kernel
theorem tested74252 : Done 74252 74254 := lane at74252
theorem at74254 : job kept 74254 = true := by decide +kernel
theorem tested74254 : Done 74254 74255 := one at74254
theorem at74255 : job kept 74255 = true := by decide +kernel
theorem tested74255 : Done 74255 74256 := one at74255
theorem at74256 : job kept 74256 = true := by decide +kernel
theorem tested74256 : Done 74256 74257 := one at74256
theorem at74257p0 : part 74257 0 = true := by decide +kernel
theorem at74257p1 : part 74257 1 = true := by decide +kernel
theorem at74257p2 : part 74257 2 = true := by decide +kernel
theorem at74257p3 : part 74257 3 = true := by decide +kernel
theorem tested74257 : Done 74257 74258 := one (join at74257p0 at74257p1 at74257p2 at74257p3)
theorem at74258 : batch kept 74258 2 = true := by decide +kernel
theorem tested74258 : Done 74258 74260 := lane at74258
theorem at74260 : job kept 74260 = true := by decide +kernel
theorem tested74260 : Done 74260 74261 := one at74260
theorem at74261 : batch kept 74261 3 = true := by decide +kernel
theorem tested74261 : Done 74261 74264 := lane at74261
theorem at74264 : job kept 74264 = true := by decide +kernel
theorem tested74264 : Done 74264 74265 := one at74264
theorem at74265p0 : part 74265 0 = true := by decide +kernel
theorem at74265p1 : part 74265 1 = true := by decide +kernel
theorem at74265p2 : part 74265 2 = true := by decide +kernel
theorem at74265p3 : part 74265 3 = true := by decide +kernel
theorem tested74265 : Done 74265 74266 := one (join at74265p0 at74265p1 at74265p2 at74265p3)
theorem at74266 : job kept 74266 = true := by decide +kernel
theorem tested74266 : Done 74266 74267 := one at74266
theorem at74267 : batch kept 74267 2 = true := by decide +kernel
theorem tested74267 : Done 74267 74269 := lane at74267
theorem at74269 : job kept 74269 = true := by decide +kernel
theorem tested74269 : Done 74269 74270 := one at74269
theorem at74270 : batch kept 74270 2 = true := by decide +kernel
theorem tested74270 : Done 74270 74272 := lane at74270
theorem at74272 : job kept 74272 = true := by decide +kernel
theorem tested74272 : Done 74272 74273 := one at74272
theorem at74273 : batch kept 74273 2 = true := by decide +kernel
theorem tested74273 : Done 74273 74275 := lane at74273
theorem at74275 : job kept 74275 = true := by decide +kernel
theorem tested74275 : Done 74275 74276 := one at74275
theorem at74276 : batch kept 74276 2 = true := by decide +kernel
theorem tested74276 : Done 74276 74278 := lane at74276
theorem at74278 : job kept 74278 = true := by decide +kernel
theorem tested74278 : Done 74278 74279 := one at74278
theorem at74279 : batch kept 74279 2 = true := by decide +kernel
theorem tested74279 : Done 74279 74281 := lane at74279
theorem at74281p0 : part 74281 0 = true := by decide +kernel
theorem at74281p1 : part 74281 1 = true := by decide +kernel
theorem at74281p2 : part 74281 2 = true := by decide +kernel
theorem at74281p3 : part 74281 3 = true := by decide +kernel
theorem tested74281 : Done 74281 74282 := one (join at74281p0 at74281p1 at74281p2 at74281p3)
theorem at74282 : batch kept 74282 2 = true := by decide +kernel
theorem tested74282 : Done 74282 74284 := lane at74282
theorem at74284 : job kept 74284 = true := by decide +kernel
theorem tested74284 : Done 74284 74285 := one at74284
theorem at74285 : job kept 74285 = true := by decide +kernel
theorem tested74285 : Done 74285 74286 := one at74285
theorem at74286 : job kept 74286 = true := by decide +kernel
theorem tested74286 : Done 74286 74287 := one at74286
theorem at74287 : batch kept 74287 2 = true := by decide +kernel
theorem tested74287 : Done 74287 74289 := lane at74287
theorem at74289 : job kept 74289 = true := by decide +kernel
theorem tested74289 : Done 74289 74290 := one at74289
theorem at74290 : job kept 74290 = true := by decide +kernel
theorem tested74290 : Done 74290 74291 := one at74290
theorem at74291 : job kept 74291 = true := by decide +kernel
theorem tested74291 : Done 74291 74292 := one at74291
theorem at74292 : job kept 74292 = true := by decide +kernel
theorem tested74292 : Done 74292 74293 := one at74292
theorem at74293 : batch kept 74293 3 = true := by decide +kernel
theorem tested74293 : Done 74293 74296 := lane at74293
theorem at74296 : job kept 74296 = true := by decide +kernel
theorem tested74296 : Done 74296 74297 := one at74296
theorem at74297 : batch kept 74297 2 = true := by decide +kernel
theorem tested74297 : Done 74297 74299 := lane at74297
theorem at74299 : job kept 74299 = true := by decide +kernel
theorem tested74299 : Done 74299 74300 := one at74299
theorem at74300 : batch kept 74300 2 = true := by decide +kernel
theorem tested74300 : Done 74300 74302 := lane at74300
theorem at74302 : batch kept 74302 2 = true := by decide +kernel
theorem tested74302 : Done 74302 74304 := lane at74302
theorem at74304 : job kept 74304 = true := by decide +kernel
theorem tested74304 : Done 74304 74305 := one at74304
theorem at74305 : job kept 74305 = true := by decide +kernel
theorem tested74305 : Done 74305 74306 := one at74305
theorem at74306 : batch kept 74306 2 = true := by decide +kernel
theorem tested74306 : Done 74306 74308 := lane at74306
theorem at74308 : job kept 74308 = true := by decide +kernel
theorem tested74308 : Done 74308 74309 := one at74308
theorem at74309 : batch kept 74309 2 = true := by decide +kernel
theorem tested74309 : Done 74309 74311 := lane at74309
theorem at74311 : job kept 74311 = true := by decide +kernel
theorem tested74311 : Done 74311 74312 := one at74311
theorem at74312 : job kept 74312 = true := by decide +kernel
theorem tested74312 : Done 74312 74313 := one at74312
theorem at74313 : job kept 74313 = true := by decide +kernel
theorem tested74313 : Done 74313 74314 := one at74313
theorem at74314 : job kept 74314 = true := by decide +kernel
theorem tested74314 : Done 74314 74315 := one at74314
theorem at74315 : batch kept 74315 2 = true := by decide +kernel
theorem tested74315 : Done 74315 74317 := lane at74315

theorem page73969 : Done 73969 74317 :=
  (pair (pair (pair (pair (pair (pair (pair tested73969 (pair tested73970 tested73972)) (pair (pair tested73973 tested73975) (pair tested73976 tested73977))) (pair (pair (pair tested73978 tested73979) (pair tested73981 tested73984)) (pair (pair tested73985 tested73986) (pair tested73987 tested73990)))) (pair (pair (pair tested73991 (pair tested73993 tested73994)) (pair (pair tested73996 tested73997) (pair tested73999 tested74000))) (pair (pair (pair tested74001 tested74002) (pair tested74004 tested74005)) (pair (pair tested74006 tested74008) (pair tested74009 tested74010))))) (pair (pair (pair (pair tested74011 (pair tested74013 tested74014)) (pair (pair tested74015 tested74017) (pair tested74018 tested74020))) (pair (pair (pair tested74021 tested74024) (pair tested74025 tested74026)) (pair (pair tested74027 tested74029) (pair tested74031 tested74032)))) (pair (pair (pair tested74033 (pair tested74034 tested74035)) (pair (pair tested74038 tested74039) (pair tested74040 tested74041))) (pair (pair (pair tested74042 tested74044) (pair tested74045 tested74047)) (pair (pair tested74049 tested74050) (pair tested74052 tested74053)))))) (pair (pair (pair (pair (pair tested74056 (pair tested74057 tested74059)) (pair (pair tested74060 tested74062) (pair tested74063 tested74065))) (pair (pair (pair tested74066 tested74068) (pair tested74069 tested74071)) (pair (pair tested74073 tested74074) (pair tested74075 tested74076)))) (pair (pair (pair tested74077 (pair tested74080 tested74081)) (pair (pair tested74083 tested74085) (pair tested74086 tested74087))) (pair (pair (pair tested74089 tested74090) (pair tested74092 tested74094)) (pair (pair tested74095 tested74097) (pair tested74098 tested74100))))) (pair (pair (pair (pair tested74101 (pair tested74102 tested74104)) (pair (pair tested74105 tested74107) (pair tested74110 tested74111))) (pair (pair (pair tested74113 tested74114) (pair tested74116 tested74117)) (pair (pair tested74119 tested74121) (pair tested74122 tested74123)))) (pair (pair (pair tested74124 (pair tested74125 tested74127)) (pair (pair tested74128 tested74129) (pair tested74130 tested74131))) (pair (pair (pair tested74132 tested74134) (pair tested74135 tested74136)) (pair (pair tested74137 tested74138) (pair tested74140 tested74141))))))) (pair (pair (pair (pair (pair (pair tested74144 (pair tested74145 tested74146)) (pair (pair tested74147 tested74149) (pair tested74151 tested74152))) (pair (pair (pair tested74153 tested74155) (pair tested74157 tested74159)) (pair (pair tested74160 tested74161) (pair tested74162 tested74164)))) (pair (pair (pair tested74165 (pair tested74166 tested74167)) (pair (pair tested74169 tested74170) (pair tested74171 tested74173))) (pair (pair (pair tested74175 tested74176) (pair tested74177 tested74179)) (pair (pair tested74180 tested74182) (pair tested74184 tested74185))))) (pair (pair (pair (pair tested74186 (pair tested74188 tested74189)) (pair (pair tested74191 tested74193) (pair tested74194 tested74195))) (pair (pair (pair tested74196 tested74197) (pair tested74200 tested74201)) (pair (pair tested74202 tested74204) (pair tested74206 tested74207)))) (pair (pair (pair tested74209 (pair tested74210 tested74212)) (pair (pair tested74213 tested74215) (pair tested74216 tested74217))) (pair (pair (pair tested74218 tested74220) (pair tested74221 tested74223)) (pair (pair tested74224 tested74225) (pair tested74227 tested74229)))))) (pair (pair (pair (pair (pair tested74230 (pair tested74231 tested74233)) (pair (pair tested74234 tested74236) (pair tested74237 tested74239))) (pair (pair (pair tested74241 tested74242) (pair tested74244 tested74245)) (pair (pair tested74248 tested74249) (pair tested74250 tested74251)))) (pair (pair (pair tested74252 (pair tested74254 tested74255)) (pair (pair tested74256 tested74257) (pair tested74258 tested74260))) (pair (pair (pair tested74261 tested74264) (pair tested74265 tested74266)) (pair (pair tested74267 tested74269) (pair tested74270 tested74272))))) (pair (pair (pair (pair tested74273 (pair tested74275 tested74276)) (pair (pair tested74278 tested74279) (pair tested74281 tested74282))) (pair (pair (pair tested74284 tested74285) (pair tested74286 tested74287)) (pair (pair tested74289 tested74290) (pair tested74291 tested74292)))) (pair (pair (pair (pair tested74293 tested74296) (pair tested74297 tested74299)) (pair (pair tested74300 tested74302) (pair tested74304 tested74305))) (pair (pair (pair tested74306 tested74308) (pair tested74309 tested74311)) (pair (pair tested74312 tested74313) (pair tested74314 tested74315))))))))

end A366724.Junco
#print axioms A366724.Junco.page73969
