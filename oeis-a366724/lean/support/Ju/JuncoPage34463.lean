import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at34463 : job kept 34463 = true := by decide +kernel
theorem tested34463 : Done 34463 34464 := one at34463
theorem at34464 : job kept 34464 = true := by decide +kernel
theorem tested34464 : Done 34464 34465 := one at34464
theorem at34465p0 : part 34465 0 = true := by decide +kernel
theorem at34465p1 : part 34465 1 = true := by decide +kernel
theorem at34465p2 : part 34465 2 = true := by decide +kernel
theorem at34465p3 : part 34465 3 = true := by decide +kernel
theorem tested34465 : Done 34465 34466 := one (join at34465p0 at34465p1 at34465p2 at34465p3)
theorem at34466 : batch kept 34466 2 = true := by decide +kernel
theorem tested34466 : Done 34466 34468 := lane at34466
theorem at34468 : job kept 34468 = true := by decide +kernel
theorem tested34468 : Done 34468 34469 := one at34468
theorem at34469 : job kept 34469 = true := by decide +kernel
theorem tested34469 : Done 34469 34470 := one at34469
theorem at34470 : job kept 34470 = true := by decide +kernel
theorem tested34470 : Done 34470 34471 := one at34470
theorem at34471 : job kept 34471 = true := by decide +kernel
theorem tested34471 : Done 34471 34472 := one at34471
theorem at34472 : job kept 34472 = true := by decide +kernel
theorem tested34472 : Done 34472 34473 := one at34472
theorem at34473 : job kept 34473 = true := by decide +kernel
theorem tested34473 : Done 34473 34474 := one at34473
theorem at34474p0 : part 34474 0 = true := by decide +kernel
theorem at34474p1 : part 34474 1 = true := by decide +kernel
theorem at34474p2 : part 34474 2 = true := by decide +kernel
theorem at34474p3 : part 34474 3 = true := by decide +kernel
theorem tested34474 : Done 34474 34475 := one (join at34474p0 at34474p1 at34474p2 at34474p3)
theorem at34475 : job kept 34475 = true := by decide +kernel
theorem tested34475 : Done 34475 34476 := one at34475
theorem at34476p0 : part 34476 0 = true := by decide +kernel
theorem at34476p1 : part 34476 1 = true := by decide +kernel
theorem at34476p2 : part 34476 2 = true := by decide +kernel
theorem at34476p3 : part 34476 3 = true := by decide +kernel
theorem tested34476 : Done 34476 34477 := one (join at34476p0 at34476p1 at34476p2 at34476p3)
theorem at34477 : job kept 34477 = true := by decide +kernel
theorem tested34477 : Done 34477 34478 := one at34477
theorem at34478 : batch kept 34478 2 = true := by decide +kernel
theorem tested34478 : Done 34478 34480 := lane at34478
theorem at34480p0 : part 34480 0 = true := by decide +kernel
theorem at34480p1 : part 34480 1 = true := by decide +kernel
theorem at34480p2 : part 34480 2 = true := by decide +kernel
theorem at34480p3 : part 34480 3 = true := by decide +kernel
theorem tested34480 : Done 34480 34481 := one (join at34480p0 at34480p1 at34480p2 at34480p3)
theorem at34481 : job kept 34481 = true := by decide +kernel
theorem tested34481 : Done 34481 34482 := one at34481
theorem at34482 : job kept 34482 = true := by decide +kernel
theorem tested34482 : Done 34482 34483 := one at34482
theorem at34483 : job kept 34483 = true := by decide +kernel
theorem tested34483 : Done 34483 34484 := one at34483
theorem at34484 : job kept 34484 = true := by decide +kernel
theorem tested34484 : Done 34484 34485 := one at34484
theorem at34485 : job kept 34485 = true := by decide +kernel
theorem tested34485 : Done 34485 34486 := one at34485
theorem at34486p0 : part 34486 0 = true := by decide +kernel
theorem at34486p1 : part 34486 1 = true := by decide +kernel
theorem at34486p2 : part 34486 2 = true := by decide +kernel
theorem at34486p3 : part 34486 3 = true := by decide +kernel
theorem tested34486 : Done 34486 34487 := one (join at34486p0 at34486p1 at34486p2 at34486p3)
theorem at34487 : job kept 34487 = true := by decide +kernel
theorem tested34487 : Done 34487 34488 := one at34487
theorem at34488 : job kept 34488 = true := by decide +kernel
theorem tested34488 : Done 34488 34489 := one at34488
theorem at34489p0 : part 34489 0 = true := by decide +kernel
theorem at34489p1 : part 34489 1 = true := by decide +kernel
theorem at34489p2 : part 34489 2 = true := by decide +kernel
theorem at34489p3 : part 34489 3 = true := by decide +kernel
theorem tested34489 : Done 34489 34490 := one (join at34489p0 at34489p1 at34489p2 at34489p3)
theorem at34490 : job kept 34490 = true := by decide +kernel
theorem tested34490 : Done 34490 34491 := one at34490
theorem at34491 : job kept 34491 = true := by decide +kernel
theorem tested34491 : Done 34491 34492 := one at34491
theorem at34492 : job kept 34492 = true := by decide +kernel
theorem tested34492 : Done 34492 34493 := one at34492
theorem at34493 : job kept 34493 = true := by decide +kernel
theorem tested34493 : Done 34493 34494 := one at34493
theorem at34494 : job kept 34494 = true := by decide +kernel
theorem tested34494 : Done 34494 34495 := one at34494
theorem at34495 : job kept 34495 = true := by decide +kernel
theorem tested34495 : Done 34495 34496 := one at34495
theorem at34496 : job kept 34496 = true := by decide +kernel
theorem tested34496 : Done 34496 34497 := one at34496
theorem at34497 : job kept 34497 = true := by decide +kernel
theorem tested34497 : Done 34497 34498 := one at34497
theorem at34498 : job kept 34498 = true := by decide +kernel
theorem tested34498 : Done 34498 34499 := one at34498
theorem at34499 : job kept 34499 = true := by decide +kernel
theorem tested34499 : Done 34499 34500 := one at34499
theorem at34500 : job kept 34500 = true := by decide +kernel
theorem tested34500 : Done 34500 34501 := one at34500
theorem at34501 : job kept 34501 = true := by decide +kernel
theorem tested34501 : Done 34501 34502 := one at34501
theorem at34502 : batch kept 34502 2 = true := by decide +kernel
theorem tested34502 : Done 34502 34504 := lane at34502
theorem at34504p0 : part 34504 0 = true := by decide +kernel
theorem at34504p1 : part 34504 1 = true := by decide +kernel
theorem at34504p2 : part 34504 2 = true := by decide +kernel
theorem at34504p3 : part 34504 3 = true := by decide +kernel
theorem tested34504 : Done 34504 34505 := one (join at34504p0 at34504p1 at34504p2 at34504p3)
theorem at34505 : job kept 34505 = true := by decide +kernel
theorem tested34505 : Done 34505 34506 := one at34505
theorem at34506 : job kept 34506 = true := by decide +kernel
theorem tested34506 : Done 34506 34507 := one at34506
theorem at34507 : batch kept 34507 2 = true := by decide +kernel
theorem tested34507 : Done 34507 34509 := lane at34507
theorem at34509 : job kept 34509 = true := by decide +kernel
theorem tested34509 : Done 34509 34510 := one at34509
theorem at34510 : job kept 34510 = true := by decide +kernel
theorem tested34510 : Done 34510 34511 := one at34510
theorem at34511 : job kept 34511 = true := by decide +kernel
theorem tested34511 : Done 34511 34512 := one at34511
theorem at34512 : job kept 34512 = true := by decide +kernel
theorem tested34512 : Done 34512 34513 := one at34512
theorem at34513p0 : part 34513 0 = true := by decide +kernel
theorem at34513p1 : part 34513 1 = true := by decide +kernel
theorem at34513p2 : part 34513 2 = true := by decide +kernel
theorem at34513p3 : part 34513 3 = true := by decide +kernel
theorem tested34513 : Done 34513 34514 := one (join at34513p0 at34513p1 at34513p2 at34513p3)
theorem at34514 : batch kept 34514 2 = true := by decide +kernel
theorem tested34514 : Done 34514 34516 := lane at34514
theorem at34516p0 : part 34516 0 = true := by decide +kernel
theorem at34516p1 : part 34516 1 = true := by decide +kernel
theorem at34516p2 : part 34516 2 = true := by decide +kernel
theorem at34516p3 : part 34516 3 = true := by decide +kernel
theorem tested34516 : Done 34516 34517 := one (join at34516p0 at34516p1 at34516p2 at34516p3)
theorem at34517 : job kept 34517 = true := by decide +kernel
theorem tested34517 : Done 34517 34518 := one at34517
theorem at34518 : job kept 34518 = true := by decide +kernel
theorem tested34518 : Done 34518 34519 := one at34518
theorem at34519 : job kept 34519 = true := by decide +kernel
theorem tested34519 : Done 34519 34520 := one at34519
theorem at34520 : job kept 34520 = true := by decide +kernel
theorem tested34520 : Done 34520 34521 := one at34520
theorem at34521p0 : part 34521 0 = true := by decide +kernel
theorem at34521p1 : part 34521 1 = true := by decide +kernel
theorem at34521p2 : part 34521 2 = true := by decide +kernel
theorem at34521p3 : part 34521 3 = true := by decide +kernel
theorem tested34521 : Done 34521 34522 := one (join at34521p0 at34521p1 at34521p2 at34521p3)
theorem at34522 : job kept 34522 = true := by decide +kernel
theorem tested34522 : Done 34522 34523 := one at34522
theorem at34523 : job kept 34523 = true := by decide +kernel
theorem tested34523 : Done 34523 34524 := one at34523
theorem at34524 : job kept 34524 = true := by decide +kernel
theorem tested34524 : Done 34524 34525 := one at34524
theorem at34525 : job kept 34525 = true := by decide +kernel
theorem tested34525 : Done 34525 34526 := one at34525
theorem at34526 : batch kept 34526 2 = true := by decide +kernel
theorem tested34526 : Done 34526 34528 := lane at34526
theorem at34528 : job kept 34528 = true := by decide +kernel
theorem tested34528 : Done 34528 34529 := one at34528
theorem at34529 : job kept 34529 = true := by decide +kernel
theorem tested34529 : Done 34529 34530 := one at34529
theorem at34530 : job kept 34530 = true := by decide +kernel
theorem tested34530 : Done 34530 34531 := one at34530
theorem at34531 : job kept 34531 = true := by decide +kernel
theorem tested34531 : Done 34531 34532 := one at34531
theorem at34532 : job kept 34532 = true := by decide +kernel
theorem tested34532 : Done 34532 34533 := one at34532
theorem at34533 : job kept 34533 = true := by decide +kernel
theorem tested34533 : Done 34533 34534 := one at34533
theorem at34534p0 : part 34534 0 = true := by decide +kernel
theorem at34534p1 : part 34534 1 = true := by decide +kernel
theorem at34534p2 : part 34534 2 = true := by decide +kernel
theorem at34534p3 : part 34534 3 = true := by decide +kernel
theorem tested34534 : Done 34534 34535 := one (join at34534p0 at34534p1 at34534p2 at34534p3)
theorem at34535 : job kept 34535 = true := by decide +kernel
theorem tested34535 : Done 34535 34536 := one at34535
theorem at34536 : job kept 34536 = true := by decide +kernel
theorem tested34536 : Done 34536 34537 := one at34536
theorem at34537p0 : part 34537 0 = true := by decide +kernel
theorem at34537p1 : part 34537 1 = true := by decide +kernel
theorem at34537p2 : part 34537 2 = true := by decide +kernel
theorem at34537p3 : part 34537 3 = true := by decide +kernel
theorem tested34537 : Done 34537 34538 := one (join at34537p0 at34537p1 at34537p2 at34537p3)
theorem at34538 : job kept 34538 = true := by decide +kernel
theorem tested34538 : Done 34538 34539 := one at34538
theorem at34539 : job kept 34539 = true := by decide +kernel
theorem tested34539 : Done 34539 34540 := one at34539
theorem at34540p0 : part 34540 0 = true := by decide +kernel
theorem at34540p1 : part 34540 1 = true := by decide +kernel
theorem at34540p2 : part 34540 2 = true := by decide +kernel
theorem at34540p3 : part 34540 3 = true := by decide +kernel
theorem tested34540 : Done 34540 34541 := one (join at34540p0 at34540p1 at34540p2 at34540p3)
theorem at34541 : batch kept 34541 2 = true := by decide +kernel
theorem tested34541 : Done 34541 34543 := lane at34541
theorem at34543 : job kept 34543 = true := by decide +kernel
theorem tested34543 : Done 34543 34544 := one at34543
theorem at34544 : job kept 34544 = true := by decide +kernel
theorem tested34544 : Done 34544 34545 := one at34544
theorem at34545 : job kept 34545 = true := by decide +kernel
theorem tested34545 : Done 34545 34546 := one at34545
theorem at34546p0 : part 34546 0 = true := by decide +kernel
theorem at34546p1 : part 34546 1 = true := by decide +kernel
theorem at34546p2 : part 34546 2 = true := by decide +kernel
theorem at34546p3 : part 34546 3 = true := by decide +kernel
theorem tested34546 : Done 34546 34547 := one (join at34546p0 at34546p1 at34546p2 at34546p3)
theorem at34547 : job kept 34547 = true := by decide +kernel
theorem tested34547 : Done 34547 34548 := one at34547
theorem at34548 : job kept 34548 = true := by decide +kernel
theorem tested34548 : Done 34548 34549 := one at34548
theorem at34549 : job kept 34549 = true := by decide +kernel
theorem tested34549 : Done 34549 34550 := one at34549
theorem at34550 : job kept 34550 = true := by decide +kernel
theorem tested34550 : Done 34550 34551 := one at34550
theorem at34551 : job kept 34551 = true := by decide +kernel
theorem tested34551 : Done 34551 34552 := one at34551
theorem at34552 : job kept 34552 = true := by decide +kernel
theorem tested34552 : Done 34552 34553 := one at34552
theorem at34553 : job kept 34553 = true := by decide +kernel
theorem tested34553 : Done 34553 34554 := one at34553
theorem at34554 : job kept 34554 = true := by decide +kernel
theorem tested34554 : Done 34554 34555 := one at34554
theorem at34555 : job kept 34555 = true := by decide +kernel
theorem tested34555 : Done 34555 34556 := one at34555
theorem at34556 : batch kept 34556 2 = true := by decide +kernel
theorem tested34556 : Done 34556 34558 := lane at34556
theorem at34558 : job kept 34558 = true := by decide +kernel
theorem tested34558 : Done 34558 34559 := one at34558
theorem at34559 : job kept 34559 = true := by decide +kernel
theorem tested34559 : Done 34559 34560 := one at34559
theorem at34560p0 : part 34560 0 = true := by decide +kernel
theorem at34560p1 : part 34560 1 = true := by decide +kernel
theorem at34560p2 : part 34560 2 = true := by decide +kernel
theorem at34560p3 : part 34560 3 = true := by decide +kernel
theorem tested34560 : Done 34560 34561 := one (join at34560p0 at34560p1 at34560p2 at34560p3)
theorem at34561p0 : part 34561 0 = true := by decide +kernel
theorem at34561p1 : part 34561 1 = true := by decide +kernel
theorem at34561p2 : part 34561 2 = true := by decide +kernel
theorem at34561p3 : part 34561 3 = true := by decide +kernel
theorem tested34561 : Done 34561 34562 := one (join at34561p0 at34561p1 at34561p2 at34561p3)
theorem at34562 : batch kept 34562 2 = true := by decide +kernel
theorem tested34562 : Done 34562 34564 := lane at34562
theorem at34564p0 : part 34564 0 = true := by decide +kernel
theorem at34564p1 : part 34564 1 = true := by decide +kernel
theorem at34564p2 : part 34564 2 = true := by decide +kernel
theorem at34564p3 : part 34564 3 = true := by decide +kernel
theorem tested34564 : Done 34564 34565 := one (join at34564p0 at34564p1 at34564p2 at34564p3)
theorem at34565 : job kept 34565 = true := by decide +kernel
theorem tested34565 : Done 34565 34566 := one at34565
theorem at34566 : job kept 34566 = true := by decide +kernel
theorem tested34566 : Done 34566 34567 := one at34566
theorem at34567 : job kept 34567 = true := by decide +kernel
theorem tested34567 : Done 34567 34568 := one at34567
theorem at34568 : job kept 34568 = true := by decide +kernel
theorem tested34568 : Done 34568 34569 := one at34568
theorem at34569p0 : part 34569 0 = true := by decide +kernel
theorem at34569p1 : part 34569 1 = true := by decide +kernel
theorem at34569p2 : part 34569 2 = true := by decide +kernel
theorem at34569p3 : part 34569 3 = true := by decide +kernel
theorem tested34569 : Done 34569 34570 := one (join at34569p0 at34569p1 at34569p2 at34569p3)
theorem at34570 : job kept 34570 = true := by decide +kernel
theorem tested34570 : Done 34570 34571 := one at34570
theorem at34571 : job kept 34571 = true := by decide +kernel
theorem tested34571 : Done 34571 34572 := one at34571
theorem at34572 : job kept 34572 = true := by decide +kernel
theorem tested34572 : Done 34572 34573 := one at34572
theorem at34573 : job kept 34573 = true := by decide +kernel
theorem tested34573 : Done 34573 34574 := one at34573
theorem at34574 : job kept 34574 = true := by decide +kernel
theorem tested34574 : Done 34574 34575 := one at34574
theorem at34575 : job kept 34575 = true := by decide +kernel
theorem tested34575 : Done 34575 34576 := one at34575
theorem at34576p0 : part 34576 0 = true := by decide +kernel
theorem at34576p1 : part 34576 1 = true := by decide +kernel
theorem at34576p2 : part 34576 2 = true := by decide +kernel
theorem at34576p3 : part 34576 3 = true := by decide +kernel
theorem tested34576 : Done 34576 34577 := one (join at34576p0 at34576p1 at34576p2 at34576p3)
theorem at34577 : batch kept 34577 2 = true := by decide +kernel
theorem tested34577 : Done 34577 34579 := lane at34577
theorem at34579 : job kept 34579 = true := by decide +kernel
theorem tested34579 : Done 34579 34580 := one at34579
theorem at34580 : job kept 34580 = true := by decide +kernel
theorem tested34580 : Done 34580 34581 := one at34580
theorem at34581 : job kept 34581 = true := by decide +kernel
theorem tested34581 : Done 34581 34582 := one at34581
theorem at34582 : job kept 34582 = true := by decide +kernel
theorem tested34582 : Done 34582 34583 := one at34582
theorem at34583 : job kept 34583 = true := by decide +kernel
theorem tested34583 : Done 34583 34584 := one at34583
theorem at34584p0 : part 34584 0 = true := by decide +kernel
theorem at34584p1 : part 34584 1 = true := by decide +kernel
theorem at34584p2 : part 34584 2 = true := by decide +kernel
theorem at34584p3 : part 34584 3 = true := by decide +kernel
theorem tested34584 : Done 34584 34585 := one (join at34584p0 at34584p1 at34584p2 at34584p3)
theorem at34585p0 : part 34585 0 = true := by decide +kernel
theorem at34585p1 : part 34585 1 = true := by decide +kernel
theorem at34585p2 : part 34585 2 = true := by decide +kernel
theorem at34585p3 : part 34585 3 = true := by decide +kernel
theorem tested34585 : Done 34585 34586 := one (join at34585p0 at34585p1 at34585p2 at34585p3)
theorem at34586 : batch kept 34586 2 = true := by decide +kernel
theorem tested34586 : Done 34586 34588 := lane at34586
theorem at34588p0 : part 34588 0 = true := by decide +kernel
theorem at34588p1 : part 34588 1 = true := by decide +kernel
theorem at34588p2 : part 34588 2 = true := by decide +kernel
theorem at34588p3 : part 34588 3 = true := by decide +kernel
theorem tested34588 : Done 34588 34589 := one (join at34588p0 at34588p1 at34588p2 at34588p3)
theorem at34589 : job kept 34589 = true := by decide +kernel
theorem tested34589 : Done 34589 34590 := one at34589
theorem at34590 : job kept 34590 = true := by decide +kernel
theorem tested34590 : Done 34590 34591 := one at34590
theorem at34591 : job kept 34591 = true := by decide +kernel
theorem tested34591 : Done 34591 34592 := one at34591
theorem at34592 : job kept 34592 = true := by decide +kernel
theorem tested34592 : Done 34592 34593 := one at34592
theorem at34593p0 : part 34593 0 = true := by decide +kernel
theorem at34593p1 : part 34593 1 = true := by decide +kernel
theorem at34593p2 : part 34593 2 = true := by decide +kernel
theorem at34593p3 : part 34593 3 = true := by decide +kernel
theorem tested34593 : Done 34593 34594 := one (join at34593p0 at34593p1 at34593p2 at34593p3)
theorem at34594p0 : part 34594 0 = true := by decide +kernel
theorem at34594p1 : part 34594 1 = true := by decide +kernel
theorem at34594p2 : part 34594 2 = true := by decide +kernel
theorem at34594p3 : part 34594 3 = true := by decide +kernel
theorem tested34594 : Done 34594 34595 := one (join at34594p0 at34594p1 at34594p2 at34594p3)
theorem at34595 : job kept 34595 = true := by decide +kernel
theorem tested34595 : Done 34595 34596 := one at34595
theorem at34596p0 : part 34596 0 = true := by decide +kernel
theorem at34596p1 : part 34596 1 = true := by decide +kernel
theorem at34596p2 : part 34596 2 = true := by decide +kernel
theorem at34596p3 : part 34596 3 = true := by decide +kernel
theorem tested34596 : Done 34596 34597 := one (join at34596p0 at34596p1 at34596p2 at34596p3)
theorem at34597 : batch kept 34597 2 = true := by decide +kernel
theorem tested34597 : Done 34597 34599 := lane at34597
theorem at34599 : job kept 34599 = true := by decide +kernel
theorem tested34599 : Done 34599 34600 := one at34599
theorem at34600p0 : part 34600 0 = true := by decide +kernel
theorem at34600p1 : part 34600 1 = true := by decide +kernel
theorem at34600p2 : part 34600 2 = true := by decide +kernel
theorem at34600p3 : part 34600 3 = true := by decide +kernel
theorem tested34600 : Done 34600 34601 := one (join at34600p0 at34600p1 at34600p2 at34600p3)
theorem at34601 : job kept 34601 = true := by decide +kernel
theorem tested34601 : Done 34601 34602 := one at34601
theorem at34602 : job kept 34602 = true := by decide +kernel
theorem tested34602 : Done 34602 34603 := one at34602
theorem at34603 : job kept 34603 = true := by decide +kernel
theorem tested34603 : Done 34603 34604 := one at34603
theorem at34604 : batch kept 34604 2 = true := by decide +kernel
theorem tested34604 : Done 34604 34606 := lane at34604
theorem at34606p0 : part 34606 0 = true := by decide +kernel
theorem at34606p1 : part 34606 1 = true := by decide +kernel
theorem at34606p2 : part 34606 2 = true := by decide +kernel
theorem at34606p3 : part 34606 3 = true := by decide +kernel
theorem tested34606 : Done 34606 34607 := one (join at34606p0 at34606p1 at34606p2 at34606p3)
theorem at34607 : batch kept 34607 2 = true := by decide +kernel
theorem tested34607 : Done 34607 34609 := lane at34607
theorem at34609p0 : part 34609 0 = true := by decide +kernel
theorem at34609p1 : part 34609 1 = true := by decide +kernel
theorem at34609p2 : part 34609 2 = true := by decide +kernel
theorem at34609p3 : part 34609 3 = true := by decide +kernel
theorem tested34609 : Done 34609 34610 := one (join at34609p0 at34609p1 at34609p2 at34609p3)
theorem at34610 : job kept 34610 = true := by decide +kernel
theorem tested34610 : Done 34610 34611 := one at34610
theorem at34611 : job kept 34611 = true := by decide +kernel
theorem tested34611 : Done 34611 34612 := one at34611
theorem at34612 : job kept 34612 = true := by decide +kernel
theorem tested34612 : Done 34612 34613 := one at34612
theorem at34613 : job kept 34613 = true := by decide +kernel
theorem tested34613 : Done 34613 34614 := one at34613
theorem at34614 : job kept 34614 = true := by decide +kernel
theorem tested34614 : Done 34614 34615 := one at34614
theorem at34615 : job kept 34615 = true := by decide +kernel
theorem tested34615 : Done 34615 34616 := one at34615
theorem at34616 : job kept 34616 = true := by decide +kernel
theorem tested34616 : Done 34616 34617 := one at34616
theorem at34617 : job kept 34617 = true := by decide +kernel
theorem tested34617 : Done 34617 34618 := one at34617
theorem at34618 : job kept 34618 = true := by decide +kernel
theorem tested34618 : Done 34618 34619 := one at34618
theorem at34619 : job kept 34619 = true := by decide +kernel
theorem tested34619 : Done 34619 34620 := one at34619
theorem at34620 : job kept 34620 = true := by decide +kernel
theorem tested34620 : Done 34620 34621 := one at34620
theorem at34621 : job kept 34621 = true := by decide +kernel
theorem tested34621 : Done 34621 34622 := one at34621
theorem at34622 : batch kept 34622 2 = true := by decide +kernel
theorem tested34622 : Done 34622 34624 := lane at34622
theorem at34624p0 : part 34624 0 = true := by decide +kernel
theorem at34624p1 : part 34624 1 = true := by decide +kernel
theorem at34624p2 : part 34624 2 = true := by decide +kernel
theorem at34624p3 : part 34624 3 = true := by decide +kernel
theorem tested34624 : Done 34624 34625 := one (join at34624p0 at34624p1 at34624p2 at34624p3)
theorem at34625 : job kept 34625 = true := by decide +kernel
theorem tested34625 : Done 34625 34626 := one at34625
theorem at34626 : job kept 34626 = true := by decide +kernel
theorem tested34626 : Done 34626 34627 := one at34626
theorem at34627 : job kept 34627 = true := by decide +kernel
theorem tested34627 : Done 34627 34628 := one at34627
theorem at34628 : job kept 34628 = true := by decide +kernel
theorem tested34628 : Done 34628 34629 := one at34628
theorem at34629 : job kept 34629 = true := by decide +kernel
theorem tested34629 : Done 34629 34630 := one at34629
theorem at34630p0 : part 34630 0 = true := by decide +kernel
theorem at34630p1 : part 34630 1 = true := by decide +kernel
theorem at34630p2 : part 34630 2 = true := by decide +kernel
theorem at34630p3 : part 34630 3 = true := by decide +kernel
theorem tested34630 : Done 34630 34631 := one (join at34630p0 at34630p1 at34630p2 at34630p3)
theorem at34631 : job kept 34631 = true := by decide +kernel
theorem tested34631 : Done 34631 34632 := one at34631
theorem at34632 : job kept 34632 = true := by decide +kernel
theorem tested34632 : Done 34632 34633 := one at34632
theorem at34633p0 : part 34633 0 = true := by decide +kernel
theorem at34633p1 : part 34633 1 = true := by decide +kernel
theorem at34633p2 : part 34633 2 = true := by decide +kernel
theorem at34633p3 : part 34633 3 = true := by decide +kernel
theorem tested34633 : Done 34633 34634 := one (join at34633p0 at34633p1 at34633p2 at34633p3)
theorem at34634 : job kept 34634 = true := by decide +kernel
theorem tested34634 : Done 34634 34635 := one at34634
theorem at34635 : job kept 34635 = true := by decide +kernel
theorem tested34635 : Done 34635 34636 := one at34635
theorem at34636p0 : part 34636 0 = true := by decide +kernel
theorem at34636p1 : part 34636 1 = true := by decide +kernel
theorem at34636p2 : part 34636 2 = true := by decide +kernel
theorem at34636p3 : part 34636 3 = true := by decide +kernel
theorem tested34636 : Done 34636 34637 := one (join at34636p0 at34636p1 at34636p2 at34636p3)
theorem at34637 : job kept 34637 = true := by decide +kernel
theorem tested34637 : Done 34637 34638 := one at34637
theorem at34638 : job kept 34638 = true := by decide +kernel
theorem tested34638 : Done 34638 34639 := one at34638
theorem at34639 : job kept 34639 = true := by decide +kernel
theorem tested34639 : Done 34639 34640 := one at34639
theorem at34640 : job kept 34640 = true := by decide +kernel
theorem tested34640 : Done 34640 34641 := one at34640
theorem at34641p0 : part 34641 0 = true := by decide +kernel
theorem at34641p1 : part 34641 1 = true := by decide +kernel
theorem at34641p2 : part 34641 2 = true := by decide +kernel
theorem at34641p3 : part 34641 3 = true := by decide +kernel
theorem tested34641 : Done 34641 34642 := one (join at34641p0 at34641p1 at34641p2 at34641p3)
theorem at34642 : job kept 34642 = true := by decide +kernel
theorem tested34642 : Done 34642 34643 := one at34642
theorem at34643 : job kept 34643 = true := by decide +kernel
theorem tested34643 : Done 34643 34644 := one at34643
theorem at34644p0 : part 34644 0 = true := by decide +kernel
theorem at34644p1 : part 34644 1 = true := by decide +kernel
theorem at34644p2 : part 34644 2 = true := by decide +kernel
theorem at34644p3 : part 34644 3 = true := by decide +kernel
theorem tested34644 : Done 34644 34645 := one (join at34644p0 at34644p1 at34644p2 at34644p3)
theorem at34645 : job kept 34645 = true := by decide +kernel
theorem tested34645 : Done 34645 34646 := one at34645
theorem at34646 : batch kept 34646 2 = true := by decide +kernel
theorem tested34646 : Done 34646 34648 := lane at34646
theorem at34648 : job kept 34648 = true := by decide +kernel
theorem tested34648 : Done 34648 34649 := one at34648
theorem at34649 : job kept 34649 = true := by decide +kernel
theorem tested34649 : Done 34649 34650 := one at34649

