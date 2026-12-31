import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at16130 : job kept 16130 = true := by decide +kernel
theorem tested16130 : Done 16130 16131 := one at16130
theorem at16131 : job kept 16131 = true := by decide +kernel
theorem tested16131 : Done 16131 16132 := one at16131
theorem at16132p0 : part 16132 0 = true := by decide +kernel
theorem at16132p1 : part 16132 1 = true := by decide +kernel
theorem at16132p2 : part 16132 2 = true := by decide +kernel
theorem at16132p3 : part 16132 3 = true := by decide +kernel
theorem tested16132 : Done 16132 16133 := one (join at16132p0 at16132p1 at16132p2 at16132p3)
theorem at16133 : job kept 16133 = true := by decide +kernel
theorem tested16133 : Done 16133 16134 := one at16133
theorem at16134p0 : part 16134 0 = true := by decide +kernel
theorem at16134p1 : part 16134 1 = true := by decide +kernel
theorem at16134p2 : part 16134 2 = true := by decide +kernel
theorem at16134p3 : part 16134 3 = true := by decide +kernel
theorem tested16134 : Done 16134 16135 := one (join at16134p0 at16134p1 at16134p2 at16134p3)
theorem at16135 : job kept 16135 = true := by decide +kernel
theorem tested16135 : Done 16135 16136 := one at16135
theorem at16136 : job kept 16136 = true := by decide +kernel
theorem tested16136 : Done 16136 16137 := one at16136
theorem at16137p0 : part 16137 0 = true := by decide +kernel
theorem at16137p1 : part 16137 1 = true := by decide +kernel
theorem at16137p2 : part 16137 2 = true := by decide +kernel
theorem at16137p3 : part 16137 3 = true := by decide +kernel
theorem tested16137 : Done 16137 16138 := one (join at16137p0 at16137p1 at16137p2 at16137p3)
theorem at16138 : job kept 16138 = true := by decide +kernel
theorem tested16138 : Done 16138 16139 := one at16138
theorem at16139 : job kept 16139 = true := by decide +kernel
theorem tested16139 : Done 16139 16140 := one at16139
theorem at16140 : job kept 16140 = true := by decide +kernel
theorem tested16140 : Done 16140 16141 := one at16140
theorem at16141 : job kept 16141 = true := by decide +kernel
theorem tested16141 : Done 16141 16142 := one at16141
theorem at16142 : batch kept 16142 2 = true := by decide +kernel
theorem tested16142 : Done 16142 16144 := lane at16142
theorem at16144p0 : part 16144 0 = true := by decide +kernel
theorem at16144p1 : part 16144 1 = true := by decide +kernel
theorem at16144p2 : part 16144 2 = true := by decide +kernel
theorem at16144p3 : part 16144 3 = true := by decide +kernel
theorem tested16144 : Done 16144 16145 := one (join at16144p0 at16144p1 at16144p2 at16144p3)
theorem at16145 : job kept 16145 = true := by decide +kernel
theorem tested16145 : Done 16145 16146 := one at16145
theorem at16146 : job kept 16146 = true := by decide +kernel
theorem tested16146 : Done 16146 16147 := one at16146
theorem at16147 : job kept 16147 = true := by decide +kernel
theorem tested16147 : Done 16147 16148 := one at16147
theorem at16148 : job kept 16148 = true := by decide +kernel
theorem tested16148 : Done 16148 16149 := one at16148
theorem at16149 : job kept 16149 = true := by decide +kernel
theorem tested16149 : Done 16149 16150 := one at16149
theorem at16150p0 : part 16150 0 = true := by decide +kernel
theorem at16150p1 : part 16150 1 = true := by decide +kernel
theorem at16150p2 : part 16150 2 = true := by decide +kernel
theorem at16150p3 : part 16150 3 = true := by decide +kernel
theorem tested16150 : Done 16150 16151 := one (join at16150p0 at16150p1 at16150p2 at16150p3)
theorem at16151 : job kept 16151 = true := by decide +kernel
theorem tested16151 : Done 16151 16152 := one at16151
theorem at16152 : job kept 16152 = true := by decide +kernel
theorem tested16152 : Done 16152 16153 := one at16152
theorem at16153p0 : part 16153 0 = true := by decide +kernel
theorem at16153p1 : part 16153 1 = true := by decide +kernel
theorem at16153p2 : part 16153 2 = true := by decide +kernel
theorem at16153p3 : part 16153 3 = true := by decide +kernel
theorem tested16153 : Done 16153 16154 := one (join at16153p0 at16153p1 at16153p2 at16153p3)
theorem at16154 : job kept 16154 = true := by decide +kernel
theorem tested16154 : Done 16154 16155 := one at16154
theorem at16155 : job kept 16155 = true := by decide +kernel
theorem tested16155 : Done 16155 16156 := one at16155
theorem at16156p0 : part 16156 0 = true := by decide +kernel
theorem at16156p1 : part 16156 1 = true := by decide +kernel
theorem at16156p2 : part 16156 2 = true := by decide +kernel
theorem at16156p3 : part 16156 3 = true := by decide +kernel
theorem tested16156 : Done 16156 16157 := one (join at16156p0 at16156p1 at16156p2 at16156p3)
theorem at16157 : job kept 16157 = true := by decide +kernel
theorem tested16157 : Done 16157 16158 := one at16157
theorem at16158 : job kept 16158 = true := by decide +kernel
theorem tested16158 : Done 16158 16159 := one at16158
theorem at16159 : job kept 16159 = true := by decide +kernel
theorem tested16159 : Done 16159 16160 := one at16159
theorem at16160 : job kept 16160 = true := by decide +kernel
theorem tested16160 : Done 16160 16161 := one at16160
theorem at16161p0 : part 16161 0 = true := by decide +kernel
theorem at16161p1 : part 16161 1 = true := by decide +kernel
theorem at16161p2 : part 16161 2 = true := by decide +kernel
theorem at16161p3 : part 16161 3 = true := by decide +kernel
theorem tested16161 : Done 16161 16162 := one (join at16161p0 at16161p1 at16161p2 at16161p3)
theorem at16162 : job kept 16162 = true := by decide +kernel
theorem tested16162 : Done 16162 16163 := one at16162
theorem at16163 : job kept 16163 = true := by decide +kernel
theorem tested16163 : Done 16163 16164 := one at16163
theorem at16164p0 : part 16164 0 = true := by decide +kernel
theorem at16164p1 : part 16164 1 = true := by decide +kernel
theorem at16164p2 : part 16164 2 = true := by decide +kernel
theorem at16164p3 : part 16164 3 = true := by decide +kernel
theorem tested16164 : Done 16164 16165 := one (join at16164p0 at16164p1 at16164p2 at16164p3)
theorem at16165 : job kept 16165 = true := by decide +kernel
theorem tested16165 : Done 16165 16166 := one at16165
theorem at16166 : batch kept 16166 2 = true := by decide +kernel
theorem tested16166 : Done 16166 16168 := lane at16166
theorem at16168 : job kept 16168 = true := by decide +kernel
theorem tested16168 : Done 16168 16169 := one at16168
theorem at16169 : job kept 16169 = true := by decide +kernel
theorem tested16169 : Done 16169 16170 := one at16169
theorem at16170 : job kept 16170 = true := by decide +kernel
theorem tested16170 : Done 16170 16171 := one at16170
theorem at16171 : job kept 16171 = true := by decide +kernel
theorem tested16171 : Done 16171 16172 := one at16171
theorem at16172 : batch kept 16172 2 = true := by decide +kernel
theorem tested16172 : Done 16172 16174 := lane at16172
theorem at16174p0 : part 16174 0 = true := by decide +kernel
theorem at16174p1 : part 16174 1 = true := by decide +kernel
theorem at16174p2 : part 16174 2 = true := by decide +kernel
theorem at16174p3 : part 16174 3 = true := by decide +kernel
theorem tested16174 : Done 16174 16175 := one (join at16174p0 at16174p1 at16174p2 at16174p3)
theorem at16175 : job kept 16175 = true := by decide +kernel
theorem tested16175 : Done 16175 16176 := one at16175
theorem at16176p0 : part 16176 0 = true := by decide +kernel
theorem at16176p1 : part 16176 1 = true := by decide +kernel
theorem at16176p2 : part 16176 2 = true := by decide +kernel
theorem at16176p3 : part 16176 3 = true := by decide +kernel
theorem tested16176 : Done 16176 16177 := one (join at16176p0 at16176p1 at16176p2 at16176p3)
theorem at16177p0 : part 16177 0 = true := by decide +kernel
theorem at16177p1 : part 16177 1 = true := by decide +kernel
theorem at16177p2 : part 16177 2 = true := by decide +kernel
theorem at16177p3 : part 16177 3 = true := by decide +kernel
theorem tested16177 : Done 16177 16178 := one (join at16177p0 at16177p1 at16177p2 at16177p3)
theorem at16178 : job kept 16178 = true := by decide +kernel
theorem tested16178 : Done 16178 16179 := one at16178
theorem at16179 : job kept 16179 = true := by decide +kernel
theorem tested16179 : Done 16179 16180 := one at16179
theorem at16180p0 : part 16180 0 = true := by decide +kernel
theorem at16180p1 : part 16180 1 = true := by decide +kernel
theorem at16180p2 : part 16180 2 = true := by decide +kernel
theorem at16180p3 : part 16180 3 = true := by decide +kernel
theorem tested16180 : Done 16180 16181 := one (join at16180p0 at16180p1 at16180p2 at16180p3)
theorem at16181 : batch kept 16181 2 = true := by decide +kernel
theorem tested16181 : Done 16181 16183 := lane at16181
theorem at16183 : job kept 16183 = true := by decide +kernel
theorem tested16183 : Done 16183 16184 := one at16183
theorem at16184 : job kept 16184 = true := by decide +kernel
theorem tested16184 : Done 16184 16185 := one at16184
theorem at16185p0 : part 16185 0 = true := by decide +kernel
theorem at16185p1 : part 16185 1 = true := by decide +kernel
theorem at16185p2 : part 16185 2 = true := by decide +kernel
theorem at16185p3 : part 16185 3 = true := by decide +kernel
theorem tested16185 : Done 16185 16186 := one (join at16185p0 at16185p1 at16185p2 at16185p3)
theorem at16186p0 : part 16186 0 = true := by decide +kernel
theorem at16186p1 : part 16186 1 = true := by decide +kernel
theorem at16186p2 : part 16186 2 = true := by decide +kernel
theorem at16186p3 : part 16186 3 = true := by decide +kernel
theorem tested16186 : Done 16186 16187 := one (join at16186p0 at16186p1 at16186p2 at16186p3)
theorem at16187 : job kept 16187 = true := by decide +kernel
theorem tested16187 : Done 16187 16188 := one at16187
theorem at16188 : job kept 16188 = true := by decide +kernel
theorem tested16188 : Done 16188 16189 := one at16188
theorem at16189 : job kept 16189 = true := by decide +kernel
theorem tested16189 : Done 16189 16190 := one at16189
theorem at16190 : job kept 16190 = true := by decide +kernel
theorem tested16190 : Done 16190 16191 := one at16190
theorem at16191 : job kept 16191 = true := by decide +kernel
theorem tested16191 : Done 16191 16192 := one at16191
theorem at16192p0 : part 16192 0 = true := by decide +kernel
theorem at16192p1 : part 16192 1 = true := by decide +kernel
theorem at16192p2 : part 16192 2 = true := by decide +kernel
theorem at16192p3 : part 16192 3 = true := by decide +kernel
theorem tested16192 : Done 16192 16193 := one (join at16192p0 at16192p1 at16192p2 at16192p3)
theorem at16193 : job kept 16193 = true := by decide +kernel
theorem tested16193 : Done 16193 16194 := one at16193
theorem at16194 : job kept 16194 = true := by decide +kernel
theorem tested16194 : Done 16194 16195 := one at16194
theorem at16195 : job kept 16195 = true := by decide +kernel
theorem tested16195 : Done 16195 16196 := one at16195
theorem at16196 : job kept 16196 = true := by decide +kernel
theorem tested16196 : Done 16196 16197 := one at16196
theorem at16197 : job kept 16197 = true := by decide +kernel
theorem tested16197 : Done 16197 16198 := one at16197
theorem at16198 : job kept 16198 = true := by decide +kernel
theorem tested16198 : Done 16198 16199 := one at16198
theorem at16199 : job kept 16199 = true := by decide +kernel
theorem tested16199 : Done 16199 16200 := one at16199
theorem at16200p0 : part 16200 0 = true := by decide +kernel
theorem at16200p1 : part 16200 1 = true := by decide +kernel
theorem at16200p2 : part 16200 2 = true := by decide +kernel
theorem at16200p3 : part 16200 3 = true := by decide +kernel
theorem tested16200 : Done 16200 16201 := one (join at16200p0 at16200p1 at16200p2 at16200p3)
theorem at16201p0 : part 16201 0 = true := by decide +kernel
theorem at16201p1 : part 16201 1 = true := by decide +kernel
theorem at16201p2 : part 16201 2 = true := by decide +kernel
theorem at16201p3 : part 16201 3 = true := by decide +kernel
theorem tested16201 : Done 16201 16202 := one (join at16201p0 at16201p1 at16201p2 at16201p3)
theorem at16202 : batch kept 16202 2 = true := by decide +kernel
theorem tested16202 : Done 16202 16204 := lane at16202
theorem at16204p0 : part 16204 0 = true := by decide +kernel
theorem at16204p1 : part 16204 1 = true := by decide +kernel
theorem at16204p2 : part 16204 2 = true := by decide +kernel
theorem at16204p3 : part 16204 3 = true := by decide +kernel
theorem tested16204 : Done 16204 16205 := one (join at16204p0 at16204p1 at16204p2 at16204p3)
theorem at16205 : job kept 16205 = true := by decide +kernel
theorem tested16205 : Done 16205 16206 := one at16205
theorem at16206p0 : part 16206 0 = true := by decide +kernel
theorem at16206p1 : part 16206 1 = true := by decide +kernel
theorem at16206p2 : part 16206 2 = true := by decide +kernel
theorem at16206p3 : part 16206 3 = true := by decide +kernel
theorem tested16206 : Done 16206 16207 := one (join at16206p0 at16206p1 at16206p2 at16206p3)
theorem at16207 : job kept 16207 = true := by decide +kernel
theorem tested16207 : Done 16207 16208 := one at16207
theorem at16208 : job kept 16208 = true := by decide +kernel
theorem tested16208 : Done 16208 16209 := one at16208
theorem at16209p0 : part 16209 0 = true := by decide +kernel
theorem at16209p1 : part 16209 1 = true := by decide +kernel
theorem at16209p2 : part 16209 2 = true := by decide +kernel
theorem at16209p3 : part 16209 3 = true := by decide +kernel
theorem tested16209 : Done 16209 16210 := one (join at16209p0 at16209p1 at16209p2 at16209p3)
theorem at16210 : job kept 16210 = true := by decide +kernel
theorem tested16210 : Done 16210 16211 := one at16210
theorem at16211 : job kept 16211 = true := by decide +kernel
theorem tested16211 : Done 16211 16212 := one at16211
theorem at16212 : job kept 16212 = true := by decide +kernel
theorem tested16212 : Done 16212 16213 := one at16212
theorem at16213 : job kept 16213 = true := by decide +kernel
theorem tested16213 : Done 16213 16214 := one at16213
theorem at16214 : job kept 16214 = true := by decide +kernel
theorem tested16214 : Done 16214 16215 := one at16214
theorem at16215 : job kept 16215 = true := by decide +kernel
theorem tested16215 : Done 16215 16216 := one at16215
theorem at16216p0 : part 16216 0 = true := by decide +kernel
theorem at16216p1 : part 16216 1 = true := by decide +kernel
theorem at16216p2 : part 16216 2 = true := by decide +kernel
theorem at16216p3 : part 16216 3 = true := by decide +kernel
theorem tested16216 : Done 16216 16217 := one (join at16216p0 at16216p1 at16216p2 at16216p3)
theorem at16217 : job kept 16217 = true := by decide +kernel
theorem tested16217 : Done 16217 16218 := one at16217
theorem at16218 : job kept 16218 = true := by decide +kernel
theorem tested16218 : Done 16218 16219 := one at16218
theorem at16219 : job kept 16219 = true := by decide +kernel
theorem tested16219 : Done 16219 16220 := one at16219
theorem at16220 : job kept 16220 = true := by decide +kernel
theorem tested16220 : Done 16220 16221 := one at16220
theorem at16221 : job kept 16221 = true := by decide +kernel
theorem tested16221 : Done 16221 16222 := one at16221
theorem at16222 : job kept 16222 = true := by decide +kernel
theorem tested16222 : Done 16222 16223 := one at16222
theorem at16223 : job kept 16223 = true := by decide +kernel
theorem tested16223 : Done 16223 16224 := one at16223
theorem at16224p0 : part 16224 0 = true := by decide +kernel
theorem at16224p1 : part 16224 1 = true := by decide +kernel
theorem at16224p2 : part 16224 2 = true := by decide +kernel
theorem at16224p3 : part 16224 3 = true := by decide +kernel
theorem tested16224 : Done 16224 16225 := one (join at16224p0 at16224p1 at16224p2 at16224p3)
theorem at16225p0 : part 16225 0 = true := by decide +kernel
theorem at16225p1 : part 16225 1 = true := by decide +kernel
theorem at16225p2 : part 16225 2 = true := by decide +kernel
theorem at16225p3 : part 16225 3 = true := by decide +kernel
theorem tested16225 : Done 16225 16226 := one (join at16225p0 at16225p1 at16225p2 at16225p3)
theorem at16226 : batch kept 16226 2 = true := by decide +kernel
theorem tested16226 : Done 16226 16228 := lane at16226
theorem at16228p0 : part 16228 0 = true := by decide +kernel
theorem at16228p1 : part 16228 1 = true := by decide +kernel
theorem at16228p2 : part 16228 2 = true := by decide +kernel
theorem at16228p3 : part 16228 3 = true := by decide +kernel
theorem tested16228 : Done 16228 16229 := one (join at16228p0 at16228p1 at16228p2 at16228p3)
theorem at16229 : job kept 16229 = true := by decide +kernel
theorem tested16229 : Done 16229 16230 := one at16229
theorem at16230 : job kept 16230 = true := by decide +kernel
theorem tested16230 : Done 16230 16231 := one at16230
theorem at16231 : job kept 16231 = true := by decide +kernel
theorem tested16231 : Done 16231 16232 := one at16231
theorem at16232 : job kept 16232 = true := by decide +kernel
theorem tested16232 : Done 16232 16233 := one at16232
theorem at16233 : job kept 16233 = true := by decide +kernel
theorem tested16233 : Done 16233 16234 := one at16233
theorem at16234p0 : part 16234 0 = true := by decide +kernel
theorem at16234p1 : part 16234 1 = true := by decide +kernel
theorem at16234p2 : part 16234 2 = true := by decide +kernel
theorem at16234p3 : part 16234 3 = true := by decide +kernel
theorem tested16234 : Done 16234 16235 := one (join at16234p0 at16234p1 at16234p2 at16234p3)
theorem at16235 : job kept 16235 = true := by decide +kernel
theorem tested16235 : Done 16235 16236 := one at16235
theorem at16236 : job kept 16236 = true := by decide +kernel
theorem tested16236 : Done 16236 16237 := one at16236
theorem at16237 : batch kept 16237 2 = true := by decide +kernel
theorem tested16237 : Done 16237 16239 := lane at16237
theorem at16239 : job kept 16239 = true := by decide +kernel
theorem tested16239 : Done 16239 16240 := one at16239
theorem at16240p0 : part 16240 0 = true := by decide +kernel
theorem at16240p1 : part 16240 1 = true := by decide +kernel
theorem at16240p2 : part 16240 2 = true := by decide +kernel
theorem at16240p3 : part 16240 3 = true := by decide +kernel
theorem tested16240 : Done 16240 16241 := one (join at16240p0 at16240p1 at16240p2 at16240p3)
theorem at16241 : job kept 16241 = true := by decide +kernel
theorem tested16241 : Done 16241 16242 := one at16241
theorem at16242 : job kept 16242 = true := by decide +kernel
theorem tested16242 : Done 16242 16243 := one at16242
theorem at16243 : job kept 16243 = true := by decide +kernel
theorem tested16243 : Done 16243 16244 := one at16243
theorem at16244 : job kept 16244 = true := by decide +kernel
theorem tested16244 : Done 16244 16245 := one at16244
theorem at16245 : job kept 16245 = true := by decide +kernel
theorem tested16245 : Done 16245 16246 := one at16245
theorem at16246p0 : part 16246 0 = true := by decide +kernel
theorem at16246p1 : part 16246 1 = true := by decide +kernel
theorem at16246p2 : part 16246 2 = true := by decide +kernel
theorem at16246p3 : part 16246 3 = true := by decide +kernel
theorem tested16246 : Done 16246 16247 := one (join at16246p0 at16246p1 at16246p2 at16246p3)
theorem at16247 : job kept 16247 = true := by decide +kernel
theorem tested16247 : Done 16247 16248 := one at16247
theorem at16248 : job kept 16248 = true := by decide +kernel
theorem tested16248 : Done 16248 16249 := one at16248
theorem at16249p0 : part 16249 0 = true := by decide +kernel
theorem at16249p1 : part 16249 1 = true := by decide +kernel
theorem at16249p2 : part 16249 2 = true := by decide +kernel
theorem at16249p3 : part 16249 3 = true := by decide +kernel
theorem tested16249 : Done 16249 16250 := one (join at16249p0 at16249p1 at16249p2 at16249p3)
theorem at16250 : job kept 16250 = true := by decide +kernel
theorem tested16250 : Done 16250 16251 := one at16250
theorem at16251 : job kept 16251 = true := by decide +kernel
theorem tested16251 : Done 16251 16252 := one at16251
theorem at16252 : job kept 16252 = true := by decide +kernel
theorem tested16252 : Done 16252 16253 := one at16252
theorem at16253 : job kept 16253 = true := by decide +kernel
theorem tested16253 : Done 16253 16254 := one at16253
theorem at16254 : job kept 16254 = true := by decide +kernel
theorem tested16254 : Done 16254 16255 := one at16254
theorem at16255 : job kept 16255 = true := by decide +kernel
theorem tested16255 : Done 16255 16256 := one at16255
theorem at16256 : job kept 16256 = true := by decide +kernel
theorem tested16256 : Done 16256 16257 := one at16256
theorem at16257 : job kept 16257 = true := by decide +kernel
theorem tested16257 : Done 16257 16258 := one at16257
theorem at16258 : job kept 16258 = true := by decide +kernel
theorem tested16258 : Done 16258 16259 := one at16258
theorem at16259 : job kept 16259 = true := by decide +kernel
theorem tested16259 : Done 16259 16260 := one at16259
theorem at16260p0 : part 16260 0 = true := by decide +kernel
theorem at16260p1 : part 16260 1 = true := by decide +kernel
theorem at16260p2 : part 16260 2 = true := by decide +kernel
theorem at16260p3 : part 16260 3 = true := by decide +kernel
theorem tested16260 : Done 16260 16261 := one (join at16260p0 at16260p1 at16260p2 at16260p3)
theorem at16261 : job kept 16261 = true := by decide +kernel
theorem tested16261 : Done 16261 16262 := one at16261
theorem at16262 : batch kept 16262 2 = true := by decide +kernel
theorem tested16262 : Done 16262 16264 := lane at16262
theorem at16264p0 : part 16264 0 = true := by decide +kernel
theorem at16264p1 : part 16264 1 = true := by decide +kernel
theorem at16264p2 : part 16264 2 = true := by decide +kernel
theorem at16264p3 : part 16264 3 = true := by decide +kernel
theorem tested16264 : Done 16264 16265 := one (join at16264p0 at16264p1 at16264p2 at16264p3)
theorem at16265 : job kept 16265 = true := by decide +kernel
theorem tested16265 : Done 16265 16266 := one at16265
theorem at16266 : job kept 16266 = true := by decide +kernel
theorem tested16266 : Done 16266 16267 := one at16266
theorem at16267 : job kept 16267 = true := by decide +kernel
theorem tested16267 : Done 16267 16268 := one at16267
theorem at16268 : job kept 16268 = true := by decide +kernel
theorem tested16268 : Done 16268 16269 := one at16268
theorem at16269 : job kept 16269 = true := by decide +kernel
theorem tested16269 : Done 16269 16270 := one at16269
theorem at16270p0 : part 16270 0 = true := by decide +kernel
theorem at16270p1 : part 16270 1 = true := by decide +kernel
theorem at16270p2 : part 16270 2 = true := by decide +kernel
theorem at16270p3 : part 16270 3 = true := by decide +kernel
theorem tested16270 : Done 16270 16271 := one (join at16270p0 at16270p1 at16270p2 at16270p3)
theorem at16271 : job kept 16271 = true := by decide +kernel
theorem tested16271 : Done 16271 16272 := one at16271
theorem at16272 : job kept 16272 = true := by decide +kernel
theorem tested16272 : Done 16272 16273 := one at16272
theorem at16273p0 : part 16273 0 = true := by decide +kernel
theorem at16273p1 : part 16273 1 = true := by decide +kernel
theorem at16273p2 : part 16273 2 = true := by decide +kernel
theorem at16273p3 : part 16273 3 = true := by decide +kernel
theorem tested16273 : Done 16273 16274 := one (join at16273p0 at16273p1 at16273p2 at16273p3)
theorem at16274 : job kept 16274 = true := by decide +kernel
theorem tested16274 : Done 16274 16275 := one at16274
theorem at16275 : job kept 16275 = true := by decide +kernel
theorem tested16275 : Done 16275 16276 := one at16275
theorem at16276p0 : part 16276 0 = true := by decide +kernel
theorem at16276p1 : part 16276 1 = true := by decide +kernel
theorem at16276p2 : part 16276 2 = true := by decide +kernel
theorem at16276p3 : part 16276 3 = true := by decide +kernel
theorem tested16276 : Done 16276 16277 := one (join at16276p0 at16276p1 at16276p2 at16276p3)
theorem at16277 : batch kept 16277 2 = true := by decide +kernel
theorem tested16277 : Done 16277 16279 := lane at16277
theorem at16279 : job kept 16279 = true := by decide +kernel
theorem tested16279 : Done 16279 16280 := one at16279
theorem at16280 : job kept 16280 = true := by decide +kernel
theorem tested16280 : Done 16280 16281 := one at16280
theorem at16281p0 : part 16281 0 = true := by decide +kernel
theorem at16281p1 : part 16281 1 = true := by decide +kernel
theorem at16281p2 : part 16281 2 = true := by decide +kernel
theorem at16281p3 : part 16281 3 = true := by decide +kernel
theorem tested16281 : Done 16281 16282 := one (join at16281p0 at16281p1 at16281p2 at16281p3)
theorem at16282 : job kept 16282 = true := by decide +kernel
theorem tested16282 : Done 16282 16283 := one at16282
theorem at16283 : job kept 16283 = true := by decide +kernel
theorem tested16283 : Done 16283 16284 := one at16283
theorem at16284p0 : part 16284 0 = true := by decide +kernel
theorem at16284p1 : part 16284 1 = true := by decide +kernel
theorem at16284p2 : part 16284 2 = true := by decide +kernel
theorem at16284p3 : part 16284 3 = true := by decide +kernel
theorem tested16284 : Done 16284 16285 := one (join at16284p0 at16284p1 at16284p2 at16284p3)
theorem at16285 : job kept 16285 = true := by decide +kernel
theorem tested16285 : Done 16285 16286 := one at16285
theorem at16286 : batch kept 16286 2 = true := by decide +kernel
theorem tested16286 : Done 16286 16288 := lane at16286
theorem at16288p0 : part 16288 0 = true := by decide +kernel
theorem at16288p1 : part 16288 1 = true := by decide +kernel
theorem at16288p2 : part 16288 2 = true := by decide +kernel
theorem at16288p3 : part 16288 3 = true := by decide +kernel
theorem tested16288 : Done 16288 16289 := one (join at16288p0 at16288p1 at16288p2 at16288p3)
theorem at16289 : job kept 16289 = true := by decide +kernel
theorem tested16289 : Done 16289 16290 := one at16289
theorem at16290 : job kept 16290 = true := by decide +kernel
theorem tested16290 : Done 16290 16291 := one at16290
theorem at16291 : job kept 16291 = true := by decide +kernel
theorem tested16291 : Done 16291 16292 := one at16291
theorem at16292 : batch kept 16292 2 = true := by decide +kernel
theorem tested16292 : Done 16292 16294 := lane at16292
theorem at16294p0 : part 16294 0 = true := by decide +kernel
theorem at16294p1 : part 16294 1 = true := by decide +kernel
theorem at16294p2 : part 16294 2 = true := by decide +kernel
theorem at16294p3 : part 16294 3 = true := by decide +kernel
theorem tested16294 : Done 16294 16295 := one (join at16294p0 at16294p1 at16294p2 at16294p3)
theorem at16295 : job kept 16295 = true := by decide +kernel
theorem tested16295 : Done 16295 16296 := one at16295
theorem at16296p0 : part 16296 0 = true := by decide +kernel
theorem at16296p1 : part 16296 1 = true := by decide +kernel
theorem at16296p2 : part 16296 2 = true := by decide +kernel
theorem at16296p3 : part 16296 3 = true := by decide +kernel
theorem tested16296 : Done 16296 16297 := one (join at16296p0 at16296p1 at16296p2 at16296p3)
theorem at16297p0 : part 16297 0 = true := by decide +kernel
theorem at16297p1 : part 16297 1 = true := by decide +kernel
theorem at16297p2 : part 16297 2 = true := by decide +kernel
theorem at16297p3 : part 16297 3 = true := by decide +kernel
theorem tested16297 : Done 16297 16298 := one (join at16297p0 at16297p1 at16297p2 at16297p3)

