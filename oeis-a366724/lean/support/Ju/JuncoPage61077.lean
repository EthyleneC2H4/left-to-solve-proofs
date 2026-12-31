import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at61077 : job kept 61077 = true := by decide +kernel
theorem tested61077 : Done 61077 61078 := one at61077
theorem at61078 : batch kept 61078 2 = true := by decide +kernel
theorem tested61078 : Done 61078 61080 := lane at61078
theorem at61080 : job kept 61080 = true := by decide +kernel
theorem tested61080 : Done 61080 61081 := one at61080
theorem at61081p0 : part 61081 0 = true := by decide +kernel
theorem at61081p1 : part 61081 1 = true := by decide +kernel
theorem at61081p2 : part 61081 2 = true := by decide +kernel
theorem at61081p3 : part 61081 3 = true := by decide +kernel
theorem tested61081 : Done 61081 61082 := one (join at61081p0 at61081p1 at61081p2 at61081p3)
theorem at61082 : batch kept 61082 2 = true := by decide +kernel
theorem tested61082 : Done 61082 61084 := lane at61082
theorem at61084p0 : part 61084 0 = true := by decide +kernel
theorem at61084p1 : part 61084 1 = true := by decide +kernel
theorem at61084p2 : part 61084 2 = true := by decide +kernel
theorem at61084p3 : part 61084 3 = true := by decide +kernel
theorem tested61084 : Done 61084 61085 := one (join at61084p0 at61084p1 at61084p2 at61084p3)
theorem at61085 : batch kept 61085 2 = true := by decide +kernel
theorem tested61085 : Done 61085 61087 := lane at61085
theorem at61087 : batch kept 61087 2 = true := by decide +kernel
theorem tested61087 : Done 61087 61089 := lane at61087
theorem at61089p0 : part 61089 0 = true := by decide +kernel
theorem at61089p1 : part 61089 1 = true := by decide +kernel
theorem at61089p2 : part 61089 2 = true := by decide +kernel
theorem at61089p3 : part 61089 3 = true := by decide +kernel
theorem tested61089 : Done 61089 61090 := one (join at61089p0 at61089p1 at61089p2 at61089p3)
theorem at61090 : job kept 61090 = true := by decide +kernel
theorem tested61090 : Done 61090 61091 := one at61090
theorem at61091 : batch kept 61091 2 = true := by decide +kernel
theorem tested61091 : Done 61091 61093 := lane at61091
theorem at61093 : batch kept 61093 2 = true := by decide +kernel
theorem tested61093 : Done 61093 61095 := lane at61093
theorem at61095 : job kept 61095 = true := by decide +kernel
theorem tested61095 : Done 61095 61096 := one at61095
theorem at61096p0 : part 61096 0 = true := by decide +kernel
theorem at61096p1 : part 61096 1 = true := by decide +kernel
theorem at61096p2 : part 61096 2 = true := by decide +kernel
theorem at61096p3 : part 61096 3 = true := by decide +kernel
theorem tested61096 : Done 61096 61097 := one (join at61096p0 at61096p1 at61096p2 at61096p3)
theorem at61097 : job kept 61097 = true := by decide +kernel
theorem tested61097 : Done 61097 61098 := one at61097
theorem at61098 : job kept 61098 = true := by decide +kernel
theorem tested61098 : Done 61098 61099 := one at61098
theorem at61099 : job kept 61099 = true := by decide +kernel
theorem tested61099 : Done 61099 61100 := one at61099
theorem at61100 : batch kept 61100 2 = true := by decide +kernel
theorem tested61100 : Done 61100 61102 := lane at61100
theorem at61102 : job kept 61102 = true := by decide +kernel
theorem tested61102 : Done 61102 61103 := one at61102
theorem at61103 : job kept 61103 = true := by decide +kernel
theorem tested61103 : Done 61103 61104 := one at61103
theorem at61104 : job kept 61104 = true := by decide +kernel
theorem tested61104 : Done 61104 61105 := one at61104
theorem at61105p0 : part 61105 0 = true := by decide +kernel
theorem at61105p1 : part 61105 1 = true := by decide +kernel
theorem at61105p2 : part 61105 2 = true := by decide +kernel
theorem at61105p3 : part 61105 3 = true := by decide +kernel
theorem tested61105 : Done 61105 61106 := one (join at61105p0 at61105p1 at61105p2 at61105p3)
theorem at61106 : batch kept 61106 2 = true := by decide +kernel
theorem tested61106 : Done 61106 61108 := lane at61106
theorem at61108 : job kept 61108 = true := by decide +kernel
theorem tested61108 : Done 61108 61109 := one at61108
theorem at61109 : batch kept 61109 2 = true := by decide +kernel
theorem tested61109 : Done 61109 61111 := lane at61109
theorem at61111 : job kept 61111 = true := by decide +kernel
theorem tested61111 : Done 61111 61112 := one at61111
theorem at61112 : job kept 61112 = true := by decide +kernel
theorem tested61112 : Done 61112 61113 := one at61112
theorem at61113 : job kept 61113 = true := by decide +kernel
theorem tested61113 : Done 61113 61114 := one at61113
theorem at61114 : job kept 61114 = true := by decide +kernel
theorem tested61114 : Done 61114 61115 := one at61114
theorem at61115 : job kept 61115 = true := by decide +kernel
theorem tested61115 : Done 61115 61116 := one at61115
theorem at61116p0 : part 61116 0 = true := by decide +kernel
theorem at61116p1 : part 61116 1 = true := by decide +kernel
theorem at61116p2 : part 61116 2 = true := by decide +kernel
theorem at61116p3 : part 61116 3 = true := by decide +kernel
theorem tested61116 : Done 61116 61117 := one (join at61116p0 at61116p1 at61116p2 at61116p3)
theorem at61117 : batch kept 61117 2 = true := by decide +kernel
theorem tested61117 : Done 61117 61119 := lane at61117
theorem at61119 : job kept 61119 = true := by decide +kernel
theorem tested61119 : Done 61119 61120 := one at61119
theorem at61120 : job kept 61120 = true := by decide +kernel
theorem tested61120 : Done 61120 61121 := one at61120
theorem at61121 : batch kept 61121 2 = true := by decide +kernel
theorem tested61121 : Done 61121 61123 := lane at61121
theorem at61123 : job kept 61123 = true := by decide +kernel
theorem tested61123 : Done 61123 61124 := one at61123
theorem at61124 : job kept 61124 = true := by decide +kernel
theorem tested61124 : Done 61124 61125 := one at61124
theorem at61125 : job kept 61125 = true := by decide +kernel
theorem tested61125 : Done 61125 61126 := one at61125
theorem at61126p0 : part 61126 0 = true := by decide +kernel
theorem at61126p1 : part 61126 1 = true := by decide +kernel
theorem at61126p2 : part 61126 2 = true := by decide +kernel
theorem at61126p3 : part 61126 3 = true := by decide +kernel
theorem tested61126 : Done 61126 61127 := one (join at61126p0 at61126p1 at61126p2 at61126p3)
theorem at61127 : batch kept 61127 2 = true := by decide +kernel
theorem tested61127 : Done 61127 61129 := lane at61127
theorem at61129p0 : part 61129 0 = true := by decide +kernel
theorem at61129p1 : part 61129 1 = true := by decide +kernel
theorem at61129p2 : part 61129 2 = true := by decide +kernel
theorem at61129p3 : part 61129 3 = true := by decide +kernel
theorem tested61129 : Done 61129 61130 := one (join at61129p0 at61129p1 at61129p2 at61129p3)
theorem at61130 : batch kept 61130 2 = true := by decide +kernel
theorem tested61130 : Done 61130 61132 := lane at61130
theorem at61132 : job kept 61132 = true := by decide +kernel
theorem tested61132 : Done 61132 61133 := one at61132
theorem at61133 : job kept 61133 = true := by decide +kernel
theorem tested61133 : Done 61133 61134 := one at61133
theorem at61134 : job kept 61134 = true := by decide +kernel
theorem tested61134 : Done 61134 61135 := one at61134
theorem at61135 : batch kept 61135 2 = true := by decide +kernel
theorem tested61135 : Done 61135 61137 := lane at61135
theorem at61137 : job kept 61137 = true := by decide +kernel
theorem tested61137 : Done 61137 61138 := one at61137
theorem at61138 : job kept 61138 = true := by decide +kernel
theorem tested61138 : Done 61138 61139 := one at61138
theorem at61139 : job kept 61139 = true := by decide +kernel
theorem tested61139 : Done 61139 61140 := one at61139
theorem at61140 : job kept 61140 = true := by decide +kernel
theorem tested61140 : Done 61140 61141 := one at61140
theorem at61141 : batch kept 61141 2 = true := by decide +kernel
theorem tested61141 : Done 61141 61143 := lane at61141
theorem at61143 : job kept 61143 = true := by decide +kernel
theorem tested61143 : Done 61143 61144 := one at61143
theorem at61144p0 : part 61144 0 = true := by decide +kernel
theorem at61144p1 : part 61144 1 = true := by decide +kernel
theorem at61144p2 : part 61144 2 = true := by decide +kernel
theorem at61144p3 : part 61144 3 = true := by decide +kernel
theorem tested61144 : Done 61144 61145 := one (join at61144p0 at61144p1 at61144p2 at61144p3)
theorem at61145 : job kept 61145 = true := by decide +kernel
theorem tested61145 : Done 61145 61146 := one at61145
theorem at61146 : job kept 61146 = true := by decide +kernel
theorem tested61146 : Done 61146 61147 := one at61146
theorem at61147 : batch kept 61147 2 = true := by decide +kernel
theorem tested61147 : Done 61147 61149 := lane at61147
theorem at61149 : job kept 61149 = true := by decide +kernel
theorem tested61149 : Done 61149 61150 := one at61149
theorem at61150 : job kept 61150 = true := by decide +kernel
theorem tested61150 : Done 61150 61151 := one at61150
theorem at61151 : job kept 61151 = true := by decide +kernel
theorem tested61151 : Done 61151 61152 := one at61151
theorem at61152 : job kept 61152 = true := by decide +kernel
theorem tested61152 : Done 61152 61153 := one at61152
theorem at61153p0 : part 61153 0 = true := by decide +kernel
theorem at61153p1 : part 61153 1 = true := by decide +kernel
theorem at61153p2 : part 61153 2 = true := by decide +kernel
theorem at61153p3 : part 61153 3 = true := by decide +kernel
theorem tested61153 : Done 61153 61154 := one (join at61153p0 at61153p1 at61153p2 at61153p3)
theorem at61154 : batch kept 61154 2 = true := by decide +kernel
theorem tested61154 : Done 61154 61156 := lane at61154
theorem at61156p0 : part 61156 0 = true := by decide +kernel
theorem at61156p1 : part 61156 1 = true := by decide +kernel
theorem at61156p2 : part 61156 2 = true := by decide +kernel
theorem at61156p3 : part 61156 3 = true := by decide +kernel
theorem tested61156 : Done 61156 61157 := one (join at61156p0 at61156p1 at61156p2 at61156p3)
theorem at61157 : batch kept 61157 2 = true := by decide +kernel
theorem tested61157 : Done 61157 61159 := lane at61157
theorem at61159 : job kept 61159 = true := by decide +kernel
theorem tested61159 : Done 61159 61160 := one at61159
theorem at61160 : job kept 61160 = true := by decide +kernel
theorem tested61160 : Done 61160 61161 := one at61160
theorem at61161p0 : part 61161 0 = true := by decide +kernel
theorem at61161p1 : part 61161 1 = true := by decide +kernel
theorem at61161p2 : part 61161 2 = true := by decide +kernel
theorem at61161p3 : part 61161 3 = true := by decide +kernel
theorem tested61161 : Done 61161 61162 := one (join at61161p0 at61161p1 at61161p2 at61161p3)
theorem at61162 : batch kept 61162 2 = true := by decide +kernel
theorem tested61162 : Done 61162 61164 := lane at61162
theorem at61164 : job kept 61164 = true := by decide +kernel
theorem tested61164 : Done 61164 61165 := one at61164
theorem at61165 : job kept 61165 = true := by decide +kernel
theorem tested61165 : Done 61165 61166 := one at61165
theorem at61166 : batch kept 61166 2 = true := by decide +kernel
theorem tested61166 : Done 61166 61168 := lane at61166
theorem at61168 : job kept 61168 = true := by decide +kernel
theorem tested61168 : Done 61168 61169 := one at61168
theorem at61169 : job kept 61169 = true := by decide +kernel
theorem tested61169 : Done 61169 61170 := one at61169
theorem at61170 : job kept 61170 = true := by decide +kernel
theorem tested61170 : Done 61170 61171 := one at61170
theorem at61171 : job kept 61171 = true := by decide +kernel
theorem tested61171 : Done 61171 61172 := one at61171
theorem at61172 : batch kept 61172 2 = true := by decide +kernel
theorem tested61172 : Done 61172 61174 := lane at61172
theorem at61174p0 : part 61174 0 = true := by decide +kernel
theorem at61174p1 : part 61174 1 = true := by decide +kernel
theorem at61174p2 : part 61174 2 = true := by decide +kernel
theorem at61174p3 : part 61174 3 = true := by decide +kernel
theorem tested61174 : Done 61174 61175 := one (join at61174p0 at61174p1 at61174p2 at61174p3)
theorem at61175 : job kept 61175 = true := by decide +kernel
theorem tested61175 : Done 61175 61176 := one at61175
theorem at61176 : job kept 61176 = true := by decide +kernel
theorem tested61176 : Done 61176 61177 := one at61176
theorem at61177 : job kept 61177 = true := by decide +kernel
theorem tested61177 : Done 61177 61178 := one at61177
theorem at61178 : job kept 61178 = true := by decide +kernel
theorem tested61178 : Done 61178 61179 := one at61178
theorem at61179 : job kept 61179 = true := by decide +kernel
theorem tested61179 : Done 61179 61180 := one at61179
theorem at61180 : job kept 61180 = true := by decide +kernel
theorem tested61180 : Done 61180 61181 := one at61180
theorem at61181 : batch kept 61181 2 = true := by decide +kernel
theorem tested61181 : Done 61181 61183 := lane at61181
theorem at61183 : batch kept 61183 2 = true := by decide +kernel
theorem tested61183 : Done 61183 61185 := lane at61183
theorem at61185 : job kept 61185 = true := by decide +kernel
theorem tested61185 : Done 61185 61186 := one at61185
theorem at61186p0 : part 61186 0 = true := by decide +kernel
theorem at61186p1 : part 61186 1 = true := by decide +kernel
theorem at61186p2 : part 61186 2 = true := by decide +kernel
theorem at61186p3 : part 61186 3 = true := by decide +kernel
theorem tested61186 : Done 61186 61187 := one (join at61186p0 at61186p1 at61186p2 at61186p3)
theorem at61187 : job kept 61187 = true := by decide +kernel
theorem tested61187 : Done 61187 61188 := one at61187
theorem at61188 : job kept 61188 = true := by decide +kernel
theorem tested61188 : Done 61188 61189 := one at61188
theorem at61189 : job kept 61189 = true := by decide +kernel
theorem tested61189 : Done 61189 61190 := one at61189
theorem at61190 : batch kept 61190 2 = true := by decide +kernel
theorem tested61190 : Done 61190 61192 := lane at61190
theorem at61192 : job kept 61192 = true := by decide +kernel
theorem tested61192 : Done 61192 61193 := one at61192
theorem at61193 : job kept 61193 = true := by decide +kernel
theorem tested61193 : Done 61193 61194 := one at61193
theorem at61194 : job kept 61194 = true := by decide +kernel
theorem tested61194 : Done 61194 61195 := one at61194
theorem at61195 : job kept 61195 = true := by decide +kernel
theorem tested61195 : Done 61195 61196 := one at61195
theorem at61196 : batch kept 61196 2 = true := by decide +kernel
theorem tested61196 : Done 61196 61198 := lane at61196
theorem at61198 : batch kept 61198 2 = true := by decide +kernel
theorem tested61198 : Done 61198 61200 := lane at61198
theorem at61200 : job kept 61200 = true := by decide +kernel
theorem tested61200 : Done 61200 61201 := one at61200
theorem at61201p0 : part 61201 0 = true := by decide +kernel
theorem at61201p1 : part 61201 1 = true := by decide +kernel
theorem at61201p2 : part 61201 2 = true := by decide +kernel
theorem at61201p3 : part 61201 3 = true := by decide +kernel
theorem tested61201 : Done 61201 61202 := one (join at61201p0 at61201p1 at61201p2 at61201p3)
theorem at61202 : batch kept 61202 2 = true := by decide +kernel
theorem tested61202 : Done 61202 61204 := lane at61202
theorem at61204p0 : part 61204 0 = true := by decide +kernel
theorem at61204p1 : part 61204 1 = true := by decide +kernel
theorem at61204p2 : part 61204 2 = true := by decide +kernel
theorem at61204p3 : part 61204 3 = true := by decide +kernel
theorem tested61204 : Done 61204 61205 := one (join at61204p0 at61204p1 at61204p2 at61204p3)
theorem at61205 : job kept 61205 = true := by decide +kernel
theorem tested61205 : Done 61205 61206 := one at61205
theorem at61206 : job kept 61206 = true := by decide +kernel
theorem tested61206 : Done 61206 61207 := one at61206
theorem at61207 : batch kept 61207 2 = true := by decide +kernel
theorem tested61207 : Done 61207 61209 := lane at61207
theorem at61209p0 : part 61209 0 = true := by decide +kernel
theorem at61209p1 : part 61209 1 = true := by decide +kernel
theorem at61209p2 : part 61209 2 = true := by decide +kernel
theorem at61209p3 : part 61209 3 = true := by decide +kernel
theorem tested61209 : Done 61209 61210 := one (join at61209p0 at61209p1 at61209p2 at61209p3)
theorem at61210 : job kept 61210 = true := by decide +kernel
theorem tested61210 : Done 61210 61211 := one at61210
theorem at61211 : batch kept 61211 2 = true := by decide +kernel
theorem tested61211 : Done 61211 61213 := lane at61211
theorem at61213 : batch kept 61213 2 = true := by decide +kernel
theorem tested61213 : Done 61213 61215 := lane at61213
theorem at61215 : job kept 61215 = true := by decide +kernel
theorem tested61215 : Done 61215 61216 := one at61215
theorem at61216p0 : part 61216 0 = true := by decide +kernel
theorem at61216p1 : part 61216 1 = true := by decide +kernel
theorem at61216p2 : part 61216 2 = true := by decide +kernel
theorem at61216p3 : part 61216 3 = true := by decide +kernel
theorem tested61216 : Done 61216 61217 := one (join at61216p0 at61216p1 at61216p2 at61216p3)
theorem at61217 : batch kept 61217 2 = true := by decide +kernel
theorem tested61217 : Done 61217 61219 := lane at61217
theorem at61219 : job kept 61219 = true := by decide +kernel
theorem tested61219 : Done 61219 61220 := one at61219
theorem at61220 : batch kept 61220 2 = true := by decide +kernel
theorem tested61220 : Done 61220 61222 := lane at61220
theorem at61222 : batch kept 61222 2 = true := by decide +kernel
theorem tested61222 : Done 61222 61224 := lane at61222
theorem at61224p0 : part 61224 0 = true := by decide +kernel
theorem at61224p1 : part 61224 1 = true := by decide +kernel
theorem at61224p2 : part 61224 2 = true := by decide +kernel
theorem at61224p3 : part 61224 3 = true := by decide +kernel
theorem tested61224 : Done 61224 61225 := one (join at61224p0 at61224p1 at61224p2 at61224p3)
theorem at61225p0 : part 61225 0 = true := by decide +kernel
theorem at61225p1 : part 61225 1 = true := by decide +kernel
theorem at61225p2 : part 61225 2 = true := by decide +kernel
theorem at61225p3 : part 61225 3 = true := by decide +kernel
theorem tested61225 : Done 61225 61226 := one (join at61225p0 at61225p1 at61225p2 at61225p3)
theorem at61226 : batch kept 61226 2 = true := by decide +kernel
theorem tested61226 : Done 61226 61228 := lane at61226
theorem at61228 : job kept 61228 = true := by decide +kernel
theorem tested61228 : Done 61228 61229 := one at61228
theorem at61229 : job kept 61229 = true := by decide +kernel
theorem tested61229 : Done 61229 61230 := one at61229
theorem at61230 : job kept 61230 = true := by decide +kernel
theorem tested61230 : Done 61230 61231 := one at61230
theorem at61231 : job kept 61231 = true := by decide +kernel
theorem tested61231 : Done 61231 61232 := one at61231
theorem at61232 : job kept 61232 = true := by decide +kernel
theorem tested61232 : Done 61232 61233 := one at61232
theorem at61233 : job kept 61233 = true := by decide +kernel
theorem tested61233 : Done 61233 61234 := one at61233
theorem at61234 : job kept 61234 = true := by decide +kernel
theorem tested61234 : Done 61234 61235 := one at61234
theorem at61235 : job kept 61235 = true := by decide +kernel
theorem tested61235 : Done 61235 61236 := one at61235
theorem at61236 : job kept 61236 = true := by decide +kernel
theorem tested61236 : Done 61236 61237 := one at61236
theorem at61237 : batch kept 61237 2 = true := by decide +kernel
theorem tested61237 : Done 61237 61239 := lane at61237
theorem at61239 : job kept 61239 = true := by decide +kernel
theorem tested61239 : Done 61239 61240 := one at61239
theorem at61240 : job kept 61240 = true := by decide +kernel
theorem tested61240 : Done 61240 61241 := one at61240
theorem at61241 : job kept 61241 = true := by decide +kernel
theorem tested61241 : Done 61241 61242 := one at61241
theorem at61242 : job kept 61242 = true := by decide +kernel
theorem tested61242 : Done 61242 61243 := one at61242
theorem at61243 : job kept 61243 = true := by decide +kernel
theorem tested61243 : Done 61243 61244 := one at61243
theorem at61244 : job kept 61244 = true := by decide +kernel
theorem tested61244 : Done 61244 61245 := one at61244
theorem at61245 : job kept 61245 = true := by decide +kernel
theorem tested61245 : Done 61245 61246 := one at61245
theorem at61246 : job kept 61246 = true := by decide +kernel
theorem tested61246 : Done 61246 61247 := one at61246
theorem at61247 : batch kept 61247 2 = true := by decide +kernel
theorem tested61247 : Done 61247 61249 := lane at61247
theorem at61249p0 : part 61249 0 = true := by decide +kernel
theorem at61249p1 : part 61249 1 = true := by decide +kernel
theorem at61249p2 : part 61249 2 = true := by decide +kernel
theorem at61249p3 : part 61249 3 = true := by decide +kernel
theorem tested61249 : Done 61249 61250 := one (join at61249p0 at61249p1 at61249p2 at61249p3)
theorem at61250 : job kept 61250 = true := by decide +kernel
theorem tested61250 : Done 61250 61251 := one at61250
theorem at61251 : job kept 61251 = true := by decide +kernel
theorem tested61251 : Done 61251 61252 := one at61251
theorem at61252p0 : part 61252 0 = true := by decide +kernel
theorem at61252p1 : part 61252 1 = true := by decide +kernel
theorem at61252p2 : part 61252 2 = true := by decide +kernel
theorem at61252p3 : part 61252 3 = true := by decide +kernel
theorem tested61252 : Done 61252 61253 := one (join at61252p0 at61252p1 at61252p2 at61252p3)
theorem at61253 : batch kept 61253 2 = true := by decide +kernel
theorem tested61253 : Done 61253 61255 := lane at61253
theorem at61255 : job kept 61255 = true := by decide +kernel
theorem tested61255 : Done 61255 61256 := one at61255
theorem at61256 : job kept 61256 = true := by decide +kernel
theorem tested61256 : Done 61256 61257 := one at61256
theorem at61257 : job kept 61257 = true := by decide +kernel
theorem tested61257 : Done 61257 61258 := one at61257
theorem at61258 : job kept 61258 = true := by decide +kernel
theorem tested61258 : Done 61258 61259 := one at61258
theorem at61259 : job kept 61259 = true := by decide +kernel
theorem tested61259 : Done 61259 61260 := one at61259
theorem at61260 : job kept 61260 = true := by decide +kernel
theorem tested61260 : Done 61260 61261 := one at61260
theorem at61261 : batch kept 61261 2 = true := by decide +kernel
theorem tested61261 : Done 61261 61263 := lane at61261
theorem at61263 : job kept 61263 = true := by decide +kernel
theorem tested61263 : Done 61263 61264 := one at61263
theorem at61264p0 : part 61264 0 = true := by decide +kernel
theorem at61264p1 : part 61264 1 = true := by decide +kernel
theorem at61264p2 : part 61264 2 = true := by decide +kernel
theorem at61264p3 : part 61264 3 = true := by decide +kernel
theorem tested61264 : Done 61264 61265 := one (join at61264p0 at61264p1 at61264p2 at61264p3)
theorem at61265 : job kept 61265 = true := by decide +kernel
theorem tested61265 : Done 61265 61266 := one at61265
theorem at61266 : job kept 61266 = true := by decide +kernel
theorem tested61266 : Done 61266 61267 := one at61266
theorem at61267 : batch kept 61267 2 = true := by decide +kernel
theorem tested61267 : Done 61267 61269 := lane at61267
theorem at61269 : job kept 61269 = true := by decide +kernel
theorem tested61269 : Done 61269 61270 := one at61269
theorem at61270 : job kept 61270 = true := by decide +kernel
theorem tested61270 : Done 61270 61271 := one at61270
theorem at61271 : job kept 61271 = true := by decide +kernel
theorem tested61271 : Done 61271 61272 := one at61271
theorem at61272 : job kept 61272 = true := by decide +kernel
theorem tested61272 : Done 61272 61273 := one at61272
theorem at61273p0 : part 61273 0 = true := by decide +kernel
theorem at61273p1 : part 61273 1 = true := by decide +kernel
theorem at61273p2 : part 61273 2 = true := by decide +kernel
theorem at61273p3 : part 61273 3 = true := by decide +kernel
theorem tested61273 : Done 61273 61274 := one (join at61273p0 at61273p1 at61273p2 at61273p3)
theorem at61274 : batch kept 61274 2 = true := by decide +kernel
theorem tested61274 : Done 61274 61276 := lane at61274
theorem at61276p0 : part 61276 0 = true := by decide +kernel
theorem at61276p1 : part 61276 1 = true := by decide +kernel
theorem at61276p2 : part 61276 2 = true := by decide +kernel
theorem at61276p3 : part 61276 3 = true := by decide +kernel
theorem tested61276 : Done 61276 61277 := one (join at61276p0 at61276p1 at61276p2 at61276p3)
theorem at61277 : batch kept 61277 2 = true := by decide +kernel
theorem tested61277 : Done 61277 61279 := lane at61277
theorem at61279 : job kept 61279 = true := by decide +kernel
theorem tested61279 : Done 61279 61280 := one at61279
theorem at61280 : job kept 61280 = true := by decide +kernel
theorem tested61280 : Done 61280 61281 := one at61280
theorem at61281 : job kept 61281 = true := by decide +kernel
theorem tested61281 : Done 61281 61282 := one at61281
theorem at61282 : batch kept 61282 2 = true := by decide +kernel
theorem tested61282 : Done 61282 61284 := lane at61282
theorem at61284p0 : part 61284 0 = true := by decide +kernel
theorem at61284p1 : part 61284 1 = true := by decide +kernel
theorem at61284p2 : part 61284 2 = true := by decide +kernel
theorem at61284p3 : part 61284 3 = true := by decide +kernel
theorem tested61284 : Done 61284 61285 := one (join at61284p0 at61284p1 at61284p2 at61284p3)
theorem at61285 : job kept 61285 = true := by decide +kernel
theorem tested61285 : Done 61285 61286 := one at61285
theorem at61286 : batch kept 61286 2 = true := by decide +kernel
theorem tested61286 : Done 61286 61288 := lane at61286
theorem at61288 : job kept 61288 = true := by decide +kernel
theorem tested61288 : Done 61288 61289 := one at61288
theorem at61289 : job kept 61289 = true := by decide +kernel
theorem tested61289 : Done 61289 61290 := one at61289
theorem at61290 : job kept 61290 = true := by decide +kernel
theorem tested61290 : Done 61290 61291 := one at61290
theorem at61291 : job kept 61291 = true := by decide +kernel
theorem tested61291 : Done 61291 61292 := one at61291
theorem at61292 : batch kept 61292 2 = true := by decide +kernel
theorem tested61292 : Done 61292 61294 := lane at61292
theorem at61294p0 : part 61294 0 = true := by decide +kernel
theorem at61294p1 : part 61294 1 = true := by decide +kernel
theorem at61294p2 : part 61294 2 = true := by decide +kernel
theorem at61294p3 : part 61294 3 = true := by decide +kernel
theorem tested61294 : Done 61294 61295 := one (join at61294p0 at61294p1 at61294p2 at61294p3)
theorem at61295 : job kept 61295 = true := by decide +kernel
theorem tested61295 : Done 61295 61296 := one at61295
theorem at61296 : job kept 61296 = true := by decide +kernel
theorem tested61296 : Done 61296 61297 := one at61296
theorem at61297 : job kept 61297 = true := by decide +kernel
theorem tested61297 : Done 61297 61298 := one at61297
theorem at61298 : batch kept 61298 2 = true := by decide +kernel
theorem tested61298 : Done 61298 61300 := lane at61298
theorem at61300p0 : part 61300 0 = true := by decide +kernel
theorem at61300p1 : part 61300 1 = true := by decide +kernel
theorem at61300p2 : part 61300 2 = true := by decide +kernel
theorem at61300p3 : part 61300 3 = true := by decide +kernel
theorem tested61300 : Done 61300 61301 := one (join at61300p0 at61300p1 at61300p2 at61300p3)
theorem at61301 : batch kept 61301 3 = true := by decide +kernel
theorem tested61301 : Done 61301 61304 := lane at61301
theorem at61304 : job kept 61304 = true := by decide +kernel
theorem tested61304 : Done 61304 61305 := one at61304
theorem at61305p0 : part 61305 0 = true := by decide +kernel
theorem at61305p1 : part 61305 1 = true := by decide +kernel
theorem at61305p2 : part 61305 2 = true := by decide +kernel
theorem at61305p3 : part 61305 3 = true := by decide +kernel
theorem tested61305 : Done 61305 61306 := one (join at61305p0 at61305p1 at61305p2 at61305p3)
theorem at61306 : job kept 61306 = true := by decide +kernel
theorem tested61306 : Done 61306 61307 := one at61306
theorem at61307 : job kept 61307 = true := by decide +kernel
theorem tested61307 : Done 61307 61308 := one at61307
theorem at61308 : job kept 61308 = true := by decide +kernel
theorem tested61308 : Done 61308 61309 := one at61308
theorem at61309 : batch kept 61309 2 = true := by decide +kernel
theorem tested61309 : Done 61309 61311 := lane at61309
theorem at61311 : job kept 61311 = true := by decide +kernel
theorem tested61311 : Done 61311 61312 := one at61311
theorem at61312 : job kept 61312 = true := by decide +kernel
theorem tested61312 : Done 61312 61313 := one at61312
theorem at61313 : job kept 61313 = true := by decide +kernel
theorem tested61313 : Done 61313 61314 := one at61313
theorem at61314 : job kept 61314 = true := by decide +kernel
theorem tested61314 : Done 61314 61315 := one at61314
theorem at61315 : job kept 61315 = true := by decide +kernel
theorem tested61315 : Done 61315 61316 := one at61315
theorem at61316 : batch kept 61316 2 = true := by decide +kernel
theorem tested61316 : Done 61316 61318 := lane at61316
theorem at61318 : batch kept 61318 2 = true := by decide +kernel
theorem tested61318 : Done 61318 61320 := lane at61318
theorem at61320 : job kept 61320 = true := by decide +kernel
theorem tested61320 : Done 61320 61321 := one at61320
theorem at61321p0 : part 61321 0 = true := by decide +kernel
theorem at61321p1 : part 61321 1 = true := by decide +kernel
theorem at61321p2 : part 61321 2 = true := by decide +kernel
theorem at61321p3 : part 61321 3 = true := by decide +kernel
theorem tested61321 : Done 61321 61322 := one (join at61321p0 at61321p1 at61321p2 at61321p3)
theorem at61322 : batch kept 61322 2 = true := by decide +kernel
theorem tested61322 : Done 61322 61324 := lane at61322
theorem at61324p0 : part 61324 0 = true := by decide +kernel
theorem at61324p1 : part 61324 1 = true := by decide +kernel
theorem at61324p2 : part 61324 2 = true := by decide +kernel
theorem at61324p3 : part 61324 3 = true := by decide +kernel
theorem tested61324 : Done 61324 61325 := one (join at61324p0 at61324p1 at61324p2 at61324p3)
theorem at61325 : job kept 61325 = true := by decide +kernel
theorem tested61325 : Done 61325 61326 := one at61325
theorem at61326 : job kept 61326 = true := by decide +kernel
theorem tested61326 : Done 61326 61327 := one at61326
theorem at61327 : batch kept 61327 2 = true := by decide +kernel
theorem tested61327 : Done 61327 61329 := lane at61327
theorem at61329p0 : part 61329 0 = true := by decide +kernel
theorem at61329p1 : part 61329 1 = true := by decide +kernel
theorem at61329p2 : part 61329 2 = true := by decide +kernel
theorem at61329p3 : part 61329 3 = true := by decide +kernel
theorem tested61329 : Done 61329 61330 := one (join at61329p0 at61329p1 at61329p2 at61329p3)
theorem at61330 : job kept 61330 = true := by decide +kernel
theorem tested61330 : Done 61330 61331 := one at61330
theorem at61331 : job kept 61331 = true := by decide +kernel
theorem tested61331 : Done 61331 61332 := one at61331
theorem at61332 : job kept 61332 = true := by decide +kernel
theorem tested61332 : Done 61332 61333 := one at61332
theorem at61333 : batch kept 61333 2 = true := by decide +kernel
theorem tested61333 : Done 61333 61335 := lane at61333
theorem at61335 : job kept 61335 = true := by decide +kernel
theorem tested61335 : Done 61335 61336 := one at61335
theorem at61336p0 : part 61336 0 = true := by decide +kernel
theorem at61336p1 : part 61336 1 = true := by decide +kernel
theorem at61336p2 : part 61336 2 = true := by decide +kernel
theorem at61336p3 : part 61336 3 = true := by decide +kernel
theorem tested61336 : Done 61336 61337 := one (join at61336p0 at61336p1 at61336p2 at61336p3)

