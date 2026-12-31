import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at21188 : job kept 21188 = true := by decide +kernel
theorem tested21188 : Done 21188 21189 := one at21188
theorem at21189 : job kept 21189 = true := by decide +kernel
theorem tested21189 : Done 21189 21190 := one at21189
theorem at21190p0 : part 21190 0 = true := by decide +kernel
theorem at21190p1 : part 21190 1 = true := by decide +kernel
theorem at21190p2 : part 21190 2 = true := by decide +kernel
theorem at21190p3 : part 21190 3 = true := by decide +kernel
theorem tested21190 : Done 21190 21191 := one (join at21190p0 at21190p1 at21190p2 at21190p3)
theorem at21191 : job kept 21191 = true := by decide +kernel
theorem tested21191 : Done 21191 21192 := one at21191
theorem at21192 : job kept 21192 = true := by decide +kernel
theorem tested21192 : Done 21192 21193 := one at21192
theorem at21193p0 : part 21193 0 = true := by decide +kernel
theorem at21193p1 : part 21193 1 = true := by decide +kernel
theorem at21193p2 : part 21193 2 = true := by decide +kernel
theorem at21193p3 : part 21193 3 = true := by decide +kernel
theorem tested21193 : Done 21193 21194 := one (join at21193p0 at21193p1 at21193p2 at21193p3)
theorem at21194 : job kept 21194 = true := by decide +kernel
theorem tested21194 : Done 21194 21195 := one at21194
theorem at21195 : job kept 21195 = true := by decide +kernel
theorem tested21195 : Done 21195 21196 := one at21195
theorem at21196p0 : part 21196 0 = true := by decide +kernel
theorem at21196p1 : part 21196 1 = true := by decide +kernel
theorem at21196p2 : part 21196 2 = true := by decide +kernel
theorem at21196p3 : part 21196 3 = true := by decide +kernel
theorem tested21196 : Done 21196 21197 := one (join at21196p0 at21196p1 at21196p2 at21196p3)
theorem at21197 : job kept 21197 = true := by decide +kernel
theorem tested21197 : Done 21197 21198 := one at21197
theorem at21198 : job kept 21198 = true := by decide +kernel
theorem tested21198 : Done 21198 21199 := one at21198
theorem at21199 : job kept 21199 = true := by decide +kernel
theorem tested21199 : Done 21199 21200 := one at21199
theorem at21200 : job kept 21200 = true := by decide +kernel
theorem tested21200 : Done 21200 21201 := one at21200
theorem at21201p0 : part 21201 0 = true := by decide +kernel
theorem at21201p1 : part 21201 1 = true := by decide +kernel
theorem at21201p2 : part 21201 2 = true := by decide +kernel
theorem at21201p3 : part 21201 3 = true := by decide +kernel
theorem tested21201 : Done 21201 21202 := one (join at21201p0 at21201p1 at21201p2 at21201p3)
theorem at21202 : job kept 21202 = true := by decide +kernel
theorem tested21202 : Done 21202 21203 := one at21202
theorem at21203 : job kept 21203 = true := by decide +kernel
theorem tested21203 : Done 21203 21204 := one at21203
theorem at21204p0 : part 21204 0 = true := by decide +kernel
theorem at21204p1 : part 21204 1 = true := by decide +kernel
theorem at21204p2 : part 21204 2 = true := by decide +kernel
theorem at21204p3 : part 21204 3 = true := by decide +kernel
theorem tested21204 : Done 21204 21205 := one (join at21204p0 at21204p1 at21204p2 at21204p3)
theorem at21205 : job kept 21205 = true := by decide +kernel
theorem tested21205 : Done 21205 21206 := one at21205
theorem at21206 : batch kept 21206 2 = true := by decide +kernel
theorem tested21206 : Done 21206 21208 := lane at21206
theorem at21208 : job kept 21208 = true := by decide +kernel
theorem tested21208 : Done 21208 21209 := one at21208
theorem at21209 : job kept 21209 = true := by decide +kernel
theorem tested21209 : Done 21209 21210 := one at21209
theorem at21210 : job kept 21210 = true := by decide +kernel
theorem tested21210 : Done 21210 21211 := one at21210
theorem at21211 : job kept 21211 = true := by decide +kernel
theorem tested21211 : Done 21211 21212 := one at21211
theorem at21212 : batch kept 21212 2 = true := by decide +kernel
theorem tested21212 : Done 21212 21214 := lane at21212
theorem at21214p0 : part 21214 0 = true := by decide +kernel
theorem at21214p1 : part 21214 1 = true := by decide +kernel
theorem at21214p2 : part 21214 2 = true := by decide +kernel
theorem at21214p3 : part 21214 3 = true := by decide +kernel
theorem tested21214 : Done 21214 21215 := one (join at21214p0 at21214p1 at21214p2 at21214p3)
theorem at21215 : job kept 21215 = true := by decide +kernel
theorem tested21215 : Done 21215 21216 := one at21215
theorem at21216p0 : part 21216 0 = true := by decide +kernel
theorem at21216p1 : part 21216 1 = true := by decide +kernel
theorem at21216p2 : part 21216 2 = true := by decide +kernel
theorem at21216p3 : part 21216 3 = true := by decide +kernel
theorem tested21216 : Done 21216 21217 := one (join at21216p0 at21216p1 at21216p2 at21216p3)
theorem at21217p0 : part 21217 0 = true := by decide +kernel
theorem at21217p1 : part 21217 1 = true := by decide +kernel
theorem at21217p2 : part 21217 2 = true := by decide +kernel
theorem at21217p3 : part 21217 3 = true := by decide +kernel
theorem tested21217 : Done 21217 21218 := one (join at21217p0 at21217p1 at21217p2 at21217p3)
theorem at21218 : job kept 21218 = true := by decide +kernel
theorem tested21218 : Done 21218 21219 := one at21218
theorem at21219 : job kept 21219 = true := by decide +kernel
theorem tested21219 : Done 21219 21220 := one at21219
theorem at21220p0 : part 21220 0 = true := by decide +kernel
theorem at21220p1 : part 21220 1 = true := by decide +kernel
theorem at21220p2 : part 21220 2 = true := by decide +kernel
theorem at21220p3 : part 21220 3 = true := by decide +kernel
theorem tested21220 : Done 21220 21221 := one (join at21220p0 at21220p1 at21220p2 at21220p3)
theorem at21221 : batch kept 21221 2 = true := by decide +kernel
theorem tested21221 : Done 21221 21223 := lane at21221
theorem at21223 : job kept 21223 = true := by decide +kernel
theorem tested21223 : Done 21223 21224 := one at21223
theorem at21224 : job kept 21224 = true := by decide +kernel
theorem tested21224 : Done 21224 21225 := one at21224
theorem at21225p0 : part 21225 0 = true := by decide +kernel
theorem at21225p1 : part 21225 1 = true := by decide +kernel
theorem at21225p2 : part 21225 2 = true := by decide +kernel
theorem at21225p3 : part 21225 3 = true := by decide +kernel
theorem tested21225 : Done 21225 21226 := one (join at21225p0 at21225p1 at21225p2 at21225p3)
theorem at21226p0 : part 21226 0 = true := by decide +kernel
theorem at21226p1 : part 21226 1 = true := by decide +kernel
theorem at21226p2 : part 21226 2 = true := by decide +kernel
theorem at21226p3 : part 21226 3 = true := by decide +kernel
theorem tested21226 : Done 21226 21227 := one (join at21226p0 at21226p1 at21226p2 at21226p3)
theorem at21227 : job kept 21227 = true := by decide +kernel
theorem tested21227 : Done 21227 21228 := one at21227
theorem at21228 : job kept 21228 = true := by decide +kernel
theorem tested21228 : Done 21228 21229 := one at21228
theorem at21229 : job kept 21229 = true := by decide +kernel
theorem tested21229 : Done 21229 21230 := one at21229
theorem at21230 : job kept 21230 = true := by decide +kernel
theorem tested21230 : Done 21230 21231 := one at21230
theorem at21231 : job kept 21231 = true := by decide +kernel
theorem tested21231 : Done 21231 21232 := one at21231
theorem at21232p0 : part 21232 0 = true := by decide +kernel
theorem at21232p1 : part 21232 1 = true := by decide +kernel
theorem at21232p2 : part 21232 2 = true := by decide +kernel
theorem at21232p3 : part 21232 3 = true := by decide +kernel
theorem tested21232 : Done 21232 21233 := one (join at21232p0 at21232p1 at21232p2 at21232p3)
theorem at21233 : job kept 21233 = true := by decide +kernel
theorem tested21233 : Done 21233 21234 := one at21233
theorem at21234 : job kept 21234 = true := by decide +kernel
theorem tested21234 : Done 21234 21235 := one at21234
theorem at21235 : job kept 21235 = true := by decide +kernel
theorem tested21235 : Done 21235 21236 := one at21235
theorem at21236 : job kept 21236 = true := by decide +kernel
theorem tested21236 : Done 21236 21237 := one at21236
theorem at21237 : job kept 21237 = true := by decide +kernel
theorem tested21237 : Done 21237 21238 := one at21237
theorem at21238 : job kept 21238 = true := by decide +kernel
theorem tested21238 : Done 21238 21239 := one at21238
theorem at21239 : job kept 21239 = true := by decide +kernel
theorem tested21239 : Done 21239 21240 := one at21239
theorem at21240p0 : part 21240 0 = true := by decide +kernel
theorem at21240p1 : part 21240 1 = true := by decide +kernel
theorem at21240p2 : part 21240 2 = true := by decide +kernel
theorem at21240p3 : part 21240 3 = true := by decide +kernel
theorem tested21240 : Done 21240 21241 := one (join at21240p0 at21240p1 at21240p2 at21240p3)
theorem at21241p0 : part 21241 0 = true := by decide +kernel
theorem at21241p1 : part 21241 1 = true := by decide +kernel
theorem at21241p2 : part 21241 2 = true := by decide +kernel
theorem at21241p3 : part 21241 3 = true := by decide +kernel
theorem tested21241 : Done 21241 21242 := one (join at21241p0 at21241p1 at21241p2 at21241p3)
theorem at21242 : batch kept 21242 2 = true := by decide +kernel
theorem tested21242 : Done 21242 21244 := lane at21242
theorem at21244p0 : part 21244 0 = true := by decide +kernel
theorem at21244p1 : part 21244 1 = true := by decide +kernel
theorem at21244p2 : part 21244 2 = true := by decide +kernel
theorem at21244p3 : part 21244 3 = true := by decide +kernel
theorem tested21244 : Done 21244 21245 := one (join at21244p0 at21244p1 at21244p2 at21244p3)
theorem at21245 : job kept 21245 = true := by decide +kernel
theorem tested21245 : Done 21245 21246 := one at21245
theorem at21246p0 : part 21246 0 = true := by decide +kernel
theorem at21246p1 : part 21246 1 = true := by decide +kernel
theorem at21246p2 : part 21246 2 = true := by decide +kernel
theorem at21246p3 : part 21246 3 = true := by decide +kernel
theorem tested21246 : Done 21246 21247 := one (join at21246p0 at21246p1 at21246p2 at21246p3)
theorem at21247 : job kept 21247 = true := by decide +kernel
theorem tested21247 : Done 21247 21248 := one at21247
theorem at21248 : job kept 21248 = true := by decide +kernel
theorem tested21248 : Done 21248 21249 := one at21248
theorem at21249p0 : part 21249 0 = true := by decide +kernel
theorem at21249p1 : part 21249 1 = true := by decide +kernel
theorem at21249p2 : part 21249 2 = true := by decide +kernel
theorem at21249p3 : part 21249 3 = true := by decide +kernel
theorem tested21249 : Done 21249 21250 := one (join at21249p0 at21249p1 at21249p2 at21249p3)
theorem at21250 : job kept 21250 = true := by decide +kernel
theorem tested21250 : Done 21250 21251 := one at21250
theorem at21251 : job kept 21251 = true := by decide +kernel
theorem tested21251 : Done 21251 21252 := one at21251
theorem at21252 : job kept 21252 = true := by decide +kernel
theorem tested21252 : Done 21252 21253 := one at21252
theorem at21253 : job kept 21253 = true := by decide +kernel
theorem tested21253 : Done 21253 21254 := one at21253
theorem at21254 : job kept 21254 = true := by decide +kernel
theorem tested21254 : Done 21254 21255 := one at21254
theorem at21255 : job kept 21255 = true := by decide +kernel
theorem tested21255 : Done 21255 21256 := one at21255
theorem at21256p0 : part 21256 0 = true := by decide +kernel
theorem at21256p1 : part 21256 1 = true := by decide +kernel
theorem at21256p2 : part 21256 2 = true := by decide +kernel
theorem at21256p3 : part 21256 3 = true := by decide +kernel
theorem tested21256 : Done 21256 21257 := one (join at21256p0 at21256p1 at21256p2 at21256p3)
theorem at21257 : job kept 21257 = true := by decide +kernel
theorem tested21257 : Done 21257 21258 := one at21257
theorem at21258 : job kept 21258 = true := by decide +kernel
theorem tested21258 : Done 21258 21259 := one at21258
theorem at21259 : job kept 21259 = true := by decide +kernel
theorem tested21259 : Done 21259 21260 := one at21259
theorem at21260 : job kept 21260 = true := by decide +kernel
theorem tested21260 : Done 21260 21261 := one at21260
theorem at21261 : job kept 21261 = true := by decide +kernel
theorem tested21261 : Done 21261 21262 := one at21261
theorem at21262 : job kept 21262 = true := by decide +kernel
theorem tested21262 : Done 21262 21263 := one at21262
theorem at21263 : job kept 21263 = true := by decide +kernel
theorem tested21263 : Done 21263 21264 := one at21263
theorem at21264p0 : part 21264 0 = true := by decide +kernel
theorem at21264p1 : part 21264 1 = true := by decide +kernel
theorem at21264p2 : part 21264 2 = true := by decide +kernel
theorem at21264p3 : part 21264 3 = true := by decide +kernel
theorem tested21264 : Done 21264 21265 := one (join at21264p0 at21264p1 at21264p2 at21264p3)
theorem at21265p0 : part 21265 0 = true := by decide +kernel
theorem at21265p1 : part 21265 1 = true := by decide +kernel
theorem at21265p2 : part 21265 2 = true := by decide +kernel
theorem at21265p3 : part 21265 3 = true := by decide +kernel
theorem tested21265 : Done 21265 21266 := one (join at21265p0 at21265p1 at21265p2 at21265p3)
theorem at21266 : batch kept 21266 2 = true := by decide +kernel
theorem tested21266 : Done 21266 21268 := lane at21266
theorem at21268p0 : part 21268 0 = true := by decide +kernel
theorem at21268p1 : part 21268 1 = true := by decide +kernel
theorem at21268p2 : part 21268 2 = true := by decide +kernel
theorem at21268p3 : part 21268 3 = true := by decide +kernel
theorem tested21268 : Done 21268 21269 := one (join at21268p0 at21268p1 at21268p2 at21268p3)
theorem at21269 : job kept 21269 = true := by decide +kernel
theorem tested21269 : Done 21269 21270 := one at21269
theorem at21270 : job kept 21270 = true := by decide +kernel
theorem tested21270 : Done 21270 21271 := one at21270
theorem at21271 : job kept 21271 = true := by decide +kernel
theorem tested21271 : Done 21271 21272 := one at21271
theorem at21272 : job kept 21272 = true := by decide +kernel
theorem tested21272 : Done 21272 21273 := one at21272
theorem at21273 : job kept 21273 = true := by decide +kernel
theorem tested21273 : Done 21273 21274 := one at21273
theorem at21274p0 : part 21274 0 = true := by decide +kernel
theorem at21274p1 : part 21274 1 = true := by decide +kernel
theorem at21274p2 : part 21274 2 = true := by decide +kernel
theorem at21274p3 : part 21274 3 = true := by decide +kernel
theorem tested21274 : Done 21274 21275 := one (join at21274p0 at21274p1 at21274p2 at21274p3)
theorem at21275 : job kept 21275 = true := by decide +kernel
theorem tested21275 : Done 21275 21276 := one at21275
theorem at21276 : job kept 21276 = true := by decide +kernel
theorem tested21276 : Done 21276 21277 := one at21276
theorem at21277 : batch kept 21277 2 = true := by decide +kernel
theorem tested21277 : Done 21277 21279 := lane at21277
theorem at21279 : job kept 21279 = true := by decide +kernel
theorem tested21279 : Done 21279 21280 := one at21279
theorem at21280p0 : part 21280 0 = true := by decide +kernel
theorem at21280p1 : part 21280 1 = true := by decide +kernel
theorem at21280p2 : part 21280 2 = true := by decide +kernel
theorem at21280p3 : part 21280 3 = true := by decide +kernel
theorem tested21280 : Done 21280 21281 := one (join at21280p0 at21280p1 at21280p2 at21280p3)
theorem at21281 : job kept 21281 = true := by decide +kernel
theorem tested21281 : Done 21281 21282 := one at21281
theorem at21282 : job kept 21282 = true := by decide +kernel
theorem tested21282 : Done 21282 21283 := one at21282
theorem at21283 : job kept 21283 = true := by decide +kernel
theorem tested21283 : Done 21283 21284 := one at21283
theorem at21284 : job kept 21284 = true := by decide +kernel
theorem tested21284 : Done 21284 21285 := one at21284
theorem at21285 : job kept 21285 = true := by decide +kernel
theorem tested21285 : Done 21285 21286 := one at21285
theorem at21286p0 : part 21286 0 = true := by decide +kernel
theorem at21286p1 : part 21286 1 = true := by decide +kernel
theorem at21286p2 : part 21286 2 = true := by decide +kernel
theorem at21286p3 : part 21286 3 = true := by decide +kernel
theorem tested21286 : Done 21286 21287 := one (join at21286p0 at21286p1 at21286p2 at21286p3)
theorem at21287 : job kept 21287 = true := by decide +kernel
theorem tested21287 : Done 21287 21288 := one at21287
theorem at21288 : job kept 21288 = true := by decide +kernel
theorem tested21288 : Done 21288 21289 := one at21288
theorem at21289p0 : part 21289 0 = true := by decide +kernel
theorem at21289p1 : part 21289 1 = true := by decide +kernel
theorem at21289p2 : part 21289 2 = true := by decide +kernel
theorem at21289p3 : part 21289 3 = true := by decide +kernel
theorem tested21289 : Done 21289 21290 := one (join at21289p0 at21289p1 at21289p2 at21289p3)
theorem at21290 : job kept 21290 = true := by decide +kernel
theorem tested21290 : Done 21290 21291 := one at21290
theorem at21291 : job kept 21291 = true := by decide +kernel
theorem tested21291 : Done 21291 21292 := one at21291
theorem at21292 : job kept 21292 = true := by decide +kernel
theorem tested21292 : Done 21292 21293 := one at21292
theorem at21293 : job kept 21293 = true := by decide +kernel
theorem tested21293 : Done 21293 21294 := one at21293
theorem at21294 : job kept 21294 = true := by decide +kernel
theorem tested21294 : Done 21294 21295 := one at21294
theorem at21295 : job kept 21295 = true := by decide +kernel
theorem tested21295 : Done 21295 21296 := one at21295
theorem at21296 : job kept 21296 = true := by decide +kernel
theorem tested21296 : Done 21296 21297 := one at21296
theorem at21297 : job kept 21297 = true := by decide +kernel
theorem tested21297 : Done 21297 21298 := one at21297
theorem at21298 : job kept 21298 = true := by decide +kernel
theorem tested21298 : Done 21298 21299 := one at21298
theorem at21299 : job kept 21299 = true := by decide +kernel
theorem tested21299 : Done 21299 21300 := one at21299
theorem at21300p0 : part 21300 0 = true := by decide +kernel
theorem at21300p1 : part 21300 1 = true := by decide +kernel
theorem at21300p2 : part 21300 2 = true := by decide +kernel
theorem at21300p3 : part 21300 3 = true := by decide +kernel
theorem tested21300 : Done 21300 21301 := one (join at21300p0 at21300p1 at21300p2 at21300p3)
theorem at21301 : job kept 21301 = true := by decide +kernel
theorem tested21301 : Done 21301 21302 := one at21301
theorem at21302 : batch kept 21302 2 = true := by decide +kernel
theorem tested21302 : Done 21302 21304 := lane at21302
theorem at21304p0 : part 21304 0 = true := by decide +kernel
theorem at21304p1 : part 21304 1 = true := by decide +kernel
theorem at21304p2 : part 21304 2 = true := by decide +kernel
theorem at21304p3 : part 21304 3 = true := by decide +kernel
theorem tested21304 : Done 21304 21305 := one (join at21304p0 at21304p1 at21304p2 at21304p3)
theorem at21305 : job kept 21305 = true := by decide +kernel
theorem tested21305 : Done 21305 21306 := one at21305
theorem at21306 : job kept 21306 = true := by decide +kernel
theorem tested21306 : Done 21306 21307 := one at21306
theorem at21307 : job kept 21307 = true := by decide +kernel
theorem tested21307 : Done 21307 21308 := one at21307
theorem at21308 : job kept 21308 = true := by decide +kernel
theorem tested21308 : Done 21308 21309 := one at21308
theorem at21309 : job kept 21309 = true := by decide +kernel
theorem tested21309 : Done 21309 21310 := one at21309
theorem at21310p0 : part 21310 0 = true := by decide +kernel
theorem at21310p1 : part 21310 1 = true := by decide +kernel
theorem at21310p2 : part 21310 2 = true := by decide +kernel
theorem at21310p3 : part 21310 3 = true := by decide +kernel
theorem tested21310 : Done 21310 21311 := one (join at21310p0 at21310p1 at21310p2 at21310p3)
theorem at21311 : job kept 21311 = true := by decide +kernel
theorem tested21311 : Done 21311 21312 := one at21311
theorem at21312 : job kept 21312 = true := by decide +kernel
theorem tested21312 : Done 21312 21313 := one at21312
theorem at21313p0 : part 21313 0 = true := by decide +kernel
theorem at21313p1 : part 21313 1 = true := by decide +kernel
theorem at21313p2 : part 21313 2 = true := by decide +kernel
theorem at21313p3 : part 21313 3 = true := by decide +kernel
theorem tested21313 : Done 21313 21314 := one (join at21313p0 at21313p1 at21313p2 at21313p3)
theorem at21314 : job kept 21314 = true := by decide +kernel
theorem tested21314 : Done 21314 21315 := one at21314
theorem at21315 : job kept 21315 = true := by decide +kernel
theorem tested21315 : Done 21315 21316 := one at21315
theorem at21316p0 : part 21316 0 = true := by decide +kernel
theorem at21316p1 : part 21316 1 = true := by decide +kernel
theorem at21316p2 : part 21316 2 = true := by decide +kernel
theorem at21316p3 : part 21316 3 = true := by decide +kernel
theorem tested21316 : Done 21316 21317 := one (join at21316p0 at21316p1 at21316p2 at21316p3)
theorem at21317 : batch kept 21317 2 = true := by decide +kernel
theorem tested21317 : Done 21317 21319 := lane at21317
theorem at21319 : job kept 21319 = true := by decide +kernel
theorem tested21319 : Done 21319 21320 := one at21319
theorem at21320 : job kept 21320 = true := by decide +kernel
theorem tested21320 : Done 21320 21321 := one at21320
theorem at21321p0 : part 21321 0 = true := by decide +kernel
theorem at21321p1 : part 21321 1 = true := by decide +kernel
theorem at21321p2 : part 21321 2 = true := by decide +kernel
theorem at21321p3 : part 21321 3 = true := by decide +kernel
theorem tested21321 : Done 21321 21322 := one (join at21321p0 at21321p1 at21321p2 at21321p3)
theorem at21322 : job kept 21322 = true := by decide +kernel
theorem tested21322 : Done 21322 21323 := one at21322
theorem at21323 : job kept 21323 = true := by decide +kernel
theorem tested21323 : Done 21323 21324 := one at21323
theorem at21324p0 : part 21324 0 = true := by decide +kernel
theorem at21324p1 : part 21324 1 = true := by decide +kernel
theorem at21324p2 : part 21324 2 = true := by decide +kernel
theorem at21324p3 : part 21324 3 = true := by decide +kernel
theorem tested21324 : Done 21324 21325 := one (join at21324p0 at21324p1 at21324p2 at21324p3)
theorem at21325 : job kept 21325 = true := by decide +kernel
theorem tested21325 : Done 21325 21326 := one at21325
theorem at21326 : batch kept 21326 2 = true := by decide +kernel
theorem tested21326 : Done 21326 21328 := lane at21326
theorem at21328p0 : part 21328 0 = true := by decide +kernel
theorem at21328p1 : part 21328 1 = true := by decide +kernel
theorem at21328p2 : part 21328 2 = true := by decide +kernel
theorem at21328p3 : part 21328 3 = true := by decide +kernel
theorem tested21328 : Done 21328 21329 := one (join at21328p0 at21328p1 at21328p2 at21328p3)
theorem at21329 : job kept 21329 = true := by decide +kernel
theorem tested21329 : Done 21329 21330 := one at21329
theorem at21330 : job kept 21330 = true := by decide +kernel
theorem tested21330 : Done 21330 21331 := one at21330
theorem at21331 : job kept 21331 = true := by decide +kernel
theorem tested21331 : Done 21331 21332 := one at21331
theorem at21332 : batch kept 21332 2 = true := by decide +kernel
theorem tested21332 : Done 21332 21334 := lane at21332
theorem at21334p0 : part 21334 0 = true := by decide +kernel
theorem at21334p1 : part 21334 1 = true := by decide +kernel
theorem at21334p2 : part 21334 2 = true := by decide +kernel
theorem at21334p3 : part 21334 3 = true := by decide +kernel
theorem tested21334 : Done 21334 21335 := one (join at21334p0 at21334p1 at21334p2 at21334p3)
theorem at21335 : job kept 21335 = true := by decide +kernel
theorem tested21335 : Done 21335 21336 := one at21335
theorem at21336p0 : part 21336 0 = true := by decide +kernel
theorem at21336p1 : part 21336 1 = true := by decide +kernel
theorem at21336p2 : part 21336 2 = true := by decide +kernel
theorem at21336p3 : part 21336 3 = true := by decide +kernel
theorem tested21336 : Done 21336 21337 := one (join at21336p0 at21336p1 at21336p2 at21336p3)
theorem at21337p0 : part 21337 0 = true := by decide +kernel
theorem at21337p1 : part 21337 1 = true := by decide +kernel
theorem at21337p2 : part 21337 2 = true := by decide +kernel
theorem at21337p3 : part 21337 3 = true := by decide +kernel
theorem tested21337 : Done 21337 21338 := one (join at21337p0 at21337p1 at21337p2 at21337p3)
theorem at21338 : batch kept 21338 2 = true := by decide +kernel
theorem tested21338 : Done 21338 21340 := lane at21338
theorem at21340p0 : part 21340 0 = true := by decide +kernel
theorem at21340p1 : part 21340 1 = true := by decide +kernel
theorem at21340p2 : part 21340 2 = true := by decide +kernel
theorem at21340p3 : part 21340 3 = true := by decide +kernel
theorem tested21340 : Done 21340 21341 := one (join at21340p0 at21340p1 at21340p2 at21340p3)
theorem at21341 : job kept 21341 = true := by decide +kernel
theorem tested21341 : Done 21341 21342 := one at21341
theorem at21342 : job kept 21342 = true := by decide +kernel
theorem tested21342 : Done 21342 21343 := one at21342
theorem at21343 : job kept 21343 = true := by decide +kernel
theorem tested21343 : Done 21343 21344 := one at21343
theorem at21344 : job kept 21344 = true := by decide +kernel
theorem tested21344 : Done 21344 21345 := one at21344
theorem at21345p0 : part 21345 0 = true := by decide +kernel
theorem at21345p1 : part 21345 1 = true := by decide +kernel
theorem at21345p2 : part 21345 2 = true := by decide +kernel
theorem at21345p3 : part 21345 3 = true := by decide +kernel
theorem tested21345 : Done 21345 21346 := one (join at21345p0 at21345p1 at21345p2 at21345p3)
theorem at21346p0 : part 21346 0 = true := by decide +kernel
theorem at21346p1 : part 21346 1 = true := by decide +kernel
theorem at21346p2 : part 21346 2 = true := by decide +kernel
theorem at21346p3 : part 21346 3 = true := by decide +kernel
theorem tested21346 : Done 21346 21347 := one (join at21346p0 at21346p1 at21346p2 at21346p3)
theorem at21347 : job kept 21347 = true := by decide +kernel
theorem tested21347 : Done 21347 21348 := one at21347
theorem at21348 : job kept 21348 = true := by decide +kernel
theorem tested21348 : Done 21348 21349 := one at21348
theorem at21349 : job kept 21349 = true := by decide +kernel
theorem tested21349 : Done 21349 21350 := one at21349
theorem at21350 : job kept 21350 = true := by decide +kernel
theorem tested21350 : Done 21350 21351 := one at21350
theorem at21351 : job kept 21351 = true := by decide +kernel
theorem tested21351 : Done 21351 21352 := one at21351
theorem at21352p0 : part 21352 0 = true := by decide +kernel
theorem at21352p1 : part 21352 1 = true := by decide +kernel
theorem at21352p2 : part 21352 2 = true := by decide +kernel
theorem at21352p3 : part 21352 3 = true := by decide +kernel
theorem tested21352 : Done 21352 21353 := one (join at21352p0 at21352p1 at21352p2 at21352p3)
theorem at21353 : job kept 21353 = true := by decide +kernel
theorem tested21353 : Done 21353 21354 := one at21353
theorem at21354 : job kept 21354 = true := by decide +kernel
theorem tested21354 : Done 21354 21355 := one at21354
theorem at21355 : job kept 21355 = true := by decide +kernel
theorem tested21355 : Done 21355 21356 := one at21355
theorem at21356 : job kept 21356 = true := by decide +kernel
theorem tested21356 : Done 21356 21357 := one at21356
theorem at21357 : job kept 21357 = true := by decide +kernel
theorem tested21357 : Done 21357 21358 := one at21357
theorem at21358 : job kept 21358 = true := by decide +kernel
theorem tested21358 : Done 21358 21359 := one at21358

