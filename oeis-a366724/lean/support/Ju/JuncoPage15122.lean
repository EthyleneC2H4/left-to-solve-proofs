import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at15122 : batch kept 15122 2 = true := by decide +kernel
theorem tested15122 : Done 15122 15124 := lane at15122
theorem at15124p0 : part 15124 0 = true := by decide +kernel
theorem at15124p1 : part 15124 1 = true := by decide +kernel
theorem at15124p2 : part 15124 2 = true := by decide +kernel
theorem at15124p3 : part 15124 3 = true := by decide +kernel
theorem tested15124 : Done 15124 15125 := one (join at15124p0 at15124p1 at15124p2 at15124p3)
theorem at15125 : job kept 15125 = true := by decide +kernel
theorem tested15125 : Done 15125 15126 := one at15125
theorem at15126p0 : part 15126 0 = true := by decide +kernel
theorem at15126p1 : part 15126 1 = true := by decide +kernel
theorem at15126p2 : part 15126 2 = true := by decide +kernel
theorem at15126p3 : part 15126 3 = true := by decide +kernel
theorem tested15126 : Done 15126 15127 := one (join at15126p0 at15126p1 at15126p2 at15126p3)
theorem at15127 : job kept 15127 = true := by decide +kernel
theorem tested15127 : Done 15127 15128 := one at15127
theorem at15128 : job kept 15128 = true := by decide +kernel
theorem tested15128 : Done 15128 15129 := one at15128
theorem at15129p0 : part 15129 0 = true := by decide +kernel
theorem at15129p1 : part 15129 1 = true := by decide +kernel
theorem at15129p2 : part 15129 2 = true := by decide +kernel
theorem at15129p3 : part 15129 3 = true := by decide +kernel
theorem tested15129 : Done 15129 15130 := one (join at15129p0 at15129p1 at15129p2 at15129p3)
theorem at15130 : job kept 15130 = true := by decide +kernel
theorem tested15130 : Done 15130 15131 := one at15130
theorem at15131 : job kept 15131 = true := by decide +kernel
theorem tested15131 : Done 15131 15132 := one at15131
theorem at15132 : job kept 15132 = true := by decide +kernel
theorem tested15132 : Done 15132 15133 := one at15132
theorem at15133 : job kept 15133 = true := by decide +kernel
theorem tested15133 : Done 15133 15134 := one at15133
theorem at15134 : job kept 15134 = true := by decide +kernel
theorem tested15134 : Done 15134 15135 := one at15134
theorem at15135 : job kept 15135 = true := by decide +kernel
theorem tested15135 : Done 15135 15136 := one at15135
theorem at15136p0 : part 15136 0 = true := by decide +kernel
theorem at15136p1 : part 15136 1 = true := by decide +kernel
theorem at15136p2 : part 15136 2 = true := by decide +kernel
theorem at15136p3 : part 15136 3 = true := by decide +kernel
theorem tested15136 : Done 15136 15137 := one (join at15136p0 at15136p1 at15136p2 at15136p3)
theorem at15137 : job kept 15137 = true := by decide +kernel
theorem tested15137 : Done 15137 15138 := one at15137
theorem at15138 : job kept 15138 = true := by decide +kernel
theorem tested15138 : Done 15138 15139 := one at15138
theorem at15139 : job kept 15139 = true := by decide +kernel
theorem tested15139 : Done 15139 15140 := one at15139
theorem at15140 : job kept 15140 = true := by decide +kernel
theorem tested15140 : Done 15140 15141 := one at15140
theorem at15141 : job kept 15141 = true := by decide +kernel
theorem tested15141 : Done 15141 15142 := one at15141
theorem at15142 : job kept 15142 = true := by decide +kernel
theorem tested15142 : Done 15142 15143 := one at15142
theorem at15143 : job kept 15143 = true := by decide +kernel
theorem tested15143 : Done 15143 15144 := one at15143
theorem at15144p0 : part 15144 0 = true := by decide +kernel
theorem at15144p1 : part 15144 1 = true := by decide +kernel
theorem at15144p2 : part 15144 2 = true := by decide +kernel
theorem at15144p3 : part 15144 3 = true := by decide +kernel
theorem tested15144 : Done 15144 15145 := one (join at15144p0 at15144p1 at15144p2 at15144p3)
theorem at15145p0 : part 15145 0 = true := by decide +kernel
theorem at15145p1 : part 15145 1 = true := by decide +kernel
theorem at15145p2 : part 15145 2 = true := by decide +kernel
theorem at15145p3 : part 15145 3 = true := by decide +kernel
theorem tested15145 : Done 15145 15146 := one (join at15145p0 at15145p1 at15145p2 at15145p3)
theorem at15146 : batch kept 15146 2 = true := by decide +kernel
theorem tested15146 : Done 15146 15148 := lane at15146
theorem at15148 : job kept 15148 = true := by decide +kernel
theorem tested15148 : Done 15148 15149 := one at15148
theorem at15149 : job kept 15149 = true := by decide +kernel
theorem tested15149 : Done 15149 15150 := one at15149
theorem at15150 : job kept 15150 = true := by decide +kernel
theorem tested15150 : Done 15150 15151 := one at15150
theorem at15151 : job kept 15151 = true := by decide +kernel
theorem tested15151 : Done 15151 15152 := one at15151
theorem at15152 : job kept 15152 = true := by decide +kernel
theorem tested15152 : Done 15152 15153 := one at15152
theorem at15153 : job kept 15153 = true := by decide +kernel
theorem tested15153 : Done 15153 15154 := one at15153
theorem at15154p0 : part 15154 0 = true := by decide +kernel
theorem at15154p1 : part 15154 1 = true := by decide +kernel
theorem at15154p2 : part 15154 2 = true := by decide +kernel
theorem at15154p3 : part 15154 3 = true := by decide +kernel
theorem tested15154 : Done 15154 15155 := one (join at15154p0 at15154p1 at15154p2 at15154p3)
theorem at15155 : job kept 15155 = true := by decide +kernel
theorem tested15155 : Done 15155 15156 := one at15155
theorem at15156p0 : part 15156 0 = true := by decide +kernel
theorem at15156p1 : part 15156 1 = true := by decide +kernel
theorem at15156p2 : part 15156 2 = true := by decide +kernel
theorem at15156p3 : part 15156 3 = true := by decide +kernel
theorem tested15156 : Done 15156 15157 := one (join at15156p0 at15156p1 at15156p2 at15156p3)
theorem at15157 : job kept 15157 = true := by decide +kernel
theorem tested15157 : Done 15157 15158 := one at15157
theorem at15158 : batch kept 15158 2 = true := by decide +kernel
theorem tested15158 : Done 15158 15160 := lane at15158
theorem at15160p0 : part 15160 0 = true := by decide +kernel
theorem at15160p1 : part 15160 1 = true := by decide +kernel
theorem at15160p2 : part 15160 2 = true := by decide +kernel
theorem at15160p3 : part 15160 3 = true := by decide +kernel
theorem tested15160 : Done 15160 15161 := one (join at15160p0 at15160p1 at15160p2 at15160p3)
theorem at15161 : job kept 15161 = true := by decide +kernel
theorem tested15161 : Done 15161 15162 := one at15161
theorem at15162 : job kept 15162 = true := by decide +kernel
theorem tested15162 : Done 15162 15163 := one at15162
theorem at15163 : job kept 15163 = true := by decide +kernel
theorem tested15163 : Done 15163 15164 := one at15163
theorem at15164 : job kept 15164 = true := by decide +kernel
theorem tested15164 : Done 15164 15165 := one at15164
theorem at15165 : job kept 15165 = true := by decide +kernel
theorem tested15165 : Done 15165 15166 := one at15165
theorem at15166p0 : part 15166 0 = true := by decide +kernel
theorem at15166p1 : part 15166 1 = true := by decide +kernel
theorem at15166p2 : part 15166 2 = true := by decide +kernel
theorem at15166p3 : part 15166 3 = true := by decide +kernel
theorem tested15166 : Done 15166 15167 := one (join at15166p0 at15166p1 at15166p2 at15166p3)
theorem at15167 : job kept 15167 = true := by decide +kernel
theorem tested15167 : Done 15167 15168 := one at15167
theorem at15168 : job kept 15168 = true := by decide +kernel
theorem tested15168 : Done 15168 15169 := one at15168
theorem at15169p0 : part 15169 0 = true := by decide +kernel
theorem at15169p1 : part 15169 1 = true := by decide +kernel
theorem at15169p2 : part 15169 2 = true := by decide +kernel
theorem at15169p3 : part 15169 3 = true := by decide +kernel
theorem tested15169 : Done 15169 15170 := one (join at15169p0 at15169p1 at15169p2 at15169p3)
theorem at15170 : job kept 15170 = true := by decide +kernel
theorem tested15170 : Done 15170 15171 := one at15170
theorem at15171 : job kept 15171 = true := by decide +kernel
theorem tested15171 : Done 15171 15172 := one at15171
theorem at15172p0 : part 15172 0 = true := by decide +kernel
theorem at15172p1 : part 15172 1 = true := by decide +kernel
theorem at15172p2 : part 15172 2 = true := by decide +kernel
theorem at15172p3 : part 15172 3 = true := by decide +kernel
theorem tested15172 : Done 15172 15173 := one (join at15172p0 at15172p1 at15172p2 at15172p3)
theorem at15173 : job kept 15173 = true := by decide +kernel
theorem tested15173 : Done 15173 15174 := one at15173
theorem at15174 : job kept 15174 = true := by decide +kernel
theorem tested15174 : Done 15174 15175 := one at15174
theorem at15175 : job kept 15175 = true := by decide +kernel
theorem tested15175 : Done 15175 15176 := one at15175
theorem at15176 : job kept 15176 = true := by decide +kernel
theorem tested15176 : Done 15176 15177 := one at15176
theorem at15177p0 : part 15177 0 = true := by decide +kernel
theorem at15177p1 : part 15177 1 = true := by decide +kernel
theorem at15177p2 : part 15177 2 = true := by decide +kernel
theorem at15177p3 : part 15177 3 = true := by decide +kernel
theorem tested15177 : Done 15177 15178 := one (join at15177p0 at15177p1 at15177p2 at15177p3)
theorem at15178 : job kept 15178 = true := by decide +kernel
theorem tested15178 : Done 15178 15179 := one at15178
theorem at15179 : job kept 15179 = true := by decide +kernel
theorem tested15179 : Done 15179 15180 := one at15179
theorem at15180 : job kept 15180 = true := by decide +kernel
theorem tested15180 : Done 15180 15181 := one at15180
theorem at15181 : job kept 15181 = true := by decide +kernel
theorem tested15181 : Done 15181 15182 := one at15181
theorem at15182 : batch kept 15182 2 = true := by decide +kernel
theorem tested15182 : Done 15182 15184 := lane at15182
theorem at15184p0 : part 15184 0 = true := by decide +kernel
theorem at15184p1 : part 15184 1 = true := by decide +kernel
theorem at15184p2 : part 15184 2 = true := by decide +kernel
theorem at15184p3 : part 15184 3 = true := by decide +kernel
theorem tested15184 : Done 15184 15185 := one (join at15184p0 at15184p1 at15184p2 at15184p3)
theorem at15185 : job kept 15185 = true := by decide +kernel
theorem tested15185 : Done 15185 15186 := one at15185
theorem at15186 : job kept 15186 = true := by decide +kernel
theorem tested15186 : Done 15186 15187 := one at15186
theorem at15187 : batch kept 15187 2 = true := by decide +kernel
theorem tested15187 : Done 15187 15189 := lane at15187
theorem at15189 : job kept 15189 = true := by decide +kernel
theorem tested15189 : Done 15189 15190 := one at15189
theorem at15190 : job kept 15190 = true := by decide +kernel
theorem tested15190 : Done 15190 15191 := one at15190
theorem at15191 : job kept 15191 = true := by decide +kernel
theorem tested15191 : Done 15191 15192 := one at15191
theorem at15192 : job kept 15192 = true := by decide +kernel
theorem tested15192 : Done 15192 15193 := one at15192
theorem at15193p0 : part 15193 0 = true := by decide +kernel
theorem at15193p1 : part 15193 1 = true := by decide +kernel
theorem at15193p2 : part 15193 2 = true := by decide +kernel
theorem at15193p3 : part 15193 3 = true := by decide +kernel
theorem tested15193 : Done 15193 15194 := one (join at15193p0 at15193p1 at15193p2 at15193p3)
theorem at15194 : batch kept 15194 2 = true := by decide +kernel
theorem tested15194 : Done 15194 15196 := lane at15194
theorem at15196p0 : part 15196 0 = true := by decide +kernel
theorem at15196p1 : part 15196 1 = true := by decide +kernel
theorem at15196p2 : part 15196 2 = true := by decide +kernel
theorem at15196p3 : part 15196 3 = true := by decide +kernel
theorem tested15196 : Done 15196 15197 := one (join at15196p0 at15196p1 at15196p2 at15196p3)
theorem at15197 : job kept 15197 = true := by decide +kernel
theorem tested15197 : Done 15197 15198 := one at15197
theorem at15198 : job kept 15198 = true := by decide +kernel
theorem tested15198 : Done 15198 15199 := one at15198
theorem at15199 : job kept 15199 = true := by decide +kernel
theorem tested15199 : Done 15199 15200 := one at15199
theorem at15200 : job kept 15200 = true := by decide +kernel
theorem tested15200 : Done 15200 15201 := one at15200
theorem at15201p0 : part 15201 0 = true := by decide +kernel
theorem at15201p1 : part 15201 1 = true := by decide +kernel
theorem at15201p2 : part 15201 2 = true := by decide +kernel
theorem at15201p3 : part 15201 3 = true := by decide +kernel
theorem tested15201 : Done 15201 15202 := one (join at15201p0 at15201p1 at15201p2 at15201p3)
theorem at15202 : job kept 15202 = true := by decide +kernel
theorem tested15202 : Done 15202 15203 := one at15202
theorem at15203 : job kept 15203 = true := by decide +kernel
theorem tested15203 : Done 15203 15204 := one at15203
theorem at15204p0 : part 15204 0 = true := by decide +kernel
theorem at15204p1 : part 15204 1 = true := by decide +kernel
theorem at15204p2 : part 15204 2 = true := by decide +kernel
theorem at15204p3 : part 15204 3 = true := by decide +kernel
theorem tested15204 : Done 15204 15205 := one (join at15204p0 at15204p1 at15204p2 at15204p3)
theorem at15205 : job kept 15205 = true := by decide +kernel
theorem tested15205 : Done 15205 15206 := one at15205
theorem at15206 : job kept 15206 = true := by decide +kernel
theorem tested15206 : Done 15206 15207 := one at15206
theorem at15207 : job kept 15207 = true := by decide +kernel
theorem tested15207 : Done 15207 15208 := one at15207
theorem at15208 : job kept 15208 = true := by decide +kernel
theorem tested15208 : Done 15208 15209 := one at15208
theorem at15209 : job kept 15209 = true := by decide +kernel
theorem tested15209 : Done 15209 15210 := one at15209
theorem at15210 : job kept 15210 = true := by decide +kernel
theorem tested15210 : Done 15210 15211 := one at15210
theorem at15211 : job kept 15211 = true := by decide +kernel
theorem tested15211 : Done 15211 15212 := one at15211
theorem at15212 : job kept 15212 = true := by decide +kernel
theorem tested15212 : Done 15212 15213 := one at15212
theorem at15213 : job kept 15213 = true := by decide +kernel
theorem tested15213 : Done 15213 15214 := one at15213
theorem at15214p0 : part 15214 0 = true := by decide +kernel
theorem at15214p1 : part 15214 1 = true := by decide +kernel
theorem at15214p2 : part 15214 2 = true := by decide +kernel
theorem at15214p3 : part 15214 3 = true := by decide +kernel
theorem tested15214 : Done 15214 15215 := one (join at15214p0 at15214p1 at15214p2 at15214p3)
theorem at15215 : job kept 15215 = true := by decide +kernel
theorem tested15215 : Done 15215 15216 := one at15215
theorem at15216p0 : part 15216 0 = true := by decide +kernel
theorem at15216p1 : part 15216 1 = true := by decide +kernel
theorem at15216p2 : part 15216 2 = true := by decide +kernel
theorem at15216p3 : part 15216 3 = true := by decide +kernel
theorem tested15216 : Done 15216 15217 := one (join at15216p0 at15216p1 at15216p2 at15216p3)
theorem at15217p0 : part 15217 0 = true := by decide +kernel
theorem at15217p1 : part 15217 1 = true := by decide +kernel
theorem at15217p2 : part 15217 2 = true := by decide +kernel
theorem at15217p3 : part 15217 3 = true := by decide +kernel
theorem tested15217 : Done 15217 15218 := one (join at15217p0 at15217p1 at15217p2 at15217p3)
theorem at15218 : job kept 15218 = true := by decide +kernel
theorem tested15218 : Done 15218 15219 := one at15218
theorem at15219 : job kept 15219 = true := by decide +kernel
theorem tested15219 : Done 15219 15220 := one at15219
theorem at15220p0 : part 15220 0 = true := by decide +kernel
theorem at15220p1 : part 15220 1 = true := by decide +kernel
theorem at15220p2 : part 15220 2 = true := by decide +kernel
theorem at15220p3 : part 15220 3 = true := by decide +kernel
theorem tested15220 : Done 15220 15221 := one (join at15220p0 at15220p1 at15220p2 at15220p3)
theorem at15221 : batch kept 15221 2 = true := by decide +kernel
theorem tested15221 : Done 15221 15223 := lane at15221
theorem at15223 : job kept 15223 = true := by decide +kernel
theorem tested15223 : Done 15223 15224 := one at15223
theorem at15224 : job kept 15224 = true := by decide +kernel
theorem tested15224 : Done 15224 15225 := one at15224
theorem at15225p0 : part 15225 0 = true := by decide +kernel
theorem at15225p1 : part 15225 1 = true := by decide +kernel
theorem at15225p2 : part 15225 2 = true := by decide +kernel
theorem at15225p3 : part 15225 3 = true := by decide +kernel
theorem tested15225 : Done 15225 15226 := one (join at15225p0 at15225p1 at15225p2 at15225p3)
theorem at15226p0 : part 15226 0 = true := by decide +kernel
theorem at15226p1 : part 15226 1 = true := by decide +kernel
theorem at15226p2 : part 15226 2 = true := by decide +kernel
theorem at15226p3 : part 15226 3 = true := by decide +kernel
theorem tested15226 : Done 15226 15227 := one (join at15226p0 at15226p1 at15226p2 at15226p3)
theorem at15227 : job kept 15227 = true := by decide +kernel
theorem tested15227 : Done 15227 15228 := one at15227
theorem at15228 : job kept 15228 = true := by decide +kernel
theorem tested15228 : Done 15228 15229 := one at15228
theorem at15229 : job kept 15229 = true := by decide +kernel
theorem tested15229 : Done 15229 15230 := one at15229
theorem at15230 : job kept 15230 = true := by decide +kernel
theorem tested15230 : Done 15230 15231 := one at15230
theorem at15231 : job kept 15231 = true := by decide +kernel
theorem tested15231 : Done 15231 15232 := one at15231
theorem at15232 : job kept 15232 = true := by decide +kernel
theorem tested15232 : Done 15232 15233 := one at15232
theorem at15233 : job kept 15233 = true := by decide +kernel
theorem tested15233 : Done 15233 15234 := one at15233
theorem at15234p0 : part 15234 0 = true := by decide +kernel
theorem at15234p1 : part 15234 1 = true := by decide +kernel
theorem at15234p2 : part 15234 2 = true := by decide +kernel
theorem at15234p3 : part 15234 3 = true := by decide +kernel
theorem tested15234 : Done 15234 15235 := one (join at15234p0 at15234p1 at15234p2 at15234p3)
theorem at15235 : job kept 15235 = true := by decide +kernel
theorem tested15235 : Done 15235 15236 := one at15235
theorem at15236 : job kept 15236 = true := by decide +kernel
theorem tested15236 : Done 15236 15237 := one at15236
theorem at15237 : job kept 15237 = true := by decide +kernel
theorem tested15237 : Done 15237 15238 := one at15237
theorem at15238 : job kept 15238 = true := by decide +kernel
theorem tested15238 : Done 15238 15239 := one at15238
theorem at15239 : job kept 15239 = true := by decide +kernel
theorem tested15239 : Done 15239 15240 := one at15239
theorem at15240p0 : part 15240 0 = true := by decide +kernel
theorem at15240p1 : part 15240 1 = true := by decide +kernel
theorem at15240p2 : part 15240 2 = true := by decide +kernel
theorem at15240p3 : part 15240 3 = true := by decide +kernel
theorem tested15240 : Done 15240 15241 := one (join at15240p0 at15240p1 at15240p2 at15240p3)
theorem at15241p0 : part 15241 0 = true := by decide +kernel
theorem at15241p1 : part 15241 1 = true := by decide +kernel
theorem at15241p2 : part 15241 2 = true := by decide +kernel
theorem at15241p3 : part 15241 3 = true := by decide +kernel
theorem tested15241 : Done 15241 15242 := one (join at15241p0 at15241p1 at15241p2 at15241p3)
theorem at15242 : batch kept 15242 2 = true := by decide +kernel
theorem tested15242 : Done 15242 15244 := lane at15242
theorem at15244p0 : part 15244 0 = true := by decide +kernel
theorem at15244p1 : part 15244 1 = true := by decide +kernel
theorem at15244p2 : part 15244 2 = true := by decide +kernel
theorem at15244p3 : part 15244 3 = true := by decide +kernel
theorem tested15244 : Done 15244 15245 := one (join at15244p0 at15244p1 at15244p2 at15244p3)
theorem at15245 : job kept 15245 = true := by decide +kernel
theorem tested15245 : Done 15245 15246 := one at15245
theorem at15246 : job kept 15246 = true := by decide +kernel
theorem tested15246 : Done 15246 15247 := one at15246
theorem at15247 : job kept 15247 = true := by decide +kernel
theorem tested15247 : Done 15247 15248 := one at15247
theorem at15248 : job kept 15248 = true := by decide +kernel
theorem tested15248 : Done 15248 15249 := one at15248
theorem at15249p0 : part 15249 0 = true := by decide +kernel
theorem at15249p1 : part 15249 1 = true := by decide +kernel
theorem at15249p2 : part 15249 2 = true := by decide +kernel
theorem at15249p3 : part 15249 3 = true := by decide +kernel
theorem tested15249 : Done 15249 15250 := one (join at15249p0 at15249p1 at15249p2 at15249p3)
theorem at15250 : job kept 15250 = true := by decide +kernel
theorem tested15250 : Done 15250 15251 := one at15250
theorem at15251 : job kept 15251 = true := by decide +kernel
theorem tested15251 : Done 15251 15252 := one at15251
theorem at15252p0 : part 15252 0 = true := by decide +kernel
theorem at15252p1 : part 15252 1 = true := by decide +kernel
theorem at15252p2 : part 15252 2 = true := by decide +kernel
theorem at15252p3 : part 15252 3 = true := by decide +kernel
theorem tested15252 : Done 15252 15253 := one (join at15252p0 at15252p1 at15252p2 at15252p3)
theorem at15253 : job kept 15253 = true := by decide +kernel
theorem tested15253 : Done 15253 15254 := one at15253
theorem at15254 : job kept 15254 = true := by decide +kernel
theorem tested15254 : Done 15254 15255 := one at15254
theorem at15255 : job kept 15255 = true := by decide +kernel
theorem tested15255 : Done 15255 15256 := one at15255
theorem at15256p0 : part 15256 0 = true := by decide +kernel
theorem at15256p1 : part 15256 1 = true := by decide +kernel
theorem at15256p2 : part 15256 2 = true := by decide +kernel
theorem at15256p3 : part 15256 3 = true := by decide +kernel
theorem tested15256 : Done 15256 15257 := one (join at15256p0 at15256p1 at15256p2 at15256p3)
theorem at15257 : job kept 15257 = true := by decide +kernel
theorem tested15257 : Done 15257 15258 := one at15257
theorem at15258 : job kept 15258 = true := by decide +kernel
theorem tested15258 : Done 15258 15259 := one at15258
theorem at15259 : job kept 15259 = true := by decide +kernel
theorem tested15259 : Done 15259 15260 := one at15259
theorem at15260 : job kept 15260 = true := by decide +kernel
theorem tested15260 : Done 15260 15261 := one at15260
theorem at15261 : job kept 15261 = true := by decide +kernel
theorem tested15261 : Done 15261 15262 := one at15261
theorem at15262 : job kept 15262 = true := by decide +kernel
theorem tested15262 : Done 15262 15263 := one at15262
theorem at15263 : job kept 15263 = true := by decide +kernel
theorem tested15263 : Done 15263 15264 := one at15263
theorem at15264 : job kept 15264 = true := by decide +kernel
theorem tested15264 : Done 15264 15265 := one at15264
theorem at15265p0 : part 15265 0 = true := by decide +kernel
theorem at15265p1 : part 15265 1 = true := by decide +kernel
theorem at15265p2 : part 15265 2 = true := by decide +kernel
theorem at15265p3 : part 15265 3 = true := by decide +kernel
theorem tested15265 : Done 15265 15266 := one (join at15265p0 at15265p1 at15265p2 at15265p3)
theorem at15266 : job kept 15266 = true := by decide +kernel
theorem tested15266 : Done 15266 15267 := one at15266
theorem at15267 : job kept 15267 = true := by decide +kernel
theorem tested15267 : Done 15267 15268 := one at15267
theorem at15268p0 : part 15268 0 = true := by decide +kernel
theorem at15268p1 : part 15268 1 = true := by decide +kernel
theorem at15268p2 : part 15268 2 = true := by decide +kernel
theorem at15268p3 : part 15268 3 = true := by decide +kernel
theorem tested15268 : Done 15268 15269 := one (join at15268p0 at15268p1 at15268p2 at15268p3)
theorem at15269 : job kept 15269 = true := by decide +kernel
theorem tested15269 : Done 15269 15270 := one at15269
theorem at15270 : job kept 15270 = true := by decide +kernel
theorem tested15270 : Done 15270 15271 := one at15270
theorem at15271 : job kept 15271 = true := by decide +kernel
theorem tested15271 : Done 15271 15272 := one at15271
theorem at15272 : job kept 15272 = true := by decide +kernel
theorem tested15272 : Done 15272 15273 := one at15272
theorem at15273p0 : part 15273 0 = true := by decide +kernel
theorem at15273p1 : part 15273 1 = true := by decide +kernel
theorem at15273p2 : part 15273 2 = true := by decide +kernel
theorem at15273p3 : part 15273 3 = true := by decide +kernel
theorem tested15273 : Done 15273 15274 := one (join at15273p0 at15273p1 at15273p2 at15273p3)
theorem at15274p0 : part 15274 0 = true := by decide +kernel
theorem at15274p1 : part 15274 1 = true := by decide +kernel
theorem at15274p2 : part 15274 2 = true := by decide +kernel
theorem at15274p3 : part 15274 3 = true := by decide +kernel
theorem tested15274 : Done 15274 15275 := one (join at15274p0 at15274p1 at15274p2 at15274p3)
theorem at15275 : job kept 15275 = true := by decide +kernel
theorem tested15275 : Done 15275 15276 := one at15275
theorem at15276p0 : part 15276 0 = true := by decide +kernel
theorem at15276p1 : part 15276 1 = true := by decide +kernel
theorem at15276p2 : part 15276 2 = true := by decide +kernel
theorem at15276p3 : part 15276 3 = true := by decide +kernel
theorem tested15276 : Done 15276 15277 := one (join at15276p0 at15276p1 at15276p2 at15276p3)
theorem at15277 : batch kept 15277 2 = true := by decide +kernel
theorem tested15277 : Done 15277 15279 := lane at15277
theorem at15279 : job kept 15279 = true := by decide +kernel
theorem tested15279 : Done 15279 15280 := one at15279
theorem at15280p0 : part 15280 0 = true := by decide +kernel
theorem at15280p1 : part 15280 1 = true := by decide +kernel
theorem at15280p2 : part 15280 2 = true := by decide +kernel
theorem at15280p3 : part 15280 3 = true := by decide +kernel
theorem tested15280 : Done 15280 15281 := one (join at15280p0 at15280p1 at15280p2 at15280p3)
theorem at15281 : job kept 15281 = true := by decide +kernel
theorem tested15281 : Done 15281 15282 := one at15281
theorem at15282 : job kept 15282 = true := by decide +kernel
theorem tested15282 : Done 15282 15283 := one at15282
theorem at15283 : job kept 15283 = true := by decide +kernel
theorem tested15283 : Done 15283 15284 := one at15283
theorem at15284 : job kept 15284 = true := by decide +kernel
theorem tested15284 : Done 15284 15285 := one at15284
theorem at15285 : job kept 15285 = true := by decide +kernel
theorem tested15285 : Done 15285 15286 := one at15285
theorem at15286p0 : part 15286 0 = true := by decide +kernel
theorem at15286p1 : part 15286 1 = true := by decide +kernel
theorem at15286p2 : part 15286 2 = true := by decide +kernel
theorem at15286p3 : part 15286 3 = true := by decide +kernel
theorem tested15286 : Done 15286 15287 := one (join at15286p0 at15286p1 at15286p2 at15286p3)
theorem at15287 : job kept 15287 = true := by decide +kernel
theorem tested15287 : Done 15287 15288 := one at15287
theorem at15288 : job kept 15288 = true := by decide +kernel
theorem tested15288 : Done 15288 15289 := one at15288
theorem at15289p0 : part 15289 0 = true := by decide +kernel
theorem at15289p1 : part 15289 1 = true := by decide +kernel
theorem at15289p2 : part 15289 2 = true := by decide +kernel
theorem at15289p3 : part 15289 3 = true := by decide +kernel
theorem tested15289 : Done 15289 15290 := one (join at15289p0 at15289p1 at15289p2 at15289p3)

