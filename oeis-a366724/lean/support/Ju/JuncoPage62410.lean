import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at62410 : job kept 62410 = true := by decide +kernel
theorem tested62410 : Done 62410 62411 := one at62410
theorem at62411 : batch kept 62411 2 = true := by decide +kernel
theorem tested62411 : Done 62411 62413 := lane at62411
theorem at62413 : job kept 62413 = true := by decide +kernel
theorem tested62413 : Done 62413 62414 := one at62413
theorem at62414 : batch kept 62414 2 = true := by decide +kernel
theorem tested62414 : Done 62414 62416 := lane at62414
theorem at62416p0 : part 62416 0 = true := by decide +kernel
theorem at62416p1 : part 62416 1 = true := by decide +kernel
theorem at62416p2 : part 62416 2 = true := by decide +kernel
theorem at62416p3 : part 62416 3 = true := by decide +kernel
theorem tested62416 : Done 62416 62417 := one (join at62416p0 at62416p1 at62416p2 at62416p3)
theorem at62417 : batch kept 62417 2 = true := by decide +kernel
theorem tested62417 : Done 62417 62419 := lane at62417
theorem at62419 : job kept 62419 = true := by decide +kernel
theorem tested62419 : Done 62419 62420 := one at62419
theorem at62420 : job kept 62420 = true := by decide +kernel
theorem tested62420 : Done 62420 62421 := one at62420
theorem at62421 : job kept 62421 = true := by decide +kernel
theorem tested62421 : Done 62421 62422 := one at62421
theorem at62422 : batch kept 62422 2 = true := by decide +kernel
theorem tested62422 : Done 62422 62424 := lane at62422
theorem at62424 : job kept 62424 = true := by decide +kernel
theorem tested62424 : Done 62424 62425 := one at62424
theorem at62425p0 : part 62425 0 = true := by decide +kernel
theorem at62425p1 : part 62425 1 = true := by decide +kernel
theorem at62425p2 : part 62425 2 = true := by decide +kernel
theorem at62425p3 : part 62425 3 = true := by decide +kernel
theorem tested62425 : Done 62425 62426 := one (join at62425p0 at62425p1 at62425p2 at62425p3)
theorem at62426 : batch kept 62426 2 = true := by decide +kernel
theorem tested62426 : Done 62426 62428 := lane at62426
theorem at62428 : job kept 62428 = true := by decide +kernel
theorem tested62428 : Done 62428 62429 := one at62428
theorem at62429 : batch kept 62429 2 = true := by decide +kernel
theorem tested62429 : Done 62429 62431 := lane at62429
theorem at62431 : job kept 62431 = true := by decide +kernel
theorem tested62431 : Done 62431 62432 := one at62431
theorem at62432 : job kept 62432 = true := by decide +kernel
theorem tested62432 : Done 62432 62433 := one at62432
theorem at62433 : job kept 62433 = true := by decide +kernel
theorem tested62433 : Done 62433 62434 := one at62433
theorem at62434p0 : part 62434 0 = true := by decide +kernel
theorem at62434p1 : part 62434 1 = true := by decide +kernel
theorem at62434p2 : part 62434 2 = true := by decide +kernel
theorem at62434p3 : part 62434 3 = true := by decide +kernel
theorem tested62434 : Done 62434 62435 := one (join at62434p0 at62434p1 at62434p2 at62434p3)
theorem at62435 : job kept 62435 = true := by decide +kernel
theorem tested62435 : Done 62435 62436 := one at62435
theorem at62436 : job kept 62436 = true := by decide +kernel
theorem tested62436 : Done 62436 62437 := one at62436
theorem at62437 : batch kept 62437 2 = true := by decide +kernel
theorem tested62437 : Done 62437 62439 := lane at62437
theorem at62439 : job kept 62439 = true := by decide +kernel
theorem tested62439 : Done 62439 62440 := one at62439
theorem at62440 : job kept 62440 = true := by decide +kernel
theorem tested62440 : Done 62440 62441 := one at62440
theorem at62441 : job kept 62441 = true := by decide +kernel
theorem tested62441 : Done 62441 62442 := one at62441
theorem at62442 : job kept 62442 = true := by decide +kernel
theorem tested62442 : Done 62442 62443 := one at62442
theorem at62443 : batch kept 62443 2 = true := by decide +kernel
theorem tested62443 : Done 62443 62445 := lane at62443
theorem at62445 : job kept 62445 = true := by decide +kernel
theorem tested62445 : Done 62445 62446 := one at62445
theorem at62446p0 : part 62446 0 = true := by decide +kernel
theorem at62446p1 : part 62446 1 = true := by decide +kernel
theorem at62446p2 : part 62446 2 = true := by decide +kernel
theorem at62446p3 : part 62446 3 = true := by decide +kernel
theorem tested62446 : Done 62446 62447 := one (join at62446p0 at62446p1 at62446p2 at62446p3)
theorem at62447 : job kept 62447 = true := by decide +kernel
theorem tested62447 : Done 62447 62448 := one at62447
theorem at62448 : job kept 62448 = true := by decide +kernel
theorem tested62448 : Done 62448 62449 := one at62448
theorem at62449p0 : part 62449 0 = true := by decide +kernel
theorem at62449p1 : part 62449 1 = true := by decide +kernel
theorem at62449p2 : part 62449 2 = true := by decide +kernel
theorem at62449p3 : part 62449 3 = true := by decide +kernel
theorem tested62449 : Done 62449 62450 := one (join at62449p0 at62449p1 at62449p2 at62449p3)
theorem at62450 : batch kept 62450 2 = true := by decide +kernel
theorem tested62450 : Done 62450 62452 := lane at62450
theorem at62452 : job kept 62452 = true := by decide +kernel
theorem tested62452 : Done 62452 62453 := one at62452
theorem at62453 : batch kept 62453 2 = true := by decide +kernel
theorem tested62453 : Done 62453 62455 := lane at62453
theorem at62455 : job kept 62455 = true := by decide +kernel
theorem tested62455 : Done 62455 62456 := one at62455
theorem at62456 : job kept 62456 = true := by decide +kernel
theorem tested62456 : Done 62456 62457 := one at62456
theorem at62457 : job kept 62457 = true := by decide +kernel
theorem tested62457 : Done 62457 62458 := one at62457
theorem at62458 : batch kept 62458 2 = true := by decide +kernel
theorem tested62458 : Done 62458 62460 := lane at62458
theorem at62460 : job kept 62460 = true := by decide +kernel
theorem tested62460 : Done 62460 62461 := one at62460
theorem at62461 : batch kept 62461 2 = true := by decide +kernel
theorem tested62461 : Done 62461 62463 := lane at62461
theorem at62463 : job kept 62463 = true := by decide +kernel
theorem tested62463 : Done 62463 62464 := one at62463
theorem at62464p0 : part 62464 0 = true := by decide +kernel
theorem at62464p1 : part 62464 1 = true := by decide +kernel
theorem at62464p2 : part 62464 2 = true := by decide +kernel
theorem at62464p3 : part 62464 3 = true := by decide +kernel
theorem tested62464 : Done 62464 62465 := one (join at62464p0 at62464p1 at62464p2 at62464p3)
theorem at62465 : job kept 62465 = true := by decide +kernel
theorem tested62465 : Done 62465 62466 := one at62465
theorem at62466 : job kept 62466 = true := by decide +kernel
theorem tested62466 : Done 62466 62467 := one at62466
theorem at62467 : batch kept 62467 2 = true := by decide +kernel
theorem tested62467 : Done 62467 62469 := lane at62467
theorem at62469 : job kept 62469 = true := by decide +kernel
theorem tested62469 : Done 62469 62470 := one at62469
theorem at62470 : job kept 62470 = true := by decide +kernel
theorem tested62470 : Done 62470 62471 := one at62470
theorem at62471 : batch kept 62471 2 = true := by decide +kernel
theorem tested62471 : Done 62471 62473 := lane at62471
theorem at62473 : job kept 62473 = true := by decide +kernel
theorem tested62473 : Done 62473 62474 := one at62473
theorem at62474 : batch kept 62474 2 = true := by decide +kernel
theorem tested62474 : Done 62474 62476 := lane at62474
theorem at62476p0 : part 62476 0 = true := by decide +kernel
theorem at62476p1 : part 62476 1 = true := by decide +kernel
theorem at62476p2 : part 62476 2 = true := by decide +kernel
theorem at62476p3 : part 62476 3 = true := by decide +kernel
theorem tested62476 : Done 62476 62477 := one (join at62476p0 at62476p1 at62476p2 at62476p3)
theorem at62477 : batch kept 62477 2 = true := by decide +kernel
theorem tested62477 : Done 62477 62479 := lane at62477
theorem at62479 : job kept 62479 = true := by decide +kernel
theorem tested62479 : Done 62479 62480 := one at62479
theorem at62480 : job kept 62480 = true := by decide +kernel
theorem tested62480 : Done 62480 62481 := one at62480
theorem at62481p0 : part 62481 0 = true := by decide +kernel
theorem at62481p1 : part 62481 1 = true := by decide +kernel
theorem at62481p2 : part 62481 2 = true := by decide +kernel
theorem at62481p3 : part 62481 3 = true := by decide +kernel
theorem tested62481 : Done 62481 62482 := one (join at62481p0 at62481p1 at62481p2 at62481p3)
theorem at62482 : batch kept 62482 2 = true := by decide +kernel
theorem tested62482 : Done 62482 62484 := lane at62482
theorem at62484p0 : part 62484 0 = true := by decide +kernel
theorem at62484p1 : part 62484 1 = true := by decide +kernel
theorem at62484p2 : part 62484 2 = true := by decide +kernel
theorem at62484p3 : part 62484 3 = true := by decide +kernel
theorem tested62484 : Done 62484 62485 := one (join at62484p0 at62484p1 at62484p2 at62484p3)
theorem at62485 : batch kept 62485 2 = true := by decide +kernel
theorem tested62485 : Done 62485 62487 := lane at62485
theorem at62487 : job kept 62487 = true := by decide +kernel
theorem tested62487 : Done 62487 62488 := one at62487
theorem at62488 : job kept 62488 = true := by decide +kernel
theorem tested62488 : Done 62488 62489 := one at62488
theorem at62489 : job kept 62489 = true := by decide +kernel
theorem tested62489 : Done 62489 62490 := one at62489
theorem at62490 : job kept 62490 = true := by decide +kernel
theorem tested62490 : Done 62490 62491 := one at62490
theorem at62491 : job kept 62491 = true := by decide +kernel
theorem tested62491 : Done 62491 62492 := one at62491
theorem at62492 : batch kept 62492 2 = true := by decide +kernel
theorem tested62492 : Done 62492 62494 := lane at62492
theorem at62494 : job kept 62494 = true := by decide +kernel
theorem tested62494 : Done 62494 62495 := one at62494
theorem at62495 : job kept 62495 = true := by decide +kernel
theorem tested62495 : Done 62495 62496 := one at62495
theorem at62496 : job kept 62496 = true := by decide +kernel
theorem tested62496 : Done 62496 62497 := one at62496
theorem at62497p0 : part 62497 0 = true := by decide +kernel
theorem at62497p1 : part 62497 1 = true := by decide +kernel
theorem at62497p2 : part 62497 2 = true := by decide +kernel
theorem at62497p3 : part 62497 3 = true := by decide +kernel
theorem tested62497 : Done 62497 62498 := one (join at62497p0 at62497p1 at62497p2 at62497p3)
theorem at62498 : batch kept 62498 2 = true := by decide +kernel
theorem tested62498 : Done 62498 62500 := lane at62498
theorem at62500 : job kept 62500 = true := by decide +kernel
theorem tested62500 : Done 62500 62501 := one at62500
theorem at62501 : batch kept 62501 2 = true := by decide +kernel
theorem tested62501 : Done 62501 62503 := lane at62501
theorem at62503 : job kept 62503 = true := by decide +kernel
theorem tested62503 : Done 62503 62504 := one at62503
theorem at62504 : job kept 62504 = true := by decide +kernel
theorem tested62504 : Done 62504 62505 := one at62504
theorem at62505 : job kept 62505 = true := by decide +kernel
theorem tested62505 : Done 62505 62506 := one at62505
theorem at62506 : job kept 62506 = true := by decide +kernel
theorem tested62506 : Done 62506 62507 := one at62506
theorem at62507 : batch kept 62507 2 = true := by decide +kernel
theorem tested62507 : Done 62507 62509 := lane at62507
theorem at62509 : job kept 62509 = true := by decide +kernel
theorem tested62509 : Done 62509 62510 := one at62509
theorem at62510 : job kept 62510 = true := by decide +kernel
theorem tested62510 : Done 62510 62511 := one at62510
theorem at62511 : job kept 62511 = true := by decide +kernel
theorem tested62511 : Done 62511 62512 := one at62511
theorem at62512 : job kept 62512 = true := by decide +kernel
theorem tested62512 : Done 62512 62513 := one at62512
theorem at62513 : job kept 62513 = true := by decide +kernel
theorem tested62513 : Done 62513 62514 := one at62513
theorem at62514 : job kept 62514 = true := by decide +kernel
theorem tested62514 : Done 62514 62515 := one at62514
theorem at62515 : job kept 62515 = true := by decide +kernel
theorem tested62515 : Done 62515 62516 := one at62515
theorem at62516 : batch kept 62516 2 = true := by decide +kernel
theorem tested62516 : Done 62516 62518 := lane at62516
theorem at62518 : job kept 62518 = true := by decide +kernel
theorem tested62518 : Done 62518 62519 := one at62518
theorem at62519 : job kept 62519 = true := by decide +kernel
theorem tested62519 : Done 62519 62520 := one at62519
theorem at62520 : job kept 62520 = true := by decide +kernel
theorem tested62520 : Done 62520 62521 := one at62520
theorem at62521p0 : part 62521 0 = true := by decide +kernel
theorem at62521p1 : part 62521 1 = true := by decide +kernel
theorem at62521p2 : part 62521 2 = true := by decide +kernel
theorem at62521p3 : part 62521 3 = true := by decide +kernel
theorem tested62521 : Done 62521 62522 := one (join at62521p0 at62521p1 at62521p2 at62521p3)
theorem at62522 : batch kept 62522 2 = true := by decide +kernel
theorem tested62522 : Done 62522 62524 := lane at62522
theorem at62524p0 : part 62524 0 = true := by decide +kernel
theorem at62524p1 : part 62524 1 = true := by decide +kernel
theorem at62524p2 : part 62524 2 = true := by decide +kernel
theorem at62524p3 : part 62524 3 = true := by decide +kernel
theorem tested62524 : Done 62524 62525 := one (join at62524p0 at62524p1 at62524p2 at62524p3)
theorem at62525 : job kept 62525 = true := by decide +kernel
theorem tested62525 : Done 62525 62526 := one at62525
theorem at62526 : job kept 62526 = true := by decide +kernel
theorem tested62526 : Done 62526 62527 := one at62526
theorem at62527 : batch kept 62527 2 = true := by decide +kernel
theorem tested62527 : Done 62527 62529 := lane at62527
theorem at62529p0 : part 62529 0 = true := by decide +kernel
theorem at62529p1 : part 62529 1 = true := by decide +kernel
theorem at62529p2 : part 62529 2 = true := by decide +kernel
theorem at62529p3 : part 62529 3 = true := by decide +kernel
theorem tested62529 : Done 62529 62530 := one (join at62529p0 at62529p1 at62529p2 at62529p3)
theorem at62530 : job kept 62530 = true := by decide +kernel
theorem tested62530 : Done 62530 62531 := one at62530
theorem at62531 : job kept 62531 = true := by decide +kernel
theorem tested62531 : Done 62531 62532 := one at62531
theorem at62532 : job kept 62532 = true := by decide +kernel
theorem tested62532 : Done 62532 62533 := one at62532
theorem at62533 : batch kept 62533 2 = true := by decide +kernel
theorem tested62533 : Done 62533 62535 := lane at62533
theorem at62535 : job kept 62535 = true := by decide +kernel
theorem tested62535 : Done 62535 62536 := one at62535
theorem at62536p0 : part 62536 0 = true := by decide +kernel
theorem at62536p1 : part 62536 1 = true := by decide +kernel
theorem at62536p2 : part 62536 2 = true := by decide +kernel
theorem at62536p3 : part 62536 3 = true := by decide +kernel
theorem tested62536 : Done 62536 62537 := one (join at62536p0 at62536p1 at62536p2 at62536p3)
theorem at62537 : batch kept 62537 2 = true := by decide +kernel
theorem tested62537 : Done 62537 62539 := lane at62537
theorem at62539 : job kept 62539 = true := by decide +kernel
theorem tested62539 : Done 62539 62540 := one at62539
theorem at62540 : batch kept 62540 2 = true := by decide +kernel
theorem tested62540 : Done 62540 62542 := lane at62540
theorem at62542 : batch kept 62542 2 = true := by decide +kernel
theorem tested62542 : Done 62542 62544 := lane at62542
theorem at62544 : job kept 62544 = true := by decide +kernel
theorem tested62544 : Done 62544 62545 := one at62544
theorem at62545p0 : part 62545 0 = true := by decide +kernel
theorem at62545p1 : part 62545 1 = true := by decide +kernel
theorem at62545p2 : part 62545 2 = true := by decide +kernel
theorem at62545p3 : part 62545 3 = true := by decide +kernel
theorem tested62545 : Done 62545 62546 := one (join at62545p0 at62545p1 at62545p2 at62545p3)
theorem at62546 : batch kept 62546 2 = true := by decide +kernel
theorem tested62546 : Done 62546 62548 := lane at62546
theorem at62548 : job kept 62548 = true := by decide +kernel
theorem tested62548 : Done 62548 62549 := one at62548
theorem at62549 : batch kept 62549 2 = true := by decide +kernel
theorem tested62549 : Done 62549 62551 := lane at62549
theorem at62551 : job kept 62551 = true := by decide +kernel
theorem tested62551 : Done 62551 62552 := one at62551
theorem at62552 : job kept 62552 = true := by decide +kernel
theorem tested62552 : Done 62552 62553 := one at62552
theorem at62553 : job kept 62553 = true := by decide +kernel
theorem tested62553 : Done 62553 62554 := one at62553
theorem at62554p0 : part 62554 0 = true := by decide +kernel
theorem at62554p1 : part 62554 1 = true := by decide +kernel
theorem at62554p2 : part 62554 2 = true := by decide +kernel
theorem at62554p3 : part 62554 3 = true := by decide +kernel
theorem tested62554 : Done 62554 62555 := one (join at62554p0 at62554p1 at62554p2 at62554p3)
theorem at62555 : job kept 62555 = true := by decide +kernel
theorem tested62555 : Done 62555 62556 := one at62555
theorem at62556 : job kept 62556 = true := by decide +kernel
theorem tested62556 : Done 62556 62557 := one at62556
theorem at62557 : batch kept 62557 3 = true := by decide +kernel
theorem tested62557 : Done 62557 62560 := lane at62557
theorem at62560p0 : part 62560 0 = true := by decide +kernel
theorem at62560p1 : part 62560 1 = true := by decide +kernel
theorem at62560p2 : part 62560 2 = true := by decide +kernel
theorem at62560p3 : part 62560 3 = true := by decide +kernel
theorem tested62560 : Done 62560 62561 := one (join at62560p0 at62560p1 at62560p2 at62560p3)
theorem at62561 : job kept 62561 = true := by decide +kernel
theorem tested62561 : Done 62561 62562 := one at62561
theorem at62562 : batch kept 62562 2 = true := by decide +kernel
theorem tested62562 : Done 62562 62564 := lane at62562
theorem at62564 : job kept 62564 = true := by decide +kernel
theorem tested62564 : Done 62564 62565 := one at62564
theorem at62565 : job kept 62565 = true := by decide +kernel
theorem tested62565 : Done 62565 62566 := one at62565
theorem at62566 : job kept 62566 = true := by decide +kernel
theorem tested62566 : Done 62566 62567 := one at62566
theorem at62567 : job kept 62567 = true := by decide +kernel
theorem tested62567 : Done 62567 62568 := one at62567
theorem at62568 : job kept 62568 = true := by decide +kernel
theorem tested62568 : Done 62568 62569 := one at62568
theorem at62569p0 : part 62569 0 = true := by decide +kernel
theorem at62569p1 : part 62569 1 = true := by decide +kernel
theorem at62569p2 : part 62569 2 = true := by decide +kernel
theorem at62569p3 : part 62569 3 = true := by decide +kernel
theorem tested62569 : Done 62569 62570 := one (join at62569p0 at62569p1 at62569p2 at62569p3)
theorem at62570 : batch kept 62570 2 = true := by decide +kernel
theorem tested62570 : Done 62570 62572 := lane at62570
theorem at62572 : job kept 62572 = true := by decide +kernel
theorem tested62572 : Done 62572 62573 := one at62572
theorem at62573 : job kept 62573 = true := by decide +kernel
theorem tested62573 : Done 62573 62574 := one at62573
theorem at62574 : job kept 62574 = true := by decide +kernel
theorem tested62574 : Done 62574 62575 := one at62574
theorem at62575 : job kept 62575 = true := by decide +kernel
theorem tested62575 : Done 62575 62576 := one at62575
theorem at62576 : job kept 62576 = true := by decide +kernel
theorem tested62576 : Done 62576 62577 := one at62576
theorem at62577 : job kept 62577 = true := by decide +kernel
theorem tested62577 : Done 62577 62578 := one at62577
theorem at62578 : batch kept 62578 2 = true := by decide +kernel
theorem tested62578 : Done 62578 62580 := lane at62578
theorem at62580 : job kept 62580 = true := by decide +kernel
theorem tested62580 : Done 62580 62581 := one at62580
theorem at62581 : job kept 62581 = true := by decide +kernel
theorem tested62581 : Done 62581 62582 := one at62581
theorem at62582 : batch kept 62582 2 = true := by decide +kernel
theorem tested62582 : Done 62582 62584 := lane at62582
theorem at62584p0 : part 62584 0 = true := by decide +kernel
theorem at62584p1 : part 62584 1 = true := by decide +kernel
theorem at62584p2 : part 62584 2 = true := by decide +kernel
theorem at62584p3 : part 62584 3 = true := by decide +kernel
theorem tested62584 : Done 62584 62585 := one (join at62584p0 at62584p1 at62584p2 at62584p3)
theorem at62585 : job kept 62585 = true := by decide +kernel
theorem tested62585 : Done 62585 62586 := one at62585
theorem at62586 : job kept 62586 = true := by decide +kernel
theorem tested62586 : Done 62586 62587 := one at62586
theorem at62587 : batch kept 62587 2 = true := by decide +kernel
theorem tested62587 : Done 62587 62589 := lane at62587
theorem at62589 : job kept 62589 = true := by decide +kernel
theorem tested62589 : Done 62589 62590 := one at62589
theorem at62590 : job kept 62590 = true := by decide +kernel
theorem tested62590 : Done 62590 62591 := one at62590
theorem at62591 : batch kept 62591 2 = true := by decide +kernel
theorem tested62591 : Done 62591 62593 := lane at62591
theorem at62593p0 : part 62593 0 = true := by decide +kernel
theorem at62593p1 : part 62593 1 = true := by decide +kernel
theorem at62593p2 : part 62593 2 = true := by decide +kernel
theorem at62593p3 : part 62593 3 = true := by decide +kernel
theorem tested62593 : Done 62593 62594 := one (join at62593p0 at62593p1 at62593p2 at62593p3)
theorem at62594 : batch kept 62594 2 = true := by decide +kernel
theorem tested62594 : Done 62594 62596 := lane at62594
theorem at62596p0 : part 62596 0 = true := by decide +kernel
theorem at62596p1 : part 62596 1 = true := by decide +kernel
theorem at62596p2 : part 62596 2 = true := by decide +kernel
theorem at62596p3 : part 62596 3 = true := by decide +kernel
theorem tested62596 : Done 62596 62597 := one (join at62596p0 at62596p1 at62596p2 at62596p3)
theorem at62597 : batch kept 62597 2 = true := by decide +kernel
theorem tested62597 : Done 62597 62599 := lane at62597
theorem at62599 : job kept 62599 = true := by decide +kernel
theorem tested62599 : Done 62599 62600 := one at62599
theorem at62600 : job kept 62600 = true := by decide +kernel
theorem tested62600 : Done 62600 62601 := one at62600
theorem at62601p0 : part 62601 0 = true := by decide +kernel
theorem at62601p1 : part 62601 1 = true := by decide +kernel
theorem at62601p2 : part 62601 2 = true := by decide +kernel
theorem at62601p3 : part 62601 3 = true := by decide +kernel
theorem tested62601 : Done 62601 62602 := one (join at62601p0 at62601p1 at62601p2 at62601p3)
theorem at62602 : job kept 62602 = true := by decide +kernel
theorem tested62602 : Done 62602 62603 := one at62602
theorem at62603 : job kept 62603 = true := by decide +kernel
theorem tested62603 : Done 62603 62604 := one at62603
theorem at62604 : job kept 62604 = true := by decide +kernel
theorem tested62604 : Done 62604 62605 := one at62604
theorem at62605 : batch kept 62605 2 = true := by decide +kernel
theorem tested62605 : Done 62605 62607 := lane at62605
theorem at62607 : job kept 62607 = true := by decide +kernel
theorem tested62607 : Done 62607 62608 := one at62607
theorem at62608 : job kept 62608 = true := by decide +kernel
theorem tested62608 : Done 62608 62609 := one at62608
theorem at62609 : job kept 62609 = true := by decide +kernel
theorem tested62609 : Done 62609 62610 := one at62609
theorem at62610 : job kept 62610 = true := by decide +kernel
theorem tested62610 : Done 62610 62611 := one at62610
theorem at62611 : batch kept 62611 2 = true := by decide +kernel
theorem tested62611 : Done 62611 62613 := lane at62611
theorem at62613 : job kept 62613 = true := by decide +kernel
theorem tested62613 : Done 62613 62614 := one at62613
theorem at62614p0 : part 62614 0 = true := by decide +kernel
theorem at62614p1 : part 62614 1 = true := by decide +kernel
theorem at62614p2 : part 62614 2 = true := by decide +kernel
theorem at62614p3 : part 62614 3 = true := by decide +kernel
theorem tested62614 : Done 62614 62615 := one (join at62614p0 at62614p1 at62614p2 at62614p3)
theorem at62615 : job kept 62615 = true := by decide +kernel
theorem tested62615 : Done 62615 62616 := one at62615
theorem at62616 : job kept 62616 = true := by decide +kernel
theorem tested62616 : Done 62616 62617 := one at62616
theorem at62617p0 : part 62617 0 = true := by decide +kernel
theorem at62617p1 : part 62617 1 = true := by decide +kernel
theorem at62617p2 : part 62617 2 = true := by decide +kernel
theorem at62617p3 : part 62617 3 = true := by decide +kernel
theorem tested62617 : Done 62617 62618 := one (join at62617p0 at62617p1 at62617p2 at62617p3)
theorem at62618 : batch kept 62618 2 = true := by decide +kernel
theorem tested62618 : Done 62618 62620 := lane at62618
theorem at62620 : job kept 62620 = true := by decide +kernel
theorem tested62620 : Done 62620 62621 := one at62620
theorem at62621 : batch kept 62621 2 = true := by decide +kernel
theorem tested62621 : Done 62621 62623 := lane at62621
theorem at62623 : job kept 62623 = true := by decide +kernel
theorem tested62623 : Done 62623 62624 := one at62623
theorem at62624 : job kept 62624 = true := by decide +kernel
theorem tested62624 : Done 62624 62625 := one at62624
theorem at62625 : job kept 62625 = true := by decide +kernel
theorem tested62625 : Done 62625 62626 := one at62625
theorem at62626 : job kept 62626 = true := by decide +kernel
theorem tested62626 : Done 62626 62627 := one at62626
theorem at62627 : job kept 62627 = true := by decide +kernel
theorem tested62627 : Done 62627 62628 := one at62627
theorem at62628 : job kept 62628 = true := by decide +kernel
theorem tested62628 : Done 62628 62629 := one at62628
theorem at62629 : job kept 62629 = true := by decide +kernel
theorem tested62629 : Done 62629 62630 := one at62629
theorem at62630 : batch kept 62630 2 = true := by decide +kernel
theorem tested62630 : Done 62630 62632 := lane at62630
theorem at62632 : job kept 62632 = true := by decide +kernel
theorem tested62632 : Done 62632 62633 := one at62632
theorem at62633 : job kept 62633 = true := by decide +kernel
theorem tested62633 : Done 62633 62634 := one at62633
theorem at62634 : job kept 62634 = true := by decide +kernel
theorem tested62634 : Done 62634 62635 := one at62634
theorem at62635 : job kept 62635 = true := by decide +kernel
theorem tested62635 : Done 62635 62636 := one at62635
theorem at62636 : batch kept 62636 2 = true := by decide +kernel
theorem tested62636 : Done 62636 62638 := lane at62636
theorem at62638 : job kept 62638 = true := by decide +kernel
theorem tested62638 : Done 62638 62639 := one at62638
theorem at62639 : batch kept 62639 2 = true := by decide +kernel
theorem tested62639 : Done 62639 62641 := lane at62639
theorem at62641p0 : part 62641 0 = true := by decide +kernel
theorem at62641p1 : part 62641 1 = true := by decide +kernel
theorem at62641p2 : part 62641 2 = true := by decide +kernel
theorem at62641p3 : part 62641 3 = true := by decide +kernel
theorem tested62641 : Done 62641 62642 := one (join at62641p0 at62641p1 at62641p2 at62641p3)
theorem at62642 : batch kept 62642 2 = true := by decide +kernel
theorem tested62642 : Done 62642 62644 := lane at62642
theorem at62644p0 : part 62644 0 = true := by decide +kernel
theorem at62644p1 : part 62644 1 = true := by decide +kernel
theorem at62644p2 : part 62644 2 = true := by decide +kernel
theorem at62644p3 : part 62644 3 = true := by decide +kernel
theorem tested62644 : Done 62644 62645 := one (join at62644p0 at62644p1 at62644p2 at62644p3)
theorem at62645 : job kept 62645 = true := by decide +kernel
theorem tested62645 : Done 62645 62646 := one at62645
theorem at62646 : job kept 62646 = true := by decide +kernel
theorem tested62646 : Done 62646 62647 := one at62646
theorem at62647 : batch kept 62647 2 = true := by decide +kernel
theorem tested62647 : Done 62647 62649 := lane at62647
theorem at62649p0 : part 62649 0 = true := by decide +kernel
theorem at62649p1 : part 62649 1 = true := by decide +kernel
theorem at62649p2 : part 62649 2 = true := by decide +kernel
theorem at62649p3 : part 62649 3 = true := by decide +kernel
theorem tested62649 : Done 62649 62650 := one (join at62649p0 at62649p1 at62649p2 at62649p3)
theorem at62650 : job kept 62650 = true := by decide +kernel
theorem tested62650 : Done 62650 62651 := one at62650
theorem at62651 : job kept 62651 = true := by decide +kernel
theorem tested62651 : Done 62651 62652 := one at62651
theorem at62652 : job kept 62652 = true := by decide +kernel
theorem tested62652 : Done 62652 62653 := one at62652
theorem at62653 : batch kept 62653 2 = true := by decide +kernel
theorem tested62653 : Done 62653 62655 := lane at62653
theorem at62655 : job kept 62655 = true := by decide +kernel
theorem tested62655 : Done 62655 62656 := one at62655
theorem at62656p0 : part 62656 0 = true := by decide +kernel
theorem at62656p1 : part 62656 1 = true := by decide +kernel
theorem at62656p2 : part 62656 2 = true := by decide +kernel
theorem at62656p3 : part 62656 3 = true := by decide +kernel
theorem tested62656 : Done 62656 62657 := one (join at62656p0 at62656p1 at62656p2 at62656p3)
theorem at62657 : batch kept 62657 2 = true := by decide +kernel
theorem tested62657 : Done 62657 62659 := lane at62657
theorem at62659 : job kept 62659 = true := by decide +kernel
theorem tested62659 : Done 62659 62660 := one at62659
theorem at62660 : batch kept 62660 2 = true := by decide +kernel
theorem tested62660 : Done 62660 62662 := lane at62660
theorem at62662 : batch kept 62662 2 = true := by decide +kernel
theorem tested62662 : Done 62662 62664 := lane at62662
theorem at62664 : job kept 62664 = true := by decide +kernel
theorem tested62664 : Done 62664 62665 := one at62664
theorem at62665p0 : part 62665 0 = true := by decide +kernel
theorem at62665p1 : part 62665 1 = true := by decide +kernel
theorem at62665p2 : part 62665 2 = true := by decide +kernel
theorem at62665p3 : part 62665 3 = true := by decide +kernel
theorem tested62665 : Done 62665 62666 := one (join at62665p0 at62665p1 at62665p2 at62665p3)
theorem at62666 : batch kept 62666 2 = true := by decide +kernel
theorem tested62666 : Done 62666 62668 := lane at62666
theorem at62668 : job kept 62668 = true := by decide +kernel
theorem tested62668 : Done 62668 62669 := one at62668
theorem at62669 : job kept 62669 = true := by decide +kernel
theorem tested62669 : Done 62669 62670 := one at62669
theorem at62670 : job kept 62670 = true := by decide +kernel
theorem tested62670 : Done 62670 62671 := one at62670
theorem at62671 : job kept 62671 = true := by decide +kernel
theorem tested62671 : Done 62671 62672 := one at62671
theorem at62672 : job kept 62672 = true := by decide +kernel
theorem tested62672 : Done 62672 62673 := one at62672
theorem at62673 : job kept 62673 = true := by decide +kernel
theorem tested62673 : Done 62673 62674 := one at62673
theorem at62674 : job kept 62674 = true := by decide +kernel
theorem tested62674 : Done 62674 62675 := one at62674
theorem at62675 : job kept 62675 = true := by decide +kernel
theorem tested62675 : Done 62675 62676 := one at62675
theorem at62676 : job kept 62676 = true := by decide +kernel
theorem tested62676 : Done 62676 62677 := one at62676
theorem at62677 : batch kept 62677 2 = true := by decide +kernel
theorem tested62677 : Done 62677 62679 := lane at62677
theorem at62679 : job kept 62679 = true := by decide +kernel
theorem tested62679 : Done 62679 62680 := one at62679
theorem at62680p0 : part 62680 0 = true := by decide +kernel
theorem at62680p1 : part 62680 1 = true := by decide +kernel
theorem at62680p2 : part 62680 2 = true := by decide +kernel
theorem at62680p3 : part 62680 3 = true := by decide +kernel
theorem tested62680 : Done 62680 62681 := one (join at62680p0 at62680p1 at62680p2 at62680p3)