theorem page16130 : Done 16130 16298 :=
  (pair (pair (pair (pair (pair (pair (pair tested16130 tested16131) (pair tested16132 tested16133)) (pair (pair tested16134 tested16135) (pair tested16136 (pair tested16137 tested16138)))) (pair (pair (pair tested16139 tested16140) (pair tested16141 (pair tested16142 tested16144))) (pair (pair tested16145 tested16146) (pair tested16147 (pair tested16148 tested16149))))) (pair (pair (pair (pair tested16150 tested16151) (pair tested16152 (pair tested16153 tested16154))) (pair (pair tested16155 tested16156) (pair tested16157 (pair tested16158 tested16159)))) (pair (pair (pair tested16160 tested16161) (pair tested16162 (pair tested16163 tested16164))) (pair (pair tested16165 tested16166) (pair tested16168 (pair tested16169 tested16170)))))) (pair (pair (pair (pair (pair tested16171 tested16172) (pair tested16174 tested16175)) (pair (pair tested16176 tested16177) (pair tested16178 (pair tested16179 tested16180)))) (pair (pair (pair tested16181 tested16183) (pair tested16184 (pair tested16185 tested16186))) (pair (pair tested16187 tested16188) (pair tested16189 (pair tested16190 tested16191))))) (pair (pair (pair (pair tested16192 tested16193) (pair tested16194 (pair tested16195 tested16196))) (pair (pair tested16197 tested16198) (pair tested16199 (pair tested16200 tested16201)))) (pair (pair (pair tested16202 tested16204) (pair tested16205 (pair tested16206 tested16207))) (pair (pair tested16208 tested16209) (pair tested16210 (pair tested16211 tested16212))))))) (pair (pair (pair (pair (pair (pair tested16213 tested16214) (pair tested16215 tested16216)) (pair (pair tested16217 tested16218) (pair tested16219 (pair tested16220 tested16221)))) (pair (pair (pair tested16222 tested16223) (pair tested16224 (pair tested16225 tested16226))) (pair (pair tested16228 tested16229) (pair tested16230 (pair tested16231 tested16232))))) (pair (pair (pair (pair tested16233 tested16234) (pair tested16235 (pair tested16236 tested16237))) (pair (pair tested16239 tested16240) (pair tested16241 (pair tested16242 tested16243)))) (pair (pair (pair tested16244 tested16245) (pair tested16246 (pair tested16247 tested16248))) (pair (pair tested16249 tested16250) (pair tested16251 (pair tested16252 tested16253)))))) (pair (pair (pair (pair (pair tested16254 tested16255) (pair tested16256 (pair tested16257 tested16258))) (pair (pair tested16259 tested16260) (pair tested16261 (pair tested16262 tested16264)))) (pair (pair (pair tested16265 tested16266) (pair tested16267 (pair tested16268 tested16269))) (pair (pair tested16270 tested16271) (pair tested16272 (pair tested16273 tested16274))))) (pair (pair (pair (pair tested16275 tested16276) (pair tested16277 (pair tested16279 tested16280))) (pair (pair tested16281 tested16282) (pair tested16283 (pair tested16284 tested16285)))) (pair (pair (pair tested16286 tested16288) (pair tested16289 (pair tested16290 tested16291))) (pair (pair tested16292 tested16294) (pair tested16295 (pair tested16296 tested16297))))))))

end A366724.Junco
#print axioms A366724.Junco.page16130
