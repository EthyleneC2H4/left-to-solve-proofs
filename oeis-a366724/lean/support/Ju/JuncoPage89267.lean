import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at89267 : batch kept 89267 4 = true := by decide +kernel
theorem tested89267 : Done 89267 89271 := lane at89267
theorem at89271 : job kept 89271 = true := by decide +kernel
theorem tested89271 : Done 89271 89272 := one at89271
theorem at89272 : job kept 89272 = true := by decide +kernel
theorem tested89272 : Done 89272 89273 := one at89272
theorem at89273 : batch kept 89273 4 = true := by decide +kernel
theorem tested89273 : Done 89273 89277 := lane at89273
theorem at89277 : batch kept 89277 3 = true := by decide +kernel
theorem tested89277 : Done 89277 89280 := lane at89277
theorem at89280 : job kept 89280 = true := by decide +kernel
theorem tested89280 : Done 89280 89281 := one at89280
theorem at89281 : job kept 89281 = true := by decide +kernel
theorem tested89281 : Done 89281 89282 := one at89281
theorem at89282 : batch kept 89282 2 = true := by decide +kernel
theorem tested89282 : Done 89282 89284 := lane at89282
theorem at89284 : job kept 89284 = true := by decide +kernel
theorem tested89284 : Done 89284 89285 := one at89284
theorem at89285 : batch kept 89285 2 = true := by decide +kernel
theorem tested89285 : Done 89285 89287 := lane at89285
theorem at89287 : batch kept 89287 2 = true := by decide +kernel
theorem tested89287 : Done 89287 89289 := lane at89287
theorem at89289 : job kept 89289 = true := by decide +kernel
theorem tested89289 : Done 89289 89290 := one at89289
theorem at89290 : batch kept 89290 3 = true := by decide +kernel
theorem tested89290 : Done 89290 89293 := lane at89290
theorem at89293 : batch kept 89293 3 = true := by decide +kernel
theorem tested89293 : Done 89293 89296 := lane at89293
theorem at89296 : job kept 89296 = true := by decide +kernel
theorem tested89296 : Done 89296 89297 := one at89296
theorem at89297 : batch kept 89297 3 = true := by decide +kernel
theorem tested89297 : Done 89297 89300 := lane at89297
theorem at89300 : batch kept 89300 4 = true := by decide +kernel
theorem tested89300 : Done 89300 89304 := lane at89300
theorem at89304 : job kept 89304 = true := by decide +kernel
theorem tested89304 : Done 89304 89305 := one at89304
theorem at89305 : job kept 89305 = true := by decide +kernel
theorem tested89305 : Done 89305 89306 := one at89305
theorem at89306 : batch kept 89306 2 = true := by decide +kernel
theorem tested89306 : Done 89306 89308 := lane at89306
theorem at89308 : batch kept 89308 2 = true := by decide +kernel
theorem tested89308 : Done 89308 89310 := lane at89308
theorem at89310 : batch kept 89310 3 = true := by decide +kernel
theorem tested89310 : Done 89310 89313 := lane at89310
theorem at89313 : job kept 89313 = true := by decide +kernel
theorem tested89313 : Done 89313 89314 := one at89313
theorem at89314 : job kept 89314 = true := by decide +kernel
theorem tested89314 : Done 89314 89315 := one at89314
theorem at89315 : batch kept 89315 4 = true := by decide +kernel
theorem tested89315 : Done 89315 89319 := lane at89315
theorem at89319 : job kept 89319 = true := by decide +kernel
theorem tested89319 : Done 89319 89320 := one at89319
theorem at89320 : job kept 89320 = true := by decide +kernel
theorem tested89320 : Done 89320 89321 := one at89320
theorem at89321 : batch kept 89321 3 = true := by decide +kernel
theorem tested89321 : Done 89321 89324 := lane at89321
theorem at89324 : batch kept 89324 2 = true := by decide +kernel
theorem tested89324 : Done 89324 89326 := lane at89324
theorem at89326 : job kept 89326 = true := by decide +kernel
theorem tested89326 : Done 89326 89327 := one at89326
theorem at89327 : batch kept 89327 2 = true := by decide +kernel
theorem tested89327 : Done 89327 89329 := lane at89327
theorem at89329p0 : part 89329 0 = true := by decide +kernel
theorem at89329p1 : part 89329 1 = true := by decide +kernel
theorem at89329p2 : part 89329 2 = true := by decide +kernel
theorem at89329p3 : part 89329 3 = true := by decide +kernel
theorem tested89329 : Done 89329 89330 := one (join at89329p0 at89329p1 at89329p2 at89329p3)
theorem at89330 : batch kept 89330 4 = true := by decide +kernel
theorem tested89330 : Done 89330 89334 := lane at89330
theorem at89334 : batch kept 89334 2 = true := by decide +kernel
theorem tested89334 : Done 89334 89336 := lane at89334
theorem at89336 : batch kept 89336 2 = true := by decide +kernel
theorem tested89336 : Done 89336 89338 := lane at89336
theorem at89338 : batch kept 89338 2 = true := by decide +kernel
theorem tested89338 : Done 89338 89340 := lane at89338
theorem at89340 : job kept 89340 = true := by decide +kernel
theorem tested89340 : Done 89340 89341 := one at89340
theorem at89341 : batch kept 89341 3 = true := by decide +kernel
theorem tested89341 : Done 89341 89344 := lane at89341
theorem at89344 : job kept 89344 = true := by decide +kernel
theorem tested89344 : Done 89344 89345 := one at89344
theorem at89345 : batch kept 89345 4 = true := by decide +kernel
theorem tested89345 : Done 89345 89349 := lane at89345
theorem at89349 : job kept 89349 = true := by decide +kernel
theorem tested89349 : Done 89349 89350 := one at89349
theorem at89350 : batch kept 89350 2 = true := by decide +kernel
theorem tested89350 : Done 89350 89352 := lane at89350
theorem at89352 : job kept 89352 = true := by decide +kernel
theorem tested89352 : Done 89352 89353 := one at89352
theorem at89353 : batch kept 89353 2 = true := by decide +kernel
theorem tested89353 : Done 89353 89355 := lane at89353
theorem at89355 : job kept 89355 = true := by decide +kernel
theorem tested89355 : Done 89355 89356 := one at89355
theorem at89356 : job kept 89356 = true := by decide +kernel
theorem tested89356 : Done 89356 89357 := one at89356
theorem at89357 : batch kept 89357 4 = true := by decide +kernel
theorem tested89357 : Done 89357 89361 := lane at89357
theorem at89361 : job kept 89361 = true := by decide +kernel
theorem tested89361 : Done 89361 89362 := one at89361
theorem at89362 : batch kept 89362 2 = true := by decide +kernel
theorem tested89362 : Done 89362 89364 := lane at89362
theorem at89364 : job kept 89364 = true := by decide +kernel
theorem tested89364 : Done 89364 89365 := one at89364
theorem at89365 : batch kept 89365 3 = true := by decide +kernel
theorem tested89365 : Done 89365 89368 := lane at89365
theorem at89368 : job kept 89368 = true := by decide +kernel
theorem tested89368 : Done 89368 89369 := one at89368
theorem at89369 : batch kept 89369 2 = true := by decide +kernel
theorem tested89369 : Done 89369 89371 := lane at89369
theorem at89371 : batch kept 89371 3 = true := by decide +kernel
theorem tested89371 : Done 89371 89374 := lane at89371
theorem at89374 : batch kept 89374 2 = true := by decide +kernel
theorem tested89374 : Done 89374 89376 := lane at89374
theorem at89376 : job kept 89376 = true := by decide +kernel
theorem tested89376 : Done 89376 89377 := one at89376
theorem at89377 : job kept 89377 = true := by decide +kernel
theorem tested89377 : Done 89377 89378 := one at89377
theorem at89378 : batch kept 89378 2 = true := by decide +kernel
theorem tested89378 : Done 89378 89380 := lane at89378
theorem at89380 : batch kept 89380 2 = true := by decide +kernel
theorem tested89380 : Done 89380 89382 := lane at89380
theorem at89382 : batch kept 89382 3 = true := by decide +kernel
theorem tested89382 : Done 89382 89385 := lane at89382
theorem at89385 : job kept 89385 = true := by decide +kernel
theorem tested89385 : Done 89385 89386 := one at89385
theorem at89386 : batch kept 89386 3 = true := by decide +kernel
theorem tested89386 : Done 89386 89389 := lane at89386
theorem at89389 : batch kept 89389 3 = true := by decide +kernel
theorem tested89389 : Done 89389 89392 := lane at89389
theorem at89392 : batch kept 89392 2 = true := by decide +kernel
theorem tested89392 : Done 89392 89394 := lane at89392
theorem at89394 : batch kept 89394 2 = true := by decide +kernel
theorem tested89394 : Done 89394 89396 := lane at89394
theorem at89396 : batch kept 89396 2 = true := by decide +kernel
theorem tested89396 : Done 89396 89398 := lane at89396
theorem at89398 : batch kept 89398 2 = true := by decide +kernel
theorem tested89398 : Done 89398 89400 := lane at89398
theorem at89400 : job kept 89400 = true := by decide +kernel
theorem tested89400 : Done 89400 89401 := one at89400
theorem at89401 : job kept 89401 = true := by decide +kernel
theorem tested89401 : Done 89401 89402 := one at89401
theorem at89402 : batch kept 89402 2 = true := by decide +kernel
theorem tested89402 : Done 89402 89404 := lane at89402
theorem at89404 : job kept 89404 = true := by decide +kernel
theorem tested89404 : Done 89404 89405 := one at89404
theorem at89405 : batch kept 89405 4 = true := by decide +kernel
theorem tested89405 : Done 89405 89409 := lane at89405
theorem at89409 : job kept 89409 = true := by decide +kernel
theorem tested89409 : Done 89409 89410 := one at89409
theorem at89410 : batch kept 89410 2 = true := by decide +kernel
theorem tested89410 : Done 89410 89412 := lane at89410
theorem at89412 : batch kept 89412 2 = true := by decide +kernel
theorem tested89412 : Done 89412 89414 := lane at89412
theorem at89414 : batch kept 89414 2 = true := by decide +kernel
theorem tested89414 : Done 89414 89416 := lane at89414
theorem at89416 : job kept 89416 = true := by decide +kernel
theorem tested89416 : Done 89416 89417 := one at89416
theorem at89417 : batch kept 89417 3 = true := by decide +kernel
theorem tested89417 : Done 89417 89420 := lane at89417
theorem at89420 : batch kept 89420 4 = true := by decide +kernel
theorem tested89420 : Done 89420 89424 := lane at89420
theorem at89424 : job kept 89424 = true := by decide +kernel
theorem tested89424 : Done 89424 89425 := one at89424
theorem at89425 : job kept 89425 = true := by decide +kernel
theorem tested89425 : Done 89425 89426 := one at89425
theorem at89426 : batch kept 89426 3 = true := by decide +kernel
theorem tested89426 : Done 89426 89429 := lane at89426
theorem at89429 : batch kept 89429 3 = true := by decide +kernel
theorem tested89429 : Done 89429 89432 := lane at89429
theorem at89432 : batch kept 89432 2 = true := by decide +kernel
theorem tested89432 : Done 89432 89434 := lane at89432
theorem at89434 : job kept 89434 = true := by decide +kernel
theorem tested89434 : Done 89434 89435 := one at89434
theorem at89435 : batch kept 89435 4 = true := by decide +kernel
theorem tested89435 : Done 89435 89439 := lane at89435
theorem at89439 : job kept 89439 = true := by decide +kernel
theorem tested89439 : Done 89439 89440 := one at89439
theorem at89440 : job kept 89440 = true := by decide +kernel
theorem tested89440 : Done 89440 89441 := one at89440
theorem at89441 : batch kept 89441 4 = true := by decide +kernel
theorem tested89441 : Done 89441 89445 := lane at89441
theorem at89445 : batch kept 89445 3 = true := by decide +kernel
theorem tested89445 : Done 89445 89448 := lane at89445
theorem at89448 : job kept 89448 = true := by decide +kernel
theorem tested89448 : Done 89448 89449 := one at89448
theorem at89449 : job kept 89449 = true := by decide +kernel
theorem tested89449 : Done 89449 89450 := one at89449
theorem at89450 : batch kept 89450 2 = true := by decide +kernel
theorem tested89450 : Done 89450 89452 := lane at89450
theorem at89452 : batch kept 89452 2 = true := by decide +kernel
theorem tested89452 : Done 89452 89454 := lane at89452
theorem at89454 : job kept 89454 = true := by decide +kernel
theorem tested89454 : Done 89454 89455 := one at89454
theorem at89455 : batch kept 89455 2 = true := by decide +kernel
theorem tested89455 : Done 89455 89457 := lane at89455
theorem at89457 : batch kept 89457 3 = true := by decide +kernel
theorem tested89457 : Done 89457 89460 := lane at89457
theorem at89460 : job kept 89460 = true := by decide +kernel
theorem tested89460 : Done 89460 89461 := one at89460
theorem at89461 : batch kept 89461 3 = true := by decide +kernel
theorem tested89461 : Done 89461 89464 := lane at89461
theorem at89464 : job kept 89464 = true := by decide +kernel
theorem tested89464 : Done 89464 89465 := one at89464
theorem at89465 : batch kept 89465 2 = true := by decide +kernel
theorem tested89465 : Done 89465 89467 := lane at89465
theorem at89467 : batch kept 89467 3 = true := by decide +kernel
theorem tested89467 : Done 89467 89470 := lane at89467
theorem at89470 : batch kept 89470 3 = true := by decide +kernel
theorem tested89470 : Done 89470 89473 := lane at89470
theorem at89473 : job kept 89473 = true := by decide +kernel
theorem tested89473 : Done 89473 89474 := one at89473
theorem at89474 : batch kept 89474 2 = true := by decide +kernel
theorem tested89474 : Done 89474 89476 := lane at89474
theorem at89476 : job kept 89476 = true := by decide +kernel
theorem tested89476 : Done 89476 89477 := one at89476
theorem at89477 : batch kept 89477 4 = true := by decide +kernel
theorem tested89477 : Done 89477 89481 := lane at89477
theorem at89481 : job kept 89481 = true := by decide +kernel
theorem tested89481 : Done 89481 89482 := one at89481
theorem at89482 : batch kept 89482 2 = true := by decide +kernel
theorem tested89482 : Done 89482 89484 := lane at89482
theorem at89484 : batch kept 89484 2 = true := by decide +kernel
theorem tested89484 : Done 89484 89486 := lane at89484
theorem at89486 : batch kept 89486 3 = true := by decide +kernel
theorem tested89486 : Done 89486 89489 := lane at89486
theorem at89489 : batch kept 89489 2 = true := by decide +kernel
theorem tested89489 : Done 89489 89491 := lane at89489
theorem at89491 : batch kept 89491 3 = true := by decide +kernel
theorem tested89491 : Done 89491 89494 := lane at89491
theorem at89494 : job kept 89494 = true := by decide +kernel
theorem tested89494 : Done 89494 89495 := one at89494
theorem at89495 : batch kept 89495 2 = true := by decide +kernel
theorem tested89495 : Done 89495 89497 := lane at89495
theorem at89497 : job kept 89497 = true := by decide +kernel
theorem tested89497 : Done 89497 89498 := one at89497
theorem at89498 : batch kept 89498 2 = true := by decide +kernel
theorem tested89498 : Done 89498 89500 := lane at89498
theorem at89500 : batch kept 89500 2 = true := by decide +kernel
theorem tested89500 : Done 89500 89502 := lane at89500
theorem at89502 : batch kept 89502 3 = true := by decide +kernel
theorem tested89502 : Done 89502 89505 := lane at89502
theorem at89505 : job kept 89505 = true := by decide +kernel
theorem tested89505 : Done 89505 89506 := one at89505
theorem at89506 : batch kept 89506 2 = true := by decide +kernel
theorem tested89506 : Done 89506 89508 := lane at89506
theorem at89508 : batch kept 89508 3 = true := by decide +kernel
theorem tested89508 : Done 89508 89511 := lane at89508
theorem at89511 : batch kept 89511 2 = true := by decide +kernel
theorem tested89511 : Done 89511 89513 := lane at89511
theorem at89513 : batch kept 89513 3 = true := by decide +kernel
theorem tested89513 : Done 89513 89516 := lane at89513
theorem at89516 : batch kept 89516 4 = true := by decide +kernel
theorem tested89516 : Done 89516 89520 := lane at89516
theorem at89520 : job kept 89520 = true := by decide +kernel
theorem tested89520 : Done 89520 89521 := one at89520
theorem at89521 : job kept 89521 = true := by decide +kernel
theorem tested89521 : Done 89521 89522 := one at89521
theorem at89522 : batch kept 89522 2 = true := by decide +kernel
theorem tested89522 : Done 89522 89524 := lane at89522
theorem at89524 : job kept 89524 = true := by decide +kernel
theorem tested89524 : Done 89524 89525 := one at89524
theorem at89525 : batch kept 89525 4 = true := by decide +kernel
theorem tested89525 : Done 89525 89529 := lane at89525
theorem at89529 : job kept 89529 = true := by decide +kernel
theorem tested89529 : Done 89529 89530 := one at89529
theorem at89530 : batch kept 89530 2 = true := by decide +kernel
theorem tested89530 : Done 89530 89532 := lane at89530
theorem at89532 : batch kept 89532 4 = true := by decide +kernel
theorem tested89532 : Done 89532 89536 := lane at89532
theorem at89536 : job kept 89536 = true := by decide +kernel
theorem tested89536 : Done 89536 89537 := one at89536
theorem at89537 : batch kept 89537 2 = true := by decide +kernel
theorem tested89537 : Done 89537 89539 := lane at89537
theorem at89539 : batch kept 89539 3 = true := by decide +kernel
theorem tested89539 : Done 89539 89542 := lane at89539
theorem at89542 : batch kept 89542 3 = true := by decide +kernel
theorem tested89542 : Done 89542 89545 := lane at89542
theorem at89545 : job kept 89545 = true := by decide +kernel
theorem tested89545 : Done 89545 89546 := one at89545
theorem at89546 : batch kept 89546 4 = true := by decide +kernel
theorem tested89546 : Done 89546 89550 := lane at89546
theorem at89550 : batch kept 89550 3 = true := by decide +kernel
theorem tested89550 : Done 89550 89553 := lane at89550
theorem at89553 : job kept 89553 = true := by decide +kernel
theorem tested89553 : Done 89553 89554 := one at89553
theorem at89554 : batch kept 89554 2 = true := by decide +kernel
theorem tested89554 : Done 89554 89556 := lane at89554
theorem at89556 : job kept 89556 = true := by decide +kernel
theorem tested89556 : Done 89556 89557 := one at89556
theorem at89557 : batch kept 89557 3 = true := by decide +kernel
theorem tested89557 : Done 89557 89560 := lane at89557
theorem at89560 : job kept 89560 = true := by decide +kernel
theorem tested89560 : Done 89560 89561 := one at89560
theorem at89561 : batch kept 89561 4 = true := by decide +kernel
theorem tested89561 : Done 89561 89565 := lane at89561
theorem at89565 : job kept 89565 = true := by decide +kernel
theorem tested89565 : Done 89565 89566 := one at89565
theorem at89566 : job kept 89566 = true := by decide +kernel
theorem tested89566 : Done 89566 89567 := one at89566
theorem at89567 : batch kept 89567 2 = true := by decide +kernel
theorem tested89567 : Done 89567 89569 := lane at89567
theorem at89569 : job kept 89569 = true := by decide +kernel
theorem tested89569 : Done 89569 89570 := one at89569
theorem at89570 : batch kept 89570 3 = true := by decide +kernel
theorem tested89570 : Done 89570 89573 := lane at89570
theorem at89573 : batch kept 89573 2 = true := by decide +kernel
theorem tested89573 : Done 89573 89575 := lane at89573
theorem at89575 : batch kept 89575 3 = true := by decide +kernel
theorem tested89575 : Done 89575 89578 := lane at89575
theorem at89578 : batch kept 89578 2 = true := by decide +kernel
theorem tested89578 : Done 89578 89580 := lane at89578
theorem at89580 : job kept 89580 = true := by decide +kernel
theorem tested89580 : Done 89580 89581 := one at89580
theorem at89581 : batch kept 89581 3 = true := by decide +kernel
theorem tested89581 : Done 89581 89584 := lane at89581
theorem at89584 : job kept 89584 = true := by decide +kernel
theorem tested89584 : Done 89584 89585 := one at89584
theorem at89585 : batch kept 89585 3 = true := by decide +kernel
theorem tested89585 : Done 89585 89588 := lane at89585
theorem at89588 : batch kept 89588 4 = true := by decide +kernel
theorem tested89588 : Done 89588 89592 := lane at89588
theorem at89592 : job kept 89592 = true := by decide +kernel
theorem tested89592 : Done 89592 89593 := one at89592
theorem at89593 : batch kept 89593 2 = true := by decide +kernel
theorem tested89593 : Done 89593 89595 := lane at89593
theorem at89595 : job kept 89595 = true := by decide +kernel
theorem tested89595 : Done 89595 89596 := one at89595
theorem at89596 : job kept 89596 = true := by decide +kernel
theorem tested89596 : Done 89596 89597 := one at89596
theorem at89597 : batch kept 89597 4 = true := by decide +kernel
theorem tested89597 : Done 89597 89601 := lane at89597
theorem at89601 : job kept 89601 = true := by decide +kernel
theorem tested89601 : Done 89601 89602 := one at89601
theorem at89602 : batch kept 89602 2 = true := by decide +kernel
theorem tested89602 : Done 89602 89604 := lane at89602
theorem at89604 : batch kept 89604 2 = true := by decide +kernel
theorem tested89604 : Done 89604 89606 := lane at89604
theorem at89606 : batch kept 89606 2 = true := by decide +kernel
theorem tested89606 : Done 89606 89608 := lane at89606
theorem at89608 : job kept 89608 = true := by decide +kernel
theorem tested89608 : Done 89608 89609 := one at89608
theorem at89609 : batch kept 89609 2 = true := by decide +kernel
theorem tested89609 : Done 89609 89611 := lane at89609
theorem at89611 : batch kept 89611 3 = true := by decide +kernel
theorem tested89611 : Done 89611 89614 := lane at89611
theorem at89614 : batch kept 89614 2 = true := by decide +kernel
theorem tested89614 : Done 89614 89616 := lane at89614
theorem at89616 : job kept 89616 = true := by decide +kernel
theorem tested89616 : Done 89616 89617 := one at89616
theorem at89617 : batch kept 89617 2 = true := by decide +kernel
theorem tested89617 : Done 89617 89619 := lane at89617
theorem at89619 : job kept 89619 = true := by decide +kernel
theorem tested89619 : Done 89619 89620 := one at89619
theorem at89620 : job kept 89620 = true := by decide +kernel
theorem tested89620 : Done 89620 89621 := one at89620
theorem at89621 : batch kept 89621 4 = true := by decide +kernel
theorem tested89621 : Done 89621 89625 := lane at89621
theorem at89625 : job kept 89625 = true := by decide +kernel
theorem tested89625 : Done 89625 89626 := one at89625
theorem at89626 : batch kept 89626 2 = true := by decide +kernel
theorem tested89626 : Done 89626 89628 := lane at89626
theorem at89628 : batch kept 89628 2 = true := by decide +kernel
theorem tested89628 : Done 89628 89630 := lane at89628
theorem at89630 : batch kept 89630 4 = true := by decide +kernel
theorem tested89630 : Done 89630 89634 := lane at89630
theorem at89634 : batch kept 89634 2 = true := by decide +kernel
theorem tested89634 : Done 89634 89636 := lane at89634
theorem at89636 : batch kept 89636 4 = true := by decide +kernel
theorem tested89636 : Done 89636 89640 := lane at89636
theorem at89640 : job kept 89640 = true := by decide +kernel
theorem tested89640 : Done 89640 89641 := one at89640
theorem at89641p0 : part 89641 0 = true := by decide +kernel
theorem at89641p1 : part 89641 1 = true := by decide +kernel
theorem at89641p2 : part 89641 2 = true := by decide +kernel
theorem at89641p3 : part 89641 3 = true := by decide +kernel
theorem tested89641 : Done 89641 89642 := one (join at89641p0 at89641p1 at89641p2 at89641p3)
theorem at89642 : batch kept 89642 2 = true := by decide +kernel
theorem tested89642 : Done 89642 89644 := lane at89642
theorem at89644 : job kept 89644 = true := by decide +kernel
theorem tested89644 : Done 89644 89645 := one at89644
theorem at89645 : batch kept 89645 4 = true := by decide +kernel
theorem tested89645 : Done 89645 89649 := lane at89645
theorem at89649 : job kept 89649 = true := by decide +kernel
theorem tested89649 : Done 89649 89650 := one at89649
theorem at89650 : batch kept 89650 2 = true := by decide +kernel
theorem tested89650 : Done 89650 89652 := lane at89650
theorem at89652 : batch kept 89652 4 = true := by decide +kernel
theorem tested89652 : Done 89652 89656 := lane at89652
theorem at89656 : job kept 89656 = true := by decide +kernel
theorem tested89656 : Done 89656 89657 := one at89656
theorem at89657 : batch kept 89657 4 = true := by decide +kernel
theorem tested89657 : Done 89657 89661 := lane at89657
theorem at89661 : batch kept 89661 3 = true := by decide +kernel
theorem tested89661 : Done 89661 89664 := lane at89661
theorem at89664 : job kept 89664 = true := by decide +kernel
theorem tested89664 : Done 89664 89665 := one at89664
theorem at89665 : job kept 89665 = true := by decide +kernel
theorem tested89665 : Done 89665 89666 := one at89665
theorem at89666 : batch kept 89666 4 = true := by decide +kernel
theorem tested89666 : Done 89666 89670 := lane at89666
theorem at89670 : batch kept 89670 3 = true := by decide +kernel
theorem tested89670 : Done 89670 89673 := lane at89670
theorem at89673 : job kept 89673 = true := by decide +kernel
theorem tested89673 : Done 89673 89674 := one at89673
theorem at89674 : batch kept 89674 2 = true := by decide +kernel
theorem tested89674 : Done 89674 89676 := lane at89674
theorem at89676 : job kept 89676 = true := by decide +kernel
theorem tested89676 : Done 89676 89677 := one at89676
theorem at89677 : batch kept 89677 3 = true := by decide +kernel
theorem tested89677 : Done 89677 89680 := lane at89677
theorem at89680 : job kept 89680 = true := by decide +kernel
theorem tested89680 : Done 89680 89681 := one at89680
theorem at89681 : batch kept 89681 4 = true := by decide +kernel
theorem tested89681 : Done 89681 89685 := lane at89681
theorem at89685 : job kept 89685 = true := by decide +kernel
theorem tested89685 : Done 89685 89686 := one at89685
theorem at89686 : job kept 89686 = true := by decide +kernel
theorem tested89686 : Done 89686 89687 := one at89686
theorem at89687 : batch kept 89687 2 = true := by decide +kernel
theorem tested89687 : Done 89687 89689 := lane at89687
theorem at89689 : job kept 89689 = true := by decide +kernel
theorem tested89689 : Done 89689 89690 := one at89689
theorem at89690 : batch kept 89690 2 = true := by decide +kernel
theorem tested89690 : Done 89690 89692 := lane at89690
theorem at89692 : batch kept 89692 2 = true := by decide +kernel
theorem tested89692 : Done 89692 89694 := lane at89692
theorem at89694 : batch kept 89694 3 = true := by decide +kernel
theorem tested89694 : Done 89694 89697 := lane at89694
theorem at89697 : batch kept 89697 2 = true := by decide +kernel
theorem tested89697 : Done 89697 89699 := lane at89697
theorem at89699 : job kept 89699 = true := by decide +kernel
theorem tested89699 : Done 89699 89700 := one at89699
theorem at89700 : job kept 89700 = true := by decide +kernel
theorem tested89700 : Done 89700 89701 := one at89700
theorem at89701 : batch kept 89701 3 = true := by decide +kernel
theorem tested89701 : Done 89701 89704 := lane at89701
theorem at89704 : job kept 89704 = true := by decide +kernel
theorem tested89704 : Done 89704 89705 := one at89704
theorem at89705 : batch kept 89705 2 = true := by decide +kernel
theorem tested89705 : Done 89705 89707 := lane at89705
theorem at89707 : batch kept 89707 3 = true := by decide +kernel
theorem tested89707 : Done 89707 89710 := lane at89707
theorem at89710 : batch kept 89710 3 = true := by decide +kernel
theorem tested89710 : Done 89710 89713 := lane at89710
theorem at89713 : job kept 89713 = true := by decide +kernel
theorem tested89713 : Done 89713 89714 := one at89713
theorem at89714 : batch kept 89714 2 = true := by decide +kernel
theorem tested89714 : Done 89714 89716 := lane at89714
theorem at89716 : job kept 89716 = true := by decide +kernel
theorem tested89716 : Done 89716 89717 := one at89716
theorem at89717 : batch kept 89717 4 = true := by decide +kernel
theorem tested89717 : Done 89717 89721 := lane at89717
theorem at89721 : job kept 89721 = true := by decide +kernel
theorem tested89721 : Done 89721 89722 := one at89721
theorem at89722 : batch kept 89722 3 = true := by decide +kernel
theorem tested89722 : Done 89722 89725 := lane at89722
theorem at89725 : batch kept 89725 3 = true := by decide +kernel
theorem tested89725 : Done 89725 89728 := lane at89725
theorem at89728 : job kept 89728 = true := by decide +kernel
theorem tested89728 : Done 89728 89729 := one at89728
theorem at89729 : batch kept 89729 3 = true := by decide +kernel
theorem tested89729 : Done 89729 89732 := lane at89729
theorem at89732 : batch kept 89732 2 = true := by decide +kernel
theorem tested89732 : Done 89732 89734 := lane at89732
theorem at89734 : job kept 89734 = true := by decide +kernel
theorem tested89734 : Done 89734 89735 := one at89734
theorem at89735 : batch kept 89735 2 = true := by decide +kernel
theorem tested89735 : Done 89735 89737 := lane at89735
theorem at89737 : batch kept 89737 2 = true := by decide +kernel
theorem tested89737 : Done 89737 89739 := lane at89737
theorem at89739 : job kept 89739 = true := by decide +kernel
theorem tested89739 : Done 89739 89740 := one at89739
theorem at89740 : batch kept 89740 2 = true := by decide +kernel
theorem tested89740 : Done 89740 89742 := lane at89740
theorem at89742 : batch kept 89742 3 = true := by decide +kernel
theorem tested89742 : Done 89742 89745 := lane at89742
theorem at89745 : job kept 89745 = true := by decide +kernel
theorem tested89745 : Done 89745 89746 := one at89745
theorem at89746 : job kept 89746 = true := by decide +kernel
theorem tested89746 : Done 89746 89747 := one at89746

