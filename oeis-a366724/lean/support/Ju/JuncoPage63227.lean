import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at63227 : batch kept 63227 2 = true := by decide +kernel
theorem tested63227 : Done 63227 63229 := lane at63227
theorem at63229 : job kept 63229 = true := by decide +kernel
theorem tested63229 : Done 63229 63230 := one at63229
theorem at63230 : batch kept 63230 2 = true := by decide +kernel
theorem tested63230 : Done 63230 63232 := lane at63230
theorem at63232 : job kept 63232 = true := by decide +kernel
theorem tested63232 : Done 63232 63233 := one at63232
theorem at63233 : job kept 63233 = true := by decide +kernel
theorem tested63233 : Done 63233 63234 := one at63233
theorem at63234 : job kept 63234 = true := by decide +kernel
theorem tested63234 : Done 63234 63235 := one at63234
theorem at63235 : job kept 63235 = true := by decide +kernel
theorem tested63235 : Done 63235 63236 := one at63235
theorem at63236 : batch kept 63236 2 = true := by decide +kernel
theorem tested63236 : Done 63236 63238 := lane at63236
theorem at63238 : batch kept 63238 2 = true := by decide +kernel
theorem tested63238 : Done 63238 63240 := lane at63238
theorem at63240 : job kept 63240 = true := by decide +kernel
theorem tested63240 : Done 63240 63241 := one at63240
theorem at63241p0 : part 63241 0 = true := by decide +kernel
theorem at63241p1 : part 63241 1 = true := by decide +kernel
theorem at63241p2 : part 63241 2 = true := by decide +kernel
theorem at63241p3 : part 63241 3 = true := by decide +kernel
theorem tested63241 : Done 63241 63242 := one (join at63241p0 at63241p1 at63241p2 at63241p3)
theorem at63242 : batch kept 63242 2 = true := by decide +kernel
theorem tested63242 : Done 63242 63244 := lane at63242
theorem at63244p0 : part 63244 0 = true := by decide +kernel
theorem at63244p1 : part 63244 1 = true := by decide +kernel
theorem at63244p2 : part 63244 2 = true := by decide +kernel
theorem at63244p3 : part 63244 3 = true := by decide +kernel
theorem tested63244 : Done 63244 63245 := one (join at63244p0 at63244p1 at63244p2 at63244p3)
theorem at63245 : job kept 63245 = true := by decide +kernel
theorem tested63245 : Done 63245 63246 := one at63245
theorem at63246 : job kept 63246 = true := by decide +kernel
theorem tested63246 : Done 63246 63247 := one at63246
theorem at63247 : batch kept 63247 2 = true := by decide +kernel
theorem tested63247 : Done 63247 63249 := lane at63247
theorem at63249p0 : part 63249 0 = true := by decide +kernel
theorem at63249p1 : part 63249 1 = true := by decide +kernel
theorem at63249p2 : part 63249 2 = true := by decide +kernel
theorem at63249p3 : part 63249 3 = true := by decide +kernel
theorem tested63249 : Done 63249 63250 := one (join at63249p0 at63249p1 at63249p2 at63249p3)
theorem at63250 : job kept 63250 = true := by decide +kernel
theorem tested63250 : Done 63250 63251 := one at63250
theorem at63251 : batch kept 63251 2 = true := by decide +kernel
theorem tested63251 : Done 63251 63253 := lane at63251
theorem at63253 : job kept 63253 = true := by decide +kernel
theorem tested63253 : Done 63253 63254 := one at63253
theorem at63254 : batch kept 63254 2 = true := by decide +kernel
theorem tested63254 : Done 63254 63256 := lane at63254
theorem at63256p0 : part 63256 0 = true := by decide +kernel
theorem at63256p1 : part 63256 1 = true := by decide +kernel
theorem at63256p2 : part 63256 2 = true := by decide +kernel
theorem at63256p3 : part 63256 3 = true := by decide +kernel
theorem tested63256 : Done 63256 63257 := one (join at63256p0 at63256p1 at63256p2 at63256p3)
theorem at63257 : job kept 63257 = true := by decide +kernel
theorem tested63257 : Done 63257 63258 := one at63257
theorem at63258 : job kept 63258 = true := by decide +kernel
theorem tested63258 : Done 63258 63259 := one at63258
theorem at63259 : job kept 63259 = true := by decide +kernel
theorem tested63259 : Done 63259 63260 := one at63259
theorem at63260 : job kept 63260 = true := by decide +kernel
theorem tested63260 : Done 63260 63261 := one at63260
theorem at63261 : job kept 63261 = true := by decide +kernel
theorem tested63261 : Done 63261 63262 := one at63261
theorem at63262 : batch kept 63262 2 = true := by decide +kernel
theorem tested63262 : Done 63262 63264 := lane at63262
theorem at63264 : job kept 63264 = true := by decide +kernel
theorem tested63264 : Done 63264 63265 := one at63264
theorem at63265p0 : part 63265 0 = true := by decide +kernel
theorem at63265p1 : part 63265 1 = true := by decide +kernel
theorem at63265p2 : part 63265 2 = true := by decide +kernel
theorem at63265p3 : part 63265 3 = true := by decide +kernel
theorem tested63265 : Done 63265 63266 := one (join at63265p0 at63265p1 at63265p2 at63265p3)
theorem at63266 : batch kept 63266 2 = true := by decide +kernel
theorem tested63266 : Done 63266 63268 := lane at63266
theorem at63268p0 : part 63268 0 = true := by decide +kernel
theorem at63268p1 : part 63268 1 = true := by decide +kernel
theorem at63268p2 : part 63268 2 = true := by decide +kernel
theorem at63268p3 : part 63268 3 = true := by decide +kernel
theorem tested63268 : Done 63268 63269 := one (join at63268p0 at63268p1 at63268p2 at63268p3)
theorem at63269 : batch kept 63269 2 = true := by decide +kernel
theorem tested63269 : Done 63269 63271 := lane at63269
theorem at63271 : job kept 63271 = true := by decide +kernel
theorem tested63271 : Done 63271 63272 := one at63271
theorem at63272 : job kept 63272 = true := by decide +kernel
theorem tested63272 : Done 63272 63273 := one at63272
theorem at63273 : job kept 63273 = true := by decide +kernel
theorem tested63273 : Done 63273 63274 := one at63273
theorem at63274p0 : part 63274 0 = true := by decide +kernel
theorem at63274p1 : part 63274 1 = true := by decide +kernel
theorem at63274p2 : part 63274 2 = true := by decide +kernel
theorem at63274p3 : part 63274 3 = true := by decide +kernel
theorem tested63274 : Done 63274 63275 := one (join at63274p0 at63274p1 at63274p2 at63274p3)
theorem at63275 : job kept 63275 = true := by decide +kernel
theorem tested63275 : Done 63275 63276 := one at63275
theorem at63276 : job kept 63276 = true := by decide +kernel
theorem tested63276 : Done 63276 63277 := one at63276
theorem at63277 : batch kept 63277 2 = true := by decide +kernel
theorem tested63277 : Done 63277 63279 := lane at63277
theorem at63279 : job kept 63279 = true := by decide +kernel
theorem tested63279 : Done 63279 63280 := one at63279
theorem at63280 : job kept 63280 = true := by decide +kernel
theorem tested63280 : Done 63280 63281 := one at63280
theorem at63281 : job kept 63281 = true := by decide +kernel
theorem tested63281 : Done 63281 63282 := one at63281
theorem at63282 : job kept 63282 = true := by decide +kernel
theorem tested63282 : Done 63282 63283 := one at63282
theorem at63283 : batch kept 63283 2 = true := by decide +kernel
theorem tested63283 : Done 63283 63285 := lane at63283
theorem at63285 : job kept 63285 = true := by decide +kernel
theorem tested63285 : Done 63285 63286 := one at63285
theorem at63286p0 : part 63286 0 = true := by decide +kernel
theorem at63286p1 : part 63286 1 = true := by decide +kernel
theorem at63286p2 : part 63286 2 = true := by decide +kernel
theorem at63286p3 : part 63286 3 = true := by decide +kernel
theorem tested63286 : Done 63286 63287 := one (join at63286p0 at63286p1 at63286p2 at63286p3)
theorem at63287 : job kept 63287 = true := by decide +kernel
theorem tested63287 : Done 63287 63288 := one at63287
theorem at63288 : job kept 63288 = true := by decide +kernel
theorem tested63288 : Done 63288 63289 := one at63288
theorem at63289p0 : part 63289 0 = true := by decide +kernel
theorem at63289p1 : part 63289 1 = true := by decide +kernel
theorem at63289p2 : part 63289 2 = true := by decide +kernel
theorem at63289p3 : part 63289 3 = true := by decide +kernel
theorem tested63289 : Done 63289 63290 := one (join at63289p0 at63289p1 at63289p2 at63289p3)
theorem at63290 : batch kept 63290 2 = true := by decide +kernel
theorem tested63290 : Done 63290 63292 := lane at63290
theorem at63292 : job kept 63292 = true := by decide +kernel
theorem tested63292 : Done 63292 63293 := one at63292
theorem at63293 : job kept 63293 = true := by decide +kernel
theorem tested63293 : Done 63293 63294 := one at63293
theorem at63294 : job kept 63294 = true := by decide +kernel
theorem tested63294 : Done 63294 63295 := one at63294
theorem at63295 : job kept 63295 = true := by decide +kernel
theorem tested63295 : Done 63295 63296 := one at63295
theorem at63296 : job kept 63296 = true := by decide +kernel
theorem tested63296 : Done 63296 63297 := one at63296
theorem at63297 : job kept 63297 = true := by decide +kernel
theorem tested63297 : Done 63297 63298 := one at63297
theorem at63298 : batch kept 63298 2 = true := by decide +kernel
theorem tested63298 : Done 63298 63300 := lane at63298
theorem at63300 : job kept 63300 = true := by decide +kernel
theorem tested63300 : Done 63300 63301 := one at63300
theorem at63301 : batch kept 63301 2 = true := by decide +kernel
theorem tested63301 : Done 63301 63303 := lane at63301
theorem at63303 : job kept 63303 = true := by decide +kernel
theorem tested63303 : Done 63303 63304 := one at63303
theorem at63304p0 : part 63304 0 = true := by decide +kernel
theorem at63304p1 : part 63304 1 = true := by decide +kernel
theorem at63304p2 : part 63304 2 = true := by decide +kernel
theorem at63304p3 : part 63304 3 = true := by decide +kernel
theorem tested63304 : Done 63304 63305 := one (join at63304p0 at63304p1 at63304p2 at63304p3)
theorem at63305 : job kept 63305 = true := by decide +kernel
theorem tested63305 : Done 63305 63306 := one at63305
theorem at63306 : job kept 63306 = true := by decide +kernel
theorem tested63306 : Done 63306 63307 := one at63306
theorem at63307 : batch kept 63307 2 = true := by decide +kernel
theorem tested63307 : Done 63307 63309 := lane at63307
theorem at63309 : job kept 63309 = true := by decide +kernel
theorem tested63309 : Done 63309 63310 := one at63309
theorem at63310 : job kept 63310 = true := by decide +kernel
theorem tested63310 : Done 63310 63311 := one at63310
theorem at63311 : batch kept 63311 2 = true := by decide +kernel
theorem tested63311 : Done 63311 63313 := lane at63311
theorem at63313 : job kept 63313 = true := by decide +kernel
theorem tested63313 : Done 63313 63314 := one at63313
theorem at63314 : batch kept 63314 2 = true := by decide +kernel
theorem tested63314 : Done 63314 63316 := lane at63314
theorem at63316p0 : part 63316 0 = true := by decide +kernel
theorem at63316p1 : part 63316 1 = true := by decide +kernel
theorem at63316p2 : part 63316 2 = true := by decide +kernel
theorem at63316p3 : part 63316 3 = true := by decide +kernel
theorem tested63316 : Done 63316 63317 := one (join at63316p0 at63316p1 at63316p2 at63316p3)
theorem at63317 : batch kept 63317 2 = true := by decide +kernel
theorem tested63317 : Done 63317 63319 := lane at63317
theorem at63319 : job kept 63319 = true := by decide +kernel
theorem tested63319 : Done 63319 63320 := one at63319
theorem at63320 : job kept 63320 = true := by decide +kernel
theorem tested63320 : Done 63320 63321 := one at63320
theorem at63321p0 : part 63321 0 = true := by decide +kernel
theorem at63321p1 : part 63321 1 = true := by decide +kernel
theorem at63321p2 : part 63321 2 = true := by decide +kernel
theorem at63321p3 : part 63321 3 = true := by decide +kernel
theorem tested63321 : Done 63321 63322 := one (join at63321p0 at63321p1 at63321p2 at63321p3)
theorem at63322 : batch kept 63322 2 = true := by decide +kernel
theorem tested63322 : Done 63322 63324 := lane at63322
theorem at63324 : job kept 63324 = true := by decide +kernel
theorem tested63324 : Done 63324 63325 := one at63324
theorem at63325 : batch kept 63325 2 = true := by decide +kernel
theorem tested63325 : Done 63325 63327 := lane at63325
theorem at63327 : job kept 63327 = true := by decide +kernel
theorem tested63327 : Done 63327 63328 := one at63327
theorem at63328 : job kept 63328 = true := by decide +kernel
theorem tested63328 : Done 63328 63329 := one at63328
theorem at63329 : job kept 63329 = true := by decide +kernel
theorem tested63329 : Done 63329 63330 := one at63329
theorem at63330 : job kept 63330 = true := by decide +kernel
theorem tested63330 : Done 63330 63331 := one at63330
theorem at63331 : job kept 63331 = true := by decide +kernel
theorem tested63331 : Done 63331 63332 := one at63331
theorem at63332 : batch kept 63332 2 = true := by decide +kernel
theorem tested63332 : Done 63332 63334 := lane at63332
theorem at63334 : job kept 63334 = true := by decide +kernel
theorem tested63334 : Done 63334 63335 := one at63334
theorem at63335 : job kept 63335 = true := by decide +kernel
theorem tested63335 : Done 63335 63336 := one at63335
theorem at63336 : job kept 63336 = true := by decide +kernel
theorem tested63336 : Done 63336 63337 := one at63336
theorem at63337p0 : part 63337 0 = true := by decide +kernel
theorem at63337p1 : part 63337 1 = true := by decide +kernel
theorem at63337p2 : part 63337 2 = true := by decide +kernel
theorem at63337p3 : part 63337 3 = true := by decide +kernel
theorem tested63337 : Done 63337 63338 := one (join at63337p0 at63337p1 at63337p2 at63337p3)
theorem at63338 : batch kept 63338 2 = true := by decide +kernel
theorem tested63338 : Done 63338 63340 := lane at63338
theorem at63340 : job kept 63340 = true := by decide +kernel
theorem tested63340 : Done 63340 63341 := one at63340
theorem at63341 : batch kept 63341 2 = true := by decide +kernel
theorem tested63341 : Done 63341 63343 := lane at63341
theorem at63343 : job kept 63343 = true := by decide +kernel
theorem tested63343 : Done 63343 63344 := one at63343
theorem at63344 : job kept 63344 = true := by decide +kernel
theorem tested63344 : Done 63344 63345 := one at63344
theorem at63345 : job kept 63345 = true := by decide +kernel
theorem tested63345 : Done 63345 63346 := one at63345
theorem at63346 : job kept 63346 = true := by decide +kernel
theorem tested63346 : Done 63346 63347 := one at63346
theorem at63347 : batch kept 63347 2 = true := by decide +kernel
theorem tested63347 : Done 63347 63349 := lane at63347
theorem at63349 : job kept 63349 = true := by decide +kernel
theorem tested63349 : Done 63349 63350 := one at63349
theorem at63350 : batch kept 63350 2 = true := by decide +kernel
theorem tested63350 : Done 63350 63352 := lane at63350
theorem at63352 : job kept 63352 = true := by decide +kernel
theorem tested63352 : Done 63352 63353 := one at63352
theorem at63353 : job kept 63353 = true := by decide +kernel
theorem tested63353 : Done 63353 63354 := one at63353
theorem at63354 : job kept 63354 = true := by decide +kernel
theorem tested63354 : Done 63354 63355 := one at63354
theorem at63355 : job kept 63355 = true := by decide +kernel
theorem tested63355 : Done 63355 63356 := one at63355
theorem at63356 : batch kept 63356 2 = true := by decide +kernel
theorem tested63356 : Done 63356 63358 := lane at63356
theorem at63358 : job kept 63358 = true := by decide +kernel
theorem tested63358 : Done 63358 63359 := one at63358
theorem at63359 : job kept 63359 = true := by decide +kernel
theorem tested63359 : Done 63359 63360 := one at63359
theorem at63360 : job kept 63360 = true := by decide +kernel
theorem tested63360 : Done 63360 63361 := one at63360
theorem at63361p0 : part 63361 0 = true := by decide +kernel
theorem at63361p1 : part 63361 1 = true := by decide +kernel
theorem at63361p2 : part 63361 2 = true := by decide +kernel
theorem at63361p3 : part 63361 3 = true := by decide +kernel
theorem tested63361 : Done 63361 63362 := one (join at63361p0 at63361p1 at63361p2 at63361p3)
theorem at63362 : batch kept 63362 2 = true := by decide +kernel
theorem tested63362 : Done 63362 63364 := lane at63362
theorem at63364p0 : part 63364 0 = true := by decide +kernel
theorem at63364p1 : part 63364 1 = true := by decide +kernel
theorem at63364p2 : part 63364 2 = true := by decide +kernel
theorem at63364p3 : part 63364 3 = true := by decide +kernel
theorem tested63364 : Done 63364 63365 := one (join at63364p0 at63364p1 at63364p2 at63364p3)
theorem at63365 : job kept 63365 = true := by decide +kernel
theorem tested63365 : Done 63365 63366 := one at63365
theorem at63366 : job kept 63366 = true := by decide +kernel
theorem tested63366 : Done 63366 63367 := one at63366
theorem at63367 : batch kept 63367 2 = true := by decide +kernel
theorem tested63367 : Done 63367 63369 := lane at63367
theorem at63369 : job kept 63369 = true := by decide +kernel
theorem tested63369 : Done 63369 63370 := one at63369
theorem at63370 : job kept 63370 = true := by decide +kernel
theorem tested63370 : Done 63370 63371 := one at63370
theorem at63371 : job kept 63371 = true := by decide +kernel
theorem tested63371 : Done 63371 63372 := one at63371
theorem at63372 : job kept 63372 = true := by decide +kernel
theorem tested63372 : Done 63372 63373 := one at63372
theorem at63373 : batch kept 63373 2 = true := by decide +kernel
theorem tested63373 : Done 63373 63375 := lane at63373
theorem at63375 : job kept 63375 = true := by decide +kernel
theorem tested63375 : Done 63375 63376 := one at63375
theorem at63376p0 : part 63376 0 = true := by decide +kernel
theorem at63376p1 : part 63376 1 = true := by decide +kernel
theorem at63376p2 : part 63376 2 = true := by decide +kernel
theorem at63376p3 : part 63376 3 = true := by decide +kernel
theorem tested63376 : Done 63376 63377 := one (join at63376p0 at63376p1 at63376p2 at63376p3)
theorem at63377 : batch kept 63377 2 = true := by decide +kernel
theorem tested63377 : Done 63377 63379 := lane at63377
theorem at63379 : job kept 63379 = true := by decide +kernel
theorem tested63379 : Done 63379 63380 := one at63379
theorem at63380 : batch kept 63380 2 = true := by decide +kernel
theorem tested63380 : Done 63380 63382 := lane at63380
theorem at63382 : batch kept 63382 2 = true := by decide +kernel
theorem tested63382 : Done 63382 63384 := lane at63382
theorem at63384p0 : part 63384 0 = true := by decide +kernel
theorem at63384p1 : part 63384 1 = true := by decide +kernel
theorem at63384p2 : part 63384 2 = true := by decide +kernel
theorem at63384p3 : part 63384 3 = true := by decide +kernel
theorem tested63384 : Done 63384 63385 := one (join at63384p0 at63384p1 at63384p2 at63384p3)
theorem at63385p0 : part 63385 0 = true := by decide +kernel
theorem at63385p1 : part 63385 1 = true := by decide +kernel
theorem at63385p2 : part 63385 2 = true := by decide +kernel
theorem at63385p3 : part 63385 3 = true := by decide +kernel
theorem tested63385 : Done 63385 63386 := one (join at63385p0 at63385p1 at63385p2 at63385p3)
theorem at63386 : batch kept 63386 2 = true := by decide +kernel
theorem tested63386 : Done 63386 63388 := lane at63386
theorem at63388 : job kept 63388 = true := by decide +kernel
theorem tested63388 : Done 63388 63389 := one at63388
theorem at63389 : batch kept 63389 2 = true := by decide +kernel
theorem tested63389 : Done 63389 63391 := lane at63389
theorem at63391 : job kept 63391 = true := by decide +kernel
theorem tested63391 : Done 63391 63392 := one at63391
theorem at63392 : job kept 63392 = true := by decide +kernel
theorem tested63392 : Done 63392 63393 := one at63392
theorem at63393 : job kept 63393 = true := by decide +kernel
theorem tested63393 : Done 63393 63394 := one at63393
theorem at63394p0 : part 63394 0 = true := by decide +kernel
theorem at63394p1 : part 63394 1 = true := by decide +kernel
theorem at63394p2 : part 63394 2 = true := by decide +kernel
theorem at63394p3 : part 63394 3 = true := by decide +kernel
theorem tested63394 : Done 63394 63395 := one (join at63394p0 at63394p1 at63394p2 at63394p3)
theorem at63395 : job kept 63395 = true := by decide +kernel
theorem tested63395 : Done 63395 63396 := one at63395
theorem at63396 : job kept 63396 = true := by decide +kernel
theorem tested63396 : Done 63396 63397 := one at63396
theorem at63397 : batch kept 63397 3 = true := by decide +kernel
theorem tested63397 : Done 63397 63400 := lane at63397
theorem at63400p0 : part 63400 0 = true := by decide +kernel
theorem at63400p1 : part 63400 1 = true := by decide +kernel
theorem at63400p2 : part 63400 2 = true := by decide +kernel
theorem at63400p3 : part 63400 3 = true := by decide +kernel
theorem tested63400 : Done 63400 63401 := one (join at63400p0 at63400p1 at63400p2 at63400p3)
theorem at63401 : job kept 63401 = true := by decide +kernel
theorem tested63401 : Done 63401 63402 := one at63401
theorem at63402 : batch kept 63402 2 = true := by decide +kernel
theorem tested63402 : Done 63402 63404 := lane at63402
theorem at63404 : batch kept 63404 2 = true := by decide +kernel
theorem tested63404 : Done 63404 63406 := lane at63404
theorem at63406 : job kept 63406 = true := by decide +kernel
theorem tested63406 : Done 63406 63407 := one at63406
theorem at63407 : job kept 63407 = true := by decide +kernel
theorem tested63407 : Done 63407 63408 := one at63407
theorem at63408 : job kept 63408 = true := by decide +kernel
theorem tested63408 : Done 63408 63409 := one at63408
theorem at63409p0 : part 63409 0 = true := by decide +kernel
theorem at63409p1 : part 63409 1 = true := by decide +kernel
theorem at63409p2 : part 63409 2 = true := by decide +kernel
theorem at63409p3 : part 63409 3 = true := by decide +kernel
theorem tested63409 : Done 63409 63410 := one (join at63409p0 at63409p1 at63409p2 at63409p3)
theorem at63410 : batch kept 63410 2 = true := by decide +kernel
theorem tested63410 : Done 63410 63412 := lane at63410
theorem at63412p0 : part 63412 0 = true := by decide +kernel
theorem at63412p1 : part 63412 1 = true := by decide +kernel
theorem at63412p2 : part 63412 2 = true := by decide +kernel
theorem at63412p3 : part 63412 3 = true := by decide +kernel
theorem tested63412 : Done 63412 63413 := one (join at63412p0 at63412p1 at63412p2 at63412p3)
theorem at63413 : job kept 63413 = true := by decide +kernel
theorem tested63413 : Done 63413 63414 := one at63413
theorem at63414 : job kept 63414 = true := by decide +kernel
theorem tested63414 : Done 63414 63415 := one at63414
theorem at63415 : job kept 63415 = true := by decide +kernel
theorem tested63415 : Done 63415 63416 := one at63415
theorem at63416 : job kept 63416 = true := by decide +kernel
theorem tested63416 : Done 63416 63417 := one at63416
theorem at63417 : job kept 63417 = true := by decide +kernel
theorem tested63417 : Done 63417 63418 := one at63417
theorem at63418 : batch kept 63418 2 = true := by decide +kernel
theorem tested63418 : Done 63418 63420 := lane at63418
theorem at63420 : job kept 63420 = true := by decide +kernel
theorem tested63420 : Done 63420 63421 := one at63420
theorem at63421 : job kept 63421 = true := by decide +kernel
theorem tested63421 : Done 63421 63422 := one at63421
theorem at63422 : batch kept 63422 2 = true := by decide +kernel
theorem tested63422 : Done 63422 63424 := lane at63422
theorem at63424p0 : part 63424 0 = true := by decide +kernel
theorem at63424p1 : part 63424 1 = true := by decide +kernel
theorem at63424p2 : part 63424 2 = true := by decide +kernel
theorem at63424p3 : part 63424 3 = true := by decide +kernel
theorem tested63424 : Done 63424 63425 := one (join at63424p0 at63424p1 at63424p2 at63424p3)
theorem at63425 : job kept 63425 = true := by decide +kernel
theorem tested63425 : Done 63425 63426 := one at63425
theorem at63426 : job kept 63426 = true := by decide +kernel
theorem tested63426 : Done 63426 63427 := one at63426
theorem at63427 : batch kept 63427 2 = true := by decide +kernel
theorem tested63427 : Done 63427 63429 := lane at63427
theorem at63429 : job kept 63429 = true := by decide +kernel
theorem tested63429 : Done 63429 63430 := one at63429
theorem at63430 : job kept 63430 = true := by decide +kernel
theorem tested63430 : Done 63430 63431 := one at63430
theorem at63431 : batch kept 63431 2 = true := by decide +kernel
theorem tested63431 : Done 63431 63433 := lane at63431
theorem at63433p0 : part 63433 0 = true := by decide +kernel
theorem at63433p1 : part 63433 1 = true := by decide +kernel
theorem at63433p2 : part 63433 2 = true := by decide +kernel
theorem at63433p3 : part 63433 3 = true := by decide +kernel
theorem tested63433 : Done 63433 63434 := one (join at63433p0 at63433p1 at63433p2 at63433p3)
theorem at63434 : batch kept 63434 2 = true := by decide +kernel
theorem tested63434 : Done 63434 63436 := lane at63434
theorem at63436p0 : part 63436 0 = true := by decide +kernel
theorem at63436p1 : part 63436 1 = true := by decide +kernel
theorem at63436p2 : part 63436 2 = true := by decide +kernel
theorem at63436p3 : part 63436 3 = true := by decide +kernel
theorem tested63436 : Done 63436 63437 := one (join at63436p0 at63436p1 at63436p2 at63436p3)
theorem at63437 : batch kept 63437 2 = true := by decide +kernel
theorem tested63437 : Done 63437 63439 := lane at63437
theorem at63439 : job kept 63439 = true := by decide +kernel
theorem tested63439 : Done 63439 63440 := one at63439
theorem at63440 : job kept 63440 = true := by decide +kernel
theorem tested63440 : Done 63440 63441 := one at63440
theorem at63441 : job kept 63441 = true := by decide +kernel
theorem tested63441 : Done 63441 63442 := one at63441
theorem at63442 : job kept 63442 = true := by decide +kernel
theorem tested63442 : Done 63442 63443 := one at63442
theorem at63443 : job kept 63443 = true := by decide +kernel
theorem tested63443 : Done 63443 63444 := one at63443
theorem at63444 : job kept 63444 = true := by decide +kernel
theorem tested63444 : Done 63444 63445 := one at63444
theorem at63445 : batch kept 63445 2 = true := by decide +kernel
theorem tested63445 : Done 63445 63447 := lane at63445
theorem at63447 : job kept 63447 = true := by decide +kernel
theorem tested63447 : Done 63447 63448 := one at63447
theorem at63448 : job kept 63448 = true := by decide +kernel
theorem tested63448 : Done 63448 63449 := one at63448
theorem at63449 : job kept 63449 = true := by decide +kernel
theorem tested63449 : Done 63449 63450 := one at63449
theorem at63450 : job kept 63450 = true := by decide +kernel
theorem tested63450 : Done 63450 63451 := one at63450
theorem at63451 : batch kept 63451 2 = true := by decide +kernel
theorem tested63451 : Done 63451 63453 := lane at63451
theorem at63453 : job kept 63453 = true := by decide +kernel
theorem tested63453 : Done 63453 63454 := one at63453
theorem at63454p0 : part 63454 0 = true := by decide +kernel
theorem at63454p1 : part 63454 1 = true := by decide +kernel
theorem at63454p2 : part 63454 2 = true := by decide +kernel
theorem at63454p3 : part 63454 3 = true := by decide +kernel
theorem tested63454 : Done 63454 63455 := one (join at63454p0 at63454p1 at63454p2 at63454p3)
theorem at63455 : job kept 63455 = true := by decide +kernel
theorem tested63455 : Done 63455 63456 := one at63455
theorem at63456p0 : part 63456 0 = true := by decide +kernel
theorem at63456p1 : part 63456 1 = true := by decide +kernel
theorem at63456p2 : part 63456 2 = true := by decide +kernel
theorem at63456p3 : part 63456 3 = true := by decide +kernel
theorem tested63456 : Done 63456 63457 := one (join at63456p0 at63456p1 at63456p2 at63456p3)
theorem at63457p0 : part 63457 0 = true := by decide +kernel
theorem at63457p1 : part 63457 1 = true := by decide +kernel
theorem at63457p2 : part 63457 2 = true := by decide +kernel
theorem at63457p3 : part 63457 3 = true := by decide +kernel
theorem tested63457 : Done 63457 63458 := one (join at63457p0 at63457p1 at63457p2 at63457p3)
theorem at63458 : batch kept 63458 2 = true := by decide +kernel
theorem tested63458 : Done 63458 63460 := lane at63458
theorem at63460 : job kept 63460 = true := by decide +kernel
theorem tested63460 : Done 63460 63461 := one at63460
theorem at63461 : batch kept 63461 2 = true := by decide +kernel
theorem tested63461 : Done 63461 63463 := lane at63461
theorem at63463 : job kept 63463 = true := by decide +kernel
theorem tested63463 : Done 63463 63464 := one at63463
theorem at63464 : job kept 63464 = true := by decide +kernel
theorem tested63464 : Done 63464 63465 := one at63464
theorem at63465 : job kept 63465 = true := by decide +kernel
theorem tested63465 : Done 63465 63466 := one at63465
theorem at63466 : job kept 63466 = true := by decide +kernel
theorem tested63466 : Done 63466 63467 := one at63466
theorem at63467 : job kept 63467 = true := by decide +kernel
theorem tested63467 : Done 63467 63468 := one at63467
theorem at63468 : job kept 63468 = true := by decide +kernel
theorem tested63468 : Done 63468 63469 := one at63468
theorem at63469 : job kept 63469 = true := by decide +kernel
theorem tested63469 : Done 63469 63470 := one at63469
theorem at63470 : batch kept 63470 2 = true := by decide +kernel
theorem tested63470 : Done 63470 63472 := lane at63470
theorem at63472 : job kept 63472 = true := by decide +kernel
theorem tested63472 : Done 63472 63473 := one at63472
theorem at63473 : job kept 63473 = true := by decide +kernel
theorem tested63473 : Done 63473 63474 := one at63473
theorem at63474 : job kept 63474 = true := by decide +kernel
theorem tested63474 : Done 63474 63475 := one at63474
theorem at63475 : job kept 63475 = true := by decide +kernel
theorem tested63475 : Done 63475 63476 := one at63475
theorem at63476 : batch kept 63476 2 = true := by decide +kernel
theorem tested63476 : Done 63476 63478 := lane at63476
theorem at63478 : job kept 63478 = true := by decide +kernel
theorem tested63478 : Done 63478 63479 := one at63478
theorem at63479 : batch kept 63479 2 = true := by decide +kernel
theorem tested63479 : Done 63479 63481 := lane at63479
theorem at63481p0 : part 63481 0 = true := by decide +kernel
theorem at63481p1 : part 63481 1 = true := by decide +kernel
theorem at63481p2 : part 63481 2 = true := by decide +kernel
theorem at63481p3 : part 63481 3 = true := by decide +kernel
theorem tested63481 : Done 63481 63482 := one (join at63481p0 at63481p1 at63481p2 at63481p3)
theorem at63482 : batch kept 63482 2 = true := by decide +kernel
theorem tested63482 : Done 63482 63484 := lane at63482
theorem at63484p0 : part 63484 0 = true := by decide +kernel
theorem at63484p1 : part 63484 1 = true := by decide +kernel
theorem at63484p2 : part 63484 2 = true := by decide +kernel
theorem at63484p3 : part 63484 3 = true := by decide +kernel
theorem tested63484 : Done 63484 63485 := one (join at63484p0 at63484p1 at63484p2 at63484p3)
theorem at63485 : batch kept 63485 2 = true := by decide +kernel
theorem tested63485 : Done 63485 63487 := lane at63485
theorem at63487 : batch kept 63487 2 = true := by decide +kernel
theorem tested63487 : Done 63487 63489 := lane at63487
theorem at63489p0 : part 63489 0 = true := by decide +kernel
theorem at63489p1 : part 63489 1 = true := by decide +kernel
theorem at63489p2 : part 63489 2 = true := by decide +kernel
theorem at63489p3 : part 63489 3 = true := by decide +kernel
theorem tested63489 : Done 63489 63490 := one (join at63489p0 at63489p1 at63489p2 at63489p3)
theorem at63490 : job kept 63490 = true := by decide +kernel
theorem tested63490 : Done 63490 63491 := one at63490
theorem at63491 : job kept 63491 = true := by decide +kernel
theorem tested63491 : Done 63491 63492 := one at63491
theorem at63492 : job kept 63492 = true := by decide +kernel
theorem tested63492 : Done 63492 63493 := one at63492
theorem at63493 : batch kept 63493 3 = true := by decide +kernel
theorem tested63493 : Done 63493 63496 := lane at63493
theorem at63496p0 : part 63496 0 = true := by decide +kernel
theorem at63496p1 : part 63496 1 = true := by decide +kernel
theorem at63496p2 : part 63496 2 = true := by decide +kernel
theorem at63496p3 : part 63496 3 = true := by decide +kernel
theorem tested63496 : Done 63496 63497 := one (join at63496p0 at63496p1 at63496p2 at63496p3)
theorem at63497 : batch kept 63497 2 = true := by decide +kernel
theorem tested63497 : Done 63497 63499 := lane at63497
theorem at63499 : job kept 63499 = true := by decide +kernel
theorem tested63499 : Done 63499 63500 := one at63499
theorem at63500 : batch kept 63500 2 = true := by decide +kernel
theorem tested63500 : Done 63500 63502 := lane at63500
theorem at63502 : batch kept 63502 2 = true := by decide +kernel
theorem tested63502 : Done 63502 63504 := lane at63502
theorem at63504 : job kept 63504 = true := by decide +kernel
theorem tested63504 : Done 63504 63505 := one at63504

