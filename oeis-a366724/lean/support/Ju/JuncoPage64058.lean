import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at64058 : job kept 64058 = true := by decide +kernel
theorem tested64058 : Done 64058 64059 := one at64058
theorem at64059 : job kept 64059 = true := by decide +kernel
theorem tested64059 : Done 64059 64060 := one at64059
theorem at64060 : job kept 64060 = true := by decide +kernel
theorem tested64060 : Done 64060 64061 := one at64060
theorem at64061 : batch kept 64061 2 = true := by decide +kernel
theorem tested64061 : Done 64061 64063 := lane at64061
theorem at64063 : batch kept 64063 2 = true := by decide +kernel
theorem tested64063 : Done 64063 64065 := lane at64063
theorem at64065 : job kept 64065 = true := by decide +kernel
theorem tested64065 : Done 64065 64066 := one at64065
theorem at64066p0 : part 64066 0 = true := by decide +kernel
theorem at64066p1 : part 64066 1 = true := by decide +kernel
theorem at64066p2 : part 64066 2 = true := by decide +kernel
theorem at64066p3 : part 64066 3 = true := by decide +kernel
theorem tested64066 : Done 64066 64067 := one (join at64066p0 at64066p1 at64066p2 at64066p3)
theorem at64067 : batch kept 64067 2 = true := by decide +kernel
theorem tested64067 : Done 64067 64069 := lane at64067
theorem at64069 : job kept 64069 = true := by decide +kernel
theorem tested64069 : Done 64069 64070 := one at64069
theorem at64070 : batch kept 64070 2 = true := by decide +kernel
theorem tested64070 : Done 64070 64072 := lane at64070
theorem at64072 : job kept 64072 = true := by decide +kernel
theorem tested64072 : Done 64072 64073 := one at64072
theorem at64073 : job kept 64073 = true := by decide +kernel
theorem tested64073 : Done 64073 64074 := one at64073
theorem at64074 : job kept 64074 = true := by decide +kernel
theorem tested64074 : Done 64074 64075 := one at64074
theorem at64075 : batch kept 64075 2 = true := by decide +kernel
theorem tested64075 : Done 64075 64077 := lane at64075
theorem at64077 : job kept 64077 = true := by decide +kernel
theorem tested64077 : Done 64077 64078 := one at64077
theorem at64078 : batch kept 64078 2 = true := by decide +kernel
theorem tested64078 : Done 64078 64080 := lane at64078
theorem at64080 : job kept 64080 = true := by decide +kernel
theorem tested64080 : Done 64080 64081 := one at64080
theorem at64081p0 : part 64081 0 = true := by decide +kernel
theorem at64081p1 : part 64081 1 = true := by decide +kernel
theorem at64081p2 : part 64081 2 = true := by decide +kernel
theorem at64081p3 : part 64081 3 = true := by decide +kernel
theorem tested64081 : Done 64081 64082 := one (join at64081p0 at64081p1 at64081p2 at64081p3)
theorem at64082 : batch kept 64082 2 = true := by decide +kernel
theorem tested64082 : Done 64082 64084 := lane at64082
theorem at64084p0 : part 64084 0 = true := by decide +kernel
theorem at64084p1 : part 64084 1 = true := by decide +kernel
theorem at64084p2 : part 64084 2 = true := by decide +kernel
theorem at64084p3 : part 64084 3 = true := by decide +kernel
theorem tested64084 : Done 64084 64085 := one (join at64084p0 at64084p1 at64084p2 at64084p3)
theorem at64085 : job kept 64085 = true := by decide +kernel
theorem tested64085 : Done 64085 64086 := one at64085
theorem at64086 : job kept 64086 = true := by decide +kernel
theorem tested64086 : Done 64086 64087 := one at64086
theorem at64087 : batch kept 64087 2 = true := by decide +kernel
theorem tested64087 : Done 64087 64089 := lane at64087
theorem at64089 : job kept 64089 = true := by decide +kernel
theorem tested64089 : Done 64089 64090 := one at64089
theorem at64090 : job kept 64090 = true := by decide +kernel
theorem tested64090 : Done 64090 64091 := one at64090
theorem at64091 : batch kept 64091 2 = true := by decide +kernel
theorem tested64091 : Done 64091 64093 := lane at64091
theorem at64093 : job kept 64093 = true := by decide +kernel
theorem tested64093 : Done 64093 64094 := one at64093
theorem at64094 : batch kept 64094 2 = true := by decide +kernel
theorem tested64094 : Done 64094 64096 := lane at64094
theorem at64096p0 : part 64096 0 = true := by decide +kernel
theorem at64096p1 : part 64096 1 = true := by decide +kernel
theorem at64096p2 : part 64096 2 = true := by decide +kernel
theorem at64096p3 : part 64096 3 = true := by decide +kernel
theorem tested64096 : Done 64096 64097 := one (join at64096p0 at64096p1 at64096p2 at64096p3)
theorem at64097 : batch kept 64097 2 = true := by decide +kernel
theorem tested64097 : Done 64097 64099 := lane at64097
theorem at64099 : job kept 64099 = true := by decide +kernel
theorem tested64099 : Done 64099 64100 := one at64099
theorem at64100 : job kept 64100 = true := by decide +kernel
theorem tested64100 : Done 64100 64101 := one at64100
theorem at64101 : job kept 64101 = true := by decide +kernel
theorem tested64101 : Done 64101 64102 := one at64101
theorem at64102 : batch kept 64102 2 = true := by decide +kernel
theorem tested64102 : Done 64102 64104 := lane at64102
theorem at64104 : job kept 64104 = true := by decide +kernel
theorem tested64104 : Done 64104 64105 := one at64104
theorem at64105p0 : part 64105 0 = true := by decide +kernel
theorem at64105p1 : part 64105 1 = true := by decide +kernel
theorem at64105p2 : part 64105 2 = true := by decide +kernel
theorem at64105p3 : part 64105 3 = true := by decide +kernel
theorem tested64105 : Done 64105 64106 := one (join at64105p0 at64105p1 at64105p2 at64105p3)
theorem at64106 : batch kept 64106 2 = true := by decide +kernel
theorem tested64106 : Done 64106 64108 := lane at64106
theorem at64108 : job kept 64108 = true := by decide +kernel
theorem tested64108 : Done 64108 64109 := one at64108
theorem at64109 : batch kept 64109 2 = true := by decide +kernel
theorem tested64109 : Done 64109 64111 := lane at64109
theorem at64111 : job kept 64111 = true := by decide +kernel
theorem tested64111 : Done 64111 64112 := one at64111
theorem at64112 : job kept 64112 = true := by decide +kernel
theorem tested64112 : Done 64112 64113 := one at64112
theorem at64113 : job kept 64113 = true := by decide +kernel
theorem tested64113 : Done 64113 64114 := one at64113
theorem at64114p0 : part 64114 0 = true := by decide +kernel
theorem at64114p1 : part 64114 1 = true := by decide +kernel
theorem at64114p2 : part 64114 2 = true := by decide +kernel
theorem at64114p3 : part 64114 3 = true := by decide +kernel
theorem tested64114 : Done 64114 64115 := one (join at64114p0 at64114p1 at64114p2 at64114p3)
theorem at64115 : job kept 64115 = true := by decide +kernel
theorem tested64115 : Done 64115 64116 := one at64115
theorem at64116 : job kept 64116 = true := by decide +kernel
theorem tested64116 : Done 64116 64117 := one at64116
theorem at64117 : batch kept 64117 2 = true := by decide +kernel
theorem tested64117 : Done 64117 64119 := lane at64117
theorem at64119 : job kept 64119 = true := by decide +kernel
theorem tested64119 : Done 64119 64120 := one at64119
theorem at64120 : job kept 64120 = true := by decide +kernel
theorem tested64120 : Done 64120 64121 := one at64120
theorem at64121 : job kept 64121 = true := by decide +kernel
theorem tested64121 : Done 64121 64122 := one at64121
theorem at64122 : job kept 64122 = true := by decide +kernel
theorem tested64122 : Done 64122 64123 := one at64122
theorem at64123 : batch kept 64123 2 = true := by decide +kernel
theorem tested64123 : Done 64123 64125 := lane at64123
theorem at64125 : job kept 64125 = true := by decide +kernel
theorem tested64125 : Done 64125 64126 := one at64125
theorem at64126p0 : part 64126 0 = true := by decide +kernel
theorem at64126p1 : part 64126 1 = true := by decide +kernel
theorem at64126p2 : part 64126 2 = true := by decide +kernel
theorem at64126p3 : part 64126 3 = true := by decide +kernel
theorem tested64126 : Done 64126 64127 := one (join at64126p0 at64126p1 at64126p2 at64126p3)
theorem at64127 : batch kept 64127 2 = true := by decide +kernel
theorem tested64127 : Done 64127 64129 := lane at64127
theorem at64129p0 : part 64129 0 = true := by decide +kernel
theorem at64129p1 : part 64129 1 = true := by decide +kernel
theorem at64129p2 : part 64129 2 = true := by decide +kernel
theorem at64129p3 : part 64129 3 = true := by decide +kernel
theorem tested64129 : Done 64129 64130 := one (join at64129p0 at64129p1 at64129p2 at64129p3)
theorem at64130 : batch kept 64130 2 = true := by decide +kernel
theorem tested64130 : Done 64130 64132 := lane at64130
theorem at64132 : job kept 64132 = true := by decide +kernel
theorem tested64132 : Done 64132 64133 := one at64132
theorem at64133 : batch kept 64133 2 = true := by decide +kernel
theorem tested64133 : Done 64133 64135 := lane at64133
theorem at64135 : job kept 64135 = true := by decide +kernel
theorem tested64135 : Done 64135 64136 := one at64135
theorem at64136 : job kept 64136 = true := by decide +kernel
theorem tested64136 : Done 64136 64137 := one at64136
theorem at64137 : job kept 64137 = true := by decide +kernel
theorem tested64137 : Done 64137 64138 := one at64137
theorem at64138 : batch kept 64138 2 = true := by decide +kernel
theorem tested64138 : Done 64138 64140 := lane at64138
theorem at64140 : job kept 64140 = true := by decide +kernel
theorem tested64140 : Done 64140 64141 := one at64140
theorem at64141 : batch kept 64141 2 = true := by decide +kernel
theorem tested64141 : Done 64141 64143 := lane at64141
theorem at64143 : job kept 64143 = true := by decide +kernel
theorem tested64143 : Done 64143 64144 := one at64143
theorem at64144p0 : part 64144 0 = true := by decide +kernel
theorem at64144p1 : part 64144 1 = true := by decide +kernel
theorem at64144p2 : part 64144 2 = true := by decide +kernel
theorem at64144p3 : part 64144 3 = true := by decide +kernel
theorem tested64144 : Done 64144 64145 := one (join at64144p0 at64144p1 at64144p2 at64144p3)
theorem at64145 : job kept 64145 = true := by decide +kernel
theorem tested64145 : Done 64145 64146 := one at64145
theorem at64146 : job kept 64146 = true := by decide +kernel
theorem tested64146 : Done 64146 64147 := one at64146
theorem at64147 : batch kept 64147 2 = true := by decide +kernel
theorem tested64147 : Done 64147 64149 := lane at64147
theorem at64149 : job kept 64149 = true := by decide +kernel
theorem tested64149 : Done 64149 64150 := one at64149
theorem at64150 : job kept 64150 = true := by decide +kernel
theorem tested64150 : Done 64150 64151 := one at64150
theorem at64151 : batch kept 64151 2 = true := by decide +kernel
theorem tested64151 : Done 64151 64153 := lane at64151
theorem at64153 : job kept 64153 = true := by decide +kernel
theorem tested64153 : Done 64153 64154 := one at64153
theorem at64154 : batch kept 64154 2 = true := by decide +kernel
theorem tested64154 : Done 64154 64156 := lane at64154
theorem at64156p0 : part 64156 0 = true := by decide +kernel
theorem at64156p1 : part 64156 1 = true := by decide +kernel
theorem at64156p2 : part 64156 2 = true := by decide +kernel
theorem at64156p3 : part 64156 3 = true := by decide +kernel
theorem tested64156 : Done 64156 64157 := one (join at64156p0 at64156p1 at64156p2 at64156p3)
theorem at64157 : batch kept 64157 2 = true := by decide +kernel
theorem tested64157 : Done 64157 64159 := lane at64157
theorem at64159 : job kept 64159 = true := by decide +kernel
theorem tested64159 : Done 64159 64160 := one at64159
theorem at64160 : job kept 64160 = true := by decide +kernel
theorem tested64160 : Done 64160 64161 := one at64160
theorem at64161p0 : part 64161 0 = true := by decide +kernel
theorem at64161p1 : part 64161 1 = true := by decide +kernel
theorem at64161p2 : part 64161 2 = true := by decide +kernel
theorem at64161p3 : part 64161 3 = true := by decide +kernel
theorem tested64161 : Done 64161 64162 := one (join at64161p0 at64161p1 at64161p2 at64161p3)
theorem at64162 : batch kept 64162 2 = true := by decide +kernel
theorem tested64162 : Done 64162 64164 := lane at64162
theorem at64164p0 : part 64164 0 = true := by decide +kernel
theorem at64164p1 : part 64164 1 = true := by decide +kernel
theorem at64164p2 : part 64164 2 = true := by decide +kernel
theorem at64164p3 : part 64164 3 = true := by decide +kernel
theorem tested64164 : Done 64164 64165 := one (join at64164p0 at64164p1 at64164p2 at64164p3)
theorem at64165 : batch kept 64165 2 = true := by decide +kernel
theorem tested64165 : Done 64165 64167 := lane at64165
theorem at64167 : job kept 64167 = true := by decide +kernel
theorem tested64167 : Done 64167 64168 := one at64167
theorem at64168 : job kept 64168 = true := by decide +kernel
theorem tested64168 : Done 64168 64169 := one at64168
theorem at64169 : job kept 64169 = true := by decide +kernel
theorem tested64169 : Done 64169 64170 := one at64169
theorem at64170 : job kept 64170 = true := by decide +kernel
theorem tested64170 : Done 64170 64171 := one at64170
theorem at64171 : job kept 64171 = true := by decide +kernel
theorem tested64171 : Done 64171 64172 := one at64171
theorem at64172 : batch kept 64172 2 = true := by decide +kernel
theorem tested64172 : Done 64172 64174 := lane at64172
theorem at64174 : job kept 64174 = true := by decide +kernel
theorem tested64174 : Done 64174 64175 := one at64174
theorem at64175 : job kept 64175 = true := by decide +kernel
theorem tested64175 : Done 64175 64176 := one at64175
theorem at64176 : job kept 64176 = true := by decide +kernel
theorem tested64176 : Done 64176 64177 := one at64176
theorem at64177p0 : part 64177 0 = true := by decide +kernel
theorem at64177p1 : part 64177 1 = true := by decide +kernel
theorem at64177p2 : part 64177 2 = true := by decide +kernel
theorem at64177p3 : part 64177 3 = true := by decide +kernel
theorem tested64177 : Done 64177 64178 := one (join at64177p0 at64177p1 at64177p2 at64177p3)
theorem at64178 : batch kept 64178 2 = true := by decide +kernel
theorem tested64178 : Done 64178 64180 := lane at64178
theorem at64180 : job kept 64180 = true := by decide +kernel
theorem tested64180 : Done 64180 64181 := one at64180
theorem at64181 : batch kept 64181 2 = true := by decide +kernel
theorem tested64181 : Done 64181 64183 := lane at64181
theorem at64183 : batch kept 64183 2 = true := by decide +kernel
theorem tested64183 : Done 64183 64185 := lane at64183
theorem at64185p0 : part 64185 0 = true := by decide +kernel
theorem at64185p1 : part 64185 1 = true := by decide +kernel
theorem at64185p2 : part 64185 2 = true := by decide +kernel
theorem at64185p3 : part 64185 3 = true := by decide +kernel
theorem tested64185 : Done 64185 64186 := one (join at64185p0 at64185p1 at64185p2 at64185p3)
theorem at64186 : job kept 64186 = true := by decide +kernel
theorem tested64186 : Done 64186 64187 := one at64186
theorem at64187 : batch kept 64187 2 = true := by decide +kernel
theorem tested64187 : Done 64187 64189 := lane at64187
theorem at64189 : job kept 64189 = true := by decide +kernel
theorem tested64189 : Done 64189 64190 := one at64189
theorem at64190 : batch kept 64190 2 = true := by decide +kernel
theorem tested64190 : Done 64190 64192 := lane at64190
theorem at64192 : job kept 64192 = true := by decide +kernel
theorem tested64192 : Done 64192 64193 := one at64192
theorem at64193 : job kept 64193 = true := by decide +kernel
theorem tested64193 : Done 64193 64194 := one at64193
theorem at64194 : job kept 64194 = true := by decide +kernel
theorem tested64194 : Done 64194 64195 := one at64194
theorem at64195 : job kept 64195 = true := by decide +kernel
theorem tested64195 : Done 64195 64196 := one at64195
theorem at64196 : batch kept 64196 2 = true := by decide +kernel
theorem tested64196 : Done 64196 64198 := lane at64196
theorem at64198 : job kept 64198 = true := by decide +kernel
theorem tested64198 : Done 64198 64199 := one at64198
theorem at64199 : job kept 64199 = true := by decide +kernel
theorem tested64199 : Done 64199 64200 := one at64199
theorem at64200 : job kept 64200 = true := by decide +kernel
theorem tested64200 : Done 64200 64201 := one at64200
theorem at64201p0 : part 64201 0 = true := by decide +kernel
theorem at64201p1 : part 64201 1 = true := by decide +kernel
theorem at64201p2 : part 64201 2 = true := by decide +kernel
theorem at64201p3 : part 64201 3 = true := by decide +kernel
theorem tested64201 : Done 64201 64202 := one (join at64201p0 at64201p1 at64201p2 at64201p3)
theorem at64202 : batch kept 64202 2 = true := by decide +kernel
theorem tested64202 : Done 64202 64204 := lane at64202
theorem at64204p0 : part 64204 0 = true := by decide +kernel
theorem at64204p1 : part 64204 1 = true := by decide +kernel
theorem at64204p2 : part 64204 2 = true := by decide +kernel
theorem at64204p3 : part 64204 3 = true := by decide +kernel
theorem tested64204 : Done 64204 64205 := one (join at64204p0 at64204p1 at64204p2 at64204p3)
theorem at64205 : job kept 64205 = true := by decide +kernel
theorem tested64205 : Done 64205 64206 := one at64205
theorem at64206 : job kept 64206 = true := by decide +kernel
theorem tested64206 : Done 64206 64207 := one at64206
theorem at64207 : batch kept 64207 2 = true := by decide +kernel
theorem tested64207 : Done 64207 64209 := lane at64207
theorem at64209 : job kept 64209 = true := by decide +kernel
theorem tested64209 : Done 64209 64210 := one at64209
theorem at64210 : job kept 64210 = true := by decide +kernel
theorem tested64210 : Done 64210 64211 := one at64210
theorem at64211 : job kept 64211 = true := by decide +kernel
theorem tested64211 : Done 64211 64212 := one at64211
theorem at64212 : job kept 64212 = true := by decide +kernel
theorem tested64212 : Done 64212 64213 := one at64212
theorem at64213 : batch kept 64213 2 = true := by decide +kernel
theorem tested64213 : Done 64213 64215 := lane at64213
theorem at64215 : job kept 64215 = true := by decide +kernel
theorem tested64215 : Done 64215 64216 := one at64215
theorem at64216p0 : part 64216 0 = true := by decide +kernel
theorem at64216p1 : part 64216 1 = true := by decide +kernel
theorem at64216p2 : part 64216 2 = true := by decide +kernel
theorem at64216p3 : part 64216 3 = true := by decide +kernel
theorem tested64216 : Done 64216 64217 := one (join at64216p0 at64216p1 at64216p2 at64216p3)
theorem at64217 : batch kept 64217 2 = true := by decide +kernel
theorem tested64217 : Done 64217 64219 := lane at64217
theorem at64219 : job kept 64219 = true := by decide +kernel
theorem tested64219 : Done 64219 64220 := one at64219
theorem at64220 : batch kept 64220 2 = true := by decide +kernel
theorem tested64220 : Done 64220 64222 := lane at64220
theorem at64222 : batch kept 64222 2 = true := by decide +kernel
theorem tested64222 : Done 64222 64224 := lane at64222
theorem at64224 : job kept 64224 = true := by decide +kernel
theorem tested64224 : Done 64224 64225 := one at64224
theorem at64225p0 : part 64225 0 = true := by decide +kernel
theorem at64225p1 : part 64225 1 = true := by decide +kernel
theorem at64225p2 : part 64225 2 = true := by decide +kernel
theorem at64225p3 : part 64225 3 = true := by decide +kernel
theorem tested64225 : Done 64225 64226 := one (join at64225p0 at64225p1 at64225p2 at64225p3)
theorem at64226 : batch kept 64226 2 = true := by decide +kernel
theorem tested64226 : Done 64226 64228 := lane at64226
theorem at64228 : job kept 64228 = true := by decide +kernel
theorem tested64228 : Done 64228 64229 := one at64228
theorem at64229 : batch kept 64229 2 = true := by decide +kernel
theorem tested64229 : Done 64229 64231 := lane at64229
theorem at64231 : job kept 64231 = true := by decide +kernel
theorem tested64231 : Done 64231 64232 := one at64231
theorem at64232 : job kept 64232 = true := by decide +kernel
theorem tested64232 : Done 64232 64233 := one at64232
theorem at64233 : job kept 64233 = true := by decide +kernel
theorem tested64233 : Done 64233 64234 := one at64233
theorem at64234p0 : part 64234 0 = true := by decide +kernel
theorem at64234p1 : part 64234 1 = true := by decide +kernel
theorem at64234p2 : part 64234 2 = true := by decide +kernel
theorem at64234p3 : part 64234 3 = true := by decide +kernel
theorem tested64234 : Done 64234 64235 := one (join at64234p0 at64234p1 at64234p2 at64234p3)
theorem at64235 : job kept 64235 = true := by decide +kernel
theorem tested64235 : Done 64235 64236 := one at64235
theorem at64236 : job kept 64236 = true := by decide +kernel
theorem tested64236 : Done 64236 64237 := one at64236
theorem at64237 : batch kept 64237 2 = true := by decide +kernel
theorem tested64237 : Done 64237 64239 := lane at64237
theorem at64239 : job kept 64239 = true := by decide +kernel
theorem tested64239 : Done 64239 64240 := one at64239
theorem at64240p0 : part 64240 0 = true := by decide +kernel
theorem at64240p1 : part 64240 1 = true := by decide +kernel
theorem at64240p2 : part 64240 2 = true := by decide +kernel
theorem at64240p3 : part 64240 3 = true := by decide +kernel
theorem tested64240 : Done 64240 64241 := one (join at64240p0 at64240p1 at64240p2 at64240p3)
theorem at64241 : job kept 64241 = true := by decide +kernel
theorem tested64241 : Done 64241 64242 := one at64241
theorem at64242 : batch kept 64242 2 = true := by decide +kernel
theorem tested64242 : Done 64242 64244 := lane at64242
theorem at64244 : batch kept 64244 2 = true := by decide +kernel
theorem tested64244 : Done 64244 64246 := lane at64244
theorem at64246 : job kept 64246 = true := by decide +kernel
theorem tested64246 : Done 64246 64247 := one at64246
theorem at64247 : job kept 64247 = true := by decide +kernel
theorem tested64247 : Done 64247 64248 := one at64247
theorem at64248 : job kept 64248 = true := by decide +kernel
theorem tested64248 : Done 64248 64249 := one at64248
theorem at64249p0 : part 64249 0 = true := by decide +kernel
theorem at64249p1 : part 64249 1 = true := by decide +kernel
theorem at64249p2 : part 64249 2 = true := by decide +kernel
theorem at64249p3 : part 64249 3 = true := by decide +kernel
theorem tested64249 : Done 64249 64250 := one (join at64249p0 at64249p1 at64249p2 at64249p3)
theorem at64250 : batch kept 64250 2 = true := by decide +kernel
theorem tested64250 : Done 64250 64252 := lane at64250
theorem at64252 : job kept 64252 = true := by decide +kernel
theorem tested64252 : Done 64252 64253 := one at64252
theorem at64253 : job kept 64253 = true := by decide +kernel
theorem tested64253 : Done 64253 64254 := one at64253
theorem at64254 : job kept 64254 = true := by decide +kernel
theorem tested64254 : Done 64254 64255 := one at64254
theorem at64255 : job kept 64255 = true := by decide +kernel
theorem tested64255 : Done 64255 64256 := one at64255
theorem at64256 : job kept 64256 = true := by decide +kernel
theorem tested64256 : Done 64256 64257 := one at64256
theorem at64257 : job kept 64257 = true := by decide +kernel
theorem tested64257 : Done 64257 64258 := one at64257
theorem at64258 : batch kept 64258 2 = true := by decide +kernel
theorem tested64258 : Done 64258 64260 := lane at64258
theorem at64260 : job kept 64260 = true := by decide +kernel
theorem tested64260 : Done 64260 64261 := one at64260
theorem at64261 : job kept 64261 = true := by decide +kernel
theorem tested64261 : Done 64261 64262 := one at64261
theorem at64262 : batch kept 64262 2 = true := by decide +kernel
theorem tested64262 : Done 64262 64264 := lane at64262
theorem at64264p0 : part 64264 0 = true := by decide +kernel
theorem at64264p1 : part 64264 1 = true := by decide +kernel
theorem at64264p2 : part 64264 2 = true := by decide +kernel
theorem at64264p3 : part 64264 3 = true := by decide +kernel
theorem tested64264 : Done 64264 64265 := one (join at64264p0 at64264p1 at64264p2 at64264p3)
theorem at64265 : job kept 64265 = true := by decide +kernel
theorem tested64265 : Done 64265 64266 := one at64265
theorem at64266 : job kept 64266 = true := by decide +kernel
theorem tested64266 : Done 64266 64267 := one at64266
theorem at64267 : batch kept 64267 2 = true := by decide +kernel
theorem tested64267 : Done 64267 64269 := lane at64267
theorem at64269 : job kept 64269 = true := by decide +kernel
theorem tested64269 : Done 64269 64270 := one at64269
theorem at64270 : job kept 64270 = true := by decide +kernel
theorem tested64270 : Done 64270 64271 := one at64270
theorem at64271 : batch kept 64271 2 = true := by decide +kernel
theorem tested64271 : Done 64271 64273 := lane at64271
theorem at64273p0 : part 64273 0 = true := by decide +kernel
theorem at64273p1 : part 64273 1 = true := by decide +kernel
theorem at64273p2 : part 64273 2 = true := by decide +kernel
theorem at64273p3 : part 64273 3 = true := by decide +kernel
theorem tested64273 : Done 64273 64274 := one (join at64273p0 at64273p1 at64273p2 at64273p3)
theorem at64274 : batch kept 64274 2 = true := by decide +kernel
theorem tested64274 : Done 64274 64276 := lane at64274
theorem at64276p0 : part 64276 0 = true := by decide +kernel
theorem at64276p1 : part 64276 1 = true := by decide +kernel
theorem at64276p2 : part 64276 2 = true := by decide +kernel
theorem at64276p3 : part 64276 3 = true := by decide +kernel
theorem tested64276 : Done 64276 64277 := one (join at64276p0 at64276p1 at64276p2 at64276p3)
theorem at64277 : batch kept 64277 2 = true := by decide +kernel
theorem tested64277 : Done 64277 64279 := lane at64277
theorem at64279 : job kept 64279 = true := by decide +kernel
theorem tested64279 : Done 64279 64280 := one at64279
theorem at64280 : job kept 64280 = true := by decide +kernel
theorem tested64280 : Done 64280 64281 := one at64280
theorem at64281 : job kept 64281 = true := by decide +kernel
theorem tested64281 : Done 64281 64282 := one at64281
theorem at64282 : job kept 64282 = true := by decide +kernel
theorem tested64282 : Done 64282 64283 := one at64282
theorem at64283 : job kept 64283 = true := by decide +kernel
theorem tested64283 : Done 64283 64284 := one at64283
theorem at64284 : job kept 64284 = true := by decide +kernel
theorem tested64284 : Done 64284 64285 := one at64284
theorem at64285 : batch kept 64285 2 = true := by decide +kernel
theorem tested64285 : Done 64285 64287 := lane at64285
theorem at64287 : job kept 64287 = true := by decide +kernel
theorem tested64287 : Done 64287 64288 := one at64287
theorem at64288 : job kept 64288 = true := by decide +kernel
theorem tested64288 : Done 64288 64289 := one at64288
theorem at64289 : job kept 64289 = true := by decide +kernel
theorem tested64289 : Done 64289 64290 := one at64289
theorem at64290 : job kept 64290 = true := by decide +kernel
theorem tested64290 : Done 64290 64291 := one at64290
theorem at64291 : batch kept 64291 2 = true := by decide +kernel
theorem tested64291 : Done 64291 64293 := lane at64291
theorem at64293 : job kept 64293 = true := by decide +kernel
theorem tested64293 : Done 64293 64294 := one at64293
theorem at64294p0 : part 64294 0 = true := by decide +kernel
theorem at64294p1 : part 64294 1 = true := by decide +kernel
theorem at64294p2 : part 64294 2 = true := by decide +kernel
theorem at64294p3 : part 64294 3 = true := by decide +kernel
theorem tested64294 : Done 64294 64295 := one (join at64294p0 at64294p1 at64294p2 at64294p3)
theorem at64295 : job kept 64295 = true := by decide +kernel
theorem tested64295 : Done 64295 64296 := one at64295
theorem at64296 : job kept 64296 = true := by decide +kernel
theorem tested64296 : Done 64296 64297 := one at64296
theorem at64297p0 : part 64297 0 = true := by decide +kernel
theorem at64297p1 : part 64297 1 = true := by decide +kernel
theorem at64297p2 : part 64297 2 = true := by decide +kernel
theorem at64297p3 : part 64297 3 = true := by decide +kernel
theorem tested64297 : Done 64297 64298 := one (join at64297p0 at64297p1 at64297p2 at64297p3)
theorem at64298 : batch kept 64298 2 = true := by decide +kernel
theorem tested64298 : Done 64298 64300 := lane at64298
theorem at64300 : job kept 64300 = true := by decide +kernel
theorem tested64300 : Done 64300 64301 := one at64300
theorem at64301 : batch kept 64301 2 = true := by decide +kernel
theorem tested64301 : Done 64301 64303 := lane at64301
theorem at64303 : job kept 64303 = true := by decide +kernel
theorem tested64303 : Done 64303 64304 := one at64303
theorem at64304 : job kept 64304 = true := by decide +kernel
theorem tested64304 : Done 64304 64305 := one at64304
theorem at64305 : job kept 64305 = true := by decide +kernel
theorem tested64305 : Done 64305 64306 := one at64305
theorem at64306 : job kept 64306 = true := by decide +kernel
theorem tested64306 : Done 64306 64307 := one at64306
theorem at64307 : job kept 64307 = true := by decide +kernel
theorem tested64307 : Done 64307 64308 := one at64307
theorem at64308 : job kept 64308 = true := by decide +kernel
theorem tested64308 : Done 64308 64309 := one at64308
theorem at64309 : job kept 64309 = true := by decide +kernel
theorem tested64309 : Done 64309 64310 := one at64309
theorem at64310 : job kept 64310 = true := by decide +kernel
theorem tested64310 : Done 64310 64311 := one at64310
theorem at64311 : job kept 64311 = true := by decide +kernel
theorem tested64311 : Done 64311 64312 := one at64311
theorem at64312 : job kept 64312 = true := by decide +kernel
theorem tested64312 : Done 64312 64313 := one at64312
theorem at64313 : batch kept 64313 2 = true := by decide +kernel
theorem tested64313 : Done 64313 64315 := lane at64313
theorem at64315 : job kept 64315 = true := by decide +kernel
theorem tested64315 : Done 64315 64316 := one at64315
theorem at64316 : batch kept 64316 2 = true := by decide +kernel
theorem tested64316 : Done 64316 64318 := lane at64316
theorem at64318 : job kept 64318 = true := by decide +kernel
theorem tested64318 : Done 64318 64319 := one at64318
theorem at64319 : job kept 64319 = true := by decide +kernel
theorem tested64319 : Done 64319 64320 := one at64319
theorem at64320 : job kept 64320 = true := by decide +kernel
theorem tested64320 : Done 64320 64321 := one at64320
theorem at64321p0 : part 64321 0 = true := by decide +kernel
theorem at64321p1 : part 64321 1 = true := by decide +kernel
theorem at64321p2 : part 64321 2 = true := by decide +kernel
theorem at64321p3 : part 64321 3 = true := by decide +kernel
theorem tested64321 : Done 64321 64322 := one (join at64321p0 at64321p1 at64321p2 at64321p3)
theorem at64322 : batch kept 64322 2 = true := by decide +kernel
theorem tested64322 : Done 64322 64324 := lane at64322
theorem at64324p0 : part 64324 0 = true := by decide +kernel
theorem at64324p1 : part 64324 1 = true := by decide +kernel
theorem at64324p2 : part 64324 2 = true := by decide +kernel
theorem at64324p3 : part 64324 3 = true := by decide +kernel
theorem tested64324 : Done 64324 64325 := one (join at64324p0 at64324p1 at64324p2 at64324p3)
theorem at64325 : batch kept 64325 2 = true := by decide +kernel
theorem tested64325 : Done 64325 64327 := lane at64325
theorem at64327 : batch kept 64327 2 = true := by decide +kernel
theorem tested64327 : Done 64327 64329 := lane at64327
theorem at64329p0 : part 64329 0 = true := by decide +kernel
theorem at64329p1 : part 64329 1 = true := by decide +kernel
theorem at64329p2 : part 64329 2 = true := by decide +kernel
theorem at64329p3 : part 64329 3 = true := by decide +kernel
theorem tested64329 : Done 64329 64330 := one (join at64329p0 at64329p1 at64329p2 at64329p3)
theorem at64330 : job kept 64330 = true := by decide +kernel
theorem tested64330 : Done 64330 64331 := one at64330
theorem at64331 : job kept 64331 = true := by decide +kernel
theorem tested64331 : Done 64331 64332 := one at64331
theorem at64332 : job kept 64332 = true := by decide +kernel
theorem tested64332 : Done 64332 64333 := one at64332
theorem at64333 : batch kept 64333 3 = true := by decide +kernel
theorem tested64333 : Done 64333 64336 := lane at64333
theorem at64336p0 : part 64336 0 = true := by decide +kernel
theorem at64336p1 : part 64336 1 = true := by decide +kernel
theorem at64336p2 : part 64336 2 = true := by decide +kernel
theorem at64336p3 : part 64336 3 = true := by decide +kernel
theorem tested64336 : Done 64336 64337 := one (join at64336p0 at64336p1 at64336p2 at64336p3)