theorem page89267 : Done 89267 89747 :=
  (pair (pair (pair (pair (pair (pair (pair tested89267 (pair tested89271 tested89272)) (pair (pair tested89273 tested89277) (pair tested89280 tested89281))) (pair (pair tested89282 (pair tested89284 tested89285)) (pair (pair tested89287 tested89289) (pair tested89290 tested89293)))) (pair (pair (pair tested89296 (pair tested89297 tested89300)) (pair (pair tested89304 tested89305) (pair tested89306 tested89308))) (pair (pair (pair tested89310 tested89313) (pair tested89314 tested89315)) (pair (pair tested89319 tested89320) (pair tested89321 tested89324))))) (pair (pair (pair (pair tested89326 (pair tested89327 tested89329)) (pair (pair tested89330 tested89334) (pair tested89336 tested89338))) (pair (pair (pair tested89340 tested89341) (pair tested89344 tested89345)) (pair (pair tested89349 tested89350) (pair tested89352 tested89353)))) (pair (pair (pair tested89355 (pair tested89356 tested89357)) (pair (pair tested89361 tested89362) (pair tested89364 tested89365))) (pair (pair (pair tested89368 tested89369) (pair tested89371 tested89374)) (pair (pair tested89376 tested89377) (pair tested89378 tested89380)))))) (pair (pair (pair (pair (pair tested89382 (pair tested89385 tested89386)) (pair (pair tested89389 tested89392) (pair tested89394 tested89396))) (pair (pair tested89398 (pair tested89400 tested89401)) (pair (pair tested89402 tested89404) (pair tested89405 tested89409)))) (pair (pair (pair tested89410 (pair tested89412 tested89414)) (pair (pair tested89416 tested89417) (pair tested89420 tested89424))) (pair (pair (pair tested89425 tested89426) (pair tested89429 tested89432)) (pair (pair tested89434 tested89435) (pair tested89439 tested89440))))) (pair (pair (pair (pair tested89441 (pair tested89445 tested89448)) (pair (pair tested89449 tested89450) (pair tested89452 tested89454))) (pair (pair (pair tested89455 tested89457) (pair tested89460 tested89461)) (pair (pair tested89464 tested89465) (pair tested89467 tested89470)))) (pair (pair (pair tested89473 (pair tested89474 tested89476)) (pair (pair tested89477 tested89481) (pair tested89482 tested89484))) (pair (pair (pair tested89486 tested89489) (pair tested89491 tested89494)) (pair (pair tested89495 tested89497) (pair tested89498 tested89500))))))) (pair (pair (pair (pair (pair (pair tested89502 (pair tested89505 tested89506)) (pair (pair tested89508 tested89511) (pair tested89513 tested89516))) (pair (pair tested89520 (pair tested89521 tested89522)) (pair (pair tested89524 tested89525) (pair tested89529 tested89530)))) (pair (pair (pair tested89532 (pair tested89536 tested89537)) (pair (pair tested89539 tested89542) (pair tested89545 tested89546))) (pair (pair (pair tested89550 tested89553) (pair tested89554 tested89556)) (pair (pair tested89557 tested89560) (pair tested89561 tested89565))))) (pair (pair (pair (pair tested89566 (pair tested89567 tested89569)) (pair (pair tested89570 tested89573) (pair tested89575 tested89578))) (pair (pair (pair tested89580 tested89581) (pair tested89584 tested89585)) (pair (pair tested89588 tested89592) (pair tested89593 tested89595)))) (pair (pair (pair tested89596 (pair tested89597 tested89601)) (pair (pair tested89602 tested89604) (pair tested89606 tested89608))) (pair (pair (pair tested89609 tested89611) (pair tested89614 tested89616)) (pair (pair tested89617 tested89619) (pair tested89620 tested89621)))))) (pair (pair (pair (pair (pair tested89625 (pair tested89626 tested89628)) (pair (pair tested89630 tested89634) (pair tested89636 tested89640))) (pair (pair (pair tested89641 tested89642) (pair tested89644 tested89645)) (pair (pair tested89649 tested89650) (pair tested89652 tested89656)))) (pair (pair (pair tested89657 (pair tested89661 tested89664)) (pair (pair tested89665 tested89666) (pair tested89670 tested89673))) (pair (pair (pair tested89674 tested89676) (pair tested89677 tested89680)) (pair (pair tested89681 tested89685) (pair tested89686 tested89687))))) (pair (pair (pair (pair tested89689 (pair tested89690 tested89692)) (pair (pair tested89694 tested89697) (pair tested89699 tested89700))) (pair (pair (pair tested89701 tested89704) (pair tested89705 tested89707)) (pair (pair tested89710 tested89713) (pair tested89714 tested89716)))) (pair (pair (pair tested89717 (pair tested89721 tested89722)) (pair (pair tested89725 tested89728) (pair tested89729 tested89732))) (pair (pair (pair tested89734 tested89735) (pair tested89737 tested89739)) (pair (pair tested89740 tested89742) (pair tested89745 tested89746))))))))

end A366724.Junco
#print axioms A366724.Junco.page89267
