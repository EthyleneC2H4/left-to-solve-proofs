import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at88307 : batch kept 88307 4 = true := by decide +kernel
theorem tested88307 : Done 88307 88311 := lane at88307
theorem at88311 : batch kept 88311 2 = true := by decide +kernel
theorem tested88311 : Done 88311 88313 := lane at88311
theorem at88313 : job kept 88313 = true := by decide +kernel
theorem tested88313 : Done 88313 88314 := one at88313
theorem at88314 : job kept 88314 = true := by decide +kernel
theorem tested88314 : Done 88314 88315 := one at88314
theorem at88315 : batch kept 88315 3 = true := by decide +kernel
theorem tested88315 : Done 88315 88318 := lane at88315
theorem at88318 : batch kept 88318 2 = true := by decide +kernel
theorem tested88318 : Done 88318 88320 := lane at88318
theorem at88320 : job kept 88320 = true := by decide +kernel
theorem tested88320 : Done 88320 88321 := one at88320
theorem at88321p0 : part 88321 0 = true := by decide +kernel
theorem at88321p1 : part 88321 1 = true := by decide +kernel
theorem at88321p2 : part 88321 2 = true := by decide +kernel
theorem at88321p3 : part 88321 3 = true := by decide +kernel
theorem tested88321 : Done 88321 88322 := one (join at88321p0 at88321p1 at88321p2 at88321p3)
theorem at88322 : batch kept 88322 2 = true := by decide +kernel
theorem tested88322 : Done 88322 88324 := lane at88322
theorem at88324 : job kept 88324 = true := by decide +kernel
theorem tested88324 : Done 88324 88325 := one at88324
theorem at88325 : batch kept 88325 4 = true := by decide +kernel
theorem tested88325 : Done 88325 88329 := lane at88325
theorem at88329 : job kept 88329 = true := by decide +kernel
theorem tested88329 : Done 88329 88330 := one at88329
theorem at88330 : batch kept 88330 2 = true := by decide +kernel
theorem tested88330 : Done 88330 88332 := lane at88330
theorem at88332 : batch kept 88332 3 = true := by decide +kernel
theorem tested88332 : Done 88332 88335 := lane at88332
theorem at88335 : job kept 88335 = true := by decide +kernel
theorem tested88335 : Done 88335 88336 := one at88335
theorem at88336 : job kept 88336 = true := by decide +kernel
theorem tested88336 : Done 88336 88337 := one at88336
theorem at88337 : batch kept 88337 3 = true := by decide +kernel
theorem tested88337 : Done 88337 88340 := lane at88337
theorem at88340 : batch kept 88340 2 = true := by decide +kernel
theorem tested88340 : Done 88340 88342 := lane at88340
theorem at88342 : batch kept 88342 2 = true := by decide +kernel
theorem tested88342 : Done 88342 88344 := lane at88342
theorem at88344 : job kept 88344 = true := by decide +kernel
theorem tested88344 : Done 88344 88345 := one at88344
theorem at88345 : job kept 88345 = true := by decide +kernel
theorem tested88345 : Done 88345 88346 := one at88345
theorem at88346 : batch kept 88346 2 = true := by decide +kernel
theorem tested88346 : Done 88346 88348 := lane at88346
theorem at88348 : job kept 88348 = true := by decide +kernel
theorem tested88348 : Done 88348 88349 := one at88348
theorem at88349 : batch kept 88349 4 = true := by decide +kernel
theorem tested88349 : Done 88349 88353 := lane at88349
theorem at88353 : job kept 88353 = true := by decide +kernel
theorem tested88353 : Done 88353 88354 := one at88353
theorem at88354 : batch kept 88354 2 = true := by decide +kernel
theorem tested88354 : Done 88354 88356 := lane at88354
theorem at88356 : job kept 88356 = true := by decide +kernel
theorem tested88356 : Done 88356 88357 := one at88356
theorem at88357 : batch kept 88357 3 = true := by decide +kernel
theorem tested88357 : Done 88357 88360 := lane at88357
theorem at88360 : job kept 88360 = true := by decide +kernel
theorem tested88360 : Done 88360 88361 := one at88360
theorem at88361 : batch kept 88361 3 = true := by decide +kernel
theorem tested88361 : Done 88361 88364 := lane at88361
theorem at88364 : batch kept 88364 2 = true := by decide +kernel
theorem tested88364 : Done 88364 88366 := lane at88364
theorem at88366 : batch kept 88366 2 = true := by decide +kernel
theorem tested88366 : Done 88366 88368 := lane at88366
theorem at88368 : job kept 88368 = true := by decide +kernel
theorem tested88368 : Done 88368 88369 := one at88368
theorem at88369p0 : part 88369 0 = true := by decide +kernel
theorem at88369p1 : part 88369 1 = true := by decide +kernel
theorem at88369p2 : part 88369 2 = true := by decide +kernel
theorem at88369p3 : part 88369 3 = true := by decide +kernel
theorem tested88369 : Done 88369 88370 := one (join at88369p0 at88369p1 at88369p2 at88369p3)
theorem at88370 : batch kept 88370 3 = true := by decide +kernel
theorem tested88370 : Done 88370 88373 := lane at88370
theorem at88373 : batch kept 88373 3 = true := by decide +kernel
theorem tested88373 : Done 88373 88376 := lane at88373
theorem at88376 : job kept 88376 = true := by decide +kernel
theorem tested88376 : Done 88376 88377 := one at88376
theorem at88377 : job kept 88377 = true := by decide +kernel
theorem tested88377 : Done 88377 88378 := one at88377
theorem at88378 : batch kept 88378 3 = true := by decide +kernel
theorem tested88378 : Done 88378 88381 := lane at88378
theorem at88381 : batch kept 88381 3 = true := by decide +kernel
theorem tested88381 : Done 88381 88384 := lane at88381
theorem at88384 : job kept 88384 = true := by decide +kernel
theorem tested88384 : Done 88384 88385 := one at88384
theorem at88385 : batch kept 88385 3 = true := by decide +kernel
theorem tested88385 : Done 88385 88388 := lane at88385
theorem at88388 : batch kept 88388 2 = true := by decide +kernel
theorem tested88388 : Done 88388 88390 := lane at88388
theorem at88390 : job kept 88390 = true := by decide +kernel
theorem tested88390 : Done 88390 88391 := one at88390
theorem at88391 : batch kept 88391 2 = true := by decide +kernel
theorem tested88391 : Done 88391 88393 := lane at88391
theorem at88393 : batch kept 88393 2 = true := by decide +kernel
theorem tested88393 : Done 88393 88395 := lane at88393
theorem at88395 : job kept 88395 = true := by decide +kernel
theorem tested88395 : Done 88395 88396 := one at88395
theorem at88396 : job kept 88396 = true := by decide +kernel
theorem tested88396 : Done 88396 88397 := one at88396
theorem at88397 : batch kept 88397 4 = true := by decide +kernel
theorem tested88397 : Done 88397 88401 := lane at88397
theorem at88401 : job kept 88401 = true := by decide +kernel
theorem tested88401 : Done 88401 88402 := one at88401
theorem at88402 : batch kept 88402 2 = true := by decide +kernel
theorem tested88402 : Done 88402 88404 := lane at88402
theorem at88404 : job kept 88404 = true := by decide +kernel
theorem tested88404 : Done 88404 88405 := one at88404
theorem at88405 : batch kept 88405 3 = true := by decide +kernel
theorem tested88405 : Done 88405 88408 := lane at88405
theorem at88408 : batch kept 88408 2 = true := by decide +kernel
theorem tested88408 : Done 88408 88410 := lane at88408
theorem at88410 : batch kept 88410 2 = true := by decide +kernel
theorem tested88410 : Done 88410 88412 := lane at88410
theorem at88412 : batch kept 88412 2 = true := by decide +kernel
theorem tested88412 : Done 88412 88414 := lane at88412
theorem at88414 : batch kept 88414 2 = true := by decide +kernel
theorem tested88414 : Done 88414 88416 := lane at88414
theorem at88416 : job kept 88416 = true := by decide +kernel
theorem tested88416 : Done 88416 88417 := one at88416
theorem at88417 : batch kept 88417 2 = true := by decide +kernel
theorem tested88417 : Done 88417 88419 := lane at88417
theorem at88419 : job kept 88419 = true := by decide +kernel
theorem tested88419 : Done 88419 88420 := one at88419
theorem at88420 : job kept 88420 = true := by decide +kernel
theorem tested88420 : Done 88420 88421 := one at88420
theorem at88421 : batch kept 88421 4 = true := by decide +kernel
theorem tested88421 : Done 88421 88425 := lane at88421
theorem at88425 : job kept 88425 = true := by decide +kernel
theorem tested88425 : Done 88425 88426 := one at88425
theorem at88426 : job kept 88426 = true := by decide +kernel
theorem tested88426 : Done 88426 88427 := one at88426
theorem at88427 : batch kept 88427 4 = true := by decide +kernel
theorem tested88427 : Done 88427 88431 := lane at88427
theorem at88431 : job kept 88431 = true := by decide +kernel
theorem tested88431 : Done 88431 88432 := one at88431
theorem at88432 : job kept 88432 = true := by decide +kernel
theorem tested88432 : Done 88432 88433 := one at88432
theorem at88433 : batch kept 88433 3 = true := by decide +kernel
theorem tested88433 : Done 88433 88436 := lane at88433
theorem at88436 : batch kept 88436 4 = true := by decide +kernel
theorem tested88436 : Done 88436 88440 := lane at88436
theorem at88440 : job kept 88440 = true := by decide +kernel
theorem tested88440 : Done 88440 88441 := one at88440
theorem at88441 : job kept 88441 = true := by decide +kernel
theorem tested88441 : Done 88441 88442 := one at88441
theorem at88442 : batch kept 88442 2 = true := by decide +kernel
theorem tested88442 : Done 88442 88444 := lane at88442
theorem at88444 : job kept 88444 = true := by decide +kernel
theorem tested88444 : Done 88444 88445 := one at88444
theorem at88445 : batch kept 88445 3 = true := by decide +kernel
theorem tested88445 : Done 88445 88448 := lane at88445
theorem at88448 : job kept 88448 = true := by decide +kernel
theorem tested88448 : Done 88448 88449 := one at88448
theorem at88449 : job kept 88449 = true := by decide +kernel
theorem tested88449 : Done 88449 88450 := one at88449
theorem at88450 : batch kept 88450 3 = true := by decide +kernel
theorem tested88450 : Done 88450 88453 := lane at88450
theorem at88453 : batch kept 88453 3 = true := by decide +kernel
theorem tested88453 : Done 88453 88456 := lane at88453
theorem at88456 : job kept 88456 = true := by decide +kernel
theorem tested88456 : Done 88456 88457 := one at88456
theorem at88457 : batch kept 88457 3 = true := by decide +kernel
theorem tested88457 : Done 88457 88460 := lane at88457
theorem at88460 : batch kept 88460 4 = true := by decide +kernel
theorem tested88460 : Done 88460 88464 := lane at88460
theorem at88464 : job kept 88464 = true := by decide +kernel
theorem tested88464 : Done 88464 88465 := one at88464
theorem at88465 : job kept 88465 = true := by decide +kernel
theorem tested88465 : Done 88465 88466 := one at88465
theorem at88466 : batch kept 88466 2 = true := by decide +kernel
theorem tested88466 : Done 88466 88468 := lane at88466
theorem at88468 : job kept 88468 = true := by decide +kernel
theorem tested88468 : Done 88468 88469 := one at88468
theorem at88469 : batch kept 88469 4 = true := by decide +kernel
theorem tested88469 : Done 88469 88473 := lane at88469
theorem at88473 : job kept 88473 = true := by decide +kernel
theorem tested88473 : Done 88473 88474 := one at88473
theorem at88474 : job kept 88474 = true := by decide +kernel
theorem tested88474 : Done 88474 88475 := one at88474
theorem at88475 : batch kept 88475 3 = true := by decide +kernel
theorem tested88475 : Done 88475 88478 := lane at88475
theorem at88478 : batch kept 88478 2 = true := by decide +kernel
theorem tested88478 : Done 88478 88480 := lane at88478
theorem at88480 : job kept 88480 = true := by decide +kernel
theorem tested88480 : Done 88480 88481 := one at88480
theorem at88481 : batch kept 88481 3 = true := by decide +kernel
theorem tested88481 : Done 88481 88484 := lane at88481
theorem at88484 : batch kept 88484 2 = true := by decide +kernel
theorem tested88484 : Done 88484 88486 := lane at88484
theorem at88486 : job kept 88486 = true := by decide +kernel
theorem tested88486 : Done 88486 88487 := one at88486
theorem at88487 : batch kept 88487 2 = true := by decide +kernel
theorem tested88487 : Done 88487 88489 := lane at88487
theorem at88489p0 : part 88489 0 = true := by decide +kernel
theorem at88489p1 : part 88489 1 = true := by decide +kernel
theorem at88489p2 : part 88489 2 = true := by decide +kernel
theorem at88489p3 : part 88489 3 = true := by decide +kernel
theorem tested88489 : Done 88489 88490 := one (join at88489p0 at88489p1 at88489p2 at88489p3)
theorem at88490 : batch kept 88490 4 = true := by decide +kernel
theorem tested88490 : Done 88490 88494 := lane at88490
theorem at88494 : batch kept 88494 2 = true := by decide +kernel
theorem tested88494 : Done 88494 88496 := lane at88494
theorem at88496 : batch kept 88496 2 = true := by decide +kernel
theorem tested88496 : Done 88496 88498 := lane at88496
theorem at88498 : batch kept 88498 2 = true := by decide +kernel
theorem tested88498 : Done 88498 88500 := lane at88498
theorem at88500 : job kept 88500 = true := by decide +kernel
theorem tested88500 : Done 88500 88501 := one at88500
theorem at88501 : batch kept 88501 3 = true := by decide +kernel
theorem tested88501 : Done 88501 88504 := lane at88501
theorem at88504 : job kept 88504 = true := by decide +kernel
theorem tested88504 : Done 88504 88505 := one at88504
theorem at88505 : batch kept 88505 4 = true := by decide +kernel
theorem tested88505 : Done 88505 88509 := lane at88505
theorem at88509 : job kept 88509 = true := by decide +kernel
theorem tested88509 : Done 88509 88510 := one at88509
theorem at88510 : batch kept 88510 2 = true := by decide +kernel
theorem tested88510 : Done 88510 88512 := lane at88510
theorem at88512 : job kept 88512 = true := by decide +kernel
theorem tested88512 : Done 88512 88513 := one at88512
theorem at88513 : batch kept 88513 2 = true := by decide +kernel
theorem tested88513 : Done 88513 88515 := lane at88513
theorem at88515 : job kept 88515 = true := by decide +kernel
theorem tested88515 : Done 88515 88516 := one at88515
theorem at88516p0 : part 88516 0 = true := by decide +kernel
theorem at88516p1 : part 88516 1 = true := by decide +kernel
theorem at88516p2 : part 88516 2 = true := by decide +kernel
theorem at88516p3 : part 88516 3 = true := by decide +kernel
theorem tested88516 : Done 88516 88517 := one (join at88516p0 at88516p1 at88516p2 at88516p3)
theorem at88517 : batch kept 88517 4 = true := by decide +kernel
theorem tested88517 : Done 88517 88521 := lane at88517
theorem at88521 : job kept 88521 = true := by decide +kernel
theorem tested88521 : Done 88521 88522 := one at88521
theorem at88522 : batch kept 88522 2 = true := by decide +kernel
theorem tested88522 : Done 88522 88524 := lane at88522
theorem at88524 : job kept 88524 = true := by decide +kernel
theorem tested88524 : Done 88524 88525 := one at88524
theorem at88525 : batch kept 88525 3 = true := by decide +kernel
theorem tested88525 : Done 88525 88528 := lane at88525
theorem at88528 : job kept 88528 = true := by decide +kernel
theorem tested88528 : Done 88528 88529 := one at88528
theorem at88529 : batch kept 88529 2 = true := by decide +kernel
theorem tested88529 : Done 88529 88531 := lane at88529
theorem at88531 : batch kept 88531 3 = true := by decide +kernel
theorem tested88531 : Done 88531 88534 := lane at88531
theorem at88534 : batch kept 88534 2 = true := by decide +kernel
theorem tested88534 : Done 88534 88536 := lane at88534
theorem at88536 : job kept 88536 = true := by decide +kernel
theorem tested88536 : Done 88536 88537 := one at88536
theorem at88537 : job kept 88537 = true := by decide +kernel
theorem tested88537 : Done 88537 88538 := one at88537
theorem at88538 : batch kept 88538 2 = true := by decide +kernel
theorem tested88538 : Done 88538 88540 := lane at88538
theorem at88540 : batch kept 88540 2 = true := by decide +kernel
theorem tested88540 : Done 88540 88542 := lane at88540
theorem at88542 : batch kept 88542 3 = true := by decide +kernel
theorem tested88542 : Done 88542 88545 := lane at88542
theorem at88545 : job kept 88545 = true := by decide +kernel
theorem tested88545 : Done 88545 88546 := one at88545
theorem at88546 : batch kept 88546 2 = true := by decide +kernel
theorem tested88546 : Done 88546 88548 := lane at88546
theorem at88548 : job kept 88548 = true := by decide +kernel
theorem tested88548 : Done 88548 88549 := one at88548
theorem at88549 : batch kept 88549 3 = true := by decide +kernel
theorem tested88549 : Done 88549 88552 := lane at88549
theorem at88552 : job kept 88552 = true := by decide +kernel
theorem tested88552 : Done 88552 88553 := one at88552
theorem at88553 : batch kept 88553 3 = true := by decide +kernel
theorem tested88553 : Done 88553 88556 := lane at88553
theorem at88556 : batch kept 88556 2 = true := by decide +kernel
theorem tested88556 : Done 88556 88558 := lane at88556
theorem at88558 : batch kept 88558 2 = true := by decide +kernel
theorem tested88558 : Done 88558 88560 := lane at88558
theorem at88560 : job kept 88560 = true := by decide +kernel
theorem tested88560 : Done 88560 88561 := one at88560
theorem at88561 : job kept 88561 = true := by decide +kernel
theorem tested88561 : Done 88561 88562 := one at88561
theorem at88562 : batch kept 88562 2 = true := by decide +kernel
theorem tested88562 : Done 88562 88564 := lane at88562
theorem at88564 : job kept 88564 = true := by decide +kernel
theorem tested88564 : Done 88564 88565 := one at88564
theorem at88565 : batch kept 88565 2 = true := by decide +kernel
theorem tested88565 : Done 88565 88567 := lane at88565
theorem at88567 : batch kept 88567 2 = true := by decide +kernel
theorem tested88567 : Done 88567 88569 := lane at88567
theorem at88569 : job kept 88569 = true := by decide +kernel
theorem tested88569 : Done 88569 88570 := one at88569
theorem at88570 : batch kept 88570 2 = true := by decide +kernel
theorem tested88570 : Done 88570 88572 := lane at88570
theorem at88572 : batch kept 88572 3 = true := by decide +kernel
theorem tested88572 : Done 88572 88575 := lane at88572
theorem at88575 : job kept 88575 = true := by decide +kernel
theorem tested88575 : Done 88575 88576 := one at88575
theorem at88576 : job kept 88576 = true := by decide +kernel
theorem tested88576 : Done 88576 88577 := one at88576
theorem at88577 : batch kept 88577 2 = true := by decide +kernel
theorem tested88577 : Done 88577 88579 := lane at88577
theorem at88579 : batch kept 88579 2 = true := by decide +kernel
theorem tested88579 : Done 88579 88581 := lane at88579
theorem at88581 : batch kept 88581 3 = true := by decide +kernel
theorem tested88581 : Done 88581 88584 := lane at88581
theorem at88584 : job kept 88584 = true := by decide +kernel
theorem tested88584 : Done 88584 88585 := one at88584
theorem at88585 : job kept 88585 = true := by decide +kernel
theorem tested88585 : Done 88585 88586 := one at88585
theorem at88586 : batch kept 88586 4 = true := by decide +kernel
theorem tested88586 : Done 88586 88590 := lane at88586
theorem at88590 : batch kept 88590 3 = true := by decide +kernel
theorem tested88590 : Done 88590 88593 := lane at88590
theorem at88593 : job kept 88593 = true := by decide +kernel
theorem tested88593 : Done 88593 88594 := one at88593
theorem at88594 : job kept 88594 = true := by decide +kernel
theorem tested88594 : Done 88594 88595 := one at88594
theorem at88595 : batch kept 88595 4 = true := by decide +kernel
theorem tested88595 : Done 88595 88599 := lane at88595
theorem at88599 : job kept 88599 = true := by decide +kernel
theorem tested88599 : Done 88599 88600 := one at88599
theorem at88600 : job kept 88600 = true := by decide +kernel
theorem tested88600 : Done 88600 88601 := one at88600
theorem at88601 : batch kept 88601 3 = true := by decide +kernel
theorem tested88601 : Done 88601 88604 := lane at88601
theorem at88604 : batch kept 88604 2 = true := by decide +kernel
theorem tested88604 : Done 88604 88606 := lane at88604
theorem at88606 : batch kept 88606 2 = true := by decide +kernel
theorem tested88606 : Done 88606 88608 := lane at88606
theorem at88608 : job kept 88608 = true := by decide +kernel
theorem tested88608 : Done 88608 88609 := one at88608
theorem at88609 : job kept 88609 = true := by decide +kernel
theorem tested88609 : Done 88609 88610 := one at88609
theorem at88610 : batch kept 88610 2 = true := by decide +kernel
theorem tested88610 : Done 88610 88612 := lane at88610
theorem at88612 : job kept 88612 = true := by decide +kernel
theorem tested88612 : Done 88612 88613 := one at88612
theorem at88613 : batch kept 88613 2 = true := by decide +kernel
theorem tested88613 : Done 88613 88615 := lane at88613
theorem at88615 : batch kept 88615 2 = true := by decide +kernel
theorem tested88615 : Done 88615 88617 := lane at88615
theorem at88617 : batch kept 88617 3 = true := by decide +kernel
theorem tested88617 : Done 88617 88620 := lane at88617
theorem at88620 : job kept 88620 = true := by decide +kernel
theorem tested88620 : Done 88620 88621 := one at88620
theorem at88621 : batch kept 88621 3 = true := by decide +kernel
theorem tested88621 : Done 88621 88624 := lane at88621
theorem at88624 : job kept 88624 = true := by decide +kernel
theorem tested88624 : Done 88624 88625 := one at88624
theorem at88625 : batch kept 88625 3 = true := by decide +kernel
theorem tested88625 : Done 88625 88628 := lane at88625
theorem at88628 : batch kept 88628 2 = true := by decide +kernel
theorem tested88628 : Done 88628 88630 := lane at88628
theorem at88630 : batch kept 88630 3 = true := by decide +kernel
theorem tested88630 : Done 88630 88633 := lane at88630
theorem at88633 : job kept 88633 = true := by decide +kernel
theorem tested88633 : Done 88633 88634 := one at88633
theorem at88634 : batch kept 88634 2 = true := by decide +kernel
theorem tested88634 : Done 88634 88636 := lane at88634
theorem at88636 : job kept 88636 = true := by decide +kernel
theorem tested88636 : Done 88636 88637 := one at88636
theorem at88637 : batch kept 88637 4 = true := by decide +kernel
theorem tested88637 : Done 88637 88641 := lane at88637
theorem at88641 : job kept 88641 = true := by decide +kernel
theorem tested88641 : Done 88641 88642 := one at88641
theorem at88642 : batch kept 88642 2 = true := by decide +kernel
theorem tested88642 : Done 88642 88644 := lane at88642
theorem at88644 : batch kept 88644 2 = true := by decide +kernel
theorem tested88644 : Done 88644 88646 := lane at88644
theorem at88646 : batch kept 88646 3 = true := by decide +kernel
theorem tested88646 : Done 88646 88649 := lane at88646
theorem at88649 : batch kept 88649 2 = true := by decide +kernel
theorem tested88649 : Done 88649 88651 := lane at88649
theorem at88651 : batch kept 88651 3 = true := by decide +kernel
theorem tested88651 : Done 88651 88654 := lane at88651
theorem at88654 : job kept 88654 = true := by decide +kernel
theorem tested88654 : Done 88654 88655 := one at88654
theorem at88655 : job kept 88655 = true := by decide +kernel
theorem tested88655 : Done 88655 88656 := one at88655
theorem at88656 : job kept 88656 = true := by decide +kernel
theorem tested88656 : Done 88656 88657 := one at88656
theorem at88657 : job kept 88657 = true := by decide +kernel
theorem tested88657 : Done 88657 88658 := one at88657
theorem at88658 : batch kept 88658 2 = true := by decide +kernel
theorem tested88658 : Done 88658 88660 := lane at88658
theorem at88660 : job kept 88660 = true := by decide +kernel
theorem tested88660 : Done 88660 88661 := one at88660
theorem at88661 : batch kept 88661 4 = true := by decide +kernel
theorem tested88661 : Done 88661 88665 := lane at88661
theorem at88665 : job kept 88665 = true := by decide +kernel
theorem tested88665 : Done 88665 88666 := one at88665
theorem at88666 : batch kept 88666 2 = true := by decide +kernel
theorem tested88666 : Done 88666 88668 := lane at88666
theorem at88668 : batch kept 88668 3 = true := by decide +kernel
theorem tested88668 : Done 88668 88671 := lane at88668
theorem at88671 : batch kept 88671 3 = true := by decide +kernel
theorem tested88671 : Done 88671 88674 := lane at88671
theorem at88674 : batch kept 88674 2 = true := by decide +kernel
theorem tested88674 : Done 88674 88676 := lane at88674
theorem at88676 : batch kept 88676 3 = true := by decide +kernel
theorem tested88676 : Done 88676 88679 := lane at88676
theorem at88679 : batch kept 88679 2 = true := by decide +kernel
theorem tested88679 : Done 88679 88681 := lane at88679
theorem at88681 : job kept 88681 = true := by decide +kernel
theorem tested88681 : Done 88681 88682 := one at88681
theorem at88682 : batch kept 88682 2 = true := by decide +kernel
theorem tested88682 : Done 88682 88684 := lane at88682
theorem at88684 : job kept 88684 = true := by decide +kernel
theorem tested88684 : Done 88684 88685 := one at88684
theorem at88685 : batch kept 88685 4 = true := by decide +kernel
theorem tested88685 : Done 88685 88689 := lane at88685
theorem at88689 : job kept 88689 = true := by decide +kernel
theorem tested88689 : Done 88689 88690 := one at88689
theorem at88690 : batch kept 88690 2 = true := by decide +kernel
theorem tested88690 : Done 88690 88692 := lane at88690
theorem at88692 : batch kept 88692 2 = true := by decide +kernel
theorem tested88692 : Done 88692 88694 := lane at88692
theorem at88694 : batch kept 88694 2 = true := by decide +kernel
theorem tested88694 : Done 88694 88696 := lane at88694
theorem at88696 : job kept 88696 = true := by decide +kernel
theorem tested88696 : Done 88696 88697 := one at88696
theorem at88697 : batch kept 88697 2 = true := by decide +kernel
theorem tested88697 : Done 88697 88699 := lane at88697
theorem at88699 : batch kept 88699 3 = true := by decide +kernel
theorem tested88699 : Done 88699 88702 := lane at88699
theorem at88702 : batch kept 88702 3 = true := by decide +kernel
theorem tested88702 : Done 88702 88705 := lane at88702
theorem at88705 : job kept 88705 = true := by decide +kernel
theorem tested88705 : Done 88705 88706 := one at88705
theorem at88706 : batch kept 88706 4 = true := by decide +kernel
theorem tested88706 : Done 88706 88710 := lane at88706
theorem at88710 : batch kept 88710 2 = true := by decide +kernel
theorem tested88710 : Done 88710 88712 := lane at88710
theorem at88712 : batch kept 88712 2 = true := by decide +kernel
theorem tested88712 : Done 88712 88714 := lane at88712
theorem at88714 : batch kept 88714 2 = true := by decide +kernel
theorem tested88714 : Done 88714 88716 := lane at88714
theorem at88716 : batch kept 88716 3 = true := by decide +kernel
theorem tested88716 : Done 88716 88719 := lane at88716
theorem at88719 : job kept 88719 = true := by decide +kernel
theorem tested88719 : Done 88719 88720 := one at88719
theorem at88720 : job kept 88720 = true := by decide +kernel
theorem tested88720 : Done 88720 88721 := one at88720
theorem at88721 : batch kept 88721 4 = true := by decide +kernel
theorem tested88721 : Done 88721 88725 := lane at88721
theorem at88725 : job kept 88725 = true := by decide +kernel
theorem tested88725 : Done 88725 88726 := one at88725
theorem at88726 : job kept 88726 = true := by decide +kernel
theorem tested88726 : Done 88726 88727 := one at88726
theorem at88727 : batch kept 88727 2 = true := by decide +kernel
theorem tested88727 : Done 88727 88729 := lane at88727
theorem at88729 : job kept 88729 = true := by decide +kernel
theorem tested88729 : Done 88729 88730 := one at88729
theorem at88730 : batch kept 88730 4 = true := by decide +kernel
theorem tested88730 : Done 88730 88734 := lane at88730
theorem at88734 : batch kept 88734 2 = true := by decide +kernel
theorem tested88734 : Done 88734 88736 := lane at88734
theorem at88736 : batch kept 88736 2 = true := by decide +kernel
theorem tested88736 : Done 88736 88738 := lane at88736
theorem at88738 : batch kept 88738 2 = true := by decide +kernel
theorem tested88738 : Done 88738 88740 := lane at88738
theorem at88740 : job kept 88740 = true := by decide +kernel
theorem tested88740 : Done 88740 88741 := one at88740
theorem at88741 : batch kept 88741 3 = true := by decide +kernel
theorem tested88741 : Done 88741 88744 := lane at88741
theorem at88744 : job kept 88744 = true := by decide +kernel
theorem tested88744 : Done 88744 88745 := one at88744
theorem at88745 : batch kept 88745 2 = true := by decide +kernel
theorem tested88745 : Done 88745 88747 := lane at88745
theorem at88747 : batch kept 88747 3 = true := by decide +kernel
theorem tested88747 : Done 88747 88750 := lane at88747
theorem at88750 : batch kept 88750 2 = true := by decide +kernel
theorem tested88750 : Done 88750 88752 := lane at88750
theorem at88752 : job kept 88752 = true := by decide +kernel
theorem tested88752 : Done 88752 88753 := one at88752
theorem at88753 : batch kept 88753 2 = true := by decide +kernel
theorem tested88753 : Done 88753 88755 := lane at88753
theorem at88755 : job kept 88755 = true := by decide +kernel
theorem tested88755 : Done 88755 88756 := one at88755
theorem at88756 : job kept 88756 = true := by decide +kernel
theorem tested88756 : Done 88756 88757 := one at88756
theorem at88757 : batch kept 88757 4 = true := by decide +kernel
theorem tested88757 : Done 88757 88761 := lane at88757
theorem at88761 : job kept 88761 = true := by decide +kernel
theorem tested88761 : Done 88761 88762 := one at88761
theorem at88762 : batch kept 88762 2 = true := by decide +kernel
theorem tested88762 : Done 88762 88764 := lane at88762
theorem at88764 : batch kept 88764 2 = true := by decide +kernel
theorem tested88764 : Done 88764 88766 := lane at88764
theorem at88766 : batch kept 88766 2 = true := by decide +kernel
theorem tested88766 : Done 88766 88768 := lane at88766
theorem at88768 : job kept 88768 = true := by decide +kernel
theorem tested88768 : Done 88768 88769 := one at88768
theorem at88769 : batch kept 88769 2 = true := by decide +kernel
theorem tested88769 : Done 88769 88771 := lane at88769
theorem at88771 : batch kept 88771 3 = true := by decide +kernel
theorem tested88771 : Done 88771 88774 := lane at88771
theorem at88774 : batch kept 88774 2 = true := by decide +kernel
theorem tested88774 : Done 88774 88776 := lane at88774
theorem at88776 : job kept 88776 = true := by decide +kernel
theorem tested88776 : Done 88776 88777 := one at88776
theorem at88777 : batch kept 88777 2 = true := by decide +kernel
theorem tested88777 : Done 88777 88779 := lane at88777
theorem at88779 : job kept 88779 = true := by decide +kernel
theorem tested88779 : Done 88779 88780 := one at88779
theorem at88780 : job kept 88780 = true := by decide +kernel
theorem tested88780 : Done 88780 88781 := one at88780
theorem at88781 : batch kept 88781 4 = true := by decide +kernel
theorem tested88781 : Done 88781 88785 := lane at88781
theorem at88785 : job kept 88785 = true := by decide +kernel
theorem tested88785 : Done 88785 88786 := one at88785
theorem at88786 : job kept 88786 = true := by decide +kernel
theorem tested88786 : Done 88786 88787 := one at88786

