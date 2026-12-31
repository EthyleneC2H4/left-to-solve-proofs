import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at16298 : batch kept 16298 2 = true := by decide +kernel
theorem tested16298 : Done 16298 16300 := lane at16298
theorem at16300p0 : part 16300 0 = true := by decide +kernel
theorem at16300p1 : part 16300 1 = true := by decide +kernel
theorem at16300p2 : part 16300 2 = true := by decide +kernel
theorem at16300p3 : part 16300 3 = true := by decide +kernel
theorem tested16300 : Done 16300 16301 := one (join at16300p0 at16300p1 at16300p2 at16300p3)
theorem at16301 : job kept 16301 = true := by decide +kernel
theorem tested16301 : Done 16301 16302 := one at16301
theorem at16302 : job kept 16302 = true := by decide +kernel
theorem tested16302 : Done 16302 16303 := one at16302
theorem at16303 : job kept 16303 = true := by decide +kernel
theorem tested16303 : Done 16303 16304 := one at16303
theorem at16304 : job kept 16304 = true := by decide +kernel
theorem tested16304 : Done 16304 16305 := one at16304
theorem at16305p0 : part 16305 0 = true := by decide +kernel
theorem at16305p1 : part 16305 1 = true := by decide +kernel
theorem at16305p2 : part 16305 2 = true := by decide +kernel
theorem at16305p3 : part 16305 3 = true := by decide +kernel
theorem tested16305 : Done 16305 16306 := one (join at16305p0 at16305p1 at16305p2 at16305p3)
theorem at16306p0 : part 16306 0 = true := by decide +kernel
theorem at16306p1 : part 16306 1 = true := by decide +kernel
theorem at16306p2 : part 16306 2 = true := by decide +kernel
theorem at16306p3 : part 16306 3 = true := by decide +kernel
theorem tested16306 : Done 16306 16307 := one (join at16306p0 at16306p1 at16306p2 at16306p3)
theorem at16307 : job kept 16307 = true := by decide +kernel
theorem tested16307 : Done 16307 16308 := one at16307
theorem at16308 : job kept 16308 = true := by decide +kernel
theorem tested16308 : Done 16308 16309 := one at16308
theorem at16309 : job kept 16309 = true := by decide +kernel
theorem tested16309 : Done 16309 16310 := one at16309
theorem at16310 : job kept 16310 = true := by decide +kernel
theorem tested16310 : Done 16310 16311 := one at16310
theorem at16311 : job kept 16311 = true := by decide +kernel
theorem tested16311 : Done 16311 16312 := one at16311
theorem at16312p0 : part 16312 0 = true := by decide +kernel
theorem at16312p1 : part 16312 1 = true := by decide +kernel
theorem at16312p2 : part 16312 2 = true := by decide +kernel
theorem at16312p3 : part 16312 3 = true := by decide +kernel
theorem tested16312 : Done 16312 16313 := one (join at16312p0 at16312p1 at16312p2 at16312p3)
theorem at16313 : job kept 16313 = true := by decide +kernel
theorem tested16313 : Done 16313 16314 := one at16313
theorem at16314 : job kept 16314 = true := by decide +kernel
theorem tested16314 : Done 16314 16315 := one at16314
theorem at16315 : job kept 16315 = true := by decide +kernel
theorem tested16315 : Done 16315 16316 := one at16315
theorem at16316 : job kept 16316 = true := by decide +kernel
theorem tested16316 : Done 16316 16317 := one at16316
theorem at16317 : job kept 16317 = true := by decide +kernel
theorem tested16317 : Done 16317 16318 := one at16317
theorem at16318 : job kept 16318 = true := by decide +kernel
theorem tested16318 : Done 16318 16319 := one at16318
theorem at16319 : job kept 16319 = true := by decide +kernel
theorem tested16319 : Done 16319 16320 := one at16319
theorem at16320 : job kept 16320 = true := by decide +kernel
theorem tested16320 : Done 16320 16321 := one at16320
theorem at16321p0 : part 16321 0 = true := by decide +kernel
theorem at16321p1 : part 16321 1 = true := by decide +kernel
theorem at16321p2 : part 16321 2 = true := by decide +kernel
theorem at16321p3 : part 16321 3 = true := by decide +kernel
theorem tested16321 : Done 16321 16322 := one (join at16321p0 at16321p1 at16321p2 at16321p3)
theorem at16322 : batch kept 16322 2 = true := by decide +kernel
theorem tested16322 : Done 16322 16324 := lane at16322
theorem at16324p0 : part 16324 0 = true := by decide +kernel
theorem at16324p1 : part 16324 1 = true := by decide +kernel
theorem at16324p2 : part 16324 2 = true := by decide +kernel
theorem at16324p3 : part 16324 3 = true := by decide +kernel
theorem tested16324 : Done 16324 16325 := one (join at16324p0 at16324p1 at16324p2 at16324p3)
theorem at16325 : job kept 16325 = true := by decide +kernel
theorem tested16325 : Done 16325 16326 := one at16325
theorem at16326 : job kept 16326 = true := by decide +kernel
theorem tested16326 : Done 16326 16327 := one at16326
theorem at16327 : batch kept 16327 2 = true := by decide +kernel
theorem tested16327 : Done 16327 16329 := lane at16327
theorem at16329p0 : part 16329 0 = true := by decide +kernel
theorem at16329p1 : part 16329 1 = true := by decide +kernel
theorem at16329p2 : part 16329 2 = true := by decide +kernel
theorem at16329p3 : part 16329 3 = true := by decide +kernel
theorem tested16329 : Done 16329 16330 := one (join at16329p0 at16329p1 at16329p2 at16329p3)
theorem at16330p0 : part 16330 0 = true := by decide +kernel
theorem at16330p1 : part 16330 1 = true := by decide +kernel
theorem at16330p2 : part 16330 2 = true := by decide +kernel
theorem at16330p3 : part 16330 3 = true := by decide +kernel
theorem tested16330 : Done 16330 16331 := one (join at16330p0 at16330p1 at16330p2 at16330p3)
theorem at16331 : job kept 16331 = true := by decide +kernel
theorem tested16331 : Done 16331 16332 := one at16331
theorem at16332 : job kept 16332 = true := by decide +kernel
theorem tested16332 : Done 16332 16333 := one at16332
theorem at16333 : job kept 16333 = true := by decide +kernel
theorem tested16333 : Done 16333 16334 := one at16333
theorem at16334 : batch kept 16334 2 = true := by decide +kernel
theorem tested16334 : Done 16334 16336 := lane at16334
theorem at16336p0 : part 16336 0 = true := by decide +kernel
theorem at16336p1 : part 16336 1 = true := by decide +kernel
theorem at16336p2 : part 16336 2 = true := by decide +kernel
theorem at16336p3 : part 16336 3 = true := by decide +kernel
theorem tested16336 : Done 16336 16337 := one (join at16336p0 at16336p1 at16336p2 at16336p3)
theorem at16337 : job kept 16337 = true := by decide +kernel
theorem tested16337 : Done 16337 16338 := one at16337
theorem at16338 : job kept 16338 = true := by decide +kernel
theorem tested16338 : Done 16338 16339 := one at16338
theorem at16339 : job kept 16339 = true := by decide +kernel
theorem tested16339 : Done 16339 16340 := one at16339
theorem at16340 : job kept 16340 = true := by decide +kernel
theorem tested16340 : Done 16340 16341 := one at16340
theorem at16341 : job kept 16341 = true := by decide +kernel
theorem tested16341 : Done 16341 16342 := one at16341
theorem at16342 : job kept 16342 = true := by decide +kernel
theorem tested16342 : Done 16342 16343 := one at16342
theorem at16343 : job kept 16343 = true := by decide +kernel
theorem tested16343 : Done 16343 16344 := one at16343
theorem at16344p0 : part 16344 0 = true := by decide +kernel
theorem at16344p1 : part 16344 1 = true := by decide +kernel
theorem at16344p2 : part 16344 2 = true := by decide +kernel
theorem at16344p3 : part 16344 3 = true := by decide +kernel
theorem tested16344 : Done 16344 16345 := one (join at16344p0 at16344p1 at16344p2 at16344p3)
theorem at16345p0 : part 16345 0 = true := by decide +kernel
theorem at16345p1 : part 16345 1 = true := by decide +kernel
theorem at16345p2 : part 16345 2 = true := by decide +kernel
theorem at16345p3 : part 16345 3 = true := by decide +kernel
theorem tested16345 : Done 16345 16346 := one (join at16345p0 at16345p1 at16345p2 at16345p3)
theorem at16346 : job kept 16346 = true := by decide +kernel
theorem tested16346 : Done 16346 16347 := one at16346
theorem at16347 : job kept 16347 = true := by decide +kernel
theorem tested16347 : Done 16347 16348 := one at16347
theorem at16348 : job kept 16348 = true := by decide +kernel
theorem tested16348 : Done 16348 16349 := one at16348
theorem at16349 : job kept 16349 = true := by decide +kernel
theorem tested16349 : Done 16349 16350 := one at16349
theorem at16350 : job kept 16350 = true := by decide +kernel
theorem tested16350 : Done 16350 16351 := one at16350
theorem at16351 : job kept 16351 = true := by decide +kernel
theorem tested16351 : Done 16351 16352 := one at16351
theorem at16352 : job kept 16352 = true := by decide +kernel
theorem tested16352 : Done 16352 16353 := one at16352
theorem at16353p0 : part 16353 0 = true := by decide +kernel
theorem at16353p1 : part 16353 1 = true := by decide +kernel
theorem at16353p2 : part 16353 2 = true := by decide +kernel
theorem at16353p3 : part 16353 3 = true := by decide +kernel
theorem tested16353 : Done 16353 16354 := one (join at16353p0 at16353p1 at16353p2 at16353p3)
theorem at16354p0 : part 16354 0 = true := by decide +kernel
theorem at16354p1 : part 16354 1 = true := by decide +kernel
theorem at16354p2 : part 16354 2 = true := by decide +kernel
theorem at16354p3 : part 16354 3 = true := by decide +kernel
theorem tested16354 : Done 16354 16355 := one (join at16354p0 at16354p1 at16354p2 at16354p3)
theorem at16355 : job kept 16355 = true := by decide +kernel
theorem tested16355 : Done 16355 16356 := one at16355
theorem at16356p0 : part 16356 0 = true := by decide +kernel
theorem at16356p1 : part 16356 1 = true := by decide +kernel
theorem at16356p2 : part 16356 2 = true := by decide +kernel
theorem at16356p3 : part 16356 3 = true := by decide +kernel
theorem tested16356 : Done 16356 16357 := one (join at16356p0 at16356p1 at16356p2 at16356p3)
theorem at16357 : batch kept 16357 2 = true := by decide +kernel
theorem tested16357 : Done 16357 16359 := lane at16357
theorem at16359 : job kept 16359 = true := by decide +kernel
theorem tested16359 : Done 16359 16360 := one at16359
theorem at16360p0 : part 16360 0 = true := by decide +kernel
theorem at16360p1 : part 16360 1 = true := by decide +kernel
theorem at16360p2 : part 16360 2 = true := by decide +kernel
theorem at16360p3 : part 16360 3 = true := by decide +kernel
theorem tested16360 : Done 16360 16361 := one (join at16360p0 at16360p1 at16360p2 at16360p3)
theorem at16361 : job kept 16361 = true := by decide +kernel
theorem tested16361 : Done 16361 16362 := one at16361
theorem at16362 : job kept 16362 = true := by decide +kernel
theorem tested16362 : Done 16362 16363 := one at16362
theorem at16363 : job kept 16363 = true := by decide +kernel
theorem tested16363 : Done 16363 16364 := one at16363
theorem at16364 : job kept 16364 = true := by decide +kernel
theorem tested16364 : Done 16364 16365 := one at16364
theorem at16365 : job kept 16365 = true := by decide +kernel
theorem tested16365 : Done 16365 16366 := one at16365
theorem at16366p0 : part 16366 0 = true := by decide +kernel
theorem at16366p1 : part 16366 1 = true := by decide +kernel
theorem at16366p2 : part 16366 2 = true := by decide +kernel
theorem at16366p3 : part 16366 3 = true := by decide +kernel
theorem tested16366 : Done 16366 16367 := one (join at16366p0 at16366p1 at16366p2 at16366p3)
theorem at16367 : job kept 16367 = true := by decide +kernel
theorem tested16367 : Done 16367 16368 := one at16367
theorem at16368 : job kept 16368 = true := by decide +kernel
theorem tested16368 : Done 16368 16369 := one at16368
theorem at16369p0 : part 16369 0 = true := by decide +kernel
theorem at16369p1 : part 16369 1 = true := by decide +kernel
theorem at16369p2 : part 16369 2 = true := by decide +kernel
theorem at16369p3 : part 16369 3 = true := by decide +kernel
theorem tested16369 : Done 16369 16370 := one (join at16369p0 at16369p1 at16369p2 at16369p3)
theorem at16370 : batch kept 16370 2 = true := by decide +kernel
theorem tested16370 : Done 16370 16372 := lane at16370
theorem at16372p0 : part 16372 0 = true := by decide +kernel
theorem at16372p1 : part 16372 1 = true := by decide +kernel
theorem at16372p2 : part 16372 2 = true := by decide +kernel
theorem at16372p3 : part 16372 3 = true := by decide +kernel
theorem tested16372 : Done 16372 16373 := one (join at16372p0 at16372p1 at16372p2 at16372p3)
theorem at16373 : job kept 16373 = true := by decide +kernel
theorem tested16373 : Done 16373 16374 := one at16373
theorem at16374 : job kept 16374 = true := by decide +kernel
theorem tested16374 : Done 16374 16375 := one at16374
theorem at16375 : job kept 16375 = true := by decide +kernel
theorem tested16375 : Done 16375 16376 := one at16375
theorem at16376 : job kept 16376 = true := by decide +kernel
theorem tested16376 : Done 16376 16377 := one at16376
theorem at16377 : job kept 16377 = true := by decide +kernel
theorem tested16377 : Done 16377 16378 := one at16377
theorem at16378 : job kept 16378 = true := by decide +kernel
theorem tested16378 : Done 16378 16379 := one at16378
theorem at16379 : job kept 16379 = true := by decide +kernel
theorem tested16379 : Done 16379 16380 := one at16379
theorem at16380 : job kept 16380 = true := by decide +kernel
theorem tested16380 : Done 16380 16381 := one at16380
theorem at16381 : job kept 16381 = true := by decide +kernel
theorem tested16381 : Done 16381 16382 := one at16381
theorem at16382 : batch kept 16382 2 = true := by decide +kernel
theorem tested16382 : Done 16382 16384 := lane at16382
theorem at16384p0 : part 16384 0 = true := by decide +kernel
theorem at16384p1 : part 16384 1 = true := by decide +kernel
theorem at16384p2 : part 16384 2 = true := by decide +kernel
theorem at16384p3 : part 16384 3 = true := by decide +kernel
theorem tested16384 : Done 16384 16385 := one (join at16384p0 at16384p1 at16384p2 at16384p3)
theorem at16385 : job kept 16385 = true := by decide +kernel
theorem tested16385 : Done 16385 16386 := one at16385
theorem at16386p0 : part 16386 0 = true := by decide +kernel
theorem at16386p1 : part 16386 1 = true := by decide +kernel
theorem at16386p2 : part 16386 2 = true := by decide +kernel
theorem at16386p3 : part 16386 3 = true := by decide +kernel
theorem tested16386 : Done 16386 16387 := one (join at16386p0 at16386p1 at16386p2 at16386p3)
theorem at16387 : job kept 16387 = true := by decide +kernel
theorem tested16387 : Done 16387 16388 := one at16387
theorem at16388 : job kept 16388 = true := by decide +kernel
theorem tested16388 : Done 16388 16389 := one at16388
theorem at16389 : job kept 16389 = true := by decide +kernel
theorem tested16389 : Done 16389 16390 := one at16389
theorem at16390 : job kept 16390 = true := by decide +kernel
theorem tested16390 : Done 16390 16391 := one at16390
theorem at16391 : job kept 16391 = true := by decide +kernel
theorem tested16391 : Done 16391 16392 := one at16391
theorem at16392 : job kept 16392 = true := by decide +kernel
theorem tested16392 : Done 16392 16393 := one at16392
theorem at16393p0 : part 16393 0 = true := by decide +kernel
theorem at16393p1 : part 16393 1 = true := by decide +kernel
theorem at16393p2 : part 16393 2 = true := by decide +kernel
theorem at16393p3 : part 16393 3 = true := by decide +kernel
theorem tested16393 : Done 16393 16394 := one (join at16393p0 at16393p1 at16393p2 at16393p3)
theorem at16394 : job kept 16394 = true := by decide +kernel
theorem tested16394 : Done 16394 16395 := one at16394
theorem at16395 : job kept 16395 = true := by decide +kernel
theorem tested16395 : Done 16395 16396 := one at16395
theorem at16396p0 : part 16396 0 = true := by decide +kernel
theorem at16396p1 : part 16396 1 = true := by decide +kernel
theorem at16396p2 : part 16396 2 = true := by decide +kernel
theorem at16396p3 : part 16396 3 = true := by decide +kernel
theorem tested16396 : Done 16396 16397 := one (join at16396p0 at16396p1 at16396p2 at16396p3)
theorem at16397 : batch kept 16397 2 = true := by decide +kernel
theorem tested16397 : Done 16397 16399 := lane at16397
theorem at16399 : job kept 16399 = true := by decide +kernel
theorem tested16399 : Done 16399 16400 := one at16399
theorem at16400 : job kept 16400 = true := by decide +kernel
theorem tested16400 : Done 16400 16401 := one at16400
theorem at16401p0 : part 16401 0 = true := by decide +kernel
theorem at16401p1 : part 16401 1 = true := by decide +kernel
theorem at16401p2 : part 16401 2 = true := by decide +kernel
theorem at16401p3 : part 16401 3 = true := by decide +kernel
theorem tested16401 : Done 16401 16402 := one (join at16401p0 at16401p1 at16401p2 at16401p3)
theorem at16402 : job kept 16402 = true := by decide +kernel
theorem tested16402 : Done 16402 16403 := one at16402
theorem at16403 : job kept 16403 = true := by decide +kernel
theorem tested16403 : Done 16403 16404 := one at16403
theorem at16404p0 : part 16404 0 = true := by decide +kernel
theorem at16404p1 : part 16404 1 = true := by decide +kernel
theorem at16404p2 : part 16404 2 = true := by decide +kernel
theorem at16404p3 : part 16404 3 = true := by decide +kernel
theorem tested16404 : Done 16404 16405 := one (join at16404p0 at16404p1 at16404p2 at16404p3)
theorem at16405 : job kept 16405 = true := by decide +kernel
theorem tested16405 : Done 16405 16406 := one at16405
theorem at16406 : batch kept 16406 2 = true := by decide +kernel
theorem tested16406 : Done 16406 16408 := lane at16406
theorem at16408 : job kept 16408 = true := by decide +kernel
theorem tested16408 : Done 16408 16409 := one at16408
theorem at16409 : job kept 16409 = true := by decide +kernel
theorem tested16409 : Done 16409 16410 := one at16409
theorem at16410 : job kept 16410 = true := by decide +kernel
theorem tested16410 : Done 16410 16411 := one at16410
theorem at16411 : job kept 16411 = true := by decide +kernel
theorem tested16411 : Done 16411 16412 := one at16411
theorem at16412 : batch kept 16412 2 = true := by decide +kernel
theorem tested16412 : Done 16412 16414 := lane at16412
theorem at16414p0 : part 16414 0 = true := by decide +kernel
theorem at16414p1 : part 16414 1 = true := by decide +kernel
theorem at16414p2 : part 16414 2 = true := by decide +kernel
theorem at16414p3 : part 16414 3 = true := by decide +kernel
theorem tested16414 : Done 16414 16415 := one (join at16414p0 at16414p1 at16414p2 at16414p3)
theorem at16415 : job kept 16415 = true := by decide +kernel
theorem tested16415 : Done 16415 16416 := one at16415
theorem at16416p0 : part 16416 0 = true := by decide +kernel
theorem at16416p1 : part 16416 1 = true := by decide +kernel
theorem at16416p2 : part 16416 2 = true := by decide +kernel
theorem at16416p3 : part 16416 3 = true := by decide +kernel
theorem tested16416 : Done 16416 16417 := one (join at16416p0 at16416p1 at16416p2 at16416p3)
theorem at16417p0 : part 16417 0 = true := by decide +kernel
theorem at16417p1 : part 16417 1 = true := by decide +kernel
theorem at16417p2 : part 16417 2 = true := by decide +kernel
theorem at16417p3 : part 16417 3 = true := by decide +kernel
theorem tested16417 : Done 16417 16418 := one (join at16417p0 at16417p1 at16417p2 at16417p3)
theorem at16418 : batch kept 16418 2 = true := by decide +kernel
theorem tested16418 : Done 16418 16420 := lane at16418
theorem at16420p0 : part 16420 0 = true := by decide +kernel
theorem at16420p1 : part 16420 1 = true := by decide +kernel
theorem at16420p2 : part 16420 2 = true := by decide +kernel
theorem at16420p3 : part 16420 3 = true := by decide +kernel
theorem tested16420 : Done 16420 16421 := one (join at16420p0 at16420p1 at16420p2 at16420p3)
theorem at16421 : job kept 16421 = true := by decide +kernel
theorem tested16421 : Done 16421 16422 := one at16421
theorem at16422 : job kept 16422 = true := by decide +kernel
theorem tested16422 : Done 16422 16423 := one at16422
theorem at16423 : job kept 16423 = true := by decide +kernel
theorem tested16423 : Done 16423 16424 := one at16423
theorem at16424 : job kept 16424 = true := by decide +kernel
theorem tested16424 : Done 16424 16425 := one at16424
theorem at16425 : job kept 16425 = true := by decide +kernel
theorem tested16425 : Done 16425 16426 := one at16425
theorem at16426p0 : part 16426 0 = true := by decide +kernel
theorem at16426p1 : part 16426 1 = true := by decide +kernel
theorem at16426p2 : part 16426 2 = true := by decide +kernel
theorem at16426p3 : part 16426 3 = true := by decide +kernel
theorem tested16426 : Done 16426 16427 := one (join at16426p0 at16426p1 at16426p2 at16426p3)
theorem at16427 : job kept 16427 = true := by decide +kernel
theorem tested16427 : Done 16427 16428 := one at16427
theorem at16428 : job kept 16428 = true := by decide +kernel
theorem tested16428 : Done 16428 16429 := one at16428
theorem at16429 : job kept 16429 = true := by decide +kernel
theorem tested16429 : Done 16429 16430 := one at16429
theorem at16430 : job kept 16430 = true := by decide +kernel
theorem tested16430 : Done 16430 16431 := one at16430
theorem at16431 : job kept 16431 = true := by decide +kernel
theorem tested16431 : Done 16431 16432 := one at16431
theorem at16432 : job kept 16432 = true := by decide +kernel
theorem tested16432 : Done 16432 16433 := one at16432
theorem at16433 : job kept 16433 = true := by decide +kernel
theorem tested16433 : Done 16433 16434 := one at16433
theorem at16434 : job kept 16434 = true := by decide +kernel
theorem tested16434 : Done 16434 16435 := one at16434
theorem at16435 : job kept 16435 = true := by decide +kernel
theorem tested16435 : Done 16435 16436 := one at16435
theorem at16436 : job kept 16436 = true := by decide +kernel
theorem tested16436 : Done 16436 16437 := one at16436
theorem at16437 : job kept 16437 = true := by decide +kernel
theorem tested16437 : Done 16437 16438 := one at16437
theorem at16438 : job kept 16438 = true := by decide +kernel
theorem tested16438 : Done 16438 16439 := one at16438
theorem at16439 : job kept 16439 = true := by decide +kernel
theorem tested16439 : Done 16439 16440 := one at16439
theorem at16440 : job kept 16440 = true := by decide +kernel
theorem tested16440 : Done 16440 16441 := one at16440
theorem at16441p0 : part 16441 0 = true := by decide +kernel
theorem at16441p1 : part 16441 1 = true := by decide +kernel
theorem at16441p2 : part 16441 2 = true := by decide +kernel
theorem at16441p3 : part 16441 3 = true := by decide +kernel
theorem tested16441 : Done 16441 16442 := one (join at16441p0 at16441p1 at16441p2 at16441p3)
theorem at16442 : batch kept 16442 2 = true := by decide +kernel
theorem tested16442 : Done 16442 16444 := lane at16442
theorem at16444p0 : part 16444 0 = true := by decide +kernel
theorem at16444p1 : part 16444 1 = true := by decide +kernel
theorem at16444p2 : part 16444 2 = true := by decide +kernel
theorem at16444p3 : part 16444 3 = true := by decide +kernel
theorem tested16444 : Done 16444 16445 := one (join at16444p0 at16444p1 at16444p2 at16444p3)
theorem at16445 : job kept 16445 = true := by decide +kernel
theorem tested16445 : Done 16445 16446 := one at16445
theorem at16446 : job kept 16446 = true := by decide +kernel
theorem tested16446 : Done 16446 16447 := one at16446
theorem at16447 : batch kept 16447 2 = true := by decide +kernel
theorem tested16447 : Done 16447 16449 := lane at16447
theorem at16449p0 : part 16449 0 = true := by decide +kernel
theorem at16449p1 : part 16449 1 = true := by decide +kernel
theorem at16449p2 : part 16449 2 = true := by decide +kernel
theorem at16449p3 : part 16449 3 = true := by decide +kernel
theorem tested16449 : Done 16449 16450 := one (join at16449p0 at16449p1 at16449p2 at16449p3)
theorem at16450 : job kept 16450 = true := by decide +kernel
theorem tested16450 : Done 16450 16451 := one at16450
theorem at16451 : job kept 16451 = true := by decide +kernel
theorem tested16451 : Done 16451 16452 := one at16451
theorem at16452 : job kept 16452 = true := by decide +kernel
theorem tested16452 : Done 16452 16453 := one at16452
theorem at16453 : job kept 16453 = true := by decide +kernel
theorem tested16453 : Done 16453 16454 := one at16453
theorem at16454 : batch kept 16454 2 = true := by decide +kernel
theorem tested16454 : Done 16454 16456 := lane at16454
theorem at16456p0 : part 16456 0 = true := by decide +kernel
theorem at16456p1 : part 16456 1 = true := by decide +kernel
theorem at16456p2 : part 16456 2 = true := by decide +kernel
theorem at16456p3 : part 16456 3 = true := by decide +kernel
theorem tested16456 : Done 16456 16457 := one (join at16456p0 at16456p1 at16456p2 at16456p3)
theorem at16457 : job kept 16457 = true := by decide +kernel
theorem tested16457 : Done 16457 16458 := one at16457
theorem at16458 : job kept 16458 = true := by decide +kernel
theorem tested16458 : Done 16458 16459 := one at16458
theorem at16459 : job kept 16459 = true := by decide +kernel
theorem tested16459 : Done 16459 16460 := one at16459
theorem at16460 : job kept 16460 = true := by decide +kernel
theorem tested16460 : Done 16460 16461 := one at16460
theorem at16461 : job kept 16461 = true := by decide +kernel
theorem tested16461 : Done 16461 16462 := one at16461
theorem at16462 : job kept 16462 = true := by decide +kernel
theorem tested16462 : Done 16462 16463 := one at16462
theorem at16463 : job kept 16463 = true := by decide +kernel
theorem tested16463 : Done 16463 16464 := one at16463
theorem at16464 : job kept 16464 = true := by decide +kernel
theorem tested16464 : Done 16464 16465 := one at16464
theorem at16465p0 : part 16465 0 = true := by decide +kernel
theorem at16465p1 : part 16465 1 = true := by decide +kernel
theorem at16465p2 : part 16465 2 = true := by decide +kernel
theorem at16465p3 : part 16465 3 = true := by decide +kernel
theorem tested16465 : Done 16465 16466 := one (join at16465p0 at16465p1 at16465p2 at16465p3)

