import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at62141 : batch kept 62141 2 = true := by decide +kernel
theorem tested62141 : Done 62141 62143 := lane at62141
theorem at62143 : batch kept 62143 2 = true := by decide +kernel
theorem tested62143 : Done 62143 62145 := lane at62143
theorem at62145 : job kept 62145 = true := by decide +kernel
theorem tested62145 : Done 62145 62146 := one at62145
theorem at62146 : job kept 62146 = true := by decide +kernel
theorem tested62146 : Done 62146 62147 := one at62146
theorem at62147 : job kept 62147 = true := by decide +kernel
theorem tested62147 : Done 62147 62148 := one at62147
theorem at62148 : job kept 62148 = true := by decide +kernel
theorem tested62148 : Done 62148 62149 := one at62148
theorem at62149 : batch kept 62149 2 = true := by decide +kernel
theorem tested62149 : Done 62149 62151 := lane at62149
theorem at62151 : job kept 62151 = true := by decide +kernel
theorem tested62151 : Done 62151 62152 := one at62151
theorem at62152 : job kept 62152 = true := by decide +kernel
theorem tested62152 : Done 62152 62153 := one at62152
theorem at62153 : job kept 62153 = true := by decide +kernel
theorem tested62153 : Done 62153 62154 := one at62153
theorem at62154 : job kept 62154 = true := by decide +kernel
theorem tested62154 : Done 62154 62155 := one at62154
theorem at62155 : job kept 62155 = true := by decide +kernel
theorem tested62155 : Done 62155 62156 := one at62155
theorem at62156 : batch kept 62156 2 = true := by decide +kernel
theorem tested62156 : Done 62156 62158 := lane at62156
theorem at62158 : batch kept 62158 2 = true := by decide +kernel
theorem tested62158 : Done 62158 62160 := lane at62158
theorem at62160 : job kept 62160 = true := by decide +kernel
theorem tested62160 : Done 62160 62161 := one at62160
theorem at62161p0 : part 62161 0 = true := by decide +kernel
theorem at62161p1 : part 62161 1 = true := by decide +kernel
theorem at62161p2 : part 62161 2 = true := by decide +kernel
theorem at62161p3 : part 62161 3 = true := by decide +kernel
theorem tested62161 : Done 62161 62162 := one (join at62161p0 at62161p1 at62161p2 at62161p3)
theorem at62162 : batch kept 62162 2 = true := by decide +kernel
theorem tested62162 : Done 62162 62164 := lane at62162
theorem at62164p0 : part 62164 0 = true := by decide +kernel
theorem at62164p1 : part 62164 1 = true := by decide +kernel
theorem at62164p2 : part 62164 2 = true := by decide +kernel
theorem at62164p3 : part 62164 3 = true := by decide +kernel
theorem tested62164 : Done 62164 62165 := one (join at62164p0 at62164p1 at62164p2 at62164p3)
theorem at62165 : job kept 62165 = true := by decide +kernel
theorem tested62165 : Done 62165 62166 := one at62165
theorem at62166 : job kept 62166 = true := by decide +kernel
theorem tested62166 : Done 62166 62167 := one at62166
theorem at62167 : batch kept 62167 2 = true := by decide +kernel
theorem tested62167 : Done 62167 62169 := lane at62167
theorem at62169p0 : part 62169 0 = true := by decide +kernel
theorem at62169p1 : part 62169 1 = true := by decide +kernel
theorem at62169p2 : part 62169 2 = true := by decide +kernel
theorem at62169p3 : part 62169 3 = true := by decide +kernel
theorem tested62169 : Done 62169 62170 := one (join at62169p0 at62169p1 at62169p2 at62169p3)
theorem at62170 : job kept 62170 = true := by decide +kernel
theorem tested62170 : Done 62170 62171 := one at62170
theorem at62171 : batch kept 62171 2 = true := by decide +kernel
theorem tested62171 : Done 62171 62173 := lane at62171
theorem at62173 : batch kept 62173 2 = true := by decide +kernel
theorem tested62173 : Done 62173 62175 := lane at62173
theorem at62175 : job kept 62175 = true := by decide +kernel
theorem tested62175 : Done 62175 62176 := one at62175
theorem at62176p0 : part 62176 0 = true := by decide +kernel
theorem at62176p1 : part 62176 1 = true := by decide +kernel
theorem at62176p2 : part 62176 2 = true := by decide +kernel
theorem at62176p3 : part 62176 3 = true := by decide +kernel
theorem tested62176 : Done 62176 62177 := one (join at62176p0 at62176p1 at62176p2 at62176p3)
theorem at62177 : batch kept 62177 2 = true := by decide +kernel
theorem tested62177 : Done 62177 62179 := lane at62177
theorem at62179 : job kept 62179 = true := by decide +kernel
theorem tested62179 : Done 62179 62180 := one at62179
theorem at62180 : batch kept 62180 2 = true := by decide +kernel
theorem tested62180 : Done 62180 62182 := lane at62180
theorem at62182 : job kept 62182 = true := by decide +kernel
theorem tested62182 : Done 62182 62183 := one at62182
theorem at62183 : job kept 62183 = true := by decide +kernel
theorem tested62183 : Done 62183 62184 := one at62183
theorem at62184 : job kept 62184 = true := by decide +kernel
theorem tested62184 : Done 62184 62185 := one at62184
theorem at62185p0 : part 62185 0 = true := by decide +kernel
theorem at62185p1 : part 62185 1 = true := by decide +kernel
theorem at62185p2 : part 62185 2 = true := by decide +kernel
theorem at62185p3 : part 62185 3 = true := by decide +kernel
theorem tested62185 : Done 62185 62186 := one (join at62185p0 at62185p1 at62185p2 at62185p3)
theorem at62186 : batch kept 62186 2 = true := by decide +kernel
theorem tested62186 : Done 62186 62188 := lane at62186
theorem at62188 : job kept 62188 = true := by decide +kernel
theorem tested62188 : Done 62188 62189 := one at62188
theorem at62189 : job kept 62189 = true := by decide +kernel
theorem tested62189 : Done 62189 62190 := one at62189
theorem at62190 : job kept 62190 = true := by decide +kernel
theorem tested62190 : Done 62190 62191 := one at62190
theorem at62191 : batch kept 62191 2 = true := by decide +kernel
theorem tested62191 : Done 62191 62193 := lane at62191
theorem at62193 : job kept 62193 = true := by decide +kernel
theorem tested62193 : Done 62193 62194 := one at62193
theorem at62194p0 : part 62194 0 = true := by decide +kernel
theorem at62194p1 : part 62194 1 = true := by decide +kernel
theorem at62194p2 : part 62194 2 = true := by decide +kernel
theorem at62194p3 : part 62194 3 = true := by decide +kernel
theorem tested62194 : Done 62194 62195 := one (join at62194p0 at62194p1 at62194p2 at62194p3)
theorem at62195 : job kept 62195 = true := by decide +kernel
theorem tested62195 : Done 62195 62196 := one at62195
theorem at62196p0 : part 62196 0 = true := by decide +kernel
theorem at62196p1 : part 62196 1 = true := by decide +kernel
theorem at62196p2 : part 62196 2 = true := by decide +kernel
theorem at62196p3 : part 62196 3 = true := by decide +kernel
theorem tested62196 : Done 62196 62197 := one (join at62196p0 at62196p1 at62196p2 at62196p3)
theorem at62197 : batch kept 62197 2 = true := by decide +kernel
theorem tested62197 : Done 62197 62199 := lane at62197
theorem at62199 : job kept 62199 = true := by decide +kernel
theorem tested62199 : Done 62199 62200 := one at62199
theorem at62200 : job kept 62200 = true := by decide +kernel
theorem tested62200 : Done 62200 62201 := one at62200
theorem at62201 : job kept 62201 = true := by decide +kernel
theorem tested62201 : Done 62201 62202 := one at62201
theorem at62202 : job kept 62202 = true := by decide +kernel
theorem tested62202 : Done 62202 62203 := one at62202
theorem at62203 : job kept 62203 = true := by decide +kernel
theorem tested62203 : Done 62203 62204 := one at62203
theorem at62204 : job kept 62204 = true := by decide +kernel
theorem tested62204 : Done 62204 62205 := one at62204
theorem at62205 : job kept 62205 = true := by decide +kernel
theorem tested62205 : Done 62205 62206 := one at62205
theorem at62206 : job kept 62206 = true := by decide +kernel
theorem tested62206 : Done 62206 62207 := one at62206
theorem at62207 : job kept 62207 = true := by decide +kernel
theorem tested62207 : Done 62207 62208 := one at62207
theorem at62208 : job kept 62208 = true := by decide +kernel
theorem tested62208 : Done 62208 62209 := one at62208
theorem at62209p0 : part 62209 0 = true := by decide +kernel
theorem at62209p1 : part 62209 1 = true := by decide +kernel
theorem at62209p2 : part 62209 2 = true := by decide +kernel
theorem at62209p3 : part 62209 3 = true := by decide +kernel
theorem tested62209 : Done 62209 62210 := one (join at62209p0 at62209p1 at62209p2 at62209p3)
theorem at62210 : batch kept 62210 2 = true := by decide +kernel
theorem tested62210 : Done 62210 62212 := lane at62210
theorem at62212 : job kept 62212 = true := by decide +kernel
theorem tested62212 : Done 62212 62213 := one at62212
theorem at62213 : job kept 62213 = true := by decide +kernel
theorem tested62213 : Done 62213 62214 := one at62213
theorem at62214 : job kept 62214 = true := by decide +kernel
theorem tested62214 : Done 62214 62215 := one at62214
theorem at62215 : job kept 62215 = true := by decide +kernel
theorem tested62215 : Done 62215 62216 := one at62215
theorem at62216 : job kept 62216 = true := by decide +kernel
theorem tested62216 : Done 62216 62217 := one at62216
theorem at62217 : job kept 62217 = true := by decide +kernel
theorem tested62217 : Done 62217 62218 := one at62217
theorem at62218 : job kept 62218 = true := by decide +kernel
theorem tested62218 : Done 62218 62219 := one at62218
theorem at62219 : batch kept 62219 2 = true := by decide +kernel
theorem tested62219 : Done 62219 62221 := lane at62219
theorem at62221 : batch kept 62221 2 = true := by decide +kernel
theorem tested62221 : Done 62221 62223 := lane at62221
theorem at62223 : job kept 62223 = true := by decide +kernel
theorem tested62223 : Done 62223 62224 := one at62223
theorem at62224p0 : part 62224 0 = true := by decide +kernel
theorem at62224p1 : part 62224 1 = true := by decide +kernel
theorem at62224p2 : part 62224 2 = true := by decide +kernel
theorem at62224p3 : part 62224 3 = true := by decide +kernel
theorem tested62224 : Done 62224 62225 := one (join at62224p0 at62224p1 at62224p2 at62224p3)
theorem at62225 : job kept 62225 = true := by decide +kernel
theorem tested62225 : Done 62225 62226 := one at62225
theorem at62226 : job kept 62226 = true := by decide +kernel
theorem tested62226 : Done 62226 62227 := one at62226
theorem at62227 : batch kept 62227 2 = true := by decide +kernel
theorem tested62227 : Done 62227 62229 := lane at62227
theorem at62229 : job kept 62229 = true := by decide +kernel
theorem tested62229 : Done 62229 62230 := one at62229
theorem at62230 : job kept 62230 = true := by decide +kernel
theorem tested62230 : Done 62230 62231 := one at62230
theorem at62231 : job kept 62231 = true := by decide +kernel
theorem tested62231 : Done 62231 62232 := one at62231
theorem at62232 : job kept 62232 = true := by decide +kernel
theorem tested62232 : Done 62232 62233 := one at62232
theorem at62233 : job kept 62233 = true := by decide +kernel
theorem tested62233 : Done 62233 62234 := one at62233
theorem at62234 : batch kept 62234 2 = true := by decide +kernel
theorem tested62234 : Done 62234 62236 := lane at62234
theorem at62236p0 : part 62236 0 = true := by decide +kernel
theorem at62236p1 : part 62236 1 = true := by decide +kernel
theorem at62236p2 : part 62236 2 = true := by decide +kernel
theorem at62236p3 : part 62236 3 = true := by decide +kernel
theorem tested62236 : Done 62236 62237 := one (join at62236p0 at62236p1 at62236p2 at62236p3)
theorem at62237 : batch kept 62237 2 = true := by decide +kernel
theorem tested62237 : Done 62237 62239 := lane at62237
theorem at62239 : job kept 62239 = true := by decide +kernel
theorem tested62239 : Done 62239 62240 := one at62239
theorem at62240 : job kept 62240 = true := by decide +kernel
theorem tested62240 : Done 62240 62241 := one at62240
theorem at62241p0 : part 62241 0 = true := by decide +kernel
theorem at62241p1 : part 62241 1 = true := by decide +kernel
theorem at62241p2 : part 62241 2 = true := by decide +kernel
theorem at62241p3 : part 62241 3 = true := by decide +kernel
theorem tested62241 : Done 62241 62242 := one (join at62241p0 at62241p1 at62241p2 at62241p3)
theorem at62242 : batch kept 62242 2 = true := by decide +kernel
theorem tested62242 : Done 62242 62244 := lane at62242
theorem at62244 : job kept 62244 = true := by decide +kernel
theorem tested62244 : Done 62244 62245 := one at62244
theorem at62245 : job kept 62245 = true := by decide +kernel
theorem tested62245 : Done 62245 62246 := one at62245
theorem at62246 : batch kept 62246 2 = true := by decide +kernel
theorem tested62246 : Done 62246 62248 := lane at62246
theorem at62248 : job kept 62248 = true := by decide +kernel
theorem tested62248 : Done 62248 62249 := one at62248
theorem at62249 : job kept 62249 = true := by decide +kernel
theorem tested62249 : Done 62249 62250 := one at62249
theorem at62250 : job kept 62250 = true := by decide +kernel
theorem tested62250 : Done 62250 62251 := one at62250
theorem at62251 : job kept 62251 = true := by decide +kernel
theorem tested62251 : Done 62251 62252 := one at62251
theorem at62252 : batch kept 62252 2 = true := by decide +kernel
theorem tested62252 : Done 62252 62254 := lane at62252
theorem at62254 : job kept 62254 = true := by decide +kernel
theorem tested62254 : Done 62254 62255 := one at62254
theorem at62255 : job kept 62255 = true := by decide +kernel
theorem tested62255 : Done 62255 62256 := one at62255
theorem at62256 : job kept 62256 = true := by decide +kernel
theorem tested62256 : Done 62256 62257 := one at62256
theorem at62257p0 : part 62257 0 = true := by decide +kernel
theorem at62257p1 : part 62257 1 = true := by decide +kernel
theorem at62257p2 : part 62257 2 = true := by decide +kernel
theorem at62257p3 : part 62257 3 = true := by decide +kernel
theorem tested62257 : Done 62257 62258 := one (join at62257p0 at62257p1 at62257p2 at62257p3)
theorem at62258 : batch kept 62258 2 = true := by decide +kernel
theorem tested62258 : Done 62258 62260 := lane at62258
theorem at62260p0 : part 62260 0 = true := by decide +kernel
theorem at62260p1 : part 62260 1 = true := by decide +kernel
theorem at62260p2 : part 62260 2 = true := by decide +kernel
theorem at62260p3 : part 62260 3 = true := by decide +kernel
theorem tested62260 : Done 62260 62261 := one (join at62260p0 at62260p1 at62260p2 at62260p3)
theorem at62261 : batch kept 62261 3 = true := by decide +kernel
theorem tested62261 : Done 62261 62264 := lane at62261
theorem at62264 : job kept 62264 = true := by decide +kernel
theorem tested62264 : Done 62264 62265 := one at62264
theorem at62265 : job kept 62265 = true := by decide +kernel
theorem tested62265 : Done 62265 62266 := one at62265
theorem at62266p0 : part 62266 0 = true := by decide +kernel
theorem at62266p1 : part 62266 1 = true := by decide +kernel
theorem at62266p2 : part 62266 2 = true := by decide +kernel
theorem at62266p3 : part 62266 3 = true := by decide +kernel
theorem tested62266 : Done 62266 62267 := one (join at62266p0 at62266p1 at62266p2 at62266p3)
theorem at62267 : batch kept 62267 2 = true := by decide +kernel
theorem tested62267 : Done 62267 62269 := lane at62267
theorem at62269 : batch kept 62269 2 = true := by decide +kernel
theorem tested62269 : Done 62269 62271 := lane at62269
theorem at62271 : job kept 62271 = true := by decide +kernel
theorem tested62271 : Done 62271 62272 := one at62271
theorem at62272 : job kept 62272 = true := by decide +kernel
theorem tested62272 : Done 62272 62273 := one at62272
theorem at62273 : job kept 62273 = true := by decide +kernel
theorem tested62273 : Done 62273 62274 := one at62273
theorem at62274 : job kept 62274 = true := by decide +kernel
theorem tested62274 : Done 62274 62275 := one at62274
theorem at62275 : job kept 62275 = true := by decide +kernel
theorem tested62275 : Done 62275 62276 := one at62275
theorem at62276 : batch kept 62276 2 = true := by decide +kernel
theorem tested62276 : Done 62276 62278 := lane at62276
theorem at62278 : job kept 62278 = true := by decide +kernel
theorem tested62278 : Done 62278 62279 := one at62278
theorem at62279 : job kept 62279 = true := by decide +kernel
theorem tested62279 : Done 62279 62280 := one at62279
theorem at62280 : job kept 62280 = true := by decide +kernel
theorem tested62280 : Done 62280 62281 := one at62280
theorem at62281p0 : part 62281 0 = true := by decide +kernel
theorem at62281p1 : part 62281 1 = true := by decide +kernel
theorem at62281p2 : part 62281 2 = true := by decide +kernel
theorem at62281p3 : part 62281 3 = true := by decide +kernel
theorem tested62281 : Done 62281 62282 := one (join at62281p0 at62281p1 at62281p2 at62281p3)
theorem at62282 : batch kept 62282 2 = true := by decide +kernel
theorem tested62282 : Done 62282 62284 := lane at62282
theorem at62284p0 : part 62284 0 = true := by decide +kernel
theorem at62284p1 : part 62284 1 = true := by decide +kernel
theorem at62284p2 : part 62284 2 = true := by decide +kernel
theorem at62284p3 : part 62284 3 = true := by decide +kernel
theorem tested62284 : Done 62284 62285 := one (join at62284p0 at62284p1 at62284p2 at62284p3)
theorem at62285 : job kept 62285 = true := by decide +kernel
theorem tested62285 : Done 62285 62286 := one at62285
theorem at62286 : job kept 62286 = true := by decide +kernel
theorem tested62286 : Done 62286 62287 := one at62286
theorem at62287 : batch kept 62287 2 = true := by decide +kernel
theorem tested62287 : Done 62287 62289 := lane at62287
theorem at62289 : job kept 62289 = true := by decide +kernel
theorem tested62289 : Done 62289 62290 := one at62289
theorem at62290 : job kept 62290 = true := by decide +kernel
theorem tested62290 : Done 62290 62291 := one at62290
theorem at62291 : job kept 62291 = true := by decide +kernel
theorem tested62291 : Done 62291 62292 := one at62291
theorem at62292 : job kept 62292 = true := by decide +kernel
theorem tested62292 : Done 62292 62293 := one at62292
theorem at62293 : batch kept 62293 2 = true := by decide +kernel
theorem tested62293 : Done 62293 62295 := lane at62293
theorem at62295 : job kept 62295 = true := by decide +kernel
theorem tested62295 : Done 62295 62296 := one at62295
theorem at62296p0 : part 62296 0 = true := by decide +kernel
theorem at62296p1 : part 62296 1 = true := by decide +kernel
theorem at62296p2 : part 62296 2 = true := by decide +kernel
theorem at62296p3 : part 62296 3 = true := by decide +kernel
theorem tested62296 : Done 62296 62297 := one (join at62296p0 at62296p1 at62296p2 at62296p3)
theorem at62297 : batch kept 62297 2 = true := by decide +kernel
theorem tested62297 : Done 62297 62299 := lane at62297
theorem at62299 : job kept 62299 = true := by decide +kernel
theorem tested62299 : Done 62299 62300 := one at62299
theorem at62300 : batch kept 62300 2 = true := by decide +kernel
theorem tested62300 : Done 62300 62302 := lane at62300
theorem at62302 : job kept 62302 = true := by decide +kernel
theorem tested62302 : Done 62302 62303 := one at62302
theorem at62303 : job kept 62303 = true := by decide +kernel
theorem tested62303 : Done 62303 62304 := one at62303
theorem at62304 : job kept 62304 = true := by decide +kernel
theorem tested62304 : Done 62304 62305 := one at62304
theorem at62305p0 : part 62305 0 = true := by decide +kernel
theorem at62305p1 : part 62305 1 = true := by decide +kernel
theorem at62305p2 : part 62305 2 = true := by decide +kernel
theorem at62305p3 : part 62305 3 = true := by decide +kernel
theorem tested62305 : Done 62305 62306 := one (join at62305p0 at62305p1 at62305p2 at62305p3)
theorem at62306 : batch kept 62306 2 = true := by decide +kernel
theorem tested62306 : Done 62306 62308 := lane at62306
theorem at62308p0 : part 62308 0 = true := by decide +kernel
theorem at62308p1 : part 62308 1 = true := by decide +kernel
theorem at62308p2 : part 62308 2 = true := by decide +kernel
theorem at62308p3 : part 62308 3 = true := by decide +kernel
theorem tested62308 : Done 62308 62309 := one (join at62308p0 at62308p1 at62308p2 at62308p3)
theorem at62309 : batch kept 62309 2 = true := by decide +kernel
theorem tested62309 : Done 62309 62311 := lane at62309
theorem at62311 : batch kept 62311 2 = true := by decide +kernel
theorem tested62311 : Done 62311 62313 := lane at62311
theorem at62313 : job kept 62313 = true := by decide +kernel
theorem tested62313 : Done 62313 62314 := one at62313
theorem at62314 : job kept 62314 = true := by decide +kernel
theorem tested62314 : Done 62314 62315 := one at62314
theorem at62315 : job kept 62315 = true := by decide +kernel
theorem tested62315 : Done 62315 62316 := one at62315
theorem at62316 : job kept 62316 = true := by decide +kernel
theorem tested62316 : Done 62316 62317 := one at62316
theorem at62317 : batch kept 62317 3 = true := by decide +kernel
theorem tested62317 : Done 62317 62320 := lane at62317
theorem at62320p0 : part 62320 0 = true := by decide +kernel
theorem at62320p1 : part 62320 1 = true := by decide +kernel
theorem at62320p2 : part 62320 2 = true := by decide +kernel
theorem at62320p3 : part 62320 3 = true := by decide +kernel
theorem tested62320 : Done 62320 62321 := one (join at62320p0 at62320p1 at62320p2 at62320p3)
theorem at62321 : job kept 62321 = true := by decide +kernel
theorem tested62321 : Done 62321 62322 := one at62321
theorem at62322 : job kept 62322 = true := by decide +kernel
theorem tested62322 : Done 62322 62323 := one at62322
theorem at62323 : job kept 62323 = true := by decide +kernel
theorem tested62323 : Done 62323 62324 := one at62323
theorem at62324 : batch kept 62324 2 = true := by decide +kernel
theorem tested62324 : Done 62324 62326 := lane at62324
theorem at62326 : job kept 62326 = true := by decide +kernel
theorem tested62326 : Done 62326 62327 := one at62326
theorem at62327 : batch kept 62327 2 = true := by decide +kernel
theorem tested62327 : Done 62327 62329 := lane at62327
theorem at62329p0 : part 62329 0 = true := by decide +kernel
theorem at62329p1 : part 62329 1 = true := by decide +kernel
theorem at62329p2 : part 62329 2 = true := by decide +kernel
theorem at62329p3 : part 62329 3 = true := by decide +kernel
theorem tested62329 : Done 62329 62330 := one (join at62329p0 at62329p1 at62329p2 at62329p3)
theorem at62330 : batch kept 62330 2 = true := by decide +kernel
theorem tested62330 : Done 62330 62332 := lane at62330
theorem at62332 : job kept 62332 = true := by decide +kernel
theorem tested62332 : Done 62332 62333 := one at62332
theorem at62333 : job kept 62333 = true := by decide +kernel
theorem tested62333 : Done 62333 62334 := one at62333
theorem at62334 : job kept 62334 = true := by decide +kernel
theorem tested62334 : Done 62334 62335 := one at62334
theorem at62335 : job kept 62335 = true := by decide +kernel
theorem tested62335 : Done 62335 62336 := one at62335
theorem at62336 : job kept 62336 = true := by decide +kernel
theorem tested62336 : Done 62336 62337 := one at62336
theorem at62337 : job kept 62337 = true := by decide +kernel
theorem tested62337 : Done 62337 62338 := one at62337
theorem at62338 : batch kept 62338 2 = true := by decide +kernel
theorem tested62338 : Done 62338 62340 := lane at62338
theorem at62340 : job kept 62340 = true := by decide +kernel
theorem tested62340 : Done 62340 62341 := one at62340
theorem at62341 : job kept 62341 = true := by decide +kernel
theorem tested62341 : Done 62341 62342 := one at62341
theorem at62342 : batch kept 62342 2 = true := by decide +kernel
theorem tested62342 : Done 62342 62344 := lane at62342
theorem at62344p0 : part 62344 0 = true := by decide +kernel
theorem at62344p1 : part 62344 1 = true := by decide +kernel
theorem at62344p2 : part 62344 2 = true := by decide +kernel
theorem at62344p3 : part 62344 3 = true := by decide +kernel
theorem tested62344 : Done 62344 62345 := one (join at62344p0 at62344p1 at62344p2 at62344p3)
theorem at62345 : job kept 62345 = true := by decide +kernel
theorem tested62345 : Done 62345 62346 := one at62345
theorem at62346 : job kept 62346 = true := by decide +kernel
theorem tested62346 : Done 62346 62347 := one at62346
theorem at62347 : batch kept 62347 2 = true := by decide +kernel
theorem tested62347 : Done 62347 62349 := lane at62347
theorem at62349 : job kept 62349 = true := by decide +kernel
theorem tested62349 : Done 62349 62350 := one at62349
theorem at62350 : job kept 62350 = true := by decide +kernel
theorem tested62350 : Done 62350 62351 := one at62350
theorem at62351 : batch kept 62351 2 = true := by decide +kernel
theorem tested62351 : Done 62351 62353 := lane at62351
theorem at62353 : job kept 62353 = true := by decide +kernel
theorem tested62353 : Done 62353 62354 := one at62353
theorem at62354 : batch kept 62354 2 = true := by decide +kernel
theorem tested62354 : Done 62354 62356 := lane at62354
theorem at62356p0 : part 62356 0 = true := by decide +kernel
theorem at62356p1 : part 62356 1 = true := by decide +kernel
theorem at62356p2 : part 62356 2 = true := by decide +kernel
theorem at62356p3 : part 62356 3 = true := by decide +kernel
theorem tested62356 : Done 62356 62357 := one (join at62356p0 at62356p1 at62356p2 at62356p3)
theorem at62357 : batch kept 62357 2 = true := by decide +kernel
theorem tested62357 : Done 62357 62359 := lane at62357
theorem at62359 : job kept 62359 = true := by decide +kernel
theorem tested62359 : Done 62359 62360 := one at62359
theorem at62360 : job kept 62360 = true := by decide +kernel
theorem tested62360 : Done 62360 62361 := one at62360
theorem at62361 : job kept 62361 = true := by decide +kernel
theorem tested62361 : Done 62361 62362 := one at62361
theorem at62362 : job kept 62362 = true := by decide +kernel
theorem tested62362 : Done 62362 62363 := one at62362
theorem at62363 : job kept 62363 = true := by decide +kernel
theorem tested62363 : Done 62363 62364 := one at62363
theorem at62364 : job kept 62364 = true := by decide +kernel
theorem tested62364 : Done 62364 62365 := one at62364
theorem at62365 : job kept 62365 = true := by decide +kernel
theorem tested62365 : Done 62365 62366 := one at62365
theorem at62366 : batch kept 62366 2 = true := by decide +kernel
theorem tested62366 : Done 62366 62368 := lane at62366
theorem at62368 : job kept 62368 = true := by decide +kernel
theorem tested62368 : Done 62368 62369 := one at62368
theorem at62369 : job kept 62369 = true := by decide +kernel
theorem tested62369 : Done 62369 62370 := one at62369
theorem at62370 : job kept 62370 = true := by decide +kernel
theorem tested62370 : Done 62370 62371 := one at62370
theorem at62371 : job kept 62371 = true := by decide +kernel
theorem tested62371 : Done 62371 62372 := one at62371
theorem at62372 : batch kept 62372 2 = true := by decide +kernel
theorem tested62372 : Done 62372 62374 := lane at62372
theorem at62374 : job kept 62374 = true := by decide +kernel
theorem tested62374 : Done 62374 62375 := one at62374
theorem at62375 : job kept 62375 = true := by decide +kernel
theorem tested62375 : Done 62375 62376 := one at62375
theorem at62376p0 : part 62376 0 = true := by decide +kernel
theorem at62376p1 : part 62376 1 = true := by decide +kernel
theorem at62376p2 : part 62376 2 = true := by decide +kernel
theorem at62376p3 : part 62376 3 = true := by decide +kernel
theorem tested62376 : Done 62376 62377 := one (join at62376p0 at62376p1 at62376p2 at62376p3)
theorem at62377 : job kept 62377 = true := by decide +kernel
theorem tested62377 : Done 62377 62378 := one at62377
theorem at62378 : batch kept 62378 2 = true := by decide +kernel
theorem tested62378 : Done 62378 62380 := lane at62378
theorem at62380 : job kept 62380 = true := by decide +kernel
theorem tested62380 : Done 62380 62381 := one at62380
theorem at62381 : batch kept 62381 2 = true := by decide +kernel
theorem tested62381 : Done 62381 62383 := lane at62381
theorem at62383 : job kept 62383 = true := by decide +kernel
theorem tested62383 : Done 62383 62384 := one at62383
theorem at62384 : job kept 62384 = true := by decide +kernel
theorem tested62384 : Done 62384 62385 := one at62384
theorem at62385p0 : part 62385 0 = true := by decide +kernel
theorem at62385p1 : part 62385 1 = true := by decide +kernel
theorem at62385p2 : part 62385 2 = true := by decide +kernel
theorem at62385p3 : part 62385 3 = true := by decide +kernel
theorem tested62385 : Done 62385 62386 := one (join at62385p0 at62385p1 at62385p2 at62385p3)
theorem at62386p0 : part 62386 0 = true := by decide +kernel
theorem at62386p1 : part 62386 1 = true := by decide +kernel
theorem at62386p2 : part 62386 2 = true := by decide +kernel
theorem at62386p3 : part 62386 3 = true := by decide +kernel
theorem tested62386 : Done 62386 62387 := one (join at62386p0 at62386p1 at62386p2 at62386p3)
theorem at62387 : batch kept 62387 2 = true := by decide +kernel
theorem tested62387 : Done 62387 62389 := lane at62387
theorem at62389 : job kept 62389 = true := by decide +kernel
theorem tested62389 : Done 62389 62390 := one at62389
theorem at62390 : batch kept 62390 2 = true := by decide +kernel
theorem tested62390 : Done 62390 62392 := lane at62390
theorem at62392 : job kept 62392 = true := by decide +kernel
theorem tested62392 : Done 62392 62393 := one at62392
theorem at62393 : job kept 62393 = true := by decide +kernel
theorem tested62393 : Done 62393 62394 := one at62393
theorem at62394 : job kept 62394 = true := by decide +kernel
theorem tested62394 : Done 62394 62395 := one at62394
theorem at62395 : batch kept 62395 2 = true := by decide +kernel
theorem tested62395 : Done 62395 62397 := lane at62395
theorem at62397 : job kept 62397 = true := by decide +kernel
theorem tested62397 : Done 62397 62398 := one at62397
theorem at62398 : batch kept 62398 2 = true := by decide +kernel
theorem tested62398 : Done 62398 62400 := lane at62398
theorem at62400 : job kept 62400 = true := by decide +kernel
theorem tested62400 : Done 62400 62401 := one at62400
theorem at62401p0 : part 62401 0 = true := by decide +kernel
theorem at62401p1 : part 62401 1 = true := by decide +kernel
theorem at62401p2 : part 62401 2 = true := by decide +kernel
theorem at62401p3 : part 62401 3 = true := by decide +kernel
theorem tested62401 : Done 62401 62402 := one (join at62401p0 at62401p1 at62401p2 at62401p3)
theorem at62402 : batch kept 62402 2 = true := by decide +kernel
theorem tested62402 : Done 62402 62404 := lane at62402
theorem at62404p0 : part 62404 0 = true := by decide +kernel
theorem at62404p1 : part 62404 1 = true := by decide +kernel
theorem at62404p2 : part 62404 2 = true := by decide +kernel
theorem at62404p3 : part 62404 3 = true := by decide +kernel
theorem tested62404 : Done 62404 62405 := one (join at62404p0 at62404p1 at62404p2 at62404p3)
theorem at62405 : job kept 62405 = true := by decide +kernel
theorem tested62405 : Done 62405 62406 := one at62405
theorem at62406 : job kept 62406 = true := by decide +kernel
theorem tested62406 : Done 62406 62407 := one at62406
theorem at62407 : batch kept 62407 2 = true := by decide +kernel
theorem tested62407 : Done 62407 62409 := lane at62407
theorem at62409 : job kept 62409 = true := by decide +kernel
theorem tested62409 : Done 62409 62410 := one at62409