theorem page21188 : Done 21188 21359 :=
  (pair (pair (pair (pair (pair (pair (pair tested21188 tested21189) (pair tested21190 (pair tested21191 tested21192))) (pair (pair tested21193 tested21194) (pair tested21195 (pair tested21196 tested21197)))) (pair (pair (pair tested21198 tested21199) (pair tested21200 (pair tested21201 tested21202))) (pair (pair tested21203 tested21204) (pair tested21205 (pair tested21206 tested21208))))) (pair (pair (pair (pair tested21209 tested21210) (pair tested21211 (pair tested21212 tested21214))) (pair (pair tested21215 tested21216) (pair tested21217 (pair tested21218 tested21219)))) (pair (pair (pair tested21220 tested21221) (pair tested21223 (pair tested21224 tested21225))) (pair (pair tested21226 tested21227) (pair tested21228 (pair tested21229 tested21230)))))) (pair (pair (pair (pair (pair tested21231 tested21232) (pair tested21233 (pair tested21234 tested21235))) (pair (pair tested21236 tested21237) (pair tested21238 (pair tested21239 tested21240)))) (pair (pair (pair tested21241 tested21242) (pair tested21244 (pair tested21245 tested21246))) (pair (pair tested21247 tested21248) (pair tested21249 (pair tested21250 tested21251))))) (pair (pair (pair (pair tested21252 tested21253) (pair tested21254 (pair tested21255 tested21256))) (pair (pair tested21257 tested21258) (pair tested21259 (pair tested21260 tested21261)))) (pair (pair (pair tested21262 tested21263) (pair tested21264 (pair tested21265 tested21266))) (pair (pair tested21268 tested21269) (pair tested21270 (pair tested21271 tested21272))))))) (pair (pair (pair (pair (pair (pair tested21273 tested21274) (pair tested21275 (pair tested21276 tested21277))) (pair (pair tested21279 tested21280) (pair tested21281 (pair tested21282 tested21283)))) (pair (pair (pair tested21284 tested21285) (pair tested21286 (pair tested21287 tested21288))) (pair (pair tested21289 tested21290) (pair tested21291 (pair tested21292 tested21293))))) (pair (pair (pair (pair tested21294 tested21295) (pair tested21296 (pair tested21297 tested21298))) (pair (pair tested21299 tested21300) (pair tested21301 (pair tested21302 tested21304)))) (pair (pair (pair tested21305 tested21306) (pair tested21307 (pair tested21308 tested21309))) (pair (pair tested21310 tested21311) (pair tested21312 (pair tested21313 tested21314)))))) (pair (pair (pair (pair (pair tested21315 tested21316) (pair tested21317 (pair tested21319 tested21320))) (pair (pair tested21321 tested21322) (pair tested21323 (pair tested21324 tested21325)))) (pair (pair (pair tested21326 tested21328) (pair tested21329 (pair tested21330 tested21331))) (pair (pair tested21332 tested21334) (pair tested21335 (pair tested21336 tested21337))))) (pair (pair (pair (pair tested21338 tested21340) (pair tested21341 (pair tested21342 tested21343))) (pair (pair tested21344 tested21345) (pair tested21346 (pair tested21347 tested21348)))) (pair (pair (pair tested21349 tested21350) (pair tested21351 (pair tested21352 tested21353))) (pair (pair tested21354 tested21355) (pair tested21356 (pair tested21357 tested21358))))))))

end A366724.Junco
#print axioms A366724.Junco.page21188
