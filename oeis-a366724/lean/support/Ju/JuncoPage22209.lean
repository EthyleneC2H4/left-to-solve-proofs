import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at22209p0 : part 22209 0 = true := by decide +kernel
theorem at22209p1 : part 22209 1 = true := by decide +kernel
theorem at22209p2 : part 22209 2 = true := by decide +kernel
theorem at22209p3 : part 22209 3 = true := by decide +kernel
theorem tested22209 : Done 22209 22210 := one (join at22209p0 at22209p1 at22209p2 at22209p3)
theorem at22210p0 : part 22210 0 = true := by decide +kernel
theorem at22210p1 : part 22210 1 = true := by decide +kernel
theorem at22210p2 : part 22210 2 = true := by decide +kernel
theorem at22210p3 : part 22210 3 = true := by decide +kernel
theorem tested22210 : Done 22210 22211 := one (join at22210p0 at22210p1 at22210p2 at22210p3)
theorem at22211 : job kept 22211 = true := by decide +kernel
theorem tested22211 : Done 22211 22212 := one at22211
theorem at22212 : job kept 22212 = true := by decide +kernel
theorem tested22212 : Done 22212 22213 := one at22212
theorem at22213 : job kept 22213 = true := by decide +kernel
theorem tested22213 : Done 22213 22214 := one at22213
theorem at22214 : batch kept 22214 2 = true := by decide +kernel
theorem tested22214 : Done 22214 22216 := lane at22214
theorem at22216p0 : part 22216 0 = true := by decide +kernel
theorem at22216p1 : part 22216 1 = true := by decide +kernel
theorem at22216p2 : part 22216 2 = true := by decide +kernel
theorem at22216p3 : part 22216 3 = true := by decide +kernel
theorem tested22216 : Done 22216 22217 := one (join at22216p0 at22216p1 at22216p2 at22216p3)
theorem at22217 : job kept 22217 = true := by decide +kernel
theorem tested22217 : Done 22217 22218 := one at22217
theorem at22218 : job kept 22218 = true := by decide +kernel
theorem tested22218 : Done 22218 22219 := one at22218
theorem at22219 : job kept 22219 = true := by decide +kernel
theorem tested22219 : Done 22219 22220 := one at22219
theorem at22220 : job kept 22220 = true := by decide +kernel
theorem tested22220 : Done 22220 22221 := one at22220
theorem at22221 : job kept 22221 = true := by decide +kernel
theorem tested22221 : Done 22221 22222 := one at22221
theorem at22222 : job kept 22222 = true := by decide +kernel
theorem tested22222 : Done 22222 22223 := one at22222
theorem at22223 : job kept 22223 = true := by decide +kernel
theorem tested22223 : Done 22223 22224 := one at22223
theorem at22224p0 : part 22224 0 = true := by decide +kernel
theorem at22224p1 : part 22224 1 = true := by decide +kernel
theorem at22224p2 : part 22224 2 = true := by decide +kernel
theorem at22224p3 : part 22224 3 = true := by decide +kernel
theorem tested22224 : Done 22224 22225 := one (join at22224p0 at22224p1 at22224p2 at22224p3)
theorem at22225p0 : part 22225 0 = true := by decide +kernel
theorem at22225p1 : part 22225 1 = true := by decide +kernel
theorem at22225p2 : part 22225 2 = true := by decide +kernel
theorem at22225p3 : part 22225 3 = true := by decide +kernel
theorem tested22225 : Done 22225 22226 := one (join at22225p0 at22225p1 at22225p2 at22225p3)
theorem at22226 : job kept 22226 = true := by decide +kernel
theorem tested22226 : Done 22226 22227 := one at22226
theorem at22227 : job kept 22227 = true := by decide +kernel
theorem tested22227 : Done 22227 22228 := one at22227
theorem at22228p0 : part 22228 0 = true := by decide +kernel
theorem at22228p1 : part 22228 1 = true := by decide +kernel
theorem at22228p2 : part 22228 2 = true := by decide +kernel
theorem at22228p3 : part 22228 3 = true := by decide +kernel
theorem tested22228 : Done 22228 22229 := one (join at22228p0 at22228p1 at22228p2 at22228p3)
theorem at22229 : job kept 22229 = true := by decide +kernel
theorem tested22229 : Done 22229 22230 := one at22229
theorem at22230 : job kept 22230 = true := by decide +kernel
theorem tested22230 : Done 22230 22231 := one at22230
theorem at22231 : job kept 22231 = true := by decide +kernel
theorem tested22231 : Done 22231 22232 := one at22231
theorem at22232 : job kept 22232 = true := by decide +kernel
theorem tested22232 : Done 22232 22233 := one at22232
theorem at22233p0 : part 22233 0 = true := by decide +kernel
theorem at22233p1 : part 22233 1 = true := by decide +kernel
theorem at22233p2 : part 22233 2 = true := by decide +kernel
theorem at22233p3 : part 22233 3 = true := by decide +kernel
theorem tested22233 : Done 22233 22234 := one (join at22233p0 at22233p1 at22233p2 at22233p3)
theorem at22234p0 : part 22234 0 = true := by decide +kernel
theorem at22234p1 : part 22234 1 = true := by decide +kernel
theorem at22234p2 : part 22234 2 = true := by decide +kernel
theorem at22234p3 : part 22234 3 = true := by decide +kernel
theorem tested22234 : Done 22234 22235 := one (join at22234p0 at22234p1 at22234p2 at22234p3)
theorem at22235 : job kept 22235 = true := by decide +kernel
theorem tested22235 : Done 22235 22236 := one at22235
theorem at22236p0 : part 22236 0 = true := by decide +kernel
theorem at22236p1 : part 22236 1 = true := by decide +kernel
theorem at22236p2 : part 22236 2 = true := by decide +kernel
theorem at22236p3 : part 22236 3 = true := by decide +kernel
theorem tested22236 : Done 22236 22237 := one (join at22236p0 at22236p1 at22236p2 at22236p3)
theorem at22237 : batch kept 22237 2 = true := by decide +kernel
theorem tested22237 : Done 22237 22239 := lane at22237
theorem at22239 : job kept 22239 = true := by decide +kernel
theorem tested22239 : Done 22239 22240 := one at22239
theorem at22240p0 : part 22240 0 = true := by decide +kernel
theorem at22240p1 : part 22240 1 = true := by decide +kernel
theorem at22240p2 : part 22240 2 = true := by decide +kernel
theorem at22240p3 : part 22240 3 = true := by decide +kernel
theorem tested22240 : Done 22240 22241 := one (join at22240p0 at22240p1 at22240p2 at22240p3)
theorem at22241 : job kept 22241 = true := by decide +kernel
theorem tested22241 : Done 22241 22242 := one at22241
theorem at22242 : job kept 22242 = true := by decide +kernel
theorem tested22242 : Done 22242 22243 := one at22242
theorem at22243 : job kept 22243 = true := by decide +kernel
theorem tested22243 : Done 22243 22244 := one at22243
theorem at22244 : job kept 22244 = true := by decide +kernel
theorem tested22244 : Done 22244 22245 := one at22244
theorem at22245 : job kept 22245 = true := by decide +kernel
theorem tested22245 : Done 22245 22246 := one at22245
theorem at22246p0 : part 22246 0 = true := by decide +kernel
theorem at22246p1 : part 22246 1 = true := by decide +kernel
theorem at22246p2 : part 22246 2 = true := by decide +kernel
theorem at22246p3 : part 22246 3 = true := by decide +kernel
theorem tested22246 : Done 22246 22247 := one (join at22246p0 at22246p1 at22246p2 at22246p3)
theorem at22247 : job kept 22247 = true := by decide +kernel
theorem tested22247 : Done 22247 22248 := one at22247
theorem at22248 : job kept 22248 = true := by decide +kernel
theorem tested22248 : Done 22248 22249 := one at22248
theorem at22249p0 : part 22249 0 = true := by decide +kernel
theorem at22249p1 : part 22249 1 = true := by decide +kernel
theorem at22249p2 : part 22249 2 = true := by decide +kernel
theorem at22249p3 : part 22249 3 = true := by decide +kernel
theorem tested22249 : Done 22249 22250 := one (join at22249p0 at22249p1 at22249p2 at22249p3)
theorem at22250 : batch kept 22250 2 = true := by decide +kernel
theorem tested22250 : Done 22250 22252 := lane at22250
theorem at22252p0 : part 22252 0 = true := by decide +kernel
theorem at22252p1 : part 22252 1 = true := by decide +kernel
theorem at22252p2 : part 22252 2 = true := by decide +kernel
theorem at22252p3 : part 22252 3 = true := by decide +kernel
theorem tested22252 : Done 22252 22253 := one (join at22252p0 at22252p1 at22252p2 at22252p3)
theorem at22253 : job kept 22253 = true := by decide +kernel
theorem tested22253 : Done 22253 22254 := one at22253
theorem at22254p0 : part 22254 0 = true := by decide +kernel
theorem at22254p1 : part 22254 1 = true := by decide +kernel
theorem at22254p2 : part 22254 2 = true := by decide +kernel
theorem at22254p3 : part 22254 3 = true := by decide +kernel
theorem tested22254 : Done 22254 22255 := one (join at22254p0 at22254p1 at22254p2 at22254p3)
theorem at22255 : job kept 22255 = true := by decide +kernel
theorem tested22255 : Done 22255 22256 := one at22255
theorem at22256 : job kept 22256 = true := by decide +kernel
theorem tested22256 : Done 22256 22257 := one at22256
theorem at22257 : job kept 22257 = true := by decide +kernel
theorem tested22257 : Done 22257 22258 := one at22257
theorem at22258 : job kept 22258 = true := by decide +kernel
theorem tested22258 : Done 22258 22259 := one at22258
theorem at22259 : job kept 22259 = true := by decide +kernel
theorem tested22259 : Done 22259 22260 := one at22259
theorem at22260 : job kept 22260 = true := by decide +kernel
theorem tested22260 : Done 22260 22261 := one at22260
theorem at22261 : job kept 22261 = true := by decide +kernel
theorem tested22261 : Done 22261 22262 := one at22261
theorem at22262 : batch kept 22262 2 = true := by decide +kernel
theorem tested22262 : Done 22262 22264 := lane at22262
theorem at22264p0 : part 22264 0 = true := by decide +kernel
theorem at22264p1 : part 22264 1 = true := by decide +kernel
theorem at22264p2 : part 22264 2 = true := by decide +kernel
theorem at22264p3 : part 22264 3 = true := by decide +kernel
theorem tested22264 : Done 22264 22265 := one (join at22264p0 at22264p1 at22264p2 at22264p3)
theorem at22265 : job kept 22265 = true := by decide +kernel
theorem tested22265 : Done 22265 22266 := one at22265
theorem at22266 : job kept 22266 = true := by decide +kernel
theorem tested22266 : Done 22266 22267 := one at22266
theorem at22267 : job kept 22267 = true := by decide +kernel
theorem tested22267 : Done 22267 22268 := one at22267
theorem at22268 : job kept 22268 = true := by decide +kernel
theorem tested22268 : Done 22268 22269 := one at22268
theorem at22269 : job kept 22269 = true := by decide +kernel
theorem tested22269 : Done 22269 22270 := one at22269
theorem at22270 : job kept 22270 = true := by decide +kernel
theorem tested22270 : Done 22270 22271 := one at22270
theorem at22271 : job kept 22271 = true := by decide +kernel
theorem tested22271 : Done 22271 22272 := one at22271
theorem at22272 : job kept 22272 = true := by decide +kernel
theorem tested22272 : Done 22272 22273 := one at22272
theorem at22273p0 : part 22273 0 = true := by decide +kernel
theorem at22273p1 : part 22273 1 = true := by decide +kernel
theorem at22273p2 : part 22273 2 = true := by decide +kernel
theorem at22273p3 : part 22273 3 = true := by decide +kernel
theorem tested22273 : Done 22273 22274 := one (join at22273p0 at22273p1 at22273p2 at22273p3)
theorem at22274 : job kept 22274 = true := by decide +kernel
theorem tested22274 : Done 22274 22275 := one at22274
theorem at22275 : job kept 22275 = true := by decide +kernel
theorem tested22275 : Done 22275 22276 := one at22275
theorem at22276p0 : part 22276 0 = true := by decide +kernel
theorem at22276p1 : part 22276 1 = true := by decide +kernel
theorem at22276p2 : part 22276 2 = true := by decide +kernel
theorem at22276p3 : part 22276 3 = true := by decide +kernel
theorem tested22276 : Done 22276 22277 := one (join at22276p0 at22276p1 at22276p2 at22276p3)
theorem at22277 : batch kept 22277 2 = true := by decide +kernel
theorem tested22277 : Done 22277 22279 := lane at22277
theorem at22279 : job kept 22279 = true := by decide +kernel
theorem tested22279 : Done 22279 22280 := one at22279
theorem at22280 : job kept 22280 = true := by decide +kernel
theorem tested22280 : Done 22280 22281 := one at22280
theorem at22281p0 : part 22281 0 = true := by decide +kernel
theorem at22281p1 : part 22281 1 = true := by decide +kernel
theorem at22281p2 : part 22281 2 = true := by decide +kernel
theorem at22281p3 : part 22281 3 = true := by decide +kernel
theorem tested22281 : Done 22281 22282 := one (join at22281p0 at22281p1 at22281p2 at22281p3)
theorem at22282 : job kept 22282 = true := by decide +kernel
theorem tested22282 : Done 22282 22283 := one at22282
theorem at22283 : job kept 22283 = true := by decide +kernel
theorem tested22283 : Done 22283 22284 := one at22283
theorem at22284 : job kept 22284 = true := by decide +kernel
theorem tested22284 : Done 22284 22285 := one at22284
theorem at22285 : job kept 22285 = true := by decide +kernel
theorem tested22285 : Done 22285 22286 := one at22285
theorem at22286 : batch kept 22286 2 = true := by decide +kernel
theorem tested22286 : Done 22286 22288 := lane at22286
theorem at22288 : job kept 22288 = true := by decide +kernel
theorem tested22288 : Done 22288 22289 := one at22288
theorem at22289 : job kept 22289 = true := by decide +kernel
theorem tested22289 : Done 22289 22290 := one at22289
theorem at22290 : job kept 22290 = true := by decide +kernel
theorem tested22290 : Done 22290 22291 := one at22290
theorem at22291 : job kept 22291 = true := by decide +kernel
theorem tested22291 : Done 22291 22292 := one at22291
theorem at22292 : batch kept 22292 2 = true := by decide +kernel
theorem tested22292 : Done 22292 22294 := lane at22292
theorem at22294p0 : part 22294 0 = true := by decide +kernel
theorem at22294p1 : part 22294 1 = true := by decide +kernel
theorem at22294p2 : part 22294 2 = true := by decide +kernel
theorem at22294p3 : part 22294 3 = true := by decide +kernel
theorem tested22294 : Done 22294 22295 := one (join at22294p0 at22294p1 at22294p2 at22294p3)
theorem at22295 : job kept 22295 = true := by decide +kernel
theorem tested22295 : Done 22295 22296 := one at22295
theorem at22296p0 : part 22296 0 = true := by decide +kernel
theorem at22296p1 : part 22296 1 = true := by decide +kernel
theorem at22296p2 : part 22296 2 = true := by decide +kernel
theorem at22296p3 : part 22296 3 = true := by decide +kernel
theorem tested22296 : Done 22296 22297 := one (join at22296p0 at22296p1 at22296p2 at22296p3)
theorem at22297p0 : part 22297 0 = true := by decide +kernel
theorem at22297p1 : part 22297 1 = true := by decide +kernel
theorem at22297p2 : part 22297 2 = true := by decide +kernel
theorem at22297p3 : part 22297 3 = true := by decide +kernel
theorem tested22297 : Done 22297 22298 := one (join at22297p0 at22297p1 at22297p2 at22297p3)
theorem at22298 : job kept 22298 = true := by decide +kernel
theorem tested22298 : Done 22298 22299 := one at22298
theorem at22299 : job kept 22299 = true := by decide +kernel
theorem tested22299 : Done 22299 22300 := one at22299
theorem at22300p0 : part 22300 0 = true := by decide +kernel
theorem at22300p1 : part 22300 1 = true := by decide +kernel
theorem at22300p2 : part 22300 2 = true := by decide +kernel
theorem at22300p3 : part 22300 3 = true := by decide +kernel
theorem tested22300 : Done 22300 22301 := one (join at22300p0 at22300p1 at22300p2 at22300p3)
theorem at22301 : batch kept 22301 2 = true := by decide +kernel
theorem tested22301 : Done 22301 22303 := lane at22301
theorem at22303 : job kept 22303 = true := by decide +kernel
theorem tested22303 : Done 22303 22304 := one at22303
theorem at22304 : job kept 22304 = true := by decide +kernel
theorem tested22304 : Done 22304 22305 := one at22304
theorem at22305 : job kept 22305 = true := by decide +kernel
theorem tested22305 : Done 22305 22306 := one at22305
theorem at22306p0 : part 22306 0 = true := by decide +kernel
theorem at22306p1 : part 22306 1 = true := by decide +kernel
theorem at22306p2 : part 22306 2 = true := by decide +kernel
theorem at22306p3 : part 22306 3 = true := by decide +kernel
theorem tested22306 : Done 22306 22307 := one (join at22306p0 at22306p1 at22306p2 at22306p3)
theorem at22307 : job kept 22307 = true := by decide +kernel
theorem tested22307 : Done 22307 22308 := one at22307
theorem at22308p0 : part 22308 0 = true := by decide +kernel
theorem at22308p1 : part 22308 1 = true := by decide +kernel
theorem at22308p2 : part 22308 2 = true := by decide +kernel
theorem at22308p3 : part 22308 3 = true := by decide +kernel
theorem tested22308 : Done 22308 22309 := one (join at22308p0 at22308p1 at22308p2 at22308p3)
theorem at22309 : job kept 22309 = true := by decide +kernel
theorem tested22309 : Done 22309 22310 := one at22309
theorem at22310 : job kept 22310 = true := by decide +kernel
theorem tested22310 : Done 22310 22311 := one at22310
theorem at22311 : job kept 22311 = true := by decide +kernel
theorem tested22311 : Done 22311 22312 := one at22311
theorem at22312 : job kept 22312 = true := by decide +kernel
theorem tested22312 : Done 22312 22313 := one at22312
theorem at22313 : job kept 22313 = true := by decide +kernel
theorem tested22313 : Done 22313 22314 := one at22313
theorem at22314 : job kept 22314 = true := by decide +kernel
theorem tested22314 : Done 22314 22315 := one at22314
theorem at22315 : job kept 22315 = true := by decide +kernel
theorem tested22315 : Done 22315 22316 := one at22315
theorem at22316 : job kept 22316 = true := by decide +kernel
theorem tested22316 : Done 22316 22317 := one at22316
theorem at22317 : job kept 22317 = true := by decide +kernel
theorem tested22317 : Done 22317 22318 := one at22317
theorem at22318 : job kept 22318 = true := by decide +kernel
theorem tested22318 : Done 22318 22319 := one at22318
theorem at22319 : job kept 22319 = true := by decide +kernel
theorem tested22319 : Done 22319 22320 := one at22319
theorem at22320 : job kept 22320 = true := by decide +kernel
theorem tested22320 : Done 22320 22321 := one at22320
theorem at22321p0 : part 22321 0 = true := by decide +kernel
theorem at22321p1 : part 22321 1 = true := by decide +kernel
theorem at22321p2 : part 22321 2 = true := by decide +kernel
theorem at22321p3 : part 22321 3 = true := by decide +kernel
theorem tested22321 : Done 22321 22322 := one (join at22321p0 at22321p1 at22321p2 at22321p3)
theorem at22322 : batch kept 22322 2 = true := by decide +kernel
theorem tested22322 : Done 22322 22324 := lane at22322
theorem at22324p0 : part 22324 0 = true := by decide +kernel
theorem at22324p1 : part 22324 1 = true := by decide +kernel
theorem at22324p2 : part 22324 2 = true := by decide +kernel
theorem at22324p3 : part 22324 3 = true := by decide +kernel
theorem tested22324 : Done 22324 22325 := one (join at22324p0 at22324p1 at22324p2 at22324p3)
theorem at22325 : job kept 22325 = true := by decide +kernel
theorem tested22325 : Done 22325 22326 := one at22325
theorem at22326 : job kept 22326 = true := by decide +kernel
theorem tested22326 : Done 22326 22327 := one at22326
theorem at22327 : batch kept 22327 2 = true := by decide +kernel
theorem tested22327 : Done 22327 22329 := lane at22327
theorem at22329p0 : part 22329 0 = true := by decide +kernel
theorem at22329p1 : part 22329 1 = true := by decide +kernel
theorem at22329p2 : part 22329 2 = true := by decide +kernel
theorem at22329p3 : part 22329 3 = true := by decide +kernel
theorem tested22329 : Done 22329 22330 := one (join at22329p0 at22329p1 at22329p2 at22329p3)
theorem at22330 : job kept 22330 = true := by decide +kernel
theorem tested22330 : Done 22330 22331 := one at22330
theorem at22331 : job kept 22331 = true := by decide +kernel
theorem tested22331 : Done 22331 22332 := one at22331
theorem at22332 : job kept 22332 = true := by decide +kernel
theorem tested22332 : Done 22332 22333 := one at22332
theorem at22333 : job kept 22333 = true := by decide +kernel
theorem tested22333 : Done 22333 22334 := one at22333
theorem at22334 : job kept 22334 = true := by decide +kernel
theorem tested22334 : Done 22334 22335 := one at22334
theorem at22335 : job kept 22335 = true := by decide +kernel
theorem tested22335 : Done 22335 22336 := one at22335
theorem at22336p0 : part 22336 0 = true := by decide +kernel
theorem at22336p1 : part 22336 1 = true := by decide +kernel
theorem at22336p2 : part 22336 2 = true := by decide +kernel
theorem at22336p3 : part 22336 3 = true := by decide +kernel
theorem tested22336 : Done 22336 22337 := one (join at22336p0 at22336p1 at22336p2 at22336p3)
theorem at22337 : job kept 22337 = true := by decide +kernel
theorem tested22337 : Done 22337 22338 := one at22337
theorem at22338 : job kept 22338 = true := by decide +kernel
theorem tested22338 : Done 22338 22339 := one at22338
theorem at22339 : job kept 22339 = true := by decide +kernel
theorem tested22339 : Done 22339 22340 := one at22339
theorem at22340 : job kept 22340 = true := by decide +kernel
theorem tested22340 : Done 22340 22341 := one at22340
theorem at22341 : job kept 22341 = true := by decide +kernel
theorem tested22341 : Done 22341 22342 := one at22341
theorem at22342 : job kept 22342 = true := by decide +kernel
theorem tested22342 : Done 22342 22343 := one at22342
theorem at22343 : job kept 22343 = true := by decide +kernel
theorem tested22343 : Done 22343 22344 := one at22343
theorem at22344p0 : part 22344 0 = true := by decide +kernel
theorem at22344p1 : part 22344 1 = true := by decide +kernel
theorem at22344p2 : part 22344 2 = true := by decide +kernel
theorem at22344p3 : part 22344 3 = true := by decide +kernel
theorem tested22344 : Done 22344 22345 := one (join at22344p0 at22344p1 at22344p2 at22344p3)
theorem at22345p0 : part 22345 0 = true := by decide +kernel
theorem at22345p1 : part 22345 1 = true := by decide +kernel
theorem at22345p2 : part 22345 2 = true := by decide +kernel
theorem at22345p3 : part 22345 3 = true := by decide +kernel
theorem tested22345 : Done 22345 22346 := one (join at22345p0 at22345p1 at22345p2 at22345p3)
theorem at22346 : batch kept 22346 2 = true := by decide +kernel
theorem tested22346 : Done 22346 22348 := lane at22346
theorem at22348 : job kept 22348 = true := by decide +kernel
theorem tested22348 : Done 22348 22349 := one at22348
theorem at22349 : job kept 22349 = true := by decide +kernel
theorem tested22349 : Done 22349 22350 := one at22349
theorem at22350 : job kept 22350 = true := by decide +kernel
theorem tested22350 : Done 22350 22351 := one at22350
theorem at22351 : job kept 22351 = true := by decide +kernel
theorem tested22351 : Done 22351 22352 := one at22351
theorem at22352 : job kept 22352 = true := by decide +kernel
theorem tested22352 : Done 22352 22353 := one at22352
theorem at22353p0 : part 22353 0 = true := by decide +kernel
theorem at22353p1 : part 22353 1 = true := by decide +kernel
theorem at22353p2 : part 22353 2 = true := by decide +kernel
theorem at22353p3 : part 22353 3 = true := by decide +kernel
theorem tested22353 : Done 22353 22354 := one (join at22353p0 at22353p1 at22353p2 at22353p3)
theorem at22354p0 : part 22354 0 = true := by decide +kernel
theorem at22354p1 : part 22354 1 = true := by decide +kernel
theorem at22354p2 : part 22354 2 = true := by decide +kernel
theorem at22354p3 : part 22354 3 = true := by decide +kernel
theorem tested22354 : Done 22354 22355 := one (join at22354p0 at22354p1 at22354p2 at22354p3)
theorem at22355 : job kept 22355 = true := by decide +kernel
theorem tested22355 : Done 22355 22356 := one at22355
theorem at22356p0 : part 22356 0 = true := by decide +kernel
theorem at22356p1 : part 22356 1 = true := by decide +kernel
theorem at22356p2 : part 22356 2 = true := by decide +kernel
theorem at22356p3 : part 22356 3 = true := by decide +kernel
theorem tested22356 : Done 22356 22357 := one (join at22356p0 at22356p1 at22356p2 at22356p3)
theorem at22357 : job kept 22357 = true := by decide +kernel
theorem tested22357 : Done 22357 22358 := one at22357
theorem at22358 : job kept 22358 = true := by decide +kernel
theorem tested22358 : Done 22358 22359 := one at22358
theorem at22359 : job kept 22359 = true := by decide +kernel
theorem tested22359 : Done 22359 22360 := one at22359
theorem at22360p0 : part 22360 0 = true := by decide +kernel
theorem at22360p1 : part 22360 1 = true := by decide +kernel
theorem at22360p2 : part 22360 2 = true := by decide +kernel
theorem at22360p3 : part 22360 3 = true := by decide +kernel
theorem tested22360 : Done 22360 22361 := one (join at22360p0 at22360p1 at22360p2 at22360p3)
theorem at22361 : job kept 22361 = true := by decide +kernel
theorem tested22361 : Done 22361 22362 := one at22361
theorem at22362 : job kept 22362 = true := by decide +kernel
theorem tested22362 : Done 22362 22363 := one at22362
theorem at22363 : job kept 22363 = true := by decide +kernel
theorem tested22363 : Done 22363 22364 := one at22363
theorem at22364 : job kept 22364 = true := by decide +kernel
theorem tested22364 : Done 22364 22365 := one at22364
theorem at22365 : job kept 22365 = true := by decide +kernel
theorem tested22365 : Done 22365 22366 := one at22365
theorem at22366p0 : part 22366 0 = true := by decide +kernel
theorem at22366p1 : part 22366 1 = true := by decide +kernel
theorem at22366p2 : part 22366 2 = true := by decide +kernel
theorem at22366p3 : part 22366 3 = true := by decide +kernel
theorem tested22366 : Done 22366 22367 := one (join at22366p0 at22366p1 at22366p2 at22366p3)
theorem at22367 : job kept 22367 = true := by decide +kernel
theorem tested22367 : Done 22367 22368 := one at22367
theorem at22368 : job kept 22368 = true := by decide +kernel
theorem tested22368 : Done 22368 22369 := one at22368
theorem at22369p0 : part 22369 0 = true := by decide +kernel
theorem at22369p1 : part 22369 1 = true := by decide +kernel
theorem at22369p2 : part 22369 2 = true := by decide +kernel
theorem at22369p3 : part 22369 3 = true := by decide +kernel
theorem tested22369 : Done 22369 22370 := one (join at22369p0 at22369p1 at22369p2 at22369p3)
theorem at22370 : job kept 22370 = true := by decide +kernel
theorem tested22370 : Done 22370 22371 := one at22370
theorem at22371 : job kept 22371 = true := by decide +kernel
theorem tested22371 : Done 22371 22372 := one at22371
theorem at22372p0 : part 22372 0 = true := by decide +kernel
theorem at22372p1 : part 22372 1 = true := by decide +kernel
theorem at22372p2 : part 22372 2 = true := by decide +kernel
theorem at22372p3 : part 22372 3 = true := by decide +kernel
theorem tested22372 : Done 22372 22373 := one (join at22372p0 at22372p1 at22372p2 at22372p3)
theorem at22373 : job kept 22373 = true := by decide +kernel
theorem tested22373 : Done 22373 22374 := one at22373
theorem at22374 : job kept 22374 = true := by decide +kernel
theorem tested22374 : Done 22374 22375 := one at22374
theorem at22375 : job kept 22375 = true := by decide +kernel
theorem tested22375 : Done 22375 22376 := one at22375
theorem at22376 : job kept 22376 = true := by decide +kernel
theorem tested22376 : Done 22376 22377 := one at22376
theorem at22377 : job kept 22377 = true := by decide +kernel
theorem tested22377 : Done 22377 22378 := one at22377
theorem at22378 : job kept 22378 = true := by decide +kernel
theorem tested22378 : Done 22378 22379 := one at22378