theorem page34463 : Done 34463 34650 :=
  (pair (pair (pair (pair (pair (pair (pair tested34463 tested34464) (pair tested34465 (pair tested34466 tested34468))) (pair (pair tested34469 tested34470) (pair tested34471 (pair tested34472 tested34473)))) (pair (pair (pair tested34474 tested34475) (pair tested34476 (pair tested34477 tested34478))) (pair (pair tested34480 (pair tested34481 tested34482)) (pair tested34483 (pair tested34484 tested34485))))) (pair (pair (pair (pair tested34486 tested34487) (pair tested34488 (pair tested34489 tested34490))) (pair (pair tested34491 tested34492) (pair tested34493 (pair tested34494 tested34495)))) (pair (pair (pair tested34496 tested34497) (pair tested34498 (pair tested34499 tested34500))) (pair (pair tested34501 (pair tested34502 tested34504)) (pair tested34505 (pair tested34506 tested34507)))))) (pair (pair (pair (pair (pair tested34509 tested34510) (pair tested34511 (pair tested34512 tested34513))) (pair (pair tested34514 tested34516) (pair tested34517 (pair tested34518 tested34519)))) (pair (pair (pair tested34520 tested34521) (pair tested34522 (pair tested34523 tested34524))) (pair (pair tested34525 (pair tested34526 tested34528)) (pair tested34529 (pair tested34530 tested34531))))) (pair (pair (pair (pair tested34532 tested34533) (pair tested34534 (pair tested34535 tested34536))) (pair (pair tested34537 (pair tested34538 tested34539)) (pair tested34540 (pair tested34541 tested34543)))) (pair (pair (pair tested34544 tested34545) (pair tested34546 (pair tested34547 tested34548))) (pair (pair tested34549 (pair tested34550 tested34551)) (pair tested34552 (pair tested34553 tested34554))))))) (pair (pair (pair (pair (pair (pair tested34555 tested34556) (pair tested34558 (pair tested34559 tested34560))) (pair (pair tested34561 tested34562) (pair tested34564 (pair tested34565 tested34566)))) (pair (pair (pair tested34567 tested34568) (pair tested34569 (pair tested34570 tested34571))) (pair (pair tested34572 (pair tested34573 tested34574)) (pair tested34575 (pair tested34576 tested34577))))) (pair (pair (pair (pair tested34579 tested34580) (pair tested34581 (pair tested34582 tested34583))) (pair (pair tested34584 (pair tested34585 tested34586)) (pair tested34588 (pair tested34589 tested34590)))) (pair (pair (pair tested34591 tested34592) (pair tested34593 (pair tested34594 tested34595))) (pair (pair tested34596 (pair tested34597 tested34599)) (pair tested34600 (pair tested34601 tested34602)))))) (pair (pair (pair (pair (pair tested34603 tested34604) (pair tested34606 (pair tested34607 tested34609))) (pair (pair tested34610 tested34611) (pair tested34612 (pair tested34613 tested34614)))) (pair (pair (pair tested34615 tested34616) (pair tested34617 (pair tested34618 tested34619))) (pair (pair tested34620 (pair tested34621 tested34622)) (pair tested34624 (pair tested34625 tested34626))))) (pair (pair (pair (pair tested34627 tested34628) (pair tested34629 (pair tested34630 tested34631))) (pair (pair tested34632 (pair tested34633 tested34634)) (pair tested34635 (pair tested34636 tested34637)))) (pair (pair (pair tested34638 tested34639) (pair tested34640 (pair tested34641 tested34642))) (pair (pair tested34643 (pair tested34644 tested34645)) (pair tested34646 (pair tested34648 tested34649))))))))

end A366724.Junco
#print axioms A366724.Junco.page34463
