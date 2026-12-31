import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at58242 : job kept 58242 = true := by decide +kernel
theorem tested58242 : Done 58242 58243 := one at58242
theorem at58243 : batch kept 58243 2 = true := by decide +kernel
theorem tested58243 : Done 58243 58245 := lane at58243
theorem at58245 : job kept 58245 = true := by decide +kernel
theorem tested58245 : Done 58245 58246 := one at58245
theorem at58246p0 : part 58246 0 = true := by decide +kernel
theorem at58246p1 : part 58246 1 = true := by decide +kernel
theorem at58246p2 : part 58246 2 = true := by decide +kernel
theorem at58246p3 : part 58246 3 = true := by decide +kernel
theorem tested58246 : Done 58246 58247 := one (join at58246p0 at58246p1 at58246p2 at58246p3)
theorem at58247 : job kept 58247 = true := by decide +kernel
theorem tested58247 : Done 58247 58248 := one at58247
theorem at58248 : job kept 58248 = true := by decide +kernel
theorem tested58248 : Done 58248 58249 := one at58248
theorem at58249p0 : part 58249 0 = true := by decide +kernel
theorem at58249p1 : part 58249 1 = true := by decide +kernel
theorem at58249p2 : part 58249 2 = true := by decide +kernel
theorem at58249p3 : part 58249 3 = true := by decide +kernel
theorem tested58249 : Done 58249 58250 := one (join at58249p0 at58249p1 at58249p2 at58249p3)
theorem at58250 : batch kept 58250 2 = true := by decide +kernel
theorem tested58250 : Done 58250 58252 := lane at58250
theorem at58252 : job kept 58252 = true := by decide +kernel
theorem tested58252 : Done 58252 58253 := one at58252
theorem at58253 : job kept 58253 = true := by decide +kernel
theorem tested58253 : Done 58253 58254 := one at58253
theorem at58254 : job kept 58254 = true := by decide +kernel
theorem tested58254 : Done 58254 58255 := one at58254
theorem at58255 : job kept 58255 = true := by decide +kernel
theorem tested58255 : Done 58255 58256 := one at58255
theorem at58256 : job kept 58256 = true := by decide +kernel
theorem tested58256 : Done 58256 58257 := one at58256
theorem at58257 : job kept 58257 = true := by decide +kernel
theorem tested58257 : Done 58257 58258 := one at58257
theorem at58258 : batch kept 58258 2 = true := by decide +kernel
theorem tested58258 : Done 58258 58260 := lane at58258
theorem at58260 : job kept 58260 = true := by decide +kernel
theorem tested58260 : Done 58260 58261 := one at58260
theorem at58261 : job kept 58261 = true := by decide +kernel
theorem tested58261 : Done 58261 58262 := one at58261
theorem at58262 : batch kept 58262 2 = true := by decide +kernel
theorem tested58262 : Done 58262 58264 := lane at58262
theorem at58264p0 : part 58264 0 = true := by decide +kernel
theorem at58264p1 : part 58264 1 = true := by decide +kernel
theorem at58264p2 : part 58264 2 = true := by decide +kernel
theorem at58264p3 : part 58264 3 = true := by decide +kernel
theorem tested58264 : Done 58264 58265 := one (join at58264p0 at58264p1 at58264p2 at58264p3)
theorem at58265 : job kept 58265 = true := by decide +kernel
theorem tested58265 : Done 58265 58266 := one at58265
theorem at58266 : job kept 58266 = true := by decide +kernel
theorem tested58266 : Done 58266 58267 := one at58266
theorem at58267 : batch kept 58267 2 = true := by decide +kernel
theorem tested58267 : Done 58267 58269 := lane at58267
theorem at58269 : job kept 58269 = true := by decide +kernel
theorem tested58269 : Done 58269 58270 := one at58269
theorem at58270 : job kept 58270 = true := by decide +kernel
theorem tested58270 : Done 58270 58271 := one at58270
theorem at58271 : batch kept 58271 2 = true := by decide +kernel
theorem tested58271 : Done 58271 58273 := lane at58271
theorem at58273 : job kept 58273 = true := by decide +kernel
theorem tested58273 : Done 58273 58274 := one at58273
theorem at58274 : batch kept 58274 2 = true := by decide +kernel
theorem tested58274 : Done 58274 58276 := lane at58274
theorem at58276p0 : part 58276 0 = true := by decide +kernel
theorem at58276p1 : part 58276 1 = true := by decide +kernel
theorem at58276p2 : part 58276 2 = true := by decide +kernel
theorem at58276p3 : part 58276 3 = true := by decide +kernel
theorem tested58276 : Done 58276 58277 := one (join at58276p0 at58276p1 at58276p2 at58276p3)
theorem at58277 : batch kept 58277 2 = true := by decide +kernel
theorem tested58277 : Done 58277 58279 := lane at58277
theorem at58279 : job kept 58279 = true := by decide +kernel
theorem tested58279 : Done 58279 58280 := one at58279
theorem at58280 : job kept 58280 = true := by decide +kernel
theorem tested58280 : Done 58280 58281 := one at58280
theorem at58281p0 : part 58281 0 = true := by decide +kernel
theorem at58281p1 : part 58281 1 = true := by decide +kernel
theorem at58281p2 : part 58281 2 = true := by decide +kernel
theorem at58281p3 : part 58281 3 = true := by decide +kernel
theorem tested58281 : Done 58281 58282 := one (join at58281p0 at58281p1 at58281p2 at58281p3)
theorem at58282 : batch kept 58282 2 = true := by decide +kernel
theorem tested58282 : Done 58282 58284 := lane at58282
theorem at58284 : job kept 58284 = true := by decide +kernel
theorem tested58284 : Done 58284 58285 := one at58284
theorem at58285 : batch kept 58285 2 = true := by decide +kernel
theorem tested58285 : Done 58285 58287 := lane at58285
theorem at58287 : job kept 58287 = true := by decide +kernel
theorem tested58287 : Done 58287 58288 := one at58287
theorem at58288 : job kept 58288 = true := by decide +kernel
theorem tested58288 : Done 58288 58289 := one at58288
theorem at58289 : job kept 58289 = true := by decide +kernel
theorem tested58289 : Done 58289 58290 := one at58289
theorem at58290 : job kept 58290 = true := by decide +kernel
theorem tested58290 : Done 58290 58291 := one at58290
theorem at58291 : job kept 58291 = true := by decide +kernel
theorem tested58291 : Done 58291 58292 := one at58291
theorem at58292 : batch kept 58292 2 = true := by decide +kernel
theorem tested58292 : Done 58292 58294 := lane at58292
theorem at58294 : job kept 58294 = true := by decide +kernel
theorem tested58294 : Done 58294 58295 := one at58294
theorem at58295 : job kept 58295 = true := by decide +kernel
theorem tested58295 : Done 58295 58296 := one at58295
theorem at58296 : job kept 58296 = true := by decide +kernel
theorem tested58296 : Done 58296 58297 := one at58296
theorem at58297p0 : part 58297 0 = true := by decide +kernel
theorem at58297p1 : part 58297 1 = true := by decide +kernel
theorem at58297p2 : part 58297 2 = true := by decide +kernel
theorem at58297p3 : part 58297 3 = true := by decide +kernel
theorem tested58297 : Done 58297 58298 := one (join at58297p0 at58297p1 at58297p2 at58297p3)
theorem at58298 : batch kept 58298 2 = true := by decide +kernel
theorem tested58298 : Done 58298 58300 := lane at58298
theorem at58300 : job kept 58300 = true := by decide +kernel
theorem tested58300 : Done 58300 58301 := one at58300
theorem at58301 : batch kept 58301 2 = true := by decide +kernel
theorem tested58301 : Done 58301 58303 := lane at58301
theorem at58303 : job kept 58303 = true := by decide +kernel
theorem tested58303 : Done 58303 58304 := one at58303
theorem at58304 : job kept 58304 = true := by decide +kernel
theorem tested58304 : Done 58304 58305 := one at58304
theorem at58305p0 : part 58305 0 = true := by decide +kernel
theorem at58305p1 : part 58305 1 = true := by decide +kernel
theorem at58305p2 : part 58305 2 = true := by decide +kernel
theorem at58305p3 : part 58305 3 = true := by decide +kernel
theorem tested58305 : Done 58305 58306 := one (join at58305p0 at58305p1 at58305p2 at58305p3)
theorem at58306 : job kept 58306 = true := by decide +kernel
theorem tested58306 : Done 58306 58307 := one at58306
theorem at58307 : job kept 58307 = true := by decide +kernel
theorem tested58307 : Done 58307 58308 := one at58307
theorem at58308 : job kept 58308 = true := by decide +kernel
theorem tested58308 : Done 58308 58309 := one at58308
theorem at58309 : job kept 58309 = true := by decide +kernel
theorem tested58309 : Done 58309 58310 := one at58309
theorem at58310 : batch kept 58310 2 = true := by decide +kernel
theorem tested58310 : Done 58310 58312 := lane at58310
theorem at58312 : job kept 58312 = true := by decide +kernel
theorem tested58312 : Done 58312 58313 := one at58312
theorem at58313 : job kept 58313 = true := by decide +kernel
theorem tested58313 : Done 58313 58314 := one at58313
theorem at58314 : job kept 58314 = true := by decide +kernel
theorem tested58314 : Done 58314 58315 := one at58314
theorem at58315 : job kept 58315 = true := by decide +kernel
theorem tested58315 : Done 58315 58316 := one at58315
theorem at58316 : batch kept 58316 2 = true := by decide +kernel
theorem tested58316 : Done 58316 58318 := lane at58316
theorem at58318 : job kept 58318 = true := by decide +kernel
theorem tested58318 : Done 58318 58319 := one at58318
theorem at58319 : job kept 58319 = true := by decide +kernel
theorem tested58319 : Done 58319 58320 := one at58319
theorem at58320 : job kept 58320 = true := by decide +kernel
theorem tested58320 : Done 58320 58321 := one at58320
theorem at58321p0 : part 58321 0 = true := by decide +kernel
theorem at58321p1 : part 58321 1 = true := by decide +kernel
theorem at58321p2 : part 58321 2 = true := by decide +kernel
theorem at58321p3 : part 58321 3 = true := by decide +kernel
theorem tested58321 : Done 58321 58322 := one (join at58321p0 at58321p1 at58321p2 at58321p3)
theorem at58322 : batch kept 58322 2 = true := by decide +kernel
theorem tested58322 : Done 58322 58324 := lane at58322
theorem at58324p0 : part 58324 0 = true := by decide +kernel
theorem at58324p1 : part 58324 1 = true := by decide +kernel
theorem at58324p2 : part 58324 2 = true := by decide +kernel
theorem at58324p3 : part 58324 3 = true := by decide +kernel
theorem tested58324 : Done 58324 58325 := one (join at58324p0 at58324p1 at58324p2 at58324p3)
theorem at58325 : job kept 58325 = true := by decide +kernel
theorem tested58325 : Done 58325 58326 := one at58325
theorem at58326 : job kept 58326 = true := by decide +kernel
theorem tested58326 : Done 58326 58327 := one at58326
theorem at58327 : batch kept 58327 2 = true := by decide +kernel
theorem tested58327 : Done 58327 58329 := lane at58327
theorem at58329 : job kept 58329 = true := by decide +kernel
theorem tested58329 : Done 58329 58330 := one at58329
theorem at58330 : job kept 58330 = true := by decide +kernel
theorem tested58330 : Done 58330 58331 := one at58330
theorem at58331 : job kept 58331 = true := by decide +kernel
theorem tested58331 : Done 58331 58332 := one at58331
theorem at58332 : job kept 58332 = true := by decide +kernel
theorem tested58332 : Done 58332 58333 := one at58332
theorem at58333 : batch kept 58333 2 = true := by decide +kernel
theorem tested58333 : Done 58333 58335 := lane at58333
theorem at58335 : job kept 58335 = true := by decide +kernel
theorem tested58335 : Done 58335 58336 := one at58335
theorem at58336p0 : part 58336 0 = true := by decide +kernel
theorem at58336p1 : part 58336 1 = true := by decide +kernel
theorem at58336p2 : part 58336 2 = true := by decide +kernel
theorem at58336p3 : part 58336 3 = true := by decide +kernel
theorem tested58336 : Done 58336 58337 := one (join at58336p0 at58336p1 at58336p2 at58336p3)
theorem at58337 : batch kept 58337 2 = true := by decide +kernel
theorem tested58337 : Done 58337 58339 := lane at58337
theorem at58339 : job kept 58339 = true := by decide +kernel
theorem tested58339 : Done 58339 58340 := one at58339
theorem at58340 : job kept 58340 = true := by decide +kernel
theorem tested58340 : Done 58340 58341 := one at58340
theorem at58341 : job kept 58341 = true := by decide +kernel
theorem tested58341 : Done 58341 58342 := one at58341
theorem at58342 : batch kept 58342 2 = true := by decide +kernel
theorem tested58342 : Done 58342 58344 := lane at58342
theorem at58344p0 : part 58344 0 = true := by decide +kernel
theorem at58344p1 : part 58344 1 = true := by decide +kernel
theorem at58344p2 : part 58344 2 = true := by decide +kernel
theorem at58344p3 : part 58344 3 = true := by decide +kernel
theorem tested58344 : Done 58344 58345 := one (join at58344p0 at58344p1 at58344p2 at58344p3)
theorem at58345p0 : part 58345 0 = true := by decide +kernel
theorem at58345p1 : part 58345 1 = true := by decide +kernel
theorem at58345p2 : part 58345 2 = true := by decide +kernel
theorem at58345p3 : part 58345 3 = true := by decide +kernel
theorem tested58345 : Done 58345 58346 := one (join at58345p0 at58345p1 at58345p2 at58345p3)
theorem at58346 : batch kept 58346 2 = true := by decide +kernel
theorem tested58346 : Done 58346 58348 := lane at58346
theorem at58348 : job kept 58348 = true := by decide +kernel
theorem tested58348 : Done 58348 58349 := one at58348
theorem at58349 : batch kept 58349 2 = true := by decide +kernel
theorem tested58349 : Done 58349 58351 := lane at58349
theorem at58351 : job kept 58351 = true := by decide +kernel
theorem tested58351 : Done 58351 58352 := one at58351
theorem at58352 : job kept 58352 = true := by decide +kernel
theorem tested58352 : Done 58352 58353 := one at58352
theorem at58353 : job kept 58353 = true := by decide +kernel
theorem tested58353 : Done 58353 58354 := one at58353
theorem at58354p0 : part 58354 0 = true := by decide +kernel
theorem at58354p1 : part 58354 1 = true := by decide +kernel
theorem at58354p2 : part 58354 2 = true := by decide +kernel
theorem at58354p3 : part 58354 3 = true := by decide +kernel
theorem tested58354 : Done 58354 58355 := one (join at58354p0 at58354p1 at58354p2 at58354p3)
theorem at58355 : job kept 58355 = true := by decide +kernel
theorem tested58355 : Done 58355 58356 := one at58355
theorem at58356 : job kept 58356 = true := by decide +kernel
theorem tested58356 : Done 58356 58357 := one at58356
theorem at58357 : batch kept 58357 2 = true := by decide +kernel
theorem tested58357 : Done 58357 58359 := lane at58357
theorem at58359 : job kept 58359 = true := by decide +kernel
theorem tested58359 : Done 58359 58360 := one at58359
theorem at58360p0 : part 58360 0 = true := by decide +kernel
theorem at58360p1 : part 58360 1 = true := by decide +kernel
theorem at58360p2 : part 58360 2 = true := by decide +kernel
theorem at58360p3 : part 58360 3 = true := by decide +kernel
theorem tested58360 : Done 58360 58361 := one (join at58360p0 at58360p1 at58360p2 at58360p3)
theorem at58361 : job kept 58361 = true := by decide +kernel
theorem tested58361 : Done 58361 58362 := one at58361
theorem at58362 : batch kept 58362 2 = true := by decide +kernel
theorem tested58362 : Done 58362 58364 := lane at58362
theorem at58364 : batch kept 58364 2 = true := by decide +kernel
theorem tested58364 : Done 58364 58366 := lane at58364
theorem at58366 : job kept 58366 = true := by decide +kernel
theorem tested58366 : Done 58366 58367 := one at58366
theorem at58367 : job kept 58367 = true := by decide +kernel
theorem tested58367 : Done 58367 58368 := one at58367
theorem at58368 : job kept 58368 = true := by decide +kernel
theorem tested58368 : Done 58368 58369 := one at58368
theorem at58369p0 : part 58369 0 = true := by decide +kernel
theorem at58369p1 : part 58369 1 = true := by decide +kernel
theorem at58369p2 : part 58369 2 = true := by decide +kernel
theorem at58369p3 : part 58369 3 = true := by decide +kernel
theorem tested58369 : Done 58369 58370 := one (join at58369p0 at58369p1 at58369p2 at58369p3)
theorem at58370 : batch kept 58370 2 = true := by decide +kernel
theorem tested58370 : Done 58370 58372 := lane at58370
theorem at58372p0 : part 58372 0 = true := by decide +kernel
theorem at58372p1 : part 58372 1 = true := by decide +kernel
theorem at58372p2 : part 58372 2 = true := by decide +kernel
theorem at58372p3 : part 58372 3 = true := by decide +kernel
theorem tested58372 : Done 58372 58373 := one (join at58372p0 at58372p1 at58372p2 at58372p3)
theorem at58373 : job kept 58373 = true := by decide +kernel
theorem tested58373 : Done 58373 58374 := one at58373
theorem at58374 : job kept 58374 = true := by decide +kernel
theorem tested58374 : Done 58374 58375 := one at58374
theorem at58375 : job kept 58375 = true := by decide +kernel
theorem tested58375 : Done 58375 58376 := one at58375
theorem at58376 : job kept 58376 = true := by decide +kernel
theorem tested58376 : Done 58376 58377 := one at58376
theorem at58377 : job kept 58377 = true := by decide +kernel
theorem tested58377 : Done 58377 58378 := one at58377
theorem at58378 : job kept 58378 = true := by decide +kernel
theorem tested58378 : Done 58378 58379 := one at58378
theorem at58379 : job kept 58379 = true := by decide +kernel
theorem tested58379 : Done 58379 58380 := one at58379
theorem at58380 : job kept 58380 = true := by decide +kernel
theorem tested58380 : Done 58380 58381 := one at58380
theorem at58381 : job kept 58381 = true := by decide +kernel
theorem tested58381 : Done 58381 58382 := one at58381
theorem at58382 : batch kept 58382 2 = true := by decide +kernel
theorem tested58382 : Done 58382 58384 := lane at58382
theorem at58384p0 : part 58384 0 = true := by decide +kernel
theorem at58384p1 : part 58384 1 = true := by decide +kernel
theorem at58384p2 : part 58384 2 = true := by decide +kernel
theorem at58384p3 : part 58384 3 = true := by decide +kernel
theorem tested58384 : Done 58384 58385 := one (join at58384p0 at58384p1 at58384p2 at58384p3)
theorem at58385 : job kept 58385 = true := by decide +kernel
theorem tested58385 : Done 58385 58386 := one at58385
theorem at58386 : job kept 58386 = true := by decide +kernel
theorem tested58386 : Done 58386 58387 := one at58386
theorem at58387 : batch kept 58387 2 = true := by decide +kernel
theorem tested58387 : Done 58387 58389 := lane at58387
theorem at58389 : job kept 58389 = true := by decide +kernel
theorem tested58389 : Done 58389 58390 := one at58389
theorem at58390 : job kept 58390 = true := by decide +kernel
theorem tested58390 : Done 58390 58391 := one at58390
theorem at58391 : batch kept 58391 2 = true := by decide +kernel
theorem tested58391 : Done 58391 58393 := lane at58391
theorem at58393p0 : part 58393 0 = true := by decide +kernel
theorem at58393p1 : part 58393 1 = true := by decide +kernel
theorem at58393p2 : part 58393 2 = true := by decide +kernel
theorem at58393p3 : part 58393 3 = true := by decide +kernel
theorem tested58393 : Done 58393 58394 := one (join at58393p0 at58393p1 at58393p2 at58393p3)
theorem at58394 : batch kept 58394 2 = true := by decide +kernel
theorem tested58394 : Done 58394 58396 := lane at58394
theorem at58396p0 : part 58396 0 = true := by decide +kernel
theorem at58396p1 : part 58396 1 = true := by decide +kernel
theorem at58396p2 : part 58396 2 = true := by decide +kernel
theorem at58396p3 : part 58396 3 = true := by decide +kernel
theorem tested58396 : Done 58396 58397 := one (join at58396p0 at58396p1 at58396p2 at58396p3)
theorem at58397 : batch kept 58397 2 = true := by decide +kernel
theorem tested58397 : Done 58397 58399 := lane at58397
theorem at58399 : job kept 58399 = true := by decide +kernel
theorem tested58399 : Done 58399 58400 := one at58399
theorem at58400 : job kept 58400 = true := by decide +kernel
theorem tested58400 : Done 58400 58401 := one at58400
theorem at58401 : job kept 58401 = true := by decide +kernel
theorem tested58401 : Done 58401 58402 := one at58401
theorem at58402 : job kept 58402 = true := by decide +kernel
theorem tested58402 : Done 58402 58403 := one at58402
theorem at58403 : job kept 58403 = true := by decide +kernel
theorem tested58403 : Done 58403 58404 := one at58403
theorem at58404 : job kept 58404 = true := by decide +kernel
theorem tested58404 : Done 58404 58405 := one at58404
theorem at58405 : batch kept 58405 2 = true := by decide +kernel
theorem tested58405 : Done 58405 58407 := lane at58405
theorem at58407 : job kept 58407 = true := by decide +kernel
theorem tested58407 : Done 58407 58408 := one at58407
theorem at58408 : job kept 58408 = true := by decide +kernel
theorem tested58408 : Done 58408 58409 := one at58408
theorem at58409 : job kept 58409 = true := by decide +kernel
theorem tested58409 : Done 58409 58410 := one at58409
theorem at58410 : job kept 58410 = true := by decide +kernel
theorem tested58410 : Done 58410 58411 := one at58410
theorem at58411 : job kept 58411 = true := by decide +kernel
theorem tested58411 : Done 58411 58412 := one at58411
theorem at58412 : batch kept 58412 2 = true := by decide +kernel
theorem tested58412 : Done 58412 58414 := lane at58412
theorem at58414p0 : part 58414 0 = true := by decide +kernel
theorem at58414p1 : part 58414 1 = true := by decide +kernel
theorem at58414p2 : part 58414 2 = true := by decide +kernel
theorem at58414p3 : part 58414 3 = true := by decide +kernel
theorem tested58414 : Done 58414 58415 := one (join at58414p0 at58414p1 at58414p2 at58414p3)
theorem at58415 : job kept 58415 = true := by decide +kernel
theorem tested58415 : Done 58415 58416 := one at58415
theorem at58416p0 : part 58416 0 = true := by decide +kernel
theorem at58416p1 : part 58416 1 = true := by decide +kernel
theorem at58416p2 : part 58416 2 = true := by decide +kernel
theorem at58416p3 : part 58416 3 = true := by decide +kernel
theorem tested58416 : Done 58416 58417 := one (join at58416p0 at58416p1 at58416p2 at58416p3)
theorem at58417p0 : part 58417 0 = true := by decide +kernel
theorem at58417p1 : part 58417 1 = true := by decide +kernel
theorem at58417p2 : part 58417 2 = true := by decide +kernel
theorem at58417p3 : part 58417 3 = true := by decide +kernel
theorem tested58417 : Done 58417 58418 := one (join at58417p0 at58417p1 at58417p2 at58417p3)
theorem at58418 : batch kept 58418 2 = true := by decide +kernel
theorem tested58418 : Done 58418 58420 := lane at58418
theorem at58420p0 : part 58420 0 = true := by decide +kernel
theorem at58420p1 : part 58420 1 = true := by decide +kernel
theorem at58420p2 : part 58420 2 = true := by decide +kernel
theorem at58420p3 : part 58420 3 = true := by decide +kernel
theorem tested58420 : Done 58420 58421 := one (join at58420p0 at58420p1 at58420p2 at58420p3)
theorem at58421 : batch kept 58421 2 = true := by decide +kernel
theorem tested58421 : Done 58421 58423 := lane at58421
theorem at58423 : job kept 58423 = true := by decide +kernel
theorem tested58423 : Done 58423 58424 := one at58423
theorem at58424 : job kept 58424 = true := by decide +kernel
theorem tested58424 : Done 58424 58425 := one at58424
theorem at58425 : job kept 58425 = true := by decide +kernel
theorem tested58425 : Done 58425 58426 := one at58425
theorem at58426 : job kept 58426 = true := by decide +kernel
theorem tested58426 : Done 58426 58427 := one at58426
theorem at58427 : job kept 58427 = true := by decide +kernel
theorem tested58427 : Done 58427 58428 := one at58427
theorem at58428 : job kept 58428 = true := by decide +kernel
theorem tested58428 : Done 58428 58429 := one at58428
theorem at58429 : job kept 58429 = true := by decide +kernel
theorem tested58429 : Done 58429 58430 := one at58429
theorem at58430 : job kept 58430 = true := by decide +kernel
theorem tested58430 : Done 58430 58431 := one at58430
theorem at58431 : job kept 58431 = true := by decide +kernel
theorem tested58431 : Done 58431 58432 := one at58431
theorem at58432 : job kept 58432 = true := by decide +kernel
theorem tested58432 : Done 58432 58433 := one at58432
theorem at58433 : job kept 58433 = true := by decide +kernel
theorem tested58433 : Done 58433 58434 := one at58433
theorem at58434 : job kept 58434 = true := by decide +kernel
theorem tested58434 : Done 58434 58435 := one at58434
theorem at58435 : job kept 58435 = true := by decide +kernel
theorem tested58435 : Done 58435 58436 := one at58435
theorem at58436 : batch kept 58436 2 = true := by decide +kernel
theorem tested58436 : Done 58436 58438 := lane at58436
theorem at58438 : job kept 58438 = true := by decide +kernel
theorem tested58438 : Done 58438 58439 := one at58438
theorem at58439 : job kept 58439 = true := by decide +kernel
theorem tested58439 : Done 58439 58440 := one at58439
theorem at58440 : job kept 58440 = true := by decide +kernel
theorem tested58440 : Done 58440 58441 := one at58440
theorem at58441p0 : part 58441 0 = true := by decide +kernel
theorem at58441p1 : part 58441 1 = true := by decide +kernel
theorem at58441p2 : part 58441 2 = true := by decide +kernel
theorem at58441p3 : part 58441 3 = true := by decide +kernel
theorem tested58441 : Done 58441 58442 := one (join at58441p0 at58441p1 at58441p2 at58441p3)
theorem at58442 : batch kept 58442 2 = true := by decide +kernel
theorem tested58442 : Done 58442 58444 := lane at58442
theorem at58444p0 : part 58444 0 = true := by decide +kernel
theorem at58444p1 : part 58444 1 = true := by decide +kernel
theorem at58444p2 : part 58444 2 = true := by decide +kernel
theorem at58444p3 : part 58444 3 = true := by decide +kernel
theorem tested58444 : Done 58444 58445 := one (join at58444p0 at58444p1 at58444p2 at58444p3)
theorem at58445 : batch kept 58445 2 = true := by decide +kernel
theorem tested58445 : Done 58445 58447 := lane at58445
theorem at58447 : batch kept 58447 2 = true := by decide +kernel
theorem tested58447 : Done 58447 58449 := lane at58447
theorem at58449p0 : part 58449 0 = true := by decide +kernel
theorem at58449p1 : part 58449 1 = true := by decide +kernel
theorem at58449p2 : part 58449 2 = true := by decide +kernel
theorem at58449p3 : part 58449 3 = true := by decide +kernel
theorem tested58449 : Done 58449 58450 := one (join at58449p0 at58449p1 at58449p2 at58449p3)
theorem at58450 : job kept 58450 = true := by decide +kernel
theorem tested58450 : Done 58450 58451 := one at58450
theorem at58451 : job kept 58451 = true := by decide +kernel
theorem tested58451 : Done 58451 58452 := one at58451
theorem at58452 : job kept 58452 = true := by decide +kernel
theorem tested58452 : Done 58452 58453 := one at58452
theorem at58453 : batch kept 58453 3 = true := by decide +kernel
theorem tested58453 : Done 58453 58456 := lane at58453
theorem at58456p0 : part 58456 0 = true := by decide +kernel
theorem at58456p1 : part 58456 1 = true := by decide +kernel
theorem at58456p2 : part 58456 2 = true := by decide +kernel
theorem at58456p3 : part 58456 3 = true := by decide +kernel
theorem tested58456 : Done 58456 58457 := one (join at58456p0 at58456p1 at58456p2 at58456p3)
theorem at58457 : batch kept 58457 2 = true := by decide +kernel
theorem tested58457 : Done 58457 58459 := lane at58457
theorem at58459 : job kept 58459 = true := by decide +kernel
theorem tested58459 : Done 58459 58460 := one at58459
theorem at58460 : batch kept 58460 2 = true := by decide +kernel
theorem tested58460 : Done 58460 58462 := lane at58460
theorem at58462 : batch kept 58462 2 = true := by decide +kernel
theorem tested58462 : Done 58462 58464 := lane at58462
theorem at58464 : job kept 58464 = true := by decide +kernel
theorem tested58464 : Done 58464 58465 := one at58464
theorem at58465p0 : part 58465 0 = true := by decide +kernel
theorem at58465p1 : part 58465 1 = true := by decide +kernel
theorem at58465p2 : part 58465 2 = true := by decide +kernel
theorem at58465p3 : part 58465 3 = true := by decide +kernel
theorem tested58465 : Done 58465 58466 := one (join at58465p0 at58465p1 at58465p2 at58465p3)
theorem at58466 : batch kept 58466 2 = true := by decide +kernel
theorem tested58466 : Done 58466 58468 := lane at58466
theorem at58468 : job kept 58468 = true := by decide +kernel
theorem tested58468 : Done 58468 58469 := one at58468
theorem at58469 : job kept 58469 = true := by decide +kernel
theorem tested58469 : Done 58469 58470 := one at58469
theorem at58470 : job kept 58470 = true := by decide +kernel
theorem tested58470 : Done 58470 58471 := one at58470
theorem at58471 : job kept 58471 = true := by decide +kernel
theorem tested58471 : Done 58471 58472 := one at58471
theorem at58472 : job kept 58472 = true := by decide +kernel
theorem tested58472 : Done 58472 58473 := one at58472
theorem at58473 : job kept 58473 = true := by decide +kernel
theorem tested58473 : Done 58473 58474 := one at58473
theorem at58474 : job kept 58474 = true := by decide +kernel
theorem tested58474 : Done 58474 58475 := one at58474
theorem at58475 : job kept 58475 = true := by decide +kernel
theorem tested58475 : Done 58475 58476 := one at58475
theorem at58476 : job kept 58476 = true := by decide +kernel
theorem tested58476 : Done 58476 58477 := one at58476
theorem at58477 : batch kept 58477 2 = true := by decide +kernel
theorem tested58477 : Done 58477 58479 := lane at58477
theorem at58479 : job kept 58479 = true := by decide +kernel
theorem tested58479 : Done 58479 58480 := one at58479
theorem at58480p0 : part 58480 0 = true := by decide +kernel
theorem at58480p1 : part 58480 1 = true := by decide +kernel
theorem at58480p2 : part 58480 2 = true := by decide +kernel
theorem at58480p3 : part 58480 3 = true := by decide +kernel
theorem tested58480 : Done 58480 58481 := one (join at58480p0 at58480p1 at58480p2 at58480p3)
theorem at58481 : batch kept 58481 2 = true := by decide +kernel
theorem tested58481 : Done 58481 58483 := lane at58481
theorem at58483 : job kept 58483 = true := by decide +kernel
theorem tested58483 : Done 58483 58484 := one at58483
theorem at58484 : job kept 58484 = true := by decide +kernel
theorem tested58484 : Done 58484 58485 := one at58484
theorem at58485 : job kept 58485 = true := by decide +kernel
theorem tested58485 : Done 58485 58486 := one at58485
theorem at58486p0 : part 58486 0 = true := by decide +kernel
theorem at58486p1 : part 58486 1 = true := by decide +kernel
theorem at58486p2 : part 58486 2 = true := by decide +kernel
theorem at58486p3 : part 58486 3 = true := by decide +kernel
theorem tested58486 : Done 58486 58487 := one (join at58486p0 at58486p1 at58486p2 at58486p3)
theorem at58487 : batch kept 58487 2 = true := by decide +kernel
theorem tested58487 : Done 58487 58489 := lane at58487
theorem at58489p0 : part 58489 0 = true := by decide +kernel
theorem at58489p1 : part 58489 1 = true := by decide +kernel
theorem at58489p2 : part 58489 2 = true := by decide +kernel
theorem at58489p3 : part 58489 3 = true := by decide +kernel
theorem tested58489 : Done 58489 58490 := one (join at58489p0 at58489p1 at58489p2 at58489p3)
theorem at58490 : batch kept 58490 2 = true := by decide +kernel
theorem tested58490 : Done 58490 58492 := lane at58490

