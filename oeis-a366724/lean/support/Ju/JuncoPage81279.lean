import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at81279 : job kept 81279 = true := by decide +kernel
theorem tested81279 : Done 81279 81280 := one at81279
theorem at81280 : job kept 81280 = true := by decide +kernel
theorem tested81280 : Done 81280 81281 := one at81280
theorem at81281 : batch kept 81281 3 = true := by decide +kernel
theorem tested81281 : Done 81281 81284 := lane at81281
theorem at81284 : batch kept 81284 2 = true := by decide +kernel
theorem tested81284 : Done 81284 81286 := lane at81284
theorem at81286 : job kept 81286 = true := by decide +kernel
theorem tested81286 : Done 81286 81287 := one at81286
theorem at81287 : batch kept 81287 2 = true := by decide +kernel
theorem tested81287 : Done 81287 81289 := lane at81287
theorem at81289 : job kept 81289 = true := by decide +kernel
theorem tested81289 : Done 81289 81290 := one at81289
theorem at81290 : batch kept 81290 2 = true := by decide +kernel
theorem tested81290 : Done 81290 81292 := lane at81290
theorem at81292 : job kept 81292 = true := by decide +kernel
theorem tested81292 : Done 81292 81293 := one at81292
theorem at81293 : batch kept 81293 2 = true := by decide +kernel
theorem tested81293 : Done 81293 81295 := lane at81293
theorem at81295 : batch kept 81295 2 = true := by decide +kernel
theorem tested81295 : Done 81295 81297 := lane at81295
theorem at81297 : job kept 81297 = true := by decide +kernel
theorem tested81297 : Done 81297 81298 := one at81297
theorem at81298 : batch kept 81298 2 = true := by decide +kernel
theorem tested81298 : Done 81298 81300 := lane at81298
theorem at81300 : job kept 81300 = true := by decide +kernel
theorem tested81300 : Done 81300 81301 := one at81300
theorem at81301 : batch kept 81301 3 = true := by decide +kernel
theorem tested81301 : Done 81301 81304 := lane at81301
theorem at81304p0 : part 81304 0 = true := by decide +kernel
theorem at81304p1 : part 81304 1 = true := by decide +kernel
theorem at81304p2 : part 81304 2 = true := by decide +kernel
theorem at81304p3 : part 81304 3 = true := by decide +kernel
theorem tested81304 : Done 81304 81305 := one (join at81304p0 at81304p1 at81304p2 at81304p3)
theorem at81305 : job kept 81305 = true := by decide +kernel
theorem tested81305 : Done 81305 81306 := one at81305
theorem at81306 : job kept 81306 = true := by decide +kernel
theorem tested81306 : Done 81306 81307 := one at81306
theorem at81307 : batch kept 81307 3 = true := by decide +kernel
theorem tested81307 : Done 81307 81310 := lane at81307
theorem at81310 : batch kept 81310 2 = true := by decide +kernel
theorem tested81310 : Done 81310 81312 := lane at81310
theorem at81312 : job kept 81312 = true := by decide +kernel
theorem tested81312 : Done 81312 81313 := one at81312
theorem at81313 : job kept 81313 = true := by decide +kernel
theorem tested81313 : Done 81313 81314 := one at81313
theorem at81314 : batch kept 81314 2 = true := by decide +kernel
theorem tested81314 : Done 81314 81316 := lane at81314
theorem at81316 : job kept 81316 = true := by decide +kernel
theorem tested81316 : Done 81316 81317 := one at81316
theorem at81317 : batch kept 81317 3 = true := by decide +kernel
theorem tested81317 : Done 81317 81320 := lane at81317
theorem at81320 : job kept 81320 = true := by decide +kernel
theorem tested81320 : Done 81320 81321 := one at81320
theorem at81321p0 : part 81321 0 = true := by decide +kernel
theorem at81321p1 : part 81321 1 = true := by decide +kernel
theorem at81321p2 : part 81321 2 = true := by decide +kernel
theorem at81321p3 : part 81321 3 = true := by decide +kernel
theorem tested81321 : Done 81321 81322 := one (join at81321p0 at81321p1 at81321p2 at81321p3)
theorem at81322 : batch kept 81322 2 = true := by decide +kernel
theorem tested81322 : Done 81322 81324 := lane at81322
theorem at81324 : job kept 81324 = true := by decide +kernel
theorem tested81324 : Done 81324 81325 := one at81324
theorem at81325 : batch kept 81325 3 = true := by decide +kernel
theorem tested81325 : Done 81325 81328 := lane at81325
theorem at81328 : job kept 81328 = true := by decide +kernel
theorem tested81328 : Done 81328 81329 := one at81328
theorem at81329 : batch kept 81329 2 = true := by decide +kernel
theorem tested81329 : Done 81329 81331 := lane at81329
theorem at81331 : batch kept 81331 3 = true := by decide +kernel
theorem tested81331 : Done 81331 81334 := lane at81331
theorem at81334 : job kept 81334 = true := by decide +kernel
theorem tested81334 : Done 81334 81335 := one at81334
theorem at81335 : batch kept 81335 2 = true := by decide +kernel
theorem tested81335 : Done 81335 81337 := lane at81335
theorem at81337 : job kept 81337 = true := by decide +kernel
theorem tested81337 : Done 81337 81338 := one at81337
theorem at81338 : batch kept 81338 2 = true := by decide +kernel
theorem tested81338 : Done 81338 81340 := lane at81338
theorem at81340 : job kept 81340 = true := by decide +kernel
theorem tested81340 : Done 81340 81341 := one at81340
theorem at81341 : batch kept 81341 3 = true := by decide +kernel
theorem tested81341 : Done 81341 81344 := lane at81341
theorem at81344 : job kept 81344 = true := by decide +kernel
theorem tested81344 : Done 81344 81345 := one at81344
theorem at81345 : job kept 81345 = true := by decide +kernel
theorem tested81345 : Done 81345 81346 := one at81345
theorem at81346 : job kept 81346 = true := by decide +kernel
theorem tested81346 : Done 81346 81347 := one at81346
theorem at81347 : batch kept 81347 2 = true := by decide +kernel
theorem tested81347 : Done 81347 81349 := lane at81347
theorem at81349 : batch kept 81349 2 = true := by decide +kernel
theorem tested81349 : Done 81349 81351 := lane at81349
theorem at81351 : batch kept 81351 2 = true := by decide +kernel
theorem tested81351 : Done 81351 81353 := lane at81351
theorem at81353 : batch kept 81353 2 = true := by decide +kernel
theorem tested81353 : Done 81353 81355 := lane at81353
theorem at81355 : batch kept 81355 2 = true := by decide +kernel
theorem tested81355 : Done 81355 81357 := lane at81355
theorem at81357 : batch kept 81357 3 = true := by decide +kernel
theorem tested81357 : Done 81357 81360 := lane at81357
theorem at81360 : job kept 81360 = true := by decide +kernel
theorem tested81360 : Done 81360 81361 := one at81360
theorem at81361 : job kept 81361 = true := by decide +kernel
theorem tested81361 : Done 81361 81362 := one at81361
theorem at81362 : batch kept 81362 2 = true := by decide +kernel
theorem tested81362 : Done 81362 81364 := lane at81362
theorem at81364 : job kept 81364 = true := by decide +kernel
theorem tested81364 : Done 81364 81365 := one at81364
theorem at81365 : batch kept 81365 2 = true := by decide +kernel
theorem tested81365 : Done 81365 81367 := lane at81365
theorem at81367 : batch kept 81367 2 = true := by decide +kernel
theorem tested81367 : Done 81367 81369 := lane at81367
theorem at81369 : job kept 81369 = true := by decide +kernel
theorem tested81369 : Done 81369 81370 := one at81369
theorem at81370 : job kept 81370 = true := by decide +kernel
theorem tested81370 : Done 81370 81371 := one at81370
theorem at81371 : batch kept 81371 4 = true := by decide +kernel
theorem tested81371 : Done 81371 81375 := lane at81371
theorem at81375 : job kept 81375 = true := by decide +kernel
theorem tested81375 : Done 81375 81376 := one at81375
theorem at81376p0 : part 81376 0 = true := by decide +kernel
theorem at81376p1 : part 81376 1 = true := by decide +kernel
theorem at81376p2 : part 81376 2 = true := by decide +kernel
theorem at81376p3 : part 81376 3 = true := by decide +kernel
theorem tested81376 : Done 81376 81377 := one (join at81376p0 at81376p1 at81376p2 at81376p3)
theorem at81377 : batch kept 81377 2 = true := by decide +kernel
theorem tested81377 : Done 81377 81379 := lane at81377
theorem at81379 : batch kept 81379 2 = true := by decide +kernel
theorem tested81379 : Done 81379 81381 := lane at81379
theorem at81381 : batch kept 81381 3 = true := by decide +kernel
theorem tested81381 : Done 81381 81384 := lane at81381
theorem at81384 : job kept 81384 = true := by decide +kernel
theorem tested81384 : Done 81384 81385 := one at81384
theorem at81385 : job kept 81385 = true := by decide +kernel
theorem tested81385 : Done 81385 81386 := one at81385
theorem at81386 : batch kept 81386 2 = true := by decide +kernel
theorem tested81386 : Done 81386 81388 := lane at81386
theorem at81388 : job kept 81388 = true := by decide +kernel
theorem tested81388 : Done 81388 81389 := one at81388
theorem at81389 : batch kept 81389 2 = true := by decide +kernel
theorem tested81389 : Done 81389 81391 := lane at81389
theorem at81391 : batch kept 81391 2 = true := by decide +kernel
theorem tested81391 : Done 81391 81393 := lane at81391
theorem at81393 : job kept 81393 = true := by decide +kernel
theorem tested81393 : Done 81393 81394 := one at81393
theorem at81394 : job kept 81394 = true := by decide +kernel
theorem tested81394 : Done 81394 81395 := one at81394
theorem at81395 : batch kept 81395 2 = true := by decide +kernel
theorem tested81395 : Done 81395 81397 := lane at81395
theorem at81397 : batch kept 81397 3 = true := by decide +kernel
theorem tested81397 : Done 81397 81400 := lane at81397
theorem at81400 : job kept 81400 = true := by decide +kernel
theorem tested81400 : Done 81400 81401 := one at81400
theorem at81401 : batch kept 81401 2 = true := by decide +kernel
theorem tested81401 : Done 81401 81403 := lane at81401
theorem at81403 : batch kept 81403 3 = true := by decide +kernel
theorem tested81403 : Done 81403 81406 := lane at81403
theorem at81406 : batch kept 81406 2 = true := by decide +kernel
theorem tested81406 : Done 81406 81408 := lane at81406
theorem at81408 : job kept 81408 = true := by decide +kernel
theorem tested81408 : Done 81408 81409 := one at81408
theorem at81409p0 : part 81409 0 = true := by decide +kernel
theorem at81409p1 : part 81409 1 = true := by decide +kernel
theorem at81409p2 : part 81409 2 = true := by decide +kernel
theorem at81409p3 : part 81409 3 = true := by decide +kernel
theorem tested81409 : Done 81409 81410 := one (join at81409p0 at81409p1 at81409p2 at81409p3)
theorem at81410 : batch kept 81410 2 = true := by decide +kernel
theorem tested81410 : Done 81410 81412 := lane at81410
theorem at81412 : job kept 81412 = true := by decide +kernel
theorem tested81412 : Done 81412 81413 := one at81412
theorem at81413 : batch kept 81413 3 = true := by decide +kernel
theorem tested81413 : Done 81413 81416 := lane at81413
theorem at81416 : batch kept 81416 2 = true := by decide +kernel
theorem tested81416 : Done 81416 81418 := lane at81416
theorem at81418 : batch kept 81418 2 = true := by decide +kernel
theorem tested81418 : Done 81418 81420 := lane at81418
theorem at81420 : job kept 81420 = true := by decide +kernel
theorem tested81420 : Done 81420 81421 := one at81420
theorem at81421 : batch kept 81421 3 = true := by decide +kernel
theorem tested81421 : Done 81421 81424 := lane at81421
theorem at81424 : job kept 81424 = true := by decide +kernel
theorem tested81424 : Done 81424 81425 := one at81424
theorem at81425 : job kept 81425 = true := by decide +kernel
theorem tested81425 : Done 81425 81426 := one at81425
theorem at81426 : job kept 81426 = true := by decide +kernel
theorem tested81426 : Done 81426 81427 := one at81426
theorem at81427 : batch kept 81427 3 = true := by decide +kernel
theorem tested81427 : Done 81427 81430 := lane at81427
theorem at81430 : job kept 81430 = true := by decide +kernel
theorem tested81430 : Done 81430 81431 := one at81430
theorem at81431 : batch kept 81431 2 = true := by decide +kernel
theorem tested81431 : Done 81431 81433 := lane at81431
theorem at81433 : job kept 81433 = true := by decide +kernel
theorem tested81433 : Done 81433 81434 := one at81433
theorem at81434 : batch kept 81434 2 = true := by decide +kernel
theorem tested81434 : Done 81434 81436 := lane at81434
theorem at81436 : job kept 81436 = true := by decide +kernel
theorem tested81436 : Done 81436 81437 := one at81436
theorem at81437 : batch kept 81437 2 = true := by decide +kernel
theorem tested81437 : Done 81437 81439 := lane at81437
theorem at81439 : job kept 81439 = true := by decide +kernel
theorem tested81439 : Done 81439 81440 := one at81439
theorem at81440 : job kept 81440 = true := by decide +kernel
theorem tested81440 : Done 81440 81441 := one at81440
theorem at81441 : job kept 81441 = true := by decide +kernel
theorem tested81441 : Done 81441 81442 := one at81441
theorem at81442 : batch kept 81442 2 = true := by decide +kernel
theorem tested81442 : Done 81442 81444 := lane at81442
theorem at81444 : job kept 81444 = true := by decide +kernel
theorem tested81444 : Done 81444 81445 := one at81444
theorem at81445 : batch kept 81445 3 = true := by decide +kernel
theorem tested81445 : Done 81445 81448 := lane at81445
theorem at81448 : job kept 81448 = true := by decide +kernel
theorem tested81448 : Done 81448 81449 := one at81448
theorem at81449 : batch kept 81449 2 = true := by decide +kernel
theorem tested81449 : Done 81449 81451 := lane at81449
theorem at81451 : batch kept 81451 2 = true := by decide +kernel
theorem tested81451 : Done 81451 81453 := lane at81451
theorem at81453 : job kept 81453 = true := by decide +kernel
theorem tested81453 : Done 81453 81454 := one at81453
theorem at81454 : job kept 81454 = true := by decide +kernel
theorem tested81454 : Done 81454 81455 := one at81454
theorem at81455 : job kept 81455 = true := by decide +kernel
theorem tested81455 : Done 81455 81456 := one at81455
theorem at81456 : job kept 81456 = true := by decide +kernel
theorem tested81456 : Done 81456 81457 := one at81456
theorem at81457 : job kept 81457 = true := by decide +kernel
theorem tested81457 : Done 81457 81458 := one at81457
theorem at81458 : batch kept 81458 2 = true := by decide +kernel
theorem tested81458 : Done 81458 81460 := lane at81458
theorem at81460p0 : part 81460 0 = true := by decide +kernel
theorem at81460p1 : part 81460 1 = true := by decide +kernel
theorem at81460p2 : part 81460 2 = true := by decide +kernel
theorem at81460p3 : part 81460 3 = true := by decide +kernel
theorem tested81460 : Done 81460 81461 := one (join at81460p0 at81460p1 at81460p2 at81460p3)
theorem at81461 : batch kept 81461 4 = true := by decide +kernel
theorem tested81461 : Done 81461 81465 := lane at81461
theorem at81465 : job kept 81465 = true := by decide +kernel
theorem tested81465 : Done 81465 81466 := one at81465
theorem at81466 : job kept 81466 = true := by decide +kernel
theorem tested81466 : Done 81466 81467 := one at81466
theorem at81467 : batch kept 81467 2 = true := by decide +kernel
theorem tested81467 : Done 81467 81469 := lane at81467
theorem at81469 : batch kept 81469 3 = true := by decide +kernel
theorem tested81469 : Done 81469 81472 := lane at81469
theorem at81472 : job kept 81472 = true := by decide +kernel
theorem tested81472 : Done 81472 81473 := one at81472
theorem at81473 : job kept 81473 = true := by decide +kernel
theorem tested81473 : Done 81473 81474 := one at81473
theorem at81474 : job kept 81474 = true := by decide +kernel
theorem tested81474 : Done 81474 81475 := one at81474
theorem at81475 : batch kept 81475 3 = true := by decide +kernel
theorem tested81475 : Done 81475 81478 := lane at81475
theorem at81478 : batch kept 81478 2 = true := by decide +kernel
theorem tested81478 : Done 81478 81480 := lane at81478
theorem at81480 : job kept 81480 = true := by decide +kernel
theorem tested81480 : Done 81480 81481 := one at81480
theorem at81481p0 : part 81481 0 = true := by decide +kernel
theorem at81481p1 : part 81481 1 = true := by decide +kernel
theorem at81481p2 : part 81481 2 = true := by decide +kernel
theorem at81481p3 : part 81481 3 = true := by decide +kernel
theorem tested81481 : Done 81481 81482 := one (join at81481p0 at81481p1 at81481p2 at81481p3)
theorem at81482 : batch kept 81482 2 = true := by decide +kernel
theorem tested81482 : Done 81482 81484 := lane at81482
theorem at81484 : job kept 81484 = true := by decide +kernel
theorem tested81484 : Done 81484 81485 := one at81484
theorem at81485 : batch kept 81485 2 = true := by decide +kernel
theorem tested81485 : Done 81485 81487 := lane at81485
theorem at81487 : batch kept 81487 2 = true := by decide +kernel
theorem tested81487 : Done 81487 81489 := lane at81487
theorem at81489 : job kept 81489 = true := by decide +kernel
theorem tested81489 : Done 81489 81490 := one at81489
theorem at81490 : batch kept 81490 2 = true := by decide +kernel
theorem tested81490 : Done 81490 81492 := lane at81490
theorem at81492 : batch kept 81492 2 = true := by decide +kernel
theorem tested81492 : Done 81492 81494 := lane at81492
theorem at81494 : batch kept 81494 2 = true := by decide +kernel
theorem tested81494 : Done 81494 81496 := lane at81494
theorem at81496p0 : part 81496 0 = true := by decide +kernel
theorem at81496p1 : part 81496 1 = true := by decide +kernel
theorem at81496p2 : part 81496 2 = true := by decide +kernel
theorem at81496p3 : part 81496 3 = true := by decide +kernel
theorem tested81496 : Done 81496 81497 := one (join at81496p0 at81496p1 at81496p2 at81496p3)
theorem at81497 : batch kept 81497 3 = true := by decide +kernel
theorem tested81497 : Done 81497 81500 := lane at81497
theorem at81500 : batch kept 81500 2 = true := by decide +kernel
theorem tested81500 : Done 81500 81502 := lane at81500
theorem at81502 : batch kept 81502 2 = true := by decide +kernel
theorem tested81502 : Done 81502 81504 := lane at81502
theorem at81504 : job kept 81504 = true := by decide +kernel
theorem tested81504 : Done 81504 81505 := one at81504
theorem at81505 : job kept 81505 = true := by decide +kernel
theorem tested81505 : Done 81505 81506 := one at81505
theorem at81506 : batch kept 81506 2 = true := by decide +kernel
theorem tested81506 : Done 81506 81508 := lane at81506
theorem at81508 : batch kept 81508 2 = true := by decide +kernel
theorem tested81508 : Done 81508 81510 := lane at81508
theorem at81510 : job kept 81510 = true := by decide +kernel
theorem tested81510 : Done 81510 81511 := one at81510
theorem at81511 : batch kept 81511 2 = true := by decide +kernel
theorem tested81511 : Done 81511 81513 := lane at81511
theorem at81513 : job kept 81513 = true := by decide +kernel
theorem tested81513 : Done 81513 81514 := one at81513
theorem at81514 : job kept 81514 = true := by decide +kernel
theorem tested81514 : Done 81514 81515 := one at81514
theorem at81515 : job kept 81515 = true := by decide +kernel
theorem tested81515 : Done 81515 81516 := one at81515
theorem at81516 : job kept 81516 = true := by decide +kernel
theorem tested81516 : Done 81516 81517 := one at81516
theorem at81517 : batch kept 81517 3 = true := by decide +kernel
theorem tested81517 : Done 81517 81520 := lane at81517
theorem at81520 : job kept 81520 = true := by decide +kernel
theorem tested81520 : Done 81520 81521 := one at81520
theorem at81521 : batch kept 81521 2 = true := by decide +kernel
theorem tested81521 : Done 81521 81523 := lane at81521
theorem at81523 : batch kept 81523 2 = true := by decide +kernel
theorem tested81523 : Done 81523 81525 := lane at81523
theorem at81525 : job kept 81525 = true := by decide +kernel
theorem tested81525 : Done 81525 81526 := one at81525
theorem at81526 : batch kept 81526 2 = true := by decide +kernel
theorem tested81526 : Done 81526 81528 := lane at81526
theorem at81528 : job kept 81528 = true := by decide +kernel
theorem tested81528 : Done 81528 81529 := one at81528
theorem at81529 : job kept 81529 = true := by decide +kernel
theorem tested81529 : Done 81529 81530 := one at81529
theorem at81530 : batch kept 81530 2 = true := by decide +kernel
theorem tested81530 : Done 81530 81532 := lane at81530
theorem at81532 : batch kept 81532 2 = true := by decide +kernel
theorem tested81532 : Done 81532 81534 := lane at81532
theorem at81534 : job kept 81534 = true := by decide +kernel
theorem tested81534 : Done 81534 81535 := one at81534
theorem at81535 : batch kept 81535 2 = true := by decide +kernel
theorem tested81535 : Done 81535 81537 := lane at81535
theorem at81537 : job kept 81537 = true := by decide +kernel
theorem tested81537 : Done 81537 81538 := one at81537
theorem at81538 : batch kept 81538 2 = true := by decide +kernel
theorem tested81538 : Done 81538 81540 := lane at81538
theorem at81540 : job kept 81540 = true := by decide +kernel
theorem tested81540 : Done 81540 81541 := one at81540
theorem at81541 : batch kept 81541 3 = true := by decide +kernel
theorem tested81541 : Done 81541 81544 := lane at81541
theorem at81544p0 : part 81544 0 = true := by decide +kernel
theorem at81544p1 : part 81544 1 = true := by decide +kernel
theorem at81544p2 : part 81544 2 = true := by decide +kernel
theorem at81544p3 : part 81544 3 = true := by decide +kernel
theorem tested81544 : Done 81544 81545 := one (join at81544p0 at81544p1 at81544p2 at81544p3)
theorem at81545 : job kept 81545 = true := by decide +kernel
theorem tested81545 : Done 81545 81546 := one at81545
theorem at81546 : batch kept 81546 3 = true := by decide +kernel
theorem tested81546 : Done 81546 81549 := lane at81546
theorem at81549 : job kept 81549 = true := by decide +kernel
theorem tested81549 : Done 81549 81550 := one at81549
theorem at81550 : batch kept 81550 2 = true := by decide +kernel
theorem tested81550 : Done 81550 81552 := lane at81550
theorem at81552 : job kept 81552 = true := by decide +kernel
theorem tested81552 : Done 81552 81553 := one at81552
theorem at81553 : job kept 81553 = true := by decide +kernel
theorem tested81553 : Done 81553 81554 := one at81553
theorem at81554 : batch kept 81554 2 = true := by decide +kernel
theorem tested81554 : Done 81554 81556 := lane at81554
theorem at81556p0 : part 81556 0 = true := by decide +kernel
theorem at81556p1 : part 81556 1 = true := by decide +kernel
theorem at81556p2 : part 81556 2 = true := by decide +kernel
theorem at81556p3 : part 81556 3 = true := by decide +kernel
theorem tested81556 : Done 81556 81557 := one (join at81556p0 at81556p1 at81556p2 at81556p3)
theorem at81557 : batch kept 81557 2 = true := by decide +kernel
theorem tested81557 : Done 81557 81559 := lane at81557
theorem at81559 : batch kept 81559 2 = true := by decide +kernel
theorem tested81559 : Done 81559 81561 := lane at81559
theorem at81561 : job kept 81561 = true := by decide +kernel
theorem tested81561 : Done 81561 81562 := one at81561
theorem at81562 : batch kept 81562 2 = true := by decide +kernel
theorem tested81562 : Done 81562 81564 := lane at81562
theorem at81564 : job kept 81564 = true := by decide +kernel
theorem tested81564 : Done 81564 81565 := one at81564
theorem at81565 : batch kept 81565 3 = true := by decide +kernel
theorem tested81565 : Done 81565 81568 := lane at81565
theorem at81568 : job kept 81568 = true := by decide +kernel
theorem tested81568 : Done 81568 81569 := one at81568
theorem at81569 : batch kept 81569 2 = true := by decide +kernel
theorem tested81569 : Done 81569 81571 := lane at81569
theorem at81571 : batch kept 81571 3 = true := by decide +kernel
theorem tested81571 : Done 81571 81574 := lane at81571
theorem at81574 : job kept 81574 = true := by decide +kernel
theorem tested81574 : Done 81574 81575 := one at81574
theorem at81575 : batch kept 81575 2 = true := by decide +kernel
theorem tested81575 : Done 81575 81577 := lane at81575
theorem at81577 : job kept 81577 = true := by decide +kernel
theorem tested81577 : Done 81577 81578 := one at81577
theorem at81578 : batch kept 81578 2 = true := by decide +kernel
theorem tested81578 : Done 81578 81580 := lane at81578
theorem at81580 : job kept 81580 = true := by decide +kernel
theorem tested81580 : Done 81580 81581 := one at81580
theorem at81581 : batch kept 81581 3 = true := by decide +kernel
theorem tested81581 : Done 81581 81584 := lane at81581
theorem at81584 : job kept 81584 = true := by decide +kernel
theorem tested81584 : Done 81584 81585 := one at81584
theorem at81585 : job kept 81585 = true := by decide +kernel
theorem tested81585 : Done 81585 81586 := one at81585
theorem at81586 : job kept 81586 = true := by decide +kernel
theorem tested81586 : Done 81586 81587 := one at81586
theorem at81587 : batch kept 81587 3 = true := by decide +kernel
theorem tested81587 : Done 81587 81590 := lane at81587
theorem at81590 : batch kept 81590 2 = true := by decide +kernel
theorem tested81590 : Done 81590 81592 := lane at81590
theorem at81592 : batch kept 81592 2 = true := by decide +kernel
theorem tested81592 : Done 81592 81594 := lane at81592
theorem at81594 : job kept 81594 = true := by decide +kernel
theorem tested81594 : Done 81594 81595 := one at81594
theorem at81595 : batch kept 81595 3 = true := by decide +kernel
theorem tested81595 : Done 81595 81598 := lane at81595
theorem at81598 : batch kept 81598 2 = true := by decide +kernel
theorem tested81598 : Done 81598 81600 := lane at81598
theorem at81600 : job kept 81600 = true := by decide +kernel
theorem tested81600 : Done 81600 81601 := one at81600
theorem at81601p0 : part 81601 0 = true := by decide +kernel
theorem at81601p1 : part 81601 1 = true := by decide +kernel
theorem at81601p2 : part 81601 2 = true := by decide +kernel
theorem at81601p3 : part 81601 3 = true := by decide +kernel
theorem tested81601 : Done 81601 81602 := one (join at81601p0 at81601p1 at81601p2 at81601p3)
theorem at81602 : batch kept 81602 2 = true := by decide +kernel
theorem tested81602 : Done 81602 81604 := lane at81602
theorem at81604 : job kept 81604 = true := by decide +kernel
theorem tested81604 : Done 81604 81605 := one at81604
theorem at81605 : batch kept 81605 3 = true := by decide +kernel
theorem tested81605 : Done 81605 81608 := lane at81605
theorem at81608 : job kept 81608 = true := by decide +kernel
theorem tested81608 : Done 81608 81609 := one at81608
theorem at81609 : job kept 81609 = true := by decide +kernel
theorem tested81609 : Done 81609 81610 := one at81609
theorem at81610 : batch kept 81610 2 = true := by decide +kernel
theorem tested81610 : Done 81610 81612 := lane at81610
theorem at81612 : batch kept 81612 2 = true := by decide +kernel
theorem tested81612 : Done 81612 81614 := lane at81612
theorem at81614 : batch kept 81614 2 = true := by decide +kernel
theorem tested81614 : Done 81614 81616 := lane at81614
theorem at81616 : job kept 81616 = true := by decide +kernel
theorem tested81616 : Done 81616 81617 := one at81616
theorem at81617 : batch kept 81617 2 = true := by decide +kernel
theorem tested81617 : Done 81617 81619 := lane at81617
theorem at81619 : batch kept 81619 2 = true := by decide +kernel
theorem tested81619 : Done 81619 81621 := lane at81619
theorem at81621 : job kept 81621 = true := by decide +kernel
theorem tested81621 : Done 81621 81622 := one at81621
theorem at81622 : batch kept 81622 2 = true := by decide +kernel
theorem tested81622 : Done 81622 81624 := lane at81622
theorem at81624 : job kept 81624 = true := by decide +kernel
theorem tested81624 : Done 81624 81625 := one at81624
theorem at81625 : job kept 81625 = true := by decide +kernel
theorem tested81625 : Done 81625 81626 := one at81625
theorem at81626 : batch kept 81626 2 = true := by decide +kernel
theorem tested81626 : Done 81626 81628 := lane at81626
theorem at81628 : job kept 81628 = true := by decide +kernel
theorem tested81628 : Done 81628 81629 := one at81628
theorem at81629 : batch kept 81629 3 = true := by decide +kernel
theorem tested81629 : Done 81629 81632 := lane at81629
theorem at81632 : batch kept 81632 2 = true := by decide +kernel
theorem tested81632 : Done 81632 81634 := lane at81632
theorem at81634 : job kept 81634 = true := by decide +kernel
theorem tested81634 : Done 81634 81635 := one at81634
theorem at81635 : job kept 81635 = true := by decide +kernel
theorem tested81635 : Done 81635 81636 := one at81635
theorem at81636 : job kept 81636 = true := by decide +kernel
theorem tested81636 : Done 81636 81637 := one at81636
theorem at81637 : batch kept 81637 3 = true := by decide +kernel
theorem tested81637 : Done 81637 81640 := lane at81637
theorem at81640 : job kept 81640 = true := by decide +kernel
theorem tested81640 : Done 81640 81641 := one at81640
theorem at81641 : batch kept 81641 2 = true := by decide +kernel
theorem tested81641 : Done 81641 81643 := lane at81641
theorem at81643 : batch kept 81643 3 = true := by decide +kernel
theorem tested81643 : Done 81643 81646 := lane at81643
theorem at81646 : job kept 81646 = true := by decide +kernel
theorem tested81646 : Done 81646 81647 := one at81646
theorem at81647 : batch kept 81647 2 = true := by decide +kernel
theorem tested81647 : Done 81647 81649 := lane at81647
theorem at81649p0 : part 81649 0 = true := by decide +kernel
theorem at81649p1 : part 81649 1 = true := by decide +kernel
theorem at81649p2 : part 81649 2 = true := by decide +kernel
theorem at81649p3 : part 81649 3 = true := by decide +kernel
theorem tested81649 : Done 81649 81650 := one (join at81649p0 at81649p1 at81649p2 at81649p3)
theorem at81650 : batch kept 81650 2 = true := by decide +kernel
theorem tested81650 : Done 81650 81652 := lane at81650
theorem at81652 : batch kept 81652 2 = true := by decide +kernel
theorem tested81652 : Done 81652 81654 := lane at81652
theorem at81654 : job kept 81654 = true := by decide +kernel
theorem tested81654 : Done 81654 81655 := one at81654
theorem at81655 : batch kept 81655 2 = true := by decide +kernel
theorem tested81655 : Done 81655 81657 := lane at81655
theorem at81657 : job kept 81657 = true := by decide +kernel
theorem tested81657 : Done 81657 81658 := one at81657
theorem at81658 : batch kept 81658 2 = true := by decide +kernel
theorem tested81658 : Done 81658 81660 := lane at81658
theorem at81660 : job kept 81660 = true := by decide +kernel
theorem tested81660 : Done 81660 81661 := one at81660
theorem at81661 : batch kept 81661 2 = true := by decide +kernel
theorem tested81661 : Done 81661 81663 := lane at81661
theorem at81663 : job kept 81663 = true := by decide +kernel
theorem tested81663 : Done 81663 81664 := one at81663
theorem at81664p0 : part 81664 0 = true := by decide +kernel
theorem at81664p1 : part 81664 1 = true := by decide +kernel
theorem at81664p2 : part 81664 2 = true := by decide +kernel
theorem at81664p3 : part 81664 3 = true := by decide +kernel
theorem tested81664 : Done 81664 81665 := one (join at81664p0 at81664p1 at81664p2 at81664p3)
theorem at81665 : batch kept 81665 3 = true := by decide +kernel
theorem tested81665 : Done 81665 81668 := lane at81665
theorem at81668 : batch kept 81668 2 = true := by decide +kernel
theorem tested81668 : Done 81668 81670 := lane at81668
theorem at81670 : job kept 81670 = true := by decide +kernel
theorem tested81670 : Done 81670 81671 := one at81670
theorem at81671 : batch kept 81671 2 = true := by decide +kernel
theorem tested81671 : Done 81671 81673 := lane at81671
theorem at81673 : job kept 81673 = true := by decide +kernel
theorem tested81673 : Done 81673 81674 := one at81673
theorem at81674 : batch kept 81674 2 = true := by decide +kernel
theorem tested81674 : Done 81674 81676 := lane at81674
theorem at81676 : job kept 81676 = true := by decide +kernel
theorem tested81676 : Done 81676 81677 := one at81676
theorem at81677 : batch kept 81677 3 = true := by decide +kernel
theorem tested81677 : Done 81677 81680 := lane at81677
theorem at81680 : job kept 81680 = true := by decide +kernel
theorem tested81680 : Done 81680 81681 := one at81680
theorem at81681 : job kept 81681 = true := by decide +kernel
theorem tested81681 : Done 81681 81682 := one at81681
theorem at81682 : batch kept 81682 2 = true := by decide +kernel
theorem tested81682 : Done 81682 81684 := lane at81682
theorem at81684 : job kept 81684 = true := by decide +kernel
theorem tested81684 : Done 81684 81685 := one at81684
theorem at81685 : batch kept 81685 3 = true := by decide +kernel
theorem tested81685 : Done 81685 81688 := lane at81685
theorem at81688 : job kept 81688 = true := by decide +kernel
theorem tested81688 : Done 81688 81689 := one at81688
theorem at81689 : job kept 81689 = true := by decide +kernel
theorem tested81689 : Done 81689 81690 := one at81689
theorem at81690 : job kept 81690 = true := by decide +kernel
theorem tested81690 : Done 81690 81691 := one at81690
theorem at81691 : batch kept 81691 2 = true := by decide +kernel
theorem tested81691 : Done 81691 81693 := lane at81691
theorem at81693 : job kept 81693 = true := by decide +kernel
theorem tested81693 : Done 81693 81694 := one at81693
theorem at81694 : job kept 81694 = true := by decide +kernel
theorem tested81694 : Done 81694 81695 := one at81694
theorem at81695 : job kept 81695 = true := by decide +kernel
theorem tested81695 : Done 81695 81696 := one at81695
theorem at81696 : job kept 81696 = true := by decide +kernel
theorem tested81696 : Done 81696 81697 := one at81696
theorem at81697 : job kept 81697 = true := by decide +kernel
theorem tested81697 : Done 81697 81698 := one at81697
theorem at81698 : batch kept 81698 2 = true := by decide +kernel
theorem tested81698 : Done 81698 81700 := lane at81698
theorem at81700 : job kept 81700 = true := by decide +kernel
theorem tested81700 : Done 81700 81701 := one at81700
theorem at81701 : batch kept 81701 4 = true := by decide +kernel
theorem tested81701 : Done 81701 81705 := lane at81701
theorem at81705 : job kept 81705 = true := by decide +kernel
theorem tested81705 : Done 81705 81706 := one at81705
theorem at81706 : job kept 81706 = true := by decide +kernel
theorem tested81706 : Done 81706 81707 := one at81706
theorem at81707 : batch kept 81707 3 = true := by decide +kernel
theorem tested81707 : Done 81707 81710 := lane at81707
theorem at81710 : batch kept 81710 2 = true := by decide +kernel
theorem tested81710 : Done 81710 81712 := lane at81710
theorem at81712 : job kept 81712 = true := by decide +kernel
theorem tested81712 : Done 81712 81713 := one at81712