theorem page15122 : Done 15122 15290 :=
  (pair (pair (pair (pair (pair (pair (pair tested15122 tested15124) (pair tested15125 tested15126)) (pair (pair tested15127 tested15128) (pair tested15129 (pair tested15130 tested15131)))) (pair (pair (pair tested15132 tested15133) (pair tested15134 (pair tested15135 tested15136))) (pair (pair tested15137 tested15138) (pair tested15139 (pair tested15140 tested15141))))) (pair (pair (pair (pair tested15142 tested15143) (pair tested15144 (pair tested15145 tested15146))) (pair (pair tested15148 tested15149) (pair tested15150 (pair tested15151 tested15152)))) (pair (pair (pair tested15153 tested15154) (pair tested15155 (pair tested15156 tested15157))) (pair (pair tested15158 tested15160) (pair tested15161 (pair tested15162 tested15163)))))) (pair (pair (pair (pair (pair tested15164 tested15165) (pair tested15166 (pair tested15167 tested15168))) (pair (pair tested15169 tested15170) (pair tested15171 (pair tested15172 tested15173)))) (pair (pair (pair tested15174 tested15175) (pair tested15176 (pair tested15177 tested15178))) (pair (pair tested15179 tested15180) (pair tested15181 (pair tested15182 tested15184))))) (pair (pair (pair (pair tested15185 tested15186) (pair tested15187 (pair tested15189 tested15190))) (pair (pair tested15191 tested15192) (pair tested15193 (pair tested15194 tested15196)))) (pair (pair (pair tested15197 tested15198) (pair tested15199 (pair tested15200 tested15201))) (pair (pair tested15202 tested15203) (pair tested15204 (pair tested15205 tested15206))))))) (pair (pair (pair (pair (pair (pair tested15207 tested15208) (pair tested15209 (pair tested15210 tested15211))) (pair (pair tested15212 tested15213) (pair tested15214 (pair tested15215 tested15216)))) (pair (pair (pair tested15217 tested15218) (pair tested15219 (pair tested15220 tested15221))) (pair (pair tested15223 tested15224) (pair tested15225 (pair tested15226 tested15227))))) (pair (pair (pair (pair tested15228 tested15229) (pair tested15230 (pair tested15231 tested15232))) (pair (pair tested15233 tested15234) (pair tested15235 (pair tested15236 tested15237)))) (pair (pair (pair tested15238 tested15239) (pair tested15240 (pair tested15241 tested15242))) (pair (pair tested15244 tested15245) (pair tested15246 (pair tested15247 tested15248)))))) (pair (pair (pair (pair (pair tested15249 tested15250) (pair tested15251 (pair tested15252 tested15253))) (pair (pair tested15254 tested15255) (pair tested15256 (pair tested15257 tested15258)))) (pair (pair (pair tested15259 tested15260) (pair tested15261 (pair tested15262 tested15263))) (pair (pair tested15264 tested15265) (pair tested15266 (pair tested15267 tested15268))))) (pair (pair (pair (pair tested15269 tested15270) (pair tested15271 (pair tested15272 tested15273))) (pair (pair tested15274 tested15275) (pair tested15276 (pair tested15277 tested15279)))) (pair (pair (pair tested15280 tested15281) (pair tested15282 (pair tested15283 tested15284))) (pair (pair tested15285 tested15286) (pair tested15287 (pair tested15288 tested15289))))))))

end A366724.Junco
#print axioms A366724.Junco.page15122