theorem page58242 : Done 58242 58492 :=
  (pair (pair (pair (pair (pair (pair (pair tested58242 (pair tested58243 tested58245)) (pair tested58246 (pair tested58247 tested58248))) (pair (pair tested58249 (pair tested58250 tested58252)) (pair tested58253 (pair tested58254 tested58255)))) (pair (pair (pair tested58256 (pair tested58257 tested58258)) (pair tested58260 (pair tested58261 tested58262))) (pair (pair tested58264 (pair tested58265 tested58266)) (pair (pair tested58267 tested58269) (pair tested58270 tested58271))))) (pair (pair (pair (pair tested58273 (pair tested58274 tested58276)) (pair tested58277 (pair tested58279 tested58280))) (pair (pair tested58281 (pair tested58282 tested58284)) (pair tested58285 (pair tested58287 tested58288)))) (pair (pair (pair tested58289 (pair tested58290 tested58291)) (pair tested58292 (pair tested58294 tested58295))) (pair (pair tested58296 (pair tested58297 tested58298)) (pair (pair tested58300 tested58301) (pair tested58303 tested58304)))))) (pair (pair (pair (pair (pair tested58305 (pair tested58306 tested58307)) (pair tested58308 (pair tested58309 tested58310))) (pair (pair tested58312 (pair tested58313 tested58314)) (pair tested58315 (pair tested58316 tested58318)))) (pair (pair (pair tested58319 (pair tested58320 tested58321)) (pair tested58322 (pair tested58324 tested58325))) (pair (pair tested58326 (pair tested58327 tested58329)) (pair (pair tested58330 tested58331) (pair tested58332 tested58333))))) (pair (pair (pair (pair tested58335 (pair tested58336 tested58337)) (pair tested58339 (pair tested58340 tested58341))) (pair (pair tested58342 (pair tested58344 tested58345)) (pair tested58346 (pair tested58348 tested58349)))) (pair (pair (pair tested58351 (pair tested58352 tested58353)) (pair tested58354 (pair tested58355 tested58356))) (pair (pair tested58357 (pair tested58359 tested58360)) (pair (pair tested58361 tested58362) (pair tested58364 tested58366))))))) (pair (pair (pair (pair (pair (pair tested58367 (pair tested58368 tested58369)) (pair tested58370 (pair tested58372 tested58373))) (pair (pair tested58374 (pair tested58375 tested58376)) (pair tested58377 (pair tested58378 tested58379)))) (pair (pair (pair tested58380 (pair tested58381 tested58382)) (pair tested58384 (pair tested58385 tested58386))) (pair (pair tested58387 (pair tested58389 tested58390)) (pair (pair tested58391 tested58393) (pair tested58394 tested58396))))) (pair (pair (pair (pair tested58397 (pair tested58399 tested58400)) (pair tested58401 (pair tested58402 tested58403))) (pair (pair tested58404 (pair tested58405 tested58407)) (pair tested58408 (pair tested58409 tested58410)))) (pair (pair (pair tested58411 (pair tested58412 tested58414)) (pair tested58415 (pair tested58416 tested58417))) (pair (pair tested58418 (pair tested58420 tested58421)) (pair (pair tested58423 tested58424) (pair tested58425 tested58426)))))) (pair (pair (pair (pair (pair tested58427 (pair tested58428 tested58429)) (pair tested58430 (pair tested58431 tested58432))) (pair (pair tested58433 (pair tested58434 tested58435)) (pair tested58436 (pair tested58438 tested58439)))) (pair (pair (pair tested58440 (pair tested58441 tested58442)) (pair tested58444 (pair tested58445 tested58447))) (pair (pair tested58449 (pair tested58450 tested58451)) (pair (pair tested58452 tested58453) (pair tested58456 tested58457))))) (pair (pair (pair (pair tested58459 (pair tested58460 tested58462)) (pair tested58464 (pair tested58465 tested58466))) (pair (pair tested58468 (pair tested58469 tested58470)) (pair (pair tested58471 tested58472) (pair tested58473 tested58474)))) (pair (pair (pair tested58475 (pair tested58476 tested58477)) (pair tested58479 (pair tested58480 tested58481))) (pair (pair tested58483 (pair tested58484 tested58485)) (pair (pair tested58486 tested58487) (pair tested58489 tested58490))))))))

end A366724.Junco
#print axioms A366724.Junco.page58242