theorem page81279 : Done 81279 81713 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested81279 tested81280) (pair tested81281 tested81284)) (pair (pair tested81286 tested81287) (pair tested81289 tested81290))) (pair (pair (pair tested81292 tested81293) (pair tested81295 tested81297)) (pair (pair tested81298 tested81300) (pair tested81301 tested81304)))) (pair (pair (pair (pair tested81305 tested81306) (pair tested81307 tested81310)) (pair (pair tested81312 tested81313) (pair tested81314 tested81316))) (pair (pair (pair tested81317 tested81320) (pair tested81321 tested81322)) (pair (pair tested81324 tested81325) (pair tested81328 (pair tested81329 tested81331)))))) (pair (pair (pair (pair (pair tested81334 tested81335) (pair tested81337 tested81338)) (pair (pair tested81340 tested81341) (pair tested81344 tested81345))) (pair (pair (pair tested81346 tested81347) (pair tested81349 tested81351)) (pair (pair tested81353 tested81355) (pair tested81357 tested81360)))) (pair (pair (pair (pair tested81361 tested81362) (pair tested81364 tested81365)) (pair (pair tested81367 tested81369) (pair tested81370 tested81371))) (pair (pair (pair tested81375 tested81376) (pair tested81377 tested81379)) (pair (pair tested81381 tested81384) (pair tested81385 (pair tested81386 tested81388))))))) (pair (pair (pair (pair (pair (pair tested81389 tested81391) (pair tested81393 tested81394)) (pair (pair tested81395 tested81397) (pair tested81400 tested81401))) (pair (pair (pair tested81403 tested81406) (pair tested81408 tested81409)) (pair (pair tested81410 tested81412) (pair tested81413 tested81416)))) (pair (pair (pair (pair tested81418 tested81420) (pair tested81421 tested81424)) (pair (pair tested81425 tested81426) (pair tested81427 tested81430))) (pair (pair (pair tested81431 tested81433) (pair tested81434 tested81436)) (pair (pair tested81437 tested81439) (pair tested81440 (pair tested81441 tested81442)))))) (pair (pair (pair (pair (pair tested81444 tested81445) (pair tested81448 tested81449)) (pair (pair tested81451 tested81453) (pair tested81454 tested81455))) (pair (pair (pair tested81456 tested81457) (pair tested81458 tested81460)) (pair (pair tested81461 tested81465) (pair tested81466 tested81467)))) (pair (pair (pair (pair tested81469 tested81472) (pair tested81473 tested81474)) (pair (pair tested81475 tested81478) (pair tested81480 tested81481))) (pair (pair (pair tested81482 tested81484) (pair tested81485 tested81487)) (pair (pair tested81489 tested81490) (pair tested81492 (pair tested81494 tested81496)))))))) (pair (pair (pair (pair (pair (pair (pair tested81497 tested81500) (pair tested81502 tested81504)) (pair (pair tested81505 tested81506) (pair tested81508 tested81510))) (pair (pair (pair tested81511 tested81513) (pair tested81514 tested81515)) (pair (pair tested81516 tested81517) (pair tested81520 tested81521)))) (pair (pair (pair (pair tested81523 tested81525) (pair tested81526 tested81528)) (pair (pair tested81529 tested81530) (pair tested81532 tested81534))) (pair (pair (pair tested81535 tested81537) (pair tested81538 tested81540)) (pair (pair tested81541 tested81544) (pair tested81545 (pair tested81546 tested81549)))))) (pair (pair (pair (pair (pair tested81550 tested81552) (pair tested81553 tested81554)) (pair (pair tested81556 tested81557) (pair tested81559 tested81561))) (pair (pair (pair tested81562 tested81564) (pair tested81565 tested81568)) (pair (pair tested81569 tested81571) (pair tested81574 tested81575)))) (pair (pair (pair (pair tested81577 tested81578) (pair tested81580 tested81581)) (pair (pair tested81584 tested81585) (pair tested81586 tested81587))) (pair (pair (pair tested81590 tested81592) (pair tested81594 tested81595)) (pair (pair tested81598 tested81600) (pair tested81601 (pair tested81602 tested81604))))))) (pair (pair (pair (pair (pair (pair tested81605 tested81608) (pair tested81609 tested81610)) (pair (pair tested81612 tested81614) (pair tested81616 tested81617))) (pair (pair (pair tested81619 tested81621) (pair tested81622 tested81624)) (pair (pair tested81625 tested81626) (pair tested81628 tested81629)))) (pair (pair (pair (pair tested81632 tested81634) (pair tested81635 tested81636)) (pair (pair tested81637 tested81640) (pair tested81641 tested81643))) (pair (pair (pair tested81646 tested81647) (pair tested81649 tested81650)) (pair (pair tested81652 tested81654) (pair tested81655 (pair tested81657 tested81658)))))) (pair (pair (pair (pair (pair tested81660 tested81661) (pair tested81663 tested81664)) (pair (pair tested81665 tested81668) (pair tested81670 tested81671))) (pair (pair (pair tested81673 tested81674) (pair tested81676 tested81677)) (pair (pair tested81680 tested81681) (pair tested81682 (pair tested81684 tested81685))))) (pair (pair (pair (pair tested81688 tested81689) (pair tested81690 tested81691)) (pair (pair tested81693 tested81694) (pair tested81695 tested81696))) (pair (pair (pair tested81697 tested81698) (pair tested81700 tested81701)) (pair (pair tested81705 tested81706) (pair tested81707 (pair tested81710 tested81712)))))))))

end A366724.Junco
#print axioms A366724.Junco.page81279