theorem page64058 : Done 64058 64337 :=
  (pair (pair (pair (pair (pair (pair (pair tested64058 (pair tested64059 tested64060)) (pair tested64061 (pair tested64063 tested64065))) (pair (pair tested64066 (pair tested64067 tested64069)) (pair (pair tested64070 tested64072) (pair tested64073 tested64074)))) (pair (pair (pair tested64075 (pair tested64077 tested64078)) (pair (pair tested64080 tested64081) (pair tested64082 tested64084))) (pair (pair tested64085 (pair tested64086 tested64087)) (pair (pair tested64089 tested64090) (pair tested64091 tested64093))))) (pair (pair (pair (pair tested64094 (pair tested64096 tested64097)) (pair tested64099 (pair tested64100 tested64101))) (pair (pair tested64102 (pair tested64104 tested64105)) (pair (pair tested64106 tested64108) (pair tested64109 tested64111)))) (pair (pair (pair tested64112 (pair tested64113 tested64114)) (pair (pair tested64115 tested64116) (pair tested64117 tested64119))) (pair (pair tested64120 (pair tested64121 tested64122)) (pair (pair tested64123 tested64125) (pair tested64126 tested64127)))))) (pair (pair (pair (pair (pair tested64129 (pair tested64130 tested64132)) (pair tested64133 (pair tested64135 tested64136))) (pair (pair tested64137 (pair tested64138 tested64140)) (pair (pair tested64141 tested64143) (pair tested64144 tested64145)))) (pair (pair (pair tested64146 (pair tested64147 tested64149)) (pair (pair tested64150 tested64151) (pair tested64153 tested64154))) (pair (pair tested64156 (pair tested64157 tested64159)) (pair (pair tested64160 tested64161) (pair tested64162 tested64164))))) (pair (pair (pair (pair tested64165 (pair tested64167 tested64168)) (pair tested64169 (pair tested64170 tested64171))) (pair (pair tested64172 (pair tested64174 tested64175)) (pair (pair tested64176 tested64177) (pair tested64178 tested64180)))) (pair (pair (pair tested64181 (pair tested64183 tested64185)) (pair (pair tested64186 tested64187) (pair tested64189 tested64190))) (pair (pair tested64192 (pair tested64193 tested64194)) (pair (pair tested64195 tested64196) (pair tested64198 tested64199))))))) (pair (pair (pair (pair (pair (pair tested64200 (pair tested64201 tested64202)) (pair tested64204 (pair tested64205 tested64206))) (pair (pair tested64207 (pair tested64209 tested64210)) (pair (pair tested64211 tested64212) (pair tested64213 tested64215)))) (pair (pair (pair tested64216 (pair tested64217 tested64219)) (pair (pair tested64220 tested64222) (pair tested64224 tested64225))) (pair (pair tested64226 (pair tested64228 tested64229)) (pair (pair tested64231 tested64232) (pair tested64233 tested64234))))) (pair (pair (pair (pair tested64235 (pair tested64236 tested64237)) (pair tested64239 (pair tested64240 tested64241))) (pair (pair tested64242 (pair tested64244 tested64246)) (pair (pair tested64247 tested64248) (pair tested64249 tested64250)))) (pair (pair (pair tested64252 (pair tested64253 tested64254)) (pair (pair tested64255 tested64256) (pair tested64257 tested64258))) (pair (pair tested64260 (pair tested64261 tested64262)) (pair (pair tested64264 tested64265) (pair tested64266 tested64267)))))) (pair (pair (pair (pair (pair tested64269 (pair tested64270 tested64271)) (pair tested64273 (pair tested64274 tested64276))) (pair (pair tested64277 (pair tested64279 tested64280)) (pair (pair tested64281 tested64282) (pair tested64283 tested64284)))) (pair (pair (pair tested64285 (pair tested64287 tested64288)) (pair (pair tested64289 tested64290) (pair tested64291 tested64293))) (pair (pair tested64294 (pair tested64295 tested64296)) (pair (pair tested64297 tested64298) (pair tested64300 tested64301))))) (pair (pair (pair (pair tested64303 (pair tested64304 tested64305)) (pair tested64306 (pair tested64307 tested64308))) (pair (pair tested64309 (pair tested64310 tested64311)) (pair (pair tested64312 tested64313) (pair tested64315 tested64316)))) (pair (pair (pair tested64318 (pair tested64319 tested64320)) (pair (pair tested64321 tested64322) (pair tested64324 tested64325))) (pair (pair tested64327 (pair tested64329 tested64330)) (pair (pair tested64331 tested64332) (pair tested64333 tested64336))))))))

end A366724.Junco
#print axioms A366724.Junco.page64058
