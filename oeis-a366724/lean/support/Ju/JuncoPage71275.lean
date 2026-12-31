import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at71275 : job kept 71275 = true := by decide +kernel
theorem tested71275 : Done 71275 71276 := one at71275
theorem at71276 : batch kept 71276 2 = true := by decide +kernel
theorem tested71276 : Done 71276 71278 := lane at71276
theorem at71278 : batch kept 71278 2 = true := by decide +kernel
theorem tested71278 : Done 71278 71280 := lane at71278
theorem at71280 : job kept 71280 = true := by decide +kernel
theorem tested71280 : Done 71280 71281 := one at71280
theorem at71281p0 : part 71281 0 = true := by decide +kernel
theorem at71281p1 : part 71281 1 = true := by decide +kernel
theorem at71281p2 : part 71281 2 = true := by decide +kernel
theorem at71281p3 : part 71281 3 = true := by decide +kernel
theorem tested71281 : Done 71281 71282 := one (join at71281p0 at71281p1 at71281p2 at71281p3)
theorem at71282 : batch kept 71282 2 = true := by decide +kernel
theorem tested71282 : Done 71282 71284 := lane at71282
theorem at71284p0 : part 71284 0 = true := by decide +kernel
theorem at71284p1 : part 71284 1 = true := by decide +kernel
theorem at71284p2 : part 71284 2 = true := by decide +kernel
theorem at71284p3 : part 71284 3 = true := by decide +kernel
theorem tested71284 : Done 71284 71285 := one (join at71284p0 at71284p1 at71284p2 at71284p3)
theorem at71285 : batch kept 71285 2 = true := by decide +kernel
theorem tested71285 : Done 71285 71287 := lane at71285
theorem at71287 : batch kept 71287 2 = true := by decide +kernel
theorem tested71287 : Done 71287 71289 := lane at71287
theorem at71289p0 : part 71289 0 = true := by decide +kernel
theorem at71289p1 : part 71289 1 = true := by decide +kernel
theorem at71289p2 : part 71289 2 = true := by decide +kernel
theorem at71289p3 : part 71289 3 = true := by decide +kernel
theorem tested71289 : Done 71289 71290 := one (join at71289p0 at71289p1 at71289p2 at71289p3)
theorem at71290 : job kept 71290 = true := by decide +kernel
theorem tested71290 : Done 71290 71291 := one at71290
theorem at71291 : batch kept 71291 3 = true := by decide +kernel
theorem tested71291 : Done 71291 71294 := lane at71291
theorem at71294 : batch kept 71294 2 = true := by decide +kernel
theorem tested71294 : Done 71294 71296 := lane at71294
theorem at71296p0 : part 71296 0 = true := by decide +kernel
theorem at71296p1 : part 71296 1 = true := by decide +kernel
theorem at71296p2 : part 71296 2 = true := by decide +kernel
theorem at71296p3 : part 71296 3 = true := by decide +kernel
theorem tested71296 : Done 71296 71297 := one (join at71296p0 at71296p1 at71296p2 at71296p3)
theorem at71297 : batch kept 71297 2 = true := by decide +kernel
theorem tested71297 : Done 71297 71299 := lane at71297
theorem at71299 : batch kept 71299 2 = true := by decide +kernel
theorem tested71299 : Done 71299 71301 := lane at71299
theorem at71301 : job kept 71301 = true := by decide +kernel
theorem tested71301 : Done 71301 71302 := one at71301
theorem at71302 : batch kept 71302 2 = true := by decide +kernel
theorem tested71302 : Done 71302 71304 := lane at71302
theorem at71304p0 : part 71304 0 = true := by decide +kernel
theorem at71304p1 : part 71304 1 = true := by decide +kernel
theorem at71304p2 : part 71304 2 = true := by decide +kernel
theorem at71304p3 : part 71304 3 = true := by decide +kernel
theorem tested71304 : Done 71304 71305 := one (join at71304p0 at71304p1 at71304p2 at71304p3)
theorem at71305 : job kept 71305 = true := by decide +kernel
theorem tested71305 : Done 71305 71306 := one at71305
theorem at71306 : batch kept 71306 2 = true := by decide +kernel
theorem tested71306 : Done 71306 71308 := lane at71306
theorem at71308 : job kept 71308 = true := by decide +kernel
theorem tested71308 : Done 71308 71309 := one at71308
theorem at71309 : batch kept 71309 2 = true := by decide +kernel
theorem tested71309 : Done 71309 71311 := lane at71309
theorem at71311 : job kept 71311 = true := by decide +kernel
theorem tested71311 : Done 71311 71312 := one at71311
theorem at71312 : job kept 71312 = true := by decide +kernel
theorem tested71312 : Done 71312 71313 := one at71312
theorem at71313 : job kept 71313 = true := by decide +kernel
theorem tested71313 : Done 71313 71314 := one at71313
theorem at71314 : job kept 71314 = true := by decide +kernel
theorem tested71314 : Done 71314 71315 := one at71314
theorem at71315 : job kept 71315 = true := by decide +kernel
theorem tested71315 : Done 71315 71316 := one at71315
theorem at71316 : job kept 71316 = true := by decide +kernel
theorem tested71316 : Done 71316 71317 := one at71316
theorem at71317 : batch kept 71317 2 = true := by decide +kernel
theorem tested71317 : Done 71317 71319 := lane at71317
theorem at71319 : job kept 71319 = true := by decide +kernel
theorem tested71319 : Done 71319 71320 := one at71319
theorem at71320 : job kept 71320 = true := by decide +kernel
theorem tested71320 : Done 71320 71321 := one at71320
theorem at71321 : job kept 71321 = true := by decide +kernel
theorem tested71321 : Done 71321 71322 := one at71321
theorem at71322 : job kept 71322 = true := by decide +kernel
theorem tested71322 : Done 71322 71323 := one at71322
theorem at71323 : batch kept 71323 2 = true := by decide +kernel
theorem tested71323 : Done 71323 71325 := lane at71323
theorem at71325 : job kept 71325 = true := by decide +kernel
theorem tested71325 : Done 71325 71326 := one at71325
theorem at71326 : job kept 71326 = true := by decide +kernel
theorem tested71326 : Done 71326 71327 := one at71326
theorem at71327 : batch kept 71327 2 = true := by decide +kernel
theorem tested71327 : Done 71327 71329 := lane at71327
theorem at71329p0 : part 71329 0 = true := by decide +kernel
theorem at71329p1 : part 71329 1 = true := by decide +kernel
theorem at71329p2 : part 71329 2 = true := by decide +kernel
theorem at71329p3 : part 71329 3 = true := by decide +kernel
theorem tested71329 : Done 71329 71330 := one (join at71329p0 at71329p1 at71329p2 at71329p3)
theorem at71330 : batch kept 71330 2 = true := by decide +kernel
theorem tested71330 : Done 71330 71332 := lane at71330
theorem at71332 : job kept 71332 = true := by decide +kernel
theorem tested71332 : Done 71332 71333 := one at71332
theorem at71333 : batch kept 71333 2 = true := by decide +kernel
theorem tested71333 : Done 71333 71335 := lane at71333
theorem at71335 : job kept 71335 = true := by decide +kernel
theorem tested71335 : Done 71335 71336 := one at71335
theorem at71336 : job kept 71336 = true := by decide +kernel
theorem tested71336 : Done 71336 71337 := one at71336
theorem at71337 : job kept 71337 = true := by decide +kernel
theorem tested71337 : Done 71337 71338 := one at71337
theorem at71338 : job kept 71338 = true := by decide +kernel
theorem tested71338 : Done 71338 71339 := one at71338
theorem at71339 : job kept 71339 = true := by decide +kernel
theorem tested71339 : Done 71339 71340 := one at71339
theorem at71340 : job kept 71340 = true := by decide +kernel
theorem tested71340 : Done 71340 71341 := one at71340
theorem at71341 : batch kept 71341 2 = true := by decide +kernel
theorem tested71341 : Done 71341 71343 := lane at71341
theorem at71343 : job kept 71343 = true := by decide +kernel
theorem tested71343 : Done 71343 71344 := one at71343
theorem at71344 : job kept 71344 = true := by decide +kernel
theorem tested71344 : Done 71344 71345 := one at71344
theorem at71345 : job kept 71345 = true := by decide +kernel
theorem tested71345 : Done 71345 71346 := one at71345
theorem at71346 : job kept 71346 = true := by decide +kernel
theorem tested71346 : Done 71346 71347 := one at71346
theorem at71347 : batch kept 71347 3 = true := by decide +kernel
theorem tested71347 : Done 71347 71350 := lane at71347
theorem at71350 : job kept 71350 = true := by decide +kernel
theorem tested71350 : Done 71350 71351 := one at71350
theorem at71351 : batch kept 71351 2 = true := by decide +kernel
theorem tested71351 : Done 71351 71353 := lane at71351
theorem at71353p0 : part 71353 0 = true := by decide +kernel
theorem at71353p1 : part 71353 1 = true := by decide +kernel
theorem at71353p2 : part 71353 2 = true := by decide +kernel
theorem at71353p3 : part 71353 3 = true := by decide +kernel
theorem tested71353 : Done 71353 71354 := one (join at71353p0 at71353p1 at71353p2 at71353p3)
theorem at71354 : batch kept 71354 2 = true := by decide +kernel
theorem tested71354 : Done 71354 71356 := lane at71354
theorem at71356 : job kept 71356 = true := by decide +kernel
theorem tested71356 : Done 71356 71357 := one at71356
theorem at71357 : batch kept 71357 2 = true := by decide +kernel
theorem tested71357 : Done 71357 71359 := lane at71357
theorem at71359 : job kept 71359 = true := by decide +kernel
theorem tested71359 : Done 71359 71360 := one at71359
theorem at71360 : job kept 71360 = true := by decide +kernel
theorem tested71360 : Done 71360 71361 := one at71360
theorem at71361 : job kept 71361 = true := by decide +kernel
theorem tested71361 : Done 71361 71362 := one at71361
theorem at71362 : batch kept 71362 2 = true := by decide +kernel
theorem tested71362 : Done 71362 71364 := lane at71362
theorem at71364 : job kept 71364 = true := by decide +kernel
theorem tested71364 : Done 71364 71365 := one at71364
theorem at71365 : batch kept 71365 2 = true := by decide +kernel
theorem tested71365 : Done 71365 71367 := lane at71365
theorem at71367 : job kept 71367 = true := by decide +kernel
theorem tested71367 : Done 71367 71368 := one at71367
theorem at71368 : job kept 71368 = true := by decide +kernel
theorem tested71368 : Done 71368 71369 := one at71368
theorem at71369 : batch kept 71369 2 = true := by decide +kernel
theorem tested71369 : Done 71369 71371 := lane at71369
theorem at71371 : job kept 71371 = true := by decide +kernel
theorem tested71371 : Done 71371 71372 := one at71371
theorem at71372 : batch kept 71372 2 = true := by decide +kernel
theorem tested71372 : Done 71372 71374 := lane at71372
theorem at71374p0 : part 71374 0 = true := by decide +kernel
theorem at71374p1 : part 71374 1 = true := by decide +kernel
theorem at71374p2 : part 71374 2 = true := by decide +kernel
theorem at71374p3 : part 71374 3 = true := by decide +kernel
theorem tested71374 : Done 71374 71375 := one (join at71374p0 at71374p1 at71374p2 at71374p3)
theorem at71375 : job kept 71375 = true := by decide +kernel
theorem tested71375 : Done 71375 71376 := one at71375
theorem at71376 : job kept 71376 = true := by decide +kernel
theorem tested71376 : Done 71376 71377 := one at71376
theorem at71377 : job kept 71377 = true := by decide +kernel
theorem tested71377 : Done 71377 71378 := one at71377
theorem at71378 : batch kept 71378 2 = true := by decide +kernel
theorem tested71378 : Done 71378 71380 := lane at71378
theorem at71380p0 : part 71380 0 = true := by decide +kernel
theorem at71380p1 : part 71380 1 = true := by decide +kernel
theorem at71380p2 : part 71380 2 = true := by decide +kernel
theorem at71380p3 : part 71380 3 = true := by decide +kernel
theorem tested71380 : Done 71380 71381 := one (join at71380p0 at71380p1 at71380p2 at71380p3)
theorem at71381 : batch kept 71381 3 = true := by decide +kernel
theorem tested71381 : Done 71381 71384 := lane at71381
theorem at71384 : job kept 71384 = true := by decide +kernel
theorem tested71384 : Done 71384 71385 := one at71384
theorem at71385p0 : part 71385 0 = true := by decide +kernel
theorem at71385p1 : part 71385 1 = true := by decide +kernel
theorem at71385p2 : part 71385 2 = true := by decide +kernel
theorem at71385p3 : part 71385 3 = true := by decide +kernel
theorem tested71385 : Done 71385 71386 := one (join at71385p0 at71385p1 at71385p2 at71385p3)
theorem at71386 : job kept 71386 = true := by decide +kernel
theorem tested71386 : Done 71386 71387 := one at71386
theorem at71387 : batch kept 71387 2 = true := by decide +kernel
theorem tested71387 : Done 71387 71389 := lane at71387
theorem at71389 : batch kept 71389 2 = true := by decide +kernel
theorem tested71389 : Done 71389 71391 := lane at71389
theorem at71391 : job kept 71391 = true := by decide +kernel
theorem tested71391 : Done 71391 71392 := one at71391
theorem at71392 : job kept 71392 = true := by decide +kernel
theorem tested71392 : Done 71392 71393 := one at71392
theorem at71393 : job kept 71393 = true := by decide +kernel
theorem tested71393 : Done 71393 71394 := one at71393
theorem at71394 : job kept 71394 = true := by decide +kernel
theorem tested71394 : Done 71394 71395 := one at71394
theorem at71395 : job kept 71395 = true := by decide +kernel
theorem tested71395 : Done 71395 71396 := one at71395
theorem at71396 : batch kept 71396 2 = true := by decide +kernel
theorem tested71396 : Done 71396 71398 := lane at71396
theorem at71398 : batch kept 71398 2 = true := by decide +kernel
theorem tested71398 : Done 71398 71400 := lane at71398
theorem at71400 : job kept 71400 = true := by decide +kernel
theorem tested71400 : Done 71400 71401 := one at71400
theorem at71401p0 : part 71401 0 = true := by decide +kernel
theorem at71401p1 : part 71401 1 = true := by decide +kernel
theorem at71401p2 : part 71401 2 = true := by decide +kernel
theorem at71401p3 : part 71401 3 = true := by decide +kernel
theorem tested71401 : Done 71401 71402 := one (join at71401p0 at71401p1 at71401p2 at71401p3)
theorem at71402 : batch kept 71402 2 = true := by decide +kernel
theorem tested71402 : Done 71402 71404 := lane at71402
theorem at71404 : job kept 71404 = true := by decide +kernel
theorem tested71404 : Done 71404 71405 := one at71404
theorem at71405 : job kept 71405 = true := by decide +kernel
theorem tested71405 : Done 71405 71406 := one at71405
theorem at71406 : job kept 71406 = true := by decide +kernel
theorem tested71406 : Done 71406 71407 := one at71406
theorem at71407 : batch kept 71407 2 = true := by decide +kernel
theorem tested71407 : Done 71407 71409 := lane at71407
theorem at71409p0 : part 71409 0 = true := by decide +kernel
theorem at71409p1 : part 71409 1 = true := by decide +kernel
theorem at71409p2 : part 71409 2 = true := by decide +kernel
theorem at71409p3 : part 71409 3 = true := by decide +kernel
theorem tested71409 : Done 71409 71410 := one (join at71409p0 at71409p1 at71409p2 at71409p3)
theorem at71410 : job kept 71410 = true := by decide +kernel
theorem tested71410 : Done 71410 71411 := one at71410
theorem at71411 : batch kept 71411 2 = true := by decide +kernel
theorem tested71411 : Done 71411 71413 := lane at71411
theorem at71413 : batch kept 71413 2 = true := by decide +kernel
theorem tested71413 : Done 71413 71415 := lane at71413
theorem at71415 : job kept 71415 = true := by decide +kernel
theorem tested71415 : Done 71415 71416 := one at71415
theorem at71416p0 : part 71416 0 = true := by decide +kernel
theorem at71416p1 : part 71416 1 = true := by decide +kernel
theorem at71416p2 : part 71416 2 = true := by decide +kernel
theorem at71416p3 : part 71416 3 = true := by decide +kernel
theorem tested71416 : Done 71416 71417 := one (join at71416p0 at71416p1 at71416p2 at71416p3)
theorem at71417 : batch kept 71417 2 = true := by decide +kernel
theorem tested71417 : Done 71417 71419 := lane at71417
theorem at71419 : job kept 71419 = true := by decide +kernel
theorem tested71419 : Done 71419 71420 := one at71419
theorem at71420 : batch kept 71420 2 = true := by decide +kernel
theorem tested71420 : Done 71420 71422 := lane at71420
theorem at71422 : job kept 71422 = true := by decide +kernel
theorem tested71422 : Done 71422 71423 := one at71422
theorem at71423 : job kept 71423 = true := by decide +kernel
theorem tested71423 : Done 71423 71424 := one at71423
theorem at71424 : job kept 71424 = true := by decide +kernel
theorem tested71424 : Done 71424 71425 := one at71424
theorem at71425 : job kept 71425 = true := by decide +kernel
theorem tested71425 : Done 71425 71426 := one at71425
theorem at71426 : batch kept 71426 2 = true := by decide +kernel
theorem tested71426 : Done 71426 71428 := lane at71426
theorem at71428 : job kept 71428 = true := by decide +kernel
theorem tested71428 : Done 71428 71429 := one at71428
theorem at71429 : job kept 71429 = true := by decide +kernel
theorem tested71429 : Done 71429 71430 := one at71429
theorem at71430 : job kept 71430 = true := by decide +kernel
theorem tested71430 : Done 71430 71431 := one at71430
theorem at71431 : batch kept 71431 2 = true := by decide +kernel
theorem tested71431 : Done 71431 71433 := lane at71431
theorem at71433 : job kept 71433 = true := by decide +kernel
theorem tested71433 : Done 71433 71434 := one at71433
theorem at71434p0 : part 71434 0 = true := by decide +kernel
theorem at71434p1 : part 71434 1 = true := by decide +kernel
theorem at71434p2 : part 71434 2 = true := by decide +kernel
theorem at71434p3 : part 71434 3 = true := by decide +kernel
theorem tested71434 : Done 71434 71435 := one (join at71434p0 at71434p1 at71434p2 at71434p3)
theorem at71435 : job kept 71435 = true := by decide +kernel
theorem tested71435 : Done 71435 71436 := one at71435
theorem at71436 : job kept 71436 = true := by decide +kernel
theorem tested71436 : Done 71436 71437 := one at71436
theorem at71437 : batch kept 71437 2 = true := by decide +kernel
theorem tested71437 : Done 71437 71439 := lane at71437
theorem at71439 : job kept 71439 = true := by decide +kernel
theorem tested71439 : Done 71439 71440 := one at71439
theorem at71440 : job kept 71440 = true := by decide +kernel
theorem tested71440 : Done 71440 71441 := one at71440
theorem at71441 : job kept 71441 = true := by decide +kernel
theorem tested71441 : Done 71441 71442 := one at71441
theorem at71442 : batch kept 71442 2 = true := by decide +kernel
theorem tested71442 : Done 71442 71444 := lane at71442
theorem at71444 : batch kept 71444 2 = true := by decide +kernel
theorem tested71444 : Done 71444 71446 := lane at71444
theorem at71446 : job kept 71446 = true := by decide +kernel
theorem tested71446 : Done 71446 71447 := one at71446
theorem at71447 : job kept 71447 = true := by decide +kernel
theorem tested71447 : Done 71447 71448 := one at71447
theorem at71448 : job kept 71448 = true := by decide +kernel
theorem tested71448 : Done 71448 71449 := one at71448
theorem at71449p0 : part 71449 0 = true := by decide +kernel
theorem at71449p1 : part 71449 1 = true := by decide +kernel
theorem at71449p2 : part 71449 2 = true := by decide +kernel
theorem at71449p3 : part 71449 3 = true := by decide +kernel
theorem tested71449 : Done 71449 71450 := one (join at71449p0 at71449p1 at71449p2 at71449p3)
theorem at71450 : batch kept 71450 2 = true := by decide +kernel
theorem tested71450 : Done 71450 71452 := lane at71450
theorem at71452 : job kept 71452 = true := by decide +kernel
theorem tested71452 : Done 71452 71453 := one at71452
theorem at71453 : batch kept 71453 2 = true := by decide +kernel
theorem tested71453 : Done 71453 71455 := lane at71453
theorem at71455 : job kept 71455 = true := by decide +kernel
theorem tested71455 : Done 71455 71456 := one at71455
theorem at71456 : job kept 71456 = true := by decide +kernel
theorem tested71456 : Done 71456 71457 := one at71456
theorem at71457 : job kept 71457 = true := by decide +kernel
theorem tested71457 : Done 71457 71458 := one at71457
theorem at71458 : job kept 71458 = true := by decide +kernel
theorem tested71458 : Done 71458 71459 := one at71458
theorem at71459 : batch kept 71459 2 = true := by decide +kernel
theorem tested71459 : Done 71459 71461 := lane at71459
theorem at71461 : batch kept 71461 3 = true := by decide +kernel
theorem tested71461 : Done 71461 71464 := lane at71461
theorem at71464p0 : part 71464 0 = true := by decide +kernel
theorem at71464p1 : part 71464 1 = true := by decide +kernel
theorem at71464p2 : part 71464 2 = true := by decide +kernel
theorem at71464p3 : part 71464 3 = true := by decide +kernel
theorem tested71464 : Done 71464 71465 := one (join at71464p0 at71464p1 at71464p2 at71464p3)
theorem at71465 : job kept 71465 = true := by decide +kernel
theorem tested71465 : Done 71465 71466 := one at71465
theorem at71466 : job kept 71466 = true := by decide +kernel
theorem tested71466 : Done 71466 71467 := one at71466
theorem at71467 : batch kept 71467 2 = true := by decide +kernel
theorem tested71467 : Done 71467 71469 := lane at71467
theorem at71469 : job kept 71469 = true := by decide +kernel
theorem tested71469 : Done 71469 71470 := one at71469
theorem at71470 : job kept 71470 = true := by decide +kernel
theorem tested71470 : Done 71470 71471 := one at71470
theorem at71471 : batch kept 71471 2 = true := by decide +kernel
theorem tested71471 : Done 71471 71473 := lane at71471
theorem at71473 : job kept 71473 = true := by decide +kernel
theorem tested71473 : Done 71473 71474 := one at71473
theorem at71474 : batch kept 71474 2 = true := by decide +kernel
theorem tested71474 : Done 71474 71476 := lane at71474
theorem at71476p0 : part 71476 0 = true := by decide +kernel
theorem at71476p1 : part 71476 1 = true := by decide +kernel
theorem at71476p2 : part 71476 2 = true := by decide +kernel
theorem at71476p3 : part 71476 3 = true := by decide +kernel
theorem tested71476 : Done 71476 71477 := one (join at71476p0 at71476p1 at71476p2 at71476p3)
theorem at71477 : batch kept 71477 2 = true := by decide +kernel
theorem tested71477 : Done 71477 71479 := lane at71477
theorem at71479 : job kept 71479 = true := by decide +kernel
theorem tested71479 : Done 71479 71480 := one at71479
theorem at71480 : job kept 71480 = true := by decide +kernel
theorem tested71480 : Done 71480 71481 := one at71480
theorem at71481 : job kept 71481 = true := by decide +kernel
theorem tested71481 : Done 71481 71482 := one at71481
theorem at71482 : batch kept 71482 2 = true := by decide +kernel
theorem tested71482 : Done 71482 71484 := lane at71482
theorem at71484 : job kept 71484 = true := by decide +kernel
theorem tested71484 : Done 71484 71485 := one at71484
theorem at71485 : job kept 71485 = true := by decide +kernel
theorem tested71485 : Done 71485 71486 := one at71485
theorem at71486 : batch kept 71486 2 = true := by decide +kernel
theorem tested71486 : Done 71486 71488 := lane at71486
theorem at71488 : job kept 71488 = true := by decide +kernel
theorem tested71488 : Done 71488 71489 := one at71488
theorem at71489 : job kept 71489 = true := by decide +kernel
theorem tested71489 : Done 71489 71490 := one at71489
theorem at71490 : job kept 71490 = true := by decide +kernel
theorem tested71490 : Done 71490 71491 := one at71490
theorem at71491 : batch kept 71491 2 = true := by decide +kernel
theorem tested71491 : Done 71491 71493 := lane at71491
theorem at71493 : job kept 71493 = true := by decide +kernel
theorem tested71493 : Done 71493 71494 := one at71493
theorem at71494 : job kept 71494 = true := by decide +kernel
theorem tested71494 : Done 71494 71495 := one at71494
theorem at71495 : job kept 71495 = true := by decide +kernel
theorem tested71495 : Done 71495 71496 := one at71495
theorem at71496 : job kept 71496 = true := by decide +kernel
theorem tested71496 : Done 71496 71497 := one at71496
theorem at71497p0 : part 71497 0 = true := by decide +kernel
theorem at71497p1 : part 71497 1 = true := by decide +kernel
theorem at71497p2 : part 71497 2 = true := by decide +kernel
theorem at71497p3 : part 71497 3 = true := by decide +kernel
theorem tested71497 : Done 71497 71498 := one (join at71497p0 at71497p1 at71497p2 at71497p3)
theorem at71498 : batch kept 71498 2 = true := by decide +kernel
theorem tested71498 : Done 71498 71500 := lane at71498
theorem at71500p0 : part 71500 0 = true := by decide +kernel
theorem at71500p1 : part 71500 1 = true := by decide +kernel
theorem at71500p2 : part 71500 2 = true := by decide +kernel
theorem at71500p3 : part 71500 3 = true := by decide +kernel
theorem tested71500 : Done 71500 71501 := one (join at71500p0 at71500p1 at71500p2 at71500p3)
theorem at71501 : batch kept 71501 3 = true := by decide +kernel
theorem tested71501 : Done 71501 71504 := lane at71501
theorem at71504 : job kept 71504 = true := by decide +kernel
theorem tested71504 : Done 71504 71505 := one at71504
theorem at71505 : job kept 71505 = true := by decide +kernel
theorem tested71505 : Done 71505 71506 := one at71505
theorem at71506p0 : part 71506 0 = true := by decide +kernel
theorem at71506p1 : part 71506 1 = true := by decide +kernel
theorem at71506p2 : part 71506 2 = true := by decide +kernel
theorem at71506p3 : part 71506 3 = true := by decide +kernel
theorem tested71506 : Done 71506 71507 := one (join at71506p0 at71506p1 at71506p2 at71506p3)
theorem at71507 : batch kept 71507 2 = true := by decide +kernel
theorem tested71507 : Done 71507 71509 := lane at71507
theorem at71509 : batch kept 71509 2 = true := by decide +kernel
theorem tested71509 : Done 71509 71511 := lane at71509
theorem at71511 : job kept 71511 = true := by decide +kernel
theorem tested71511 : Done 71511 71512 := one at71511
theorem at71512 : job kept 71512 = true := by decide +kernel
theorem tested71512 : Done 71512 71513 := one at71512
theorem at71513 : job kept 71513 = true := by decide +kernel
theorem tested71513 : Done 71513 71514 := one at71513
theorem at71514 : job kept 71514 = true := by decide +kernel
theorem tested71514 : Done 71514 71515 := one at71514
theorem at71515 : batch kept 71515 3 = true := by decide +kernel
theorem tested71515 : Done 71515 71518 := lane at71515
theorem at71518 : job kept 71518 = true := by decide +kernel
theorem tested71518 : Done 71518 71519 := one at71518
theorem at71519 : job kept 71519 = true := by decide +kernel
theorem tested71519 : Done 71519 71520 := one at71519
theorem at71520 : job kept 71520 = true := by decide +kernel
theorem tested71520 : Done 71520 71521 := one at71520
theorem at71521p0 : part 71521 0 = true := by decide +kernel
theorem at71521p1 : part 71521 1 = true := by decide +kernel
theorem at71521p2 : part 71521 2 = true := by decide +kernel
theorem at71521p3 : part 71521 3 = true := by decide +kernel
theorem tested71521 : Done 71521 71522 := one (join at71521p0 at71521p1 at71521p2 at71521p3)
theorem at71522 : batch kept 71522 2 = true := by decide +kernel
theorem tested71522 : Done 71522 71524 := lane at71522
theorem at71524p0 : part 71524 0 = true := by decide +kernel
theorem at71524p1 : part 71524 1 = true := by decide +kernel
theorem at71524p2 : part 71524 2 = true := by decide +kernel
theorem at71524p3 : part 71524 3 = true := by decide +kernel
theorem tested71524 : Done 71524 71525 := one (join at71524p0 at71524p1 at71524p2 at71524p3)
theorem at71525 : batch kept 71525 2 = true := by decide +kernel
theorem tested71525 : Done 71525 71527 := lane at71525
theorem at71527 : batch kept 71527 2 = true := by decide +kernel
theorem tested71527 : Done 71527 71529 := lane at71527
theorem at71529 : job kept 71529 = true := by decide +kernel
theorem tested71529 : Done 71529 71530 := one at71529
theorem at71530 : job kept 71530 = true := by decide +kernel
theorem tested71530 : Done 71530 71531 := one at71530
theorem at71531 : batch kept 71531 2 = true := by decide +kernel
theorem tested71531 : Done 71531 71533 := lane at71531
theorem at71533 : batch kept 71533 2 = true := by decide +kernel
theorem tested71533 : Done 71533 71535 := lane at71533
theorem at71535 : job kept 71535 = true := by decide +kernel
theorem tested71535 : Done 71535 71536 := one at71535
theorem at71536 : job kept 71536 = true := by decide +kernel
theorem tested71536 : Done 71536 71537 := one at71536
theorem at71537 : batch kept 71537 2 = true := by decide +kernel
theorem tested71537 : Done 71537 71539 := lane at71537
theorem at71539 : job kept 71539 = true := by decide +kernel
theorem tested71539 : Done 71539 71540 := one at71539
theorem at71540 : batch kept 71540 2 = true := by decide +kernel
theorem tested71540 : Done 71540 71542 := lane at71540
theorem at71542 : job kept 71542 = true := by decide +kernel
theorem tested71542 : Done 71542 71543 := one at71542
theorem at71543 : batch kept 71543 2 = true := by decide +kernel
theorem tested71543 : Done 71543 71545 := lane at71543
theorem at71545 : job kept 71545 = true := by decide +kernel
theorem tested71545 : Done 71545 71546 := one at71545
theorem at71546 : batch kept 71546 2 = true := by decide +kernel
theorem tested71546 : Done 71546 71548 := lane at71546
theorem at71548 : job kept 71548 = true := by decide +kernel
theorem tested71548 : Done 71548 71549 := one at71548
theorem at71549 : batch kept 71549 2 = true := by decide +kernel
theorem tested71549 : Done 71549 71551 := lane at71549
theorem at71551 : batch kept 71551 2 = true := by decide +kernel
theorem tested71551 : Done 71551 71553 := lane at71551
theorem at71553 : job kept 71553 = true := by decide +kernel
theorem tested71553 : Done 71553 71554 := one at71553
theorem at71554 : job kept 71554 = true := by decide +kernel
theorem tested71554 : Done 71554 71555 := one at71554
theorem at71555 : job kept 71555 = true := by decide +kernel
theorem tested71555 : Done 71555 71556 := one at71555
theorem at71556p0 : part 71556 0 = true := by decide +kernel
theorem at71556p1 : part 71556 1 = true := by decide +kernel
theorem at71556p2 : part 71556 2 = true := by decide +kernel
theorem at71556p3 : part 71556 3 = true := by decide +kernel
theorem tested71556 : Done 71556 71557 := one (join at71556p0 at71556p1 at71556p2 at71556p3)
theorem at71557 : batch kept 71557 3 = true := by decide +kernel
theorem tested71557 : Done 71557 71560 := lane at71557
theorem at71560p0 : part 71560 0 = true := by decide +kernel
theorem at71560p1 : part 71560 1 = true := by decide +kernel
theorem at71560p2 : part 71560 2 = true := by decide +kernel
theorem at71560p3 : part 71560 3 = true := by decide +kernel
theorem tested71560 : Done 71560 71561 := one (join at71560p0 at71560p1 at71560p2 at71560p3)
theorem at71561 : batch kept 71561 2 = true := by decide +kernel
theorem tested71561 : Done 71561 71563 := lane at71561
theorem at71563 : batch kept 71563 2 = true := by decide +kernel
theorem tested71563 : Done 71563 71565 := lane at71563
theorem at71565 : job kept 71565 = true := by decide +kernel
theorem tested71565 : Done 71565 71566 := one at71565
theorem at71566 : job kept 71566 = true := by decide +kernel
theorem tested71566 : Done 71566 71567 := one at71566
theorem at71567 : batch kept 71567 2 = true := by decide +kernel
theorem tested71567 : Done 71567 71569 := lane at71567
theorem at71569p0 : part 71569 0 = true := by decide +kernel
theorem at71569p1 : part 71569 1 = true := by decide +kernel
theorem at71569p2 : part 71569 2 = true := by decide +kernel
theorem at71569p3 : part 71569 3 = true := by decide +kernel
theorem tested71569 : Done 71569 71570 := one (join at71569p0 at71569p1 at71569p2 at71569p3)
theorem at71570 : batch kept 71570 2 = true := by decide +kernel
theorem tested71570 : Done 71570 71572 := lane at71570
theorem at71572 : job kept 71572 = true := by decide +kernel
theorem tested71572 : Done 71572 71573 := one at71572
theorem at71573 : job kept 71573 = true := by decide +kernel
theorem tested71573 : Done 71573 71574 := one at71573
theorem at71574 : job kept 71574 = true := by decide +kernel
theorem tested71574 : Done 71574 71575 := one at71574
theorem at71575 : batch kept 71575 2 = true := by decide +kernel
theorem tested71575 : Done 71575 71577 := lane at71575
theorem at71577 : job kept 71577 = true := by decide +kernel
theorem tested71577 : Done 71577 71578 := one at71577
theorem at71578 : batch kept 71578 2 = true := by decide +kernel
theorem tested71578 : Done 71578 71580 := lane at71578
theorem at71580 : job kept 71580 = true := by decide +kernel
theorem tested71580 : Done 71580 71581 := one at71580
theorem at71581 : job kept 71581 = true := by decide +kernel
theorem tested71581 : Done 71581 71582 := one at71581
theorem at71582 : batch kept 71582 2 = true := by decide +kernel
theorem tested71582 : Done 71582 71584 := lane at71582
theorem at71584p0 : part 71584 0 = true := by decide +kernel
theorem at71584p1 : part 71584 1 = true := by decide +kernel
theorem at71584p2 : part 71584 2 = true := by decide +kernel
theorem at71584p3 : part 71584 3 = true := by decide +kernel
theorem tested71584 : Done 71584 71585 := one (join at71584p0 at71584p1 at71584p2 at71584p3)
theorem at71585 : batch kept 71585 2 = true := by decide +kernel
theorem tested71585 : Done 71585 71587 := lane at71585
theorem at71587 : batch kept 71587 3 = true := by decide +kernel
theorem tested71587 : Done 71587 71590 := lane at71587
theorem at71590 : job kept 71590 = true := by decide +kernel
theorem tested71590 : Done 71590 71591 := one at71590
theorem at71591 : batch kept 71591 2 = true := by decide +kernel
theorem tested71591 : Done 71591 71593 := lane at71591
theorem at71593 : job kept 71593 = true := by decide +kernel
theorem tested71593 : Done 71593 71594 := one at71593
theorem at71594 : batch kept 71594 2 = true := by decide +kernel
theorem tested71594 : Done 71594 71596 := lane at71594
theorem at71596 : job kept 71596 = true := by decide +kernel
theorem tested71596 : Done 71596 71597 := one at71596
theorem at71597 : batch kept 71597 2 = true := by decide +kernel
theorem tested71597 : Done 71597 71599 := lane at71597
theorem at71599 : job kept 71599 = true := by decide +kernel
theorem tested71599 : Done 71599 71600 := one at71599