theorem page63227 : Done 63227 63505 :=
  (pair (pair (pair (pair (pair (pair (pair tested63227 (pair tested63229 tested63230)) (pair tested63232 (pair tested63233 tested63234))) (pair (pair tested63235 (pair tested63236 tested63238)) (pair (pair tested63240 tested63241) (pair tested63242 tested63244)))) (pair (pair (pair tested63245 (pair tested63246 tested63247)) (pair (pair tested63249 tested63250) (pair tested63251 tested63253))) (pair (pair tested63254 (pair tested63256 tested63257)) (pair (pair tested63258 tested63259) (pair tested63260 tested63261))))) (pair (pair (pair (pair tested63262 (pair tested63264 tested63265)) (pair tested63266 (pair tested63268 tested63269))) (pair (pair tested63271 (pair tested63272 tested63273)) (pair (pair tested63274 tested63275) (pair tested63276 tested63277)))) (pair (pair (pair tested63279 (pair tested63280 tested63281)) (pair (pair tested63282 tested63283) (pair tested63285 tested63286))) (pair (pair tested63287 (pair tested63288 tested63289)) (pair (pair tested63290 tested63292) (pair tested63293 tested63294)))))) (pair (pair (pair (pair (pair tested63295 (pair tested63296 tested63297)) (pair tested63298 (pair tested63300 tested63301))) (pair (pair tested63303 (pair tested63304 tested63305)) (pair (pair tested63306 tested63307) (pair tested63309 tested63310)))) (pair (pair (pair tested63311 (pair tested63313 tested63314)) (pair (pair tested63316 tested63317) (pair tested63319 tested63320))) (pair (pair tested63321 (pair tested63322 tested63324)) (pair (pair tested63325 tested63327) (pair tested63328 tested63329))))) (pair (pair (pair (pair tested63330 (pair tested63331 tested63332)) (pair tested63334 (pair tested63335 tested63336))) (pair (pair tested63337 (pair tested63338 tested63340)) (pair (pair tested63341 tested63343) (pair tested63344 tested63345)))) (pair (pair (pair tested63346 (pair tested63347 tested63349)) (pair (pair tested63350 tested63352) (pair tested63353 tested63354))) (pair (pair tested63355 (pair tested63356 tested63358)) (pair (pair tested63359 tested63360) (pair tested63361 tested63362))))))) (pair (pair (pair (pair (pair (pair tested63364 (pair tested63365 tested63366)) (pair tested63367 (pair tested63369 tested63370))) (pair (pair tested63371 (pair tested63372 tested63373)) (pair (pair tested63375 tested63376) (pair tested63377 tested63379)))) (pair (pair (pair tested63380 (pair tested63382 tested63384)) (pair (pair tested63385 tested63386) (pair tested63388 tested63389))) (pair (pair tested63391 (pair tested63392 tested63393)) (pair (pair tested63394 tested63395) (pair tested63396 tested63397))))) (pair (pair (pair (pair tested63400 (pair tested63401 tested63402)) (pair tested63404 (pair tested63406 tested63407))) (pair (pair tested63408 (pair tested63409 tested63410)) (pair (pair tested63412 tested63413) (pair tested63414 tested63415)))) (pair (pair (pair tested63416 (pair tested63417 tested63418)) (pair (pair tested63420 tested63421) (pair tested63422 tested63424))) (pair (pair tested63425 (pair tested63426 tested63427)) (pair (pair tested63429 tested63430) (pair tested63431 tested63433)))))) (pair (pair (pair (pair (pair tested63434 (pair tested63436 tested63437)) (pair tested63439 (pair tested63440 tested63441))) (pair (pair tested63442 (pair tested63443 tested63444)) (pair (pair tested63445 tested63447) (pair tested63448 tested63449)))) (pair (pair (pair tested63450 (pair tested63451 tested63453)) (pair (pair tested63454 tested63455) (pair tested63456 tested63457))) (pair (pair tested63458 (pair tested63460 tested63461)) (pair (pair tested63463 tested63464) (pair tested63465 tested63466))))) (pair (pair (pair (pair tested63467 (pair tested63468 tested63469)) (pair tested63470 (pair tested63472 tested63473))) (pair (pair tested63474 (pair tested63475 tested63476)) (pair (pair tested63478 tested63479) (pair tested63481 tested63482)))) (pair (pair (pair tested63484 (pair tested63485 tested63487)) (pair (pair tested63489 tested63490) (pair tested63491 tested63492))) (pair (pair tested63493 (pair tested63496 tested63497)) (pair (pair tested63499 tested63500) (pair tested63502 tested63504))))))))

end A366724.Junco
#print axioms A366724.Junco.page63227