theorem page88307 : Done 88307 88787 :=
  (pair (pair (pair (pair (pair (pair (pair tested88307 (pair tested88311 tested88313)) (pair (pair tested88314 tested88315) (pair tested88318 tested88320))) (pair (pair (pair tested88321 tested88322) (pair tested88324 tested88325)) (pair (pair tested88329 tested88330) (pair tested88332 tested88335)))) (pair (pair (pair (pair tested88336 tested88337) (pair tested88340 tested88342)) (pair (pair tested88344 tested88345) (pair tested88346 tested88348))) (pair (pair (pair tested88349 tested88353) (pair tested88354 tested88356)) (pair (pair tested88357 tested88360) (pair tested88361 tested88364))))) (pair (pair (pair (pair tested88366 (pair tested88368 tested88369)) (pair (pair tested88370 tested88373) (pair tested88376 tested88377))) (pair (pair (pair tested88378 tested88381) (pair tested88384 tested88385)) (pair (pair tested88388 tested88390) (pair tested88391 tested88393)))) (pair (pair (pair (pair tested88395 tested88396) (pair tested88397 tested88401)) (pair (pair tested88402 tested88404) (pair tested88405 tested88408))) (pair (pair (pair tested88410 tested88412) (pair tested88414 tested88416)) (pair (pair tested88417 tested88419) (pair tested88420 tested88421)))))) (pair (pair (pair (pair (pair tested88425 (pair tested88426 tested88427)) (pair (pair tested88431 tested88432) (pair tested88433 tested88436))) (pair (pair (pair tested88440 tested88441) (pair tested88442 tested88444)) (pair (pair tested88445 tested88448) (pair tested88449 tested88450)))) (pair (pair (pair (pair tested88453 tested88456) (pair tested88457 tested88460)) (pair (pair tested88464 tested88465) (pair tested88466 tested88468))) (pair (pair (pair tested88469 tested88473) (pair tested88474 tested88475)) (pair (pair tested88478 tested88480) (pair tested88481 tested88484))))) (pair (pair (pair (pair (pair tested88486 tested88487) (pair tested88489 tested88490)) (pair (pair tested88494 tested88496) (pair tested88498 tested88500))) (pair (pair (pair tested88501 tested88504) (pair tested88505 tested88509)) (pair (pair tested88510 tested88512) (pair tested88513 tested88515)))) (pair (pair (pair (pair tested88516 tested88517) (pair tested88521 tested88522)) (pair (pair tested88524 tested88525) (pair tested88528 tested88529))) (pair (pair (pair tested88531 tested88534) (pair tested88536 tested88537)) (pair (pair tested88538 tested88540) (pair tested88542 tested88545))))))) (pair (pair (pair (pair (pair (pair tested88546 (pair tested88548 tested88549)) (pair (pair tested88552 tested88553) (pair tested88556 tested88558))) (pair (pair (pair tested88560 tested88561) (pair tested88562 tested88564)) (pair (pair tested88565 tested88567) (pair tested88569 tested88570)))) (pair (pair (pair (pair tested88572 tested88575) (pair tested88576 tested88577)) (pair (pair tested88579 tested88581) (pair tested88584 tested88585))) (pair (pair (pair tested88586 tested88590) (pair tested88593 tested88594)) (pair (pair tested88595 tested88599) (pair tested88600 tested88601))))) (pair (pair (pair (pair tested88604 (pair tested88606 tested88608)) (pair (pair tested88609 tested88610) (pair tested88612 tested88613))) (pair (pair (pair tested88615 tested88617) (pair tested88620 tested88621)) (pair (pair tested88624 tested88625) (pair tested88628 tested88630)))) (pair (pair (pair (pair tested88633 tested88634) (pair tested88636 tested88637)) (pair (pair tested88641 tested88642) (pair tested88644 tested88646))) (pair (pair (pair tested88649 tested88651) (pair tested88654 tested88655)) (pair (pair tested88656 tested88657) (pair tested88658 tested88660)))))) (pair (pair (pair (pair (pair tested88661 (pair tested88665 tested88666)) (pair (pair tested88668 tested88671) (pair tested88674 tested88676))) (pair (pair (pair tested88679 tested88681) (pair tested88682 tested88684)) (pair (pair tested88685 tested88689) (pair tested88690 tested88692)))) (pair (pair (pair (pair tested88694 tested88696) (pair tested88697 tested88699)) (pair (pair tested88702 tested88705) (pair tested88706 tested88710))) (pair (pair (pair tested88712 tested88714) (pair tested88716 tested88719)) (pair (pair tested88720 tested88721) (pair tested88725 tested88726))))) (pair (pair (pair (pair (pair tested88727 tested88729) (pair tested88730 tested88734)) (pair (pair tested88736 tested88738) (pair tested88740 tested88741))) (pair (pair (pair tested88744 tested88745) (pair tested88747 tested88750)) (pair (pair tested88752 tested88753) (pair tested88755 tested88756)))) (pair (pair (pair (pair tested88757 tested88761) (pair tested88762 tested88764)) (pair (pair tested88766 tested88768) (pair tested88769 tested88771))) (pair (pair (pair tested88774 tested88776) (pair tested88777 tested88779)) (pair (pair tested88780 tested88781) (pair tested88785 tested88786))))))))

end A366724.Junco
#print axioms A366724.Junco.page88307