theorem page71275 : Done 71275 71600 :=
  (pair (pair (pair (pair (pair (pair (pair tested71275 (pair tested71276 tested71278)) (pair (pair tested71280 tested71281) (pair tested71282 tested71284))) (pair (pair tested71285 (pair tested71287 tested71289)) (pair (pair tested71290 tested71291) (pair tested71294 tested71296)))) (pair (pair (pair tested71297 (pair tested71299 tested71301)) (pair (pair tested71302 tested71304) (pair tested71305 tested71306))) (pair (pair (pair tested71308 tested71309) (pair tested71311 tested71312)) (pair (pair tested71313 tested71314) (pair tested71315 tested71316))))) (pair (pair (pair (pair tested71317 (pair tested71319 tested71320)) (pair (pair tested71321 tested71322) (pair tested71323 tested71325))) (pair (pair tested71326 (pair tested71327 tested71329)) (pair (pair tested71330 tested71332) (pair tested71333 tested71335)))) (pair (pair (pair tested71336 (pair tested71337 tested71338)) (pair (pair tested71339 tested71340) (pair tested71341 tested71343))) (pair (pair (pair tested71344 tested71345) (pair tested71346 tested71347)) (pair (pair tested71350 tested71351) (pair tested71353 tested71354)))))) (pair (pair (pair (pair (pair tested71356 (pair tested71357 tested71359)) (pair (pair tested71360 tested71361) (pair tested71362 tested71364))) (pair (pair tested71365 (pair tested71367 tested71368)) (pair (pair tested71369 tested71371) (pair tested71372 tested71374)))) (pair (pair (pair tested71375 (pair tested71376 tested71377)) (pair (pair tested71378 tested71380) (pair tested71381 tested71384))) (pair (pair (pair tested71385 tested71386) (pair tested71387 tested71389)) (pair (pair tested71391 tested71392) (pair tested71393 tested71394))))) (pair (pair (pair (pair tested71395 (pair tested71396 tested71398)) (pair (pair tested71400 tested71401) (pair tested71402 tested71404))) (pair (pair (pair tested71405 tested71406) (pair tested71407 tested71409)) (pair (pair tested71410 tested71411) (pair tested71413 tested71415)))) (pair (pair (pair tested71416 (pair tested71417 tested71419)) (pair (pair tested71420 tested71422) (pair tested71423 tested71424))) (pair (pair (pair tested71425 tested71426) (pair tested71428 tested71429)) (pair (pair tested71430 tested71431) (pair tested71433 tested71434))))))) (pair (pair (pair (pair (pair (pair tested71435 (pair tested71436 tested71437)) (pair (pair tested71439 tested71440) (pair tested71441 tested71442))) (pair (pair tested71444 (pair tested71446 tested71447)) (pair (pair tested71448 tested71449) (pair tested71450 tested71452)))) (pair (pair (pair tested71453 (pair tested71455 tested71456)) (pair (pair tested71457 tested71458) (pair tested71459 tested71461))) (pair (pair (pair tested71464 tested71465) (pair tested71466 tested71467)) (pair (pair tested71469 tested71470) (pair tested71471 tested71473))))) (pair (pair (pair (pair tested71474 (pair tested71476 tested71477)) (pair (pair tested71479 tested71480) (pair tested71481 tested71482))) (pair (pair tested71484 (pair tested71485 tested71486)) (pair (pair tested71488 tested71489) (pair tested71490 tested71491)))) (pair (pair (pair tested71493 (pair tested71494 tested71495)) (pair (pair tested71496 tested71497) (pair tested71498 tested71500))) (pair (pair (pair tested71501 tested71504) (pair tested71505 tested71506)) (pair (pair tested71507 tested71509) (pair tested71511 tested71512)))))) (pair (pair (pair (pair (pair tested71513 (pair tested71514 tested71515)) (pair (pair tested71518 tested71519) (pair tested71520 tested71521))) (pair (pair tested71522 (pair tested71524 tested71525)) (pair (pair tested71527 tested71529) (pair tested71530 tested71531)))) (pair (pair (pair tested71533 (pair tested71535 tested71536)) (pair (pair tested71537 tested71539) (pair tested71540 tested71542))) (pair (pair (pair tested71543 tested71545) (pair tested71546 tested71548)) (pair (pair tested71549 tested71551) (pair tested71553 tested71554))))) (pair (pair (pair (pair tested71555 (pair tested71556 tested71557)) (pair (pair tested71560 tested71561) (pair tested71563 tested71565))) (pair (pair (pair tested71566 tested71567) (pair tested71569 tested71570)) (pair (pair tested71572 tested71573) (pair tested71574 tested71575)))) (pair (pair (pair tested71577 (pair tested71578 tested71580)) (pair (pair tested71581 tested71582) (pair tested71584 tested71585))) (pair (pair (pair tested71587 tested71590) (pair tested71591 tested71593)) (pair (pair tested71594 tested71596) (pair tested71597 tested71599))))))))

end A366724.Junco
#print axioms A366724.Junco.page71275