theorem page16298 : Done 16298 16466 :=
  (pair (pair (pair (pair (pair (pair (pair tested16298 tested16300) (pair tested16301 tested16302)) (pair (pair tested16303 tested16304) (pair tested16305 (pair tested16306 tested16307)))) (pair (pair (pair tested16308 tested16309) (pair tested16310 (pair tested16311 tested16312))) (pair (pair tested16313 tested16314) (pair tested16315 (pair tested16316 tested16317))))) (pair (pair (pair (pair tested16318 tested16319) (pair tested16320 tested16321)) (pair (pair tested16322 tested16324) (pair tested16325 (pair tested16326 tested16327)))) (pair (pair (pair tested16329 tested16330) (pair tested16331 (pair tested16332 tested16333))) (pair (pair tested16334 tested16336) (pair tested16337 (pair tested16338 tested16339)))))) (pair (pair (pair (pair (pair tested16340 tested16341) (pair tested16342 tested16343)) (pair (pair tested16344 tested16345) (pair tested16346 (pair tested16347 tested16348)))) (pair (pair (pair tested16349 tested16350) (pair tested16351 (pair tested16352 tested16353))) (pair (pair tested16354 tested16355) (pair tested16356 (pair tested16357 tested16359))))) (pair (pair (pair (pair tested16360 tested16361) (pair tested16362 (pair tested16363 tested16364))) (pair (pair tested16365 tested16366) (pair tested16367 (pair tested16368 tested16369)))) (pair (pair (pair tested16370 tested16372) (pair tested16373 (pair tested16374 tested16375))) (pair (pair tested16376 tested16377) (pair tested16378 (pair tested16379 tested16380))))))) (pair (pair (pair (pair (pair (pair tested16381 tested16382) (pair tested16384 tested16385)) (pair (pair tested16386 tested16387) (pair tested16388 (pair tested16389 tested16390)))) (pair (pair (pair tested16391 tested16392) (pair tested16393 (pair tested16394 tested16395))) (pair (pair tested16396 tested16397) (pair tested16399 (pair tested16400 tested16401))))) (pair (pair (pair (pair tested16402 tested16403) (pair tested16404 tested16405)) (pair (pair tested16406 tested16408) (pair tested16409 (pair tested16410 tested16411)))) (pair (pair (pair tested16412 tested16414) (pair tested16415 (pair tested16416 tested16417))) (pair (pair tested16418 tested16420) (pair tested16421 (pair tested16422 tested16423)))))) (pair (pair (pair (pair (pair tested16424 tested16425) (pair tested16426 tested16427)) (pair (pair tested16428 tested16429) (pair tested16430 (pair tested16431 tested16432)))) (pair (pair (pair tested16433 tested16434) (pair tested16435 (pair tested16436 tested16437))) (pair (pair tested16438 tested16439) (pair tested16440 (pair tested16441 tested16442))))) (pair (pair (pair (pair tested16444 tested16445) (pair tested16446 (pair tested16447 tested16449))) (pair (pair tested16450 tested16451) (pair tested16452 (pair tested16453 tested16454)))) (pair (pair (pair tested16456 tested16457) (pair tested16458 (pair tested16459 tested16460))) (pair (pair tested16461 tested16462) (pair tested16463 (pair tested16464 tested16465))))))))

end A366724.Junco
#print axioms A366724.Junco.page16298
