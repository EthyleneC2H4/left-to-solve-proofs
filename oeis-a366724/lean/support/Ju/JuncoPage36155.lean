import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at36155 : job kept 36155 = true := by decide +kernel
theorem tested36155 : Done 36155 36156 := one at36155
theorem at36156p0 : part 36156 0 = true := by decide +kernel
theorem at36156p1 : part 36156 1 = true := by decide +kernel
theorem at36156p2 : part 36156 2 = true := by decide +kernel
theorem at36156p3 : part 36156 3 = true := by decide +kernel
theorem tested36156 : Done 36156 36157 := one (join at36156p0 at36156p1 at36156p2 at36156p3)
theorem at36157 : job kept 36157 = true := by decide +kernel
theorem tested36157 : Done 36157 36158 := one at36157
theorem at36158 : batch kept 36158 2 = true := by decide +kernel
theorem tested36158 : Done 36158 36160 := lane at36158
theorem at36160p0 : part 36160 0 = true := by decide +kernel
theorem at36160p1 : part 36160 1 = true := by decide +kernel
theorem at36160p2 : part 36160 2 = true := by decide +kernel
theorem at36160p3 : part 36160 3 = true := by decide +kernel
theorem tested36160 : Done 36160 36161 := one (join at36160p0 at36160p1 at36160p2 at36160p3)
theorem at36161 : job kept 36161 = true := by decide +kernel
theorem tested36161 : Done 36161 36162 := one at36161
theorem at36162 : job kept 36162 = true := by decide +kernel
theorem tested36162 : Done 36162 36163 := one at36162
theorem at36163 : job kept 36163 = true := by decide +kernel
theorem tested36163 : Done 36163 36164 := one at36163
theorem at36164 : job kept 36164 = true := by decide +kernel
theorem tested36164 : Done 36164 36165 := one at36164
theorem at36165 : job kept 36165 = true := by decide +kernel
theorem tested36165 : Done 36165 36166 := one at36165
theorem at36166p0 : part 36166 0 = true := by decide +kernel
theorem at36166p1 : part 36166 1 = true := by decide +kernel
theorem at36166p2 : part 36166 2 = true := by decide +kernel
theorem at36166p3 : part 36166 3 = true := by decide +kernel
theorem tested36166 : Done 36166 36167 := one (join at36166p0 at36166p1 at36166p2 at36166p3)
theorem at36167 : job kept 36167 = true := by decide +kernel
theorem tested36167 : Done 36167 36168 := one at36167
theorem at36168 : job kept 36168 = true := by decide +kernel
theorem tested36168 : Done 36168 36169 := one at36168
theorem at36169p0 : part 36169 0 = true := by decide +kernel
theorem at36169p1 : part 36169 1 = true := by decide +kernel
theorem at36169p2 : part 36169 2 = true := by decide +kernel
theorem at36169p3 : part 36169 3 = true := by decide +kernel
theorem tested36169 : Done 36169 36170 := one (join at36169p0 at36169p1 at36169p2 at36169p3)
theorem at36170 : job kept 36170 = true := by decide +kernel
theorem tested36170 : Done 36170 36171 := one at36170
theorem at36171 : job kept 36171 = true := by decide +kernel
theorem tested36171 : Done 36171 36172 := one at36171
theorem at36172 : job kept 36172 = true := by decide +kernel
theorem tested36172 : Done 36172 36173 := one at36172
theorem at36173 : job kept 36173 = true := by decide +kernel
theorem tested36173 : Done 36173 36174 := one at36173
theorem at36174 : job kept 36174 = true := by decide +kernel
theorem tested36174 : Done 36174 36175 := one at36174
theorem at36175 : job kept 36175 = true := by decide +kernel
theorem tested36175 : Done 36175 36176 := one at36175
theorem at36176 : job kept 36176 = true := by decide +kernel
theorem tested36176 : Done 36176 36177 := one at36176
theorem at36177p0 : part 36177 0 = true := by decide +kernel
theorem at36177p1 : part 36177 1 = true := by decide +kernel
theorem at36177p2 : part 36177 2 = true := by decide +kernel
theorem at36177p3 : part 36177 3 = true := by decide +kernel
theorem tested36177 : Done 36177 36178 := one (join at36177p0 at36177p1 at36177p2 at36177p3)
theorem at36178 : job kept 36178 = true := by decide +kernel
theorem tested36178 : Done 36178 36179 := one at36178
theorem at36179 : job kept 36179 = true := by decide +kernel
theorem tested36179 : Done 36179 36180 := one at36179
theorem at36180 : job kept 36180 = true := by decide +kernel
theorem tested36180 : Done 36180 36181 := one at36180
theorem at36181 : job kept 36181 = true := by decide +kernel
theorem tested36181 : Done 36181 36182 := one at36181
theorem at36182 : batch kept 36182 2 = true := by decide +kernel
theorem tested36182 : Done 36182 36184 := lane at36182
theorem at36184p0 : part 36184 0 = true := by decide +kernel
theorem at36184p1 : part 36184 1 = true := by decide +kernel
theorem at36184p2 : part 36184 2 = true := by decide +kernel
theorem at36184p3 : part 36184 3 = true := by decide +kernel
theorem tested36184 : Done 36184 36185 := one (join at36184p0 at36184p1 at36184p2 at36184p3)
theorem at36185 : job kept 36185 = true := by decide +kernel
theorem tested36185 : Done 36185 36186 := one at36185
theorem at36186 : job kept 36186 = true := by decide +kernel
theorem tested36186 : Done 36186 36187 := one at36186
theorem at36187 : batch kept 36187 2 = true := by decide +kernel
theorem tested36187 : Done 36187 36189 := lane at36187
theorem at36189 : job kept 36189 = true := by decide +kernel
theorem tested36189 : Done 36189 36190 := one at36189
theorem at36190 : job kept 36190 = true := by decide +kernel
theorem tested36190 : Done 36190 36191 := one at36190
theorem at36191 : job kept 36191 = true := by decide +kernel
theorem tested36191 : Done 36191 36192 := one at36191
theorem at36192 : job kept 36192 = true := by decide +kernel
theorem tested36192 : Done 36192 36193 := one at36192
theorem at36193p0 : part 36193 0 = true := by decide +kernel
theorem at36193p1 : part 36193 1 = true := by decide +kernel
theorem at36193p2 : part 36193 2 = true := by decide +kernel
theorem at36193p3 : part 36193 3 = true := by decide +kernel
theorem tested36193 : Done 36193 36194 := one (join at36193p0 at36193p1 at36193p2 at36193p3)
theorem at36194 : batch kept 36194 2 = true := by decide +kernel
theorem tested36194 : Done 36194 36196 := lane at36194
theorem at36196p0 : part 36196 0 = true := by decide +kernel
theorem at36196p1 : part 36196 1 = true := by decide +kernel
theorem at36196p2 : part 36196 2 = true := by decide +kernel
theorem at36196p3 : part 36196 3 = true := by decide +kernel
theorem tested36196 : Done 36196 36197 := one (join at36196p0 at36196p1 at36196p2 at36196p3)
theorem at36197 : job kept 36197 = true := by decide +kernel
theorem tested36197 : Done 36197 36198 := one at36197
theorem at36198 : job kept 36198 = true := by decide +kernel
theorem tested36198 : Done 36198 36199 := one at36198
theorem at36199 : job kept 36199 = true := by decide +kernel
theorem tested36199 : Done 36199 36200 := one at36199
theorem at36200 : job kept 36200 = true := by decide +kernel
theorem tested36200 : Done 36200 36201 := one at36200
theorem at36201p0 : part 36201 0 = true := by decide +kernel
theorem at36201p1 : part 36201 1 = true := by decide +kernel
theorem at36201p2 : part 36201 2 = true := by decide +kernel
theorem at36201p3 : part 36201 3 = true := by decide +kernel
theorem tested36201 : Done 36201 36202 := one (join at36201p0 at36201p1 at36201p2 at36201p3)
theorem at36202 : job kept 36202 = true := by decide +kernel
theorem tested36202 : Done 36202 36203 := one at36202
theorem at36203 : job kept 36203 = true := by decide +kernel
theorem tested36203 : Done 36203 36204 := one at36203
theorem at36204p0 : part 36204 0 = true := by decide +kernel
theorem at36204p1 : part 36204 1 = true := by decide +kernel
theorem at36204p2 : part 36204 2 = true := by decide +kernel
theorem at36204p3 : part 36204 3 = true := by decide +kernel
theorem tested36204 : Done 36204 36205 := one (join at36204p0 at36204p1 at36204p2 at36204p3)
theorem at36205 : job kept 36205 = true := by decide +kernel
theorem tested36205 : Done 36205 36206 := one at36205
theorem at36206 : batch kept 36206 2 = true := by decide +kernel
theorem tested36206 : Done 36206 36208 := lane at36206
theorem at36208 : job kept 36208 = true := by decide +kernel
theorem tested36208 : Done 36208 36209 := one at36208
theorem at36209 : job kept 36209 = true := by decide +kernel
theorem tested36209 : Done 36209 36210 := one at36209
theorem at36210 : job kept 36210 = true := by decide +kernel
theorem tested36210 : Done 36210 36211 := one at36210
theorem at36211 : job kept 36211 = true := by decide +kernel
theorem tested36211 : Done 36211 36212 := one at36211
theorem at36212 : job kept 36212 = true := by decide +kernel
theorem tested36212 : Done 36212 36213 := one at36212
theorem at36213 : job kept 36213 = true := by decide +kernel
theorem tested36213 : Done 36213 36214 := one at36213
theorem at36214p0 : part 36214 0 = true := by decide +kernel
theorem at36214p1 : part 36214 1 = true := by decide +kernel
theorem at36214p2 : part 36214 2 = true := by decide +kernel
theorem at36214p3 : part 36214 3 = true := by decide +kernel
theorem tested36214 : Done 36214 36215 := one (join at36214p0 at36214p1 at36214p2 at36214p3)
theorem at36215 : job kept 36215 = true := by decide +kernel
theorem tested36215 : Done 36215 36216 := one at36215
theorem at36216 : job kept 36216 = true := by decide +kernel
theorem tested36216 : Done 36216 36217 := one at36216
theorem at36217p0 : part 36217 0 = true := by decide +kernel
theorem at36217p1 : part 36217 1 = true := by decide +kernel
theorem at36217p2 : part 36217 2 = true := by decide +kernel
theorem at36217p3 : part 36217 3 = true := by decide +kernel
theorem tested36217 : Done 36217 36218 := one (join at36217p0 at36217p1 at36217p2 at36217p3)
theorem at36218 : job kept 36218 = true := by decide +kernel
theorem tested36218 : Done 36218 36219 := one at36218
theorem at36219 : job kept 36219 = true := by decide +kernel
theorem tested36219 : Done 36219 36220 := one at36219
theorem at36220p0 : part 36220 0 = true := by decide +kernel
theorem at36220p1 : part 36220 1 = true := by decide +kernel
theorem at36220p2 : part 36220 2 = true := by decide +kernel
theorem at36220p3 : part 36220 3 = true := by decide +kernel
theorem tested36220 : Done 36220 36221 := one (join at36220p0 at36220p1 at36220p2 at36220p3)
theorem at36221 : batch kept 36221 2 = true := by decide +kernel
theorem tested36221 : Done 36221 36223 := lane at36221
theorem at36223 : job kept 36223 = true := by decide +kernel
theorem tested36223 : Done 36223 36224 := one at36223
theorem at36224 : job kept 36224 = true := by decide +kernel
theorem tested36224 : Done 36224 36225 := one at36224
theorem at36225 : job kept 36225 = true := by decide +kernel
theorem tested36225 : Done 36225 36226 := one at36225
theorem at36226p0 : part 36226 0 = true := by decide +kernel
theorem at36226p1 : part 36226 1 = true := by decide +kernel
theorem at36226p2 : part 36226 2 = true := by decide +kernel
theorem at36226p3 : part 36226 3 = true := by decide +kernel
theorem tested36226 : Done 36226 36227 := one (join at36226p0 at36226p1 at36226p2 at36226p3)
theorem at36227 : job kept 36227 = true := by decide +kernel
theorem tested36227 : Done 36227 36228 := one at36227
theorem at36228 : job kept 36228 = true := by decide +kernel
theorem tested36228 : Done 36228 36229 := one at36228
theorem at36229 : job kept 36229 = true := by decide +kernel
theorem tested36229 : Done 36229 36230 := one at36229
theorem at36230 : job kept 36230 = true := by decide +kernel
theorem tested36230 : Done 36230 36231 := one at36230
theorem at36231 : job kept 36231 = true := by decide +kernel
theorem tested36231 : Done 36231 36232 := one at36231
theorem at36232 : job kept 36232 = true := by decide +kernel
theorem tested36232 : Done 36232 36233 := one at36232
theorem at36233 : job kept 36233 = true := by decide +kernel
theorem tested36233 : Done 36233 36234 := one at36233
theorem at36234 : job kept 36234 = true := by decide +kernel
theorem tested36234 : Done 36234 36235 := one at36234
theorem at36235 : job kept 36235 = true := by decide +kernel
theorem tested36235 : Done 36235 36236 := one at36235
theorem at36236 : batch kept 36236 2 = true := by decide +kernel
theorem tested36236 : Done 36236 36238 := lane at36236
theorem at36238 : job kept 36238 = true := by decide +kernel
theorem tested36238 : Done 36238 36239 := one at36238
theorem at36239 : job kept 36239 = true := by decide +kernel
theorem tested36239 : Done 36239 36240 := one at36239
theorem at36240p0 : part 36240 0 = true := by decide +kernel
theorem at36240p1 : part 36240 1 = true := by decide +kernel
theorem at36240p2 : part 36240 2 = true := by decide +kernel
theorem at36240p3 : part 36240 3 = true := by decide +kernel
theorem tested36240 : Done 36240 36241 := one (join at36240p0 at36240p1 at36240p2 at36240p3)
theorem at36241p0 : part 36241 0 = true := by decide +kernel
theorem at36241p1 : part 36241 1 = true := by decide +kernel
theorem at36241p2 : part 36241 2 = true := by decide +kernel
theorem at36241p3 : part 36241 3 = true := by decide +kernel
theorem tested36241 : Done 36241 36242 := one (join at36241p0 at36241p1 at36241p2 at36241p3)
theorem at36242 : batch kept 36242 2 = true := by decide +kernel
theorem tested36242 : Done 36242 36244 := lane at36242
theorem at36244p0 : part 36244 0 = true := by decide +kernel
theorem at36244p1 : part 36244 1 = true := by decide +kernel
theorem at36244p2 : part 36244 2 = true := by decide +kernel
theorem at36244p3 : part 36244 3 = true := by decide +kernel
theorem tested36244 : Done 36244 36245 := one (join at36244p0 at36244p1 at36244p2 at36244p3)
theorem at36245 : job kept 36245 = true := by decide +kernel
theorem tested36245 : Done 36245 36246 := one at36245
theorem at36246 : job kept 36246 = true := by decide +kernel
theorem tested36246 : Done 36246 36247 := one at36246
theorem at36247 : job kept 36247 = true := by decide +kernel
theorem tested36247 : Done 36247 36248 := one at36247
theorem at36248 : job kept 36248 = true := by decide +kernel
theorem tested36248 : Done 36248 36249 := one at36248
theorem at36249p0 : part 36249 0 = true := by decide +kernel
theorem at36249p1 : part 36249 1 = true := by decide +kernel
theorem at36249p2 : part 36249 2 = true := by decide +kernel
theorem at36249p3 : part 36249 3 = true := by decide +kernel
theorem tested36249 : Done 36249 36250 := one (join at36249p0 at36249p1 at36249p2 at36249p3)
theorem at36250 : job kept 36250 = true := by decide +kernel
theorem tested36250 : Done 36250 36251 := one at36250
theorem at36251 : job kept 36251 = true := by decide +kernel
theorem tested36251 : Done 36251 36252 := one at36251
theorem at36252 : job kept 36252 = true := by decide +kernel
theorem tested36252 : Done 36252 36253 := one at36252
theorem at36253 : job kept 36253 = true := by decide +kernel
theorem tested36253 : Done 36253 36254 := one at36253
theorem at36254 : job kept 36254 = true := by decide +kernel
theorem tested36254 : Done 36254 36255 := one at36254
theorem at36255 : job kept 36255 = true := by decide +kernel
theorem tested36255 : Done 36255 36256 := one at36255
theorem at36256p0 : part 36256 0 = true := by decide +kernel
theorem at36256p1 : part 36256 1 = true := by decide +kernel
theorem at36256p2 : part 36256 2 = true := by decide +kernel
theorem at36256p3 : part 36256 3 = true := by decide +kernel
theorem tested36256 : Done 36256 36257 := one (join at36256p0 at36256p1 at36256p2 at36256p3)
theorem at36257 : job kept 36257 = true := by decide +kernel
theorem tested36257 : Done 36257 36258 := one at36257
theorem at36258 : job kept 36258 = true := by decide +kernel
theorem tested36258 : Done 36258 36259 := one at36258
theorem at36259 : job kept 36259 = true := by decide +kernel
theorem tested36259 : Done 36259 36260 := one at36259
theorem at36260 : job kept 36260 = true := by decide +kernel
theorem tested36260 : Done 36260 36261 := one at36260
theorem at36261 : job kept 36261 = true := by decide +kernel
theorem tested36261 : Done 36261 36262 := one at36261
theorem at36262 : job kept 36262 = true := by decide +kernel
theorem tested36262 : Done 36262 36263 := one at36262
theorem at36263 : job kept 36263 = true := by decide +kernel
theorem tested36263 : Done 36263 36264 := one at36263
theorem at36264 : job kept 36264 = true := by decide +kernel
theorem tested36264 : Done 36264 36265 := one at36264
theorem at36265p0 : part 36265 0 = true := by decide +kernel
theorem at36265p1 : part 36265 1 = true := by decide +kernel
theorem at36265p2 : part 36265 2 = true := by decide +kernel
theorem at36265p3 : part 36265 3 = true := by decide +kernel
theorem tested36265 : Done 36265 36266 := one (join at36265p0 at36265p1 at36265p2 at36265p3)
theorem at36266 : batch kept 36266 2 = true := by decide +kernel
theorem tested36266 : Done 36266 36268 := lane at36266
theorem at36268p0 : part 36268 0 = true := by decide +kernel
theorem at36268p1 : part 36268 1 = true := by decide +kernel
theorem at36268p2 : part 36268 2 = true := by decide +kernel
theorem at36268p3 : part 36268 3 = true := by decide +kernel
theorem tested36268 : Done 36268 36269 := one (join at36268p0 at36268p1 at36268p2 at36268p3)
theorem at36269 : job kept 36269 = true := by decide +kernel
theorem tested36269 : Done 36269 36270 := one at36269
theorem at36270 : job kept 36270 = true := by decide +kernel
theorem tested36270 : Done 36270 36271 := one at36270
theorem at36271 : job kept 36271 = true := by decide +kernel
theorem tested36271 : Done 36271 36272 := one at36271
theorem at36272 : job kept 36272 = true := by decide +kernel
theorem tested36272 : Done 36272 36273 := one at36272
theorem at36273 : job kept 36273 = true := by decide +kernel
theorem tested36273 : Done 36273 36274 := one at36273
theorem at36274p0 : part 36274 0 = true := by decide +kernel
theorem at36274p1 : part 36274 1 = true := by decide +kernel
theorem at36274p2 : part 36274 2 = true := by decide +kernel
theorem at36274p3 : part 36274 3 = true := by decide +kernel
theorem tested36274 : Done 36274 36275 := one (join at36274p0 at36274p1 at36274p2 at36274p3)
theorem at36275 : job kept 36275 = true := by decide +kernel
theorem tested36275 : Done 36275 36276 := one at36275
theorem at36276p0 : part 36276 0 = true := by decide +kernel
theorem at36276p1 : part 36276 1 = true := by decide +kernel
theorem at36276p2 : part 36276 2 = true := by decide +kernel
theorem at36276p3 : part 36276 3 = true := by decide +kernel
theorem tested36276 : Done 36276 36277 := one (join at36276p0 at36276p1 at36276p2 at36276p3)
theorem at36277 : batch kept 36277 2 = true := by decide +kernel
theorem tested36277 : Done 36277 36279 := lane at36277
theorem at36279 : job kept 36279 = true := by decide +kernel
theorem tested36279 : Done 36279 36280 := one at36279
theorem at36280p0 : part 36280 0 = true := by decide +kernel
theorem at36280p1 : part 36280 1 = true := by decide +kernel
theorem at36280p2 : part 36280 2 = true := by decide +kernel
theorem at36280p3 : part 36280 3 = true := by decide +kernel
theorem tested36280 : Done 36280 36281 := one (join at36280p0 at36280p1 at36280p2 at36280p3)
theorem at36281 : job kept 36281 = true := by decide +kernel
theorem tested36281 : Done 36281 36282 := one at36281
theorem at36282 : job kept 36282 = true := by decide +kernel
theorem tested36282 : Done 36282 36283 := one at36282
theorem at36283 : job kept 36283 = true := by decide +kernel
theorem tested36283 : Done 36283 36284 := one at36283
theorem at36284 : job kept 36284 = true := by decide +kernel
theorem tested36284 : Done 36284 36285 := one at36284
theorem at36285 : job kept 36285 = true := by decide +kernel
theorem tested36285 : Done 36285 36286 := one at36285
theorem at36286p0 : part 36286 0 = true := by decide +kernel
theorem at36286p1 : part 36286 1 = true := by decide +kernel
theorem at36286p2 : part 36286 2 = true := by decide +kernel
theorem at36286p3 : part 36286 3 = true := by decide +kernel
theorem tested36286 : Done 36286 36287 := one (join at36286p0 at36286p1 at36286p2 at36286p3)
theorem at36287 : batch kept 36287 2 = true := by decide +kernel
theorem tested36287 : Done 36287 36289 := lane at36287
theorem at36289p0 : part 36289 0 = true := by decide +kernel
theorem at36289p1 : part 36289 1 = true := by decide +kernel
theorem at36289p2 : part 36289 2 = true := by decide +kernel
theorem at36289p3 : part 36289 3 = true := by decide +kernel
theorem tested36289 : Done 36289 36290 := one (join at36289p0 at36289p1 at36289p2 at36289p3)
theorem at36290 : job kept 36290 = true := by decide +kernel
theorem tested36290 : Done 36290 36291 := one at36290
theorem at36291 : job kept 36291 = true := by decide +kernel
theorem tested36291 : Done 36291 36292 := one at36291
theorem at36292 : job kept 36292 = true := by decide +kernel
theorem tested36292 : Done 36292 36293 := one at36292
theorem at36293 : job kept 36293 = true := by decide +kernel
theorem tested36293 : Done 36293 36294 := one at36293
theorem at36294p0 : part 36294 0 = true := by decide +kernel
theorem at36294p1 : part 36294 1 = true := by decide +kernel
theorem at36294p2 : part 36294 2 = true := by decide +kernel
theorem at36294p3 : part 36294 3 = true := by decide +kernel
theorem tested36294 : Done 36294 36295 := one (join at36294p0 at36294p1 at36294p2 at36294p3)
theorem at36295 : job kept 36295 = true := by decide +kernel
theorem tested36295 : Done 36295 36296 := one at36295
theorem at36296 : job kept 36296 = true := by decide +kernel
theorem tested36296 : Done 36296 36297 := one at36296
theorem at36297 : job kept 36297 = true := by decide +kernel
theorem tested36297 : Done 36297 36298 := one at36297
theorem at36298 : job kept 36298 = true := by decide +kernel
theorem tested36298 : Done 36298 36299 := one at36298
theorem at36299 : job kept 36299 = true := by decide +kernel
theorem tested36299 : Done 36299 36300 := one at36299
theorem at36300 : job kept 36300 = true := by decide +kernel
theorem tested36300 : Done 36300 36301 := one at36300
theorem at36301 : job kept 36301 = true := by decide +kernel
theorem tested36301 : Done 36301 36302 := one at36301
theorem at36302 : batch kept 36302 2 = true := by decide +kernel
theorem tested36302 : Done 36302 36304 := lane at36302
theorem at36304p0 : part 36304 0 = true := by decide +kernel
theorem at36304p1 : part 36304 1 = true := by decide +kernel
theorem at36304p2 : part 36304 2 = true := by decide +kernel
theorem at36304p3 : part 36304 3 = true := by decide +kernel
theorem tested36304 : Done 36304 36305 := one (join at36304p0 at36304p1 at36304p2 at36304p3)
theorem at36305 : job kept 36305 = true := by decide +kernel
theorem tested36305 : Done 36305 36306 := one at36305
theorem at36306 : job kept 36306 = true := by decide +kernel
theorem tested36306 : Done 36306 36307 := one at36306
theorem at36307 : job kept 36307 = true := by decide +kernel
theorem tested36307 : Done 36307 36308 := one at36307
theorem at36308 : job kept 36308 = true := by decide +kernel
theorem tested36308 : Done 36308 36309 := one at36308
theorem at36309 : job kept 36309 = true := by decide +kernel
theorem tested36309 : Done 36309 36310 := one at36309
theorem at36310p0 : part 36310 0 = true := by decide +kernel
theorem at36310p1 : part 36310 1 = true := by decide +kernel
theorem at36310p2 : part 36310 2 = true := by decide +kernel
theorem at36310p3 : part 36310 3 = true := by decide +kernel
theorem tested36310 : Done 36310 36311 := one (join at36310p0 at36310p1 at36310p2 at36310p3)
theorem at36311 : job kept 36311 = true := by decide +kernel
theorem tested36311 : Done 36311 36312 := one at36311
theorem at36312 : job kept 36312 = true := by decide +kernel
theorem tested36312 : Done 36312 36313 := one at36312
theorem at36313p0 : part 36313 0 = true := by decide +kernel
theorem at36313p1 : part 36313 1 = true := by decide +kernel
theorem at36313p2 : part 36313 2 = true := by decide +kernel
theorem at36313p3 : part 36313 3 = true := by decide +kernel
theorem tested36313 : Done 36313 36314 := one (join at36313p0 at36313p1 at36313p2 at36313p3)
theorem at36314 : job kept 36314 = true := by decide +kernel
theorem tested36314 : Done 36314 36315 := one at36314
theorem at36315 : job kept 36315 = true := by decide +kernel
theorem tested36315 : Done 36315 36316 := one at36315
theorem at36316p0 : part 36316 0 = true := by decide +kernel
theorem at36316p1 : part 36316 1 = true := by decide +kernel
theorem at36316p2 : part 36316 2 = true := by decide +kernel
theorem at36316p3 : part 36316 3 = true := by decide +kernel
theorem tested36316 : Done 36316 36317 := one (join at36316p0 at36316p1 at36316p2 at36316p3)
theorem at36317 : job kept 36317 = true := by decide +kernel
theorem tested36317 : Done 36317 36318 := one at36317
theorem at36318 : job kept 36318 = true := by decide +kernel
theorem tested36318 : Done 36318 36319 := one at36318
theorem at36319 : job kept 36319 = true := by decide +kernel
theorem tested36319 : Done 36319 36320 := one at36319
theorem at36320 : job kept 36320 = true := by decide +kernel
theorem tested36320 : Done 36320 36321 := one at36320
theorem at36321p0 : part 36321 0 = true := by decide +kernel
theorem at36321p1 : part 36321 1 = true := by decide +kernel
theorem at36321p2 : part 36321 2 = true := by decide +kernel
theorem at36321p3 : part 36321 3 = true := by decide +kernel
theorem tested36321 : Done 36321 36322 := one (join at36321p0 at36321p1 at36321p2 at36321p3)
theorem at36322 : job kept 36322 = true := by decide +kernel
theorem tested36322 : Done 36322 36323 := one at36322
theorem at36323 : job kept 36323 = true := by decide +kernel
theorem tested36323 : Done 36323 36324 := one at36323
theorem at36324p0 : part 36324 0 = true := by decide +kernel
theorem at36324p1 : part 36324 1 = true := by decide +kernel
theorem at36324p2 : part 36324 2 = true := by decide +kernel
theorem at36324p3 : part 36324 3 = true := by decide +kernel
theorem tested36324 : Done 36324 36325 := one (join at36324p0 at36324p1 at36324p2 at36324p3)
theorem at36325 : job kept 36325 = true := by decide +kernel
theorem tested36325 : Done 36325 36326 := one at36325
theorem at36326 : batch kept 36326 2 = true := by decide +kernel
theorem tested36326 : Done 36326 36328 := lane at36326
theorem at36328 : job kept 36328 = true := by decide +kernel
theorem tested36328 : Done 36328 36329 := one at36328
theorem at36329 : job kept 36329 = true := by decide +kernel
theorem tested36329 : Done 36329 36330 := one at36329
theorem at36330 : job kept 36330 = true := by decide +kernel
theorem tested36330 : Done 36330 36331 := one at36330
theorem at36331 : job kept 36331 = true := by decide +kernel
theorem tested36331 : Done 36331 36332 := one at36331
theorem at36332 : batch kept 36332 2 = true := by decide +kernel
theorem tested36332 : Done 36332 36334 := lane at36332
theorem at36334p0 : part 36334 0 = true := by decide +kernel
theorem at36334p1 : part 36334 1 = true := by decide +kernel
theorem at36334p2 : part 36334 2 = true := by decide +kernel
theorem at36334p3 : part 36334 3 = true := by decide +kernel
theorem tested36334 : Done 36334 36335 := one (join at36334p0 at36334p1 at36334p2 at36334p3)
theorem at36335 : job kept 36335 = true := by decide +kernel
theorem tested36335 : Done 36335 36336 := one at36335
theorem at36336p0 : part 36336 0 = true := by decide +kernel
theorem at36336p1 : part 36336 1 = true := by decide +kernel
theorem at36336p2 : part 36336 2 = true := by decide +kernel
theorem at36336p3 : part 36336 3 = true := by decide +kernel
theorem tested36336 : Done 36336 36337 := one (join at36336p0 at36336p1 at36336p2 at36336p3)
theorem at36337p0 : part 36337 0 = true := by decide +kernel
theorem at36337p1 : part 36337 1 = true := by decide +kernel
theorem at36337p2 : part 36337 2 = true := by decide +kernel
theorem at36337p3 : part 36337 3 = true := by decide +kernel
theorem tested36337 : Done 36337 36338 := one (join at36337p0 at36337p1 at36337p2 at36337p3)
theorem at36338 : job kept 36338 = true := by decide +kernel
theorem tested36338 : Done 36338 36339 := one at36338
theorem at36339 : job kept 36339 = true := by decide +kernel
theorem tested36339 : Done 36339 36340 := one at36339
theorem at36340p0 : part 36340 0 = true := by decide +kernel
theorem at36340p1 : part 36340 1 = true := by decide +kernel
theorem at36340p2 : part 36340 2 = true := by decide +kernel
theorem at36340p3 : part 36340 3 = true := by decide +kernel
theorem tested36340 : Done 36340 36341 := one (join at36340p0 at36340p1 at36340p2 at36340p3)
theorem at36341 : batch kept 36341 2 = true := by decide +kernel
theorem tested36341 : Done 36341 36343 := lane at36341
theorem at36343 : job kept 36343 = true := by decide +kernel
theorem tested36343 : Done 36343 36344 := one at36343
theorem at36344 : job kept 36344 = true := by decide +kernel
theorem tested36344 : Done 36344 36345 := one at36344
theorem at36345p0 : part 36345 0 = true := by decide +kernel
theorem at36345p1 : part 36345 1 = true := by decide +kernel
theorem at36345p2 : part 36345 2 = true := by decide +kernel
theorem at36345p3 : part 36345 3 = true := by decide +kernel
theorem tested36345 : Done 36345 36346 := one (join at36345p0 at36345p1 at36345p2 at36345p3)