theorem page61077 : Done 61077 61337 :=
  (pair (pair (pair (pair (pair (pair (pair tested61077 (pair tested61078 tested61080)) (pair tested61081 (pair tested61082 tested61084))) (pair (pair tested61085 (pair tested61087 tested61089)) (pair tested61090 (pair tested61091 tested61093)))) (pair (pair (pair tested61095 (pair tested61096 tested61097)) (pair tested61098 (pair tested61099 tested61100))) (pair (pair tested61102 (pair tested61103 tested61104)) (pair (pair tested61105 tested61106) (pair tested61108 tested61109))))) (pair (pair (pair (pair tested61111 (pair tested61112 tested61113)) (pair tested61114 (pair tested61115 tested61116))) (pair (pair tested61117 (pair tested61119 tested61120)) (pair (pair tested61121 tested61123) (pair tested61124 tested61125)))) (pair (pair (pair tested61126 (pair tested61127 tested61129)) (pair tested61130 (pair tested61132 tested61133))) (pair (pair tested61134 (pair tested61135 tested61137)) (pair (pair tested61138 tested61139) (pair tested61140 tested61141)))))) (pair (pair (pair (pair (pair tested61143 (pair tested61144 tested61145)) (pair tested61146 (pair tested61147 tested61149))) (pair (pair tested61150 (pair tested61151 tested61152)) (pair (pair tested61153 tested61154) (pair tested61156 tested61157)))) (pair (pair (pair tested61159 (pair tested61160 tested61161)) (pair tested61162 (pair tested61164 tested61165))) (pair (pair tested61166 (pair tested61168 tested61169)) (pair (pair tested61170 tested61171) (pair tested61172 tested61174))))) (pair (pair (pair (pair tested61175 (pair tested61176 tested61177)) (pair tested61178 (pair tested61179 tested61180))) (pair (pair tested61181 (pair tested61183 tested61185)) (pair (pair tested61186 tested61187) (pair tested61188 tested61189)))) (pair (pair (pair tested61190 (pair tested61192 tested61193)) (pair tested61194 (pair tested61195 tested61196))) (pair (pair tested61198 (pair tested61200 tested61201)) (pair (pair tested61202 tested61204) (pair tested61205 tested61206))))))) (pair (pair (pair (pair (pair (pair tested61207 (pair tested61209 tested61210)) (pair tested61211 (pair tested61213 tested61215))) (pair (pair tested61216 (pair tested61217 tested61219)) (pair (pair tested61220 tested61222) (pair tested61224 tested61225)))) (pair (pair (pair tested61226 (pair tested61228 tested61229)) (pair tested61230 (pair tested61231 tested61232))) (pair (pair tested61233 (pair tested61234 tested61235)) (pair (pair tested61236 tested61237) (pair tested61239 tested61240))))) (pair (pair (pair (pair tested61241 (pair tested61242 tested61243)) (pair tested61244 (pair tested61245 tested61246))) (pair (pair tested61247 (pair tested61249 tested61250)) (pair (pair tested61251 tested61252) (pair tested61253 tested61255)))) (pair (pair (pair tested61256 (pair tested61257 tested61258)) (pair tested61259 (pair tested61260 tested61261))) (pair (pair tested61263 (pair tested61264 tested61265)) (pair (pair tested61266 tested61267) (pair tested61269 tested61270)))))) (pair (pair (pair (pair (pair tested61271 (pair tested61272 tested61273)) (pair tested61274 (pair tested61276 tested61277))) (pair (pair tested61279 (pair tested61280 tested61281)) (pair (pair tested61282 tested61284) (pair tested61285 tested61286)))) (pair (pair (pair tested61288 (pair tested61289 tested61290)) (pair tested61291 (pair tested61292 tested61294))) (pair (pair tested61295 (pair tested61296 tested61297)) (pair (pair tested61298 tested61300) (pair tested61301 tested61304))))) (pair (pair (pair (pair tested61305 (pair tested61306 tested61307)) (pair tested61308 (pair tested61309 tested61311))) (pair (pair tested61312 (pair tested61313 tested61314)) (pair (pair tested61315 tested61316) (pair tested61318 tested61320)))) (pair (pair (pair tested61321 (pair tested61322 tested61324)) (pair tested61325 (pair tested61326 tested61327))) (pair (pair tested61329 (pair tested61330 tested61331)) (pair (pair tested61332 tested61333) (pair tested61335 tested61336))))))))

end A366724.Junco
#print axioms A366724.Junco.page61077