theorem page22209 : Done 22209 22379 :=
  (pair (pair (pair (pair (pair (pair (pair tested22209 tested22210) (pair tested22211 tested22212)) (pair (pair tested22213 tested22214) (pair tested22216 (pair tested22217 tested22218)))) (pair (pair (pair tested22219 tested22220) (pair tested22221 (pair tested22222 tested22223))) (pair (pair tested22224 tested22225) (pair tested22226 (pair tested22227 tested22228))))) (pair (pair (pair (pair tested22229 tested22230) (pair tested22231 (pair tested22232 tested22233))) (pair (pair tested22234 tested22235) (pair tested22236 (pair tested22237 tested22239)))) (pair (pair (pair tested22240 tested22241) (pair tested22242 (pair tested22243 tested22244))) (pair (pair tested22245 tested22246) (pair tested22247 (pair tested22248 tested22249)))))) (pair (pair (pair (pair (pair tested22250 tested22252) (pair tested22253 (pair tested22254 tested22255))) (pair (pair tested22256 tested22257) (pair tested22258 (pair tested22259 tested22260)))) (pair (pair (pair tested22261 tested22262) (pair tested22264 (pair tested22265 tested22266))) (pair (pair tested22267 tested22268) (pair tested22269 (pair tested22270 tested22271))))) (pair (pair (pair (pair tested22272 tested22273) (pair tested22274 (pair tested22275 tested22276))) (pair (pair tested22277 tested22279) (pair tested22280 (pair tested22281 tested22282)))) (pair (pair (pair tested22283 tested22284) (pair tested22285 (pair tested22286 tested22288))) (pair (pair tested22289 tested22290) (pair tested22291 (pair tested22292 tested22294))))))) (pair (pair (pair (pair (pair (pair tested22295 tested22296) (pair tested22297 (pair tested22298 tested22299))) (pair (pair tested22300 tested22301) (pair tested22303 (pair tested22304 tested22305)))) (pair (pair (pair tested22306 tested22307) (pair tested22308 (pair tested22309 tested22310))) (pair (pair tested22311 tested22312) (pair tested22313 (pair tested22314 tested22315))))) (pair (pair (pair (pair tested22316 tested22317) (pair tested22318 (pair tested22319 tested22320))) (pair (pair tested22321 tested22322) (pair tested22324 (pair tested22325 tested22326)))) (pair (pair (pair tested22327 tested22329) (pair tested22330 (pair tested22331 tested22332))) (pair (pair tested22333 tested22334) (pair tested22335 (pair tested22336 tested22337)))))) (pair (pair (pair (pair (pair tested22338 tested22339) (pair tested22340 (pair tested22341 tested22342))) (pair (pair tested22343 tested22344) (pair tested22345 (pair tested22346 tested22348)))) (pair (pair (pair tested22349 tested22350) (pair tested22351 (pair tested22352 tested22353))) (pair (pair tested22354 tested22355) (pair tested22356 (pair tested22357 tested22358))))) (pair (pair (pair (pair tested22359 tested22360) (pair tested22361 (pair tested22362 tested22363))) (pair (pair tested22364 tested22365) (pair tested22366 (pair tested22367 tested22368)))) (pair (pair (pair tested22369 tested22370) (pair tested22371 (pair tested22372 tested22373))) (pair (pair tested22374 tested22375) (pair tested22376 (pair tested22377 tested22378))))))))

end A366724.Junco
#print axioms A366724.Junco.page22209