theorem page36155 : Done 36155 36346 :=
  (pair (pair (pair (pair (pair (pair (pair tested36155 tested36156) (pair tested36157 (pair tested36158 tested36160))) (pair (pair tested36161 (pair tested36162 tested36163)) (pair tested36164 (pair tested36165 tested36166)))) (pair (pair (pair tested36167 tested36168) (pair tested36169 (pair tested36170 tested36171))) (pair (pair tested36172 (pair tested36173 tested36174)) (pair tested36175 (pair tested36176 tested36177))))) (pair (pair (pair (pair tested36178 tested36179) (pair tested36180 (pair tested36181 tested36182))) (pair (pair tested36184 (pair tested36185 tested36186)) (pair tested36187 (pair tested36189 tested36190)))) (pair (pair (pair tested36191 tested36192) (pair tested36193 (pair tested36194 tested36196))) (pair (pair tested36197 (pair tested36198 tested36199)) (pair tested36200 (pair tested36201 tested36202)))))) (pair (pair (pair (pair (pair tested36203 tested36204) (pair tested36205 (pair tested36206 tested36208))) (pair (pair tested36209 (pair tested36210 tested36211)) (pair tested36212 (pair tested36213 tested36214)))) (pair (pair (pair tested36215 tested36216) (pair tested36217 (pair tested36218 tested36219))) (pair (pair tested36220 (pair tested36221 tested36223)) (pair tested36224 (pair tested36225 tested36226))))) (pair (pair (pair (pair tested36227 tested36228) (pair tested36229 (pair tested36230 tested36231))) (pair (pair tested36232 (pair tested36233 tested36234)) (pair tested36235 (pair tested36236 tested36238)))) (pair (pair (pair tested36239 tested36240) (pair tested36241 (pair tested36242 tested36244))) (pair (pair tested36245 (pair tested36246 tested36247)) (pair tested36248 (pair tested36249 tested36250))))))) (pair (pair (pair (pair (pair (pair tested36251 tested36252) (pair tested36253 (pair tested36254 tested36255))) (pair (pair tested36256 (pair tested36257 tested36258)) (pair tested36259 (pair tested36260 tested36261)))) (pair (pair (pair tested36262 tested36263) (pair tested36264 (pair tested36265 tested36266))) (pair (pair tested36268 (pair tested36269 tested36270)) (pair tested36271 (pair tested36272 tested36273))))) (pair (pair (pair (pair tested36274 tested36275) (pair tested36276 (pair tested36277 tested36279))) (pair (pair tested36280 (pair tested36281 tested36282)) (pair tested36283 (pair tested36284 tested36285)))) (pair (pair (pair tested36286 tested36287) (pair tested36289 (pair tested36290 tested36291))) (pair (pair tested36292 (pair tested36293 tested36294)) (pair tested36295 (pair tested36296 tested36297)))))) (pair (pair (pair (pair (pair tested36298 tested36299) (pair tested36300 (pair tested36301 tested36302))) (pair (pair tested36304 (pair tested36305 tested36306)) (pair tested36307 (pair tested36308 tested36309)))) (pair (pair (pair tested36310 tested36311) (pair tested36312 (pair tested36313 tested36314))) (pair (pair tested36315 (pair tested36316 tested36317)) (pair tested36318 (pair tested36319 tested36320))))) (pair (pair (pair (pair tested36321 tested36322) (pair tested36323 (pair tested36324 tested36325))) (pair (pair tested36326 (pair tested36328 tested36329)) (pair tested36330 (pair tested36331 tested36332)))) (pair (pair (pair tested36334 tested36335) (pair tested36336 (pair tested36337 tested36338))) (pair (pair tested36339 (pair tested36340 tested36341)) (pair tested36343 (pair tested36344 tested36345))))))))

end A366724.Junco
#print axioms A366724.Junco.page36155