theorem page62410 : Done 62410 62681 :=
  (pair (pair (pair (pair (pair (pair (pair tested62410 (pair tested62411 tested62413)) (pair tested62414 (pair tested62416 tested62417))) (pair (pair tested62419 (pair tested62420 tested62421)) (pair (pair tested62422 tested62424) (pair tested62425 tested62426)))) (pair (pair (pair tested62428 (pair tested62429 tested62431)) (pair tested62432 (pair tested62433 tested62434))) (pair (pair tested62435 (pair tested62436 tested62437)) (pair (pair tested62439 tested62440) (pair tested62441 tested62442))))) (pair (pair (pair (pair tested62443 (pair tested62445 tested62446)) (pair tested62447 (pair tested62448 tested62449))) (pair (pair tested62450 (pair tested62452 tested62453)) (pair (pair tested62455 tested62456) (pair tested62457 tested62458)))) (pair (pair (pair tested62460 (pair tested62461 tested62463)) (pair (pair tested62464 tested62465) (pair tested62466 tested62467))) (pair (pair tested62469 (pair tested62470 tested62471)) (pair (pair tested62473 tested62474) (pair tested62476 tested62477)))))) (pair (pair (pair (pair (pair tested62479 (pair tested62480 tested62481)) (pair tested62482 (pair tested62484 tested62485))) (pair (pair tested62487 (pair tested62488 tested62489)) (pair (pair tested62490 tested62491) (pair tested62492 tested62494)))) (pair (pair (pair tested62495 (pair tested62496 tested62497)) (pair (pair tested62498 tested62500) (pair tested62501 tested62503))) (pair (pair tested62504 (pair tested62505 tested62506)) (pair (pair tested62507 tested62509) (pair tested62510 tested62511))))) (pair (pair (pair (pair tested62512 (pair tested62513 tested62514)) (pair tested62515 (pair tested62516 tested62518))) (pair (pair tested62519 (pair tested62520 tested62521)) (pair (pair tested62522 tested62524) (pair tested62525 tested62526)))) (pair (pair (pair tested62527 (pair tested62529 tested62530)) (pair (pair tested62531 tested62532) (pair tested62533 tested62535))) (pair (pair tested62536 (pair tested62537 tested62539)) (pair (pair tested62540 tested62542) (pair tested62544 tested62545))))))) (pair (pair (pair (pair (pair (pair tested62546 (pair tested62548 tested62549)) (pair tested62551 (pair tested62552 tested62553))) (pair (pair tested62554 (pair tested62555 tested62556)) (pair (pair tested62557 tested62560) (pair tested62561 tested62562)))) (pair (pair (pair tested62564 (pair tested62565 tested62566)) (pair (pair tested62567 tested62568) (pair tested62569 tested62570))) (pair (pair tested62572 (pair tested62573 tested62574)) (pair (pair tested62575 tested62576) (pair tested62577 tested62578))))) (pair (pair (pair (pair tested62580 (pair tested62581 tested62582)) (pair tested62584 (pair tested62585 tested62586))) (pair (pair tested62587 (pair tested62589 tested62590)) (pair (pair tested62591 tested62593) (pair tested62594 tested62596)))) (pair (pair (pair tested62597 (pair tested62599 tested62600)) (pair (pair tested62601 tested62602) (pair tested62603 tested62604))) (pair (pair tested62605 (pair tested62607 tested62608)) (pair (pair tested62609 tested62610) (pair tested62611 tested62613)))))) (pair (pair (pair (pair (pair tested62614 (pair tested62615 tested62616)) (pair tested62617 (pair tested62618 tested62620))) (pair (pair tested62621 (pair tested62623 tested62624)) (pair (pair tested62625 tested62626) (pair tested62627 tested62628)))) (pair (pair (pair tested62629 (pair tested62630 tested62632)) (pair (pair tested62633 tested62634) (pair tested62635 tested62636))) (pair (pair tested62638 (pair tested62639 tested62641)) (pair (pair tested62642 tested62644) (pair tested62645 tested62646))))) (pair (pair (pair (pair tested62647 (pair tested62649 tested62650)) (pair tested62651 (pair tested62652 tested62653))) (pair (pair tested62655 (pair tested62656 tested62657)) (pair (pair tested62659 tested62660) (pair tested62662 tested62664)))) (pair (pair (pair tested62665 (pair tested62666 tested62668)) (pair (pair tested62669 tested62670) (pair tested62671 tested62672))) (pair (pair tested62673 (pair tested62674 tested62675)) (pair (pair tested62676 tested62677) (pair tested62679 tested62680))))))))

end A366724.Junco
#print axioms A366724.Junco.page62410