theorem page62141 : Done 62141 62410 :=
  (pair (pair (pair (pair (pair (pair (pair tested62141 (pair tested62143 tested62145)) (pair tested62146 (pair tested62147 tested62148))) (pair (pair tested62149 (pair tested62151 tested62152)) (pair (pair tested62153 tested62154) (pair tested62155 tested62156)))) (pair (pair (pair tested62158 (pair tested62160 tested62161)) (pair tested62162 (pair tested62164 tested62165))) (pair (pair tested62166 (pair tested62167 tested62169)) (pair (pair tested62170 tested62171) (pair tested62173 tested62175))))) (pair (pair (pair (pair tested62176 (pair tested62177 tested62179)) (pair tested62180 (pair tested62182 tested62183))) (pair (pair tested62184 (pair tested62185 tested62186)) (pair (pair tested62188 tested62189) (pair tested62190 tested62191)))) (pair (pair (pair tested62193 (pair tested62194 tested62195)) (pair tested62196 (pair tested62197 tested62199))) (pair (pair tested62200 (pair tested62201 tested62202)) (pair (pair tested62203 tested62204) (pair tested62205 tested62206)))))) (pair (pair (pair (pair (pair tested62207 (pair tested62208 tested62209)) (pair tested62210 (pair tested62212 tested62213))) (pair (pair tested62214 (pair tested62215 tested62216)) (pair (pair tested62217 tested62218) (pair tested62219 tested62221)))) (pair (pair (pair tested62223 (pair tested62224 tested62225)) (pair tested62226 (pair tested62227 tested62229))) (pair (pair tested62230 (pair tested62231 tested62232)) (pair (pair tested62233 tested62234) (pair tested62236 tested62237))))) (pair (pair (pair (pair tested62239 (pair tested62240 tested62241)) (pair tested62242 (pair tested62244 tested62245))) (pair (pair tested62246 (pair tested62248 tested62249)) (pair (pair tested62250 tested62251) (pair tested62252 tested62254)))) (pair (pair (pair tested62255 (pair tested62256 tested62257)) (pair (pair tested62258 tested62260) (pair tested62261 tested62264))) (pair (pair tested62265 (pair tested62266 tested62267)) (pair (pair tested62269 tested62271) (pair tested62272 tested62273))))))) (pair (pair (pair (pair (pair (pair tested62274 (pair tested62275 tested62276)) (pair tested62278 (pair tested62279 tested62280))) (pair (pair tested62281 (pair tested62282 tested62284)) (pair (pair tested62285 tested62286) (pair tested62287 tested62289)))) (pair (pair (pair tested62290 (pair tested62291 tested62292)) (pair tested62293 (pair tested62295 tested62296))) (pair (pair tested62297 (pair tested62299 tested62300)) (pair (pair tested62302 tested62303) (pair tested62304 tested62305))))) (pair (pair (pair (pair tested62306 (pair tested62308 tested62309)) (pair tested62311 (pair tested62313 tested62314))) (pair (pair tested62315 (pair tested62316 tested62317)) (pair (pair tested62320 tested62321) (pair tested62322 tested62323)))) (pair (pair (pair tested62324 (pair tested62326 tested62327)) (pair (pair tested62329 tested62330) (pair tested62332 tested62333))) (pair (pair tested62334 (pair tested62335 tested62336)) (pair (pair tested62337 tested62338) (pair tested62340 tested62341)))))) (pair (pair (pair (pair (pair tested62342 (pair tested62344 tested62345)) (pair tested62346 (pair tested62347 tested62349))) (pair (pair tested62350 (pair tested62351 tested62353)) (pair (pair tested62354 tested62356) (pair tested62357 tested62359)))) (pair (pair (pair tested62360 (pair tested62361 tested62362)) (pair tested62363 (pair tested62364 tested62365))) (pair (pair tested62366 (pair tested62368 tested62369)) (pair (pair tested62370 tested62371) (pair tested62372 tested62374))))) (pair (pair (pair (pair tested62375 (pair tested62376 tested62377)) (pair tested62378 (pair tested62380 tested62381))) (pair (pair tested62383 (pair tested62384 tested62385)) (pair (pair tested62386 tested62387) (pair tested62389 tested62390)))) (pair (pair (pair tested62392 (pair tested62393 tested62394)) (pair (pair tested62395 tested62397) (pair tested62398 tested62400))) (pair (pair tested62401 (pair tested62402 tested62404)) (pair (pair tested62405 tested62406) (pair tested62407 tested62409))))))))

end A366724.Junco
#print axioms A366724.Junco.page62141
