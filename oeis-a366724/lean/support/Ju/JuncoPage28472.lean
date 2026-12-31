import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at28472 : job kept 28472 = true := by decide +kernel
theorem tested28472 : Done 28472 28473 := one at28472
theorem at28473 : job kept 28473 = true := by decide +kernel
theorem tested28473 : Done 28473 28474 := one at28473
theorem at28474p0 : part 28474 0 = true := by decide +kernel
theorem at28474p1 : part 28474 1 = true := by decide +kernel
theorem at28474p2 : part 28474 2 = true := by decide +kernel
theorem at28474p3 : part 28474 3 = true := by decide +kernel
theorem tested28474 : Done 28474 28475 := one (join at28474p0 at28474p1 at28474p2 at28474p3)
theorem at28475 : job kept 28475 = true := by decide +kernel
theorem tested28475 : Done 28475 28476 := one at28475
theorem at28476 : job kept 28476 = true := by decide +kernel
theorem tested28476 : Done 28476 28477 := one at28476
theorem at28477 : job kept 28477 = true := by decide +kernel
theorem tested28477 : Done 28477 28478 := one at28477
theorem at28478 : batch kept 28478 2 = true := by decide +kernel
theorem tested28478 : Done 28478 28480 := lane at28478
theorem at28480p0 : part 28480 0 = true := by decide +kernel
theorem at28480p1 : part 28480 1 = true := by decide +kernel
theorem at28480p2 : part 28480 2 = true := by decide +kernel
theorem at28480p3 : part 28480 3 = true := by decide +kernel
theorem tested28480 : Done 28480 28481 := one (join at28480p0 at28480p1 at28480p2 at28480p3)
theorem at28481 : job kept 28481 = true := by decide +kernel
theorem tested28481 : Done 28481 28482 := one at28481
theorem at28482 : job kept 28482 = true := by decide +kernel
theorem tested28482 : Done 28482 28483 := one at28482
theorem at28483 : job kept 28483 = true := by decide +kernel
theorem tested28483 : Done 28483 28484 := one at28483
theorem at28484 : job kept 28484 = true := by decide +kernel
theorem tested28484 : Done 28484 28485 := one at28484
theorem at28485 : job kept 28485 = true := by decide +kernel
theorem tested28485 : Done 28485 28486 := one at28485
theorem at28486p0 : part 28486 0 = true := by decide +kernel
theorem at28486p1 : part 28486 1 = true := by decide +kernel
theorem at28486p2 : part 28486 2 = true := by decide +kernel
theorem at28486p3 : part 28486 3 = true := by decide +kernel
theorem tested28486 : Done 28486 28487 := one (join at28486p0 at28486p1 at28486p2 at28486p3)
theorem at28487 : batch kept 28487 2 = true := by decide +kernel
theorem tested28487 : Done 28487 28489 := lane at28487
theorem at28489p0 : part 28489 0 = true := by decide +kernel
theorem at28489p1 : part 28489 1 = true := by decide +kernel
theorem at28489p2 : part 28489 2 = true := by decide +kernel
theorem at28489p3 : part 28489 3 = true := by decide +kernel
theorem tested28489 : Done 28489 28490 := one (join at28489p0 at28489p1 at28489p2 at28489p3)
theorem at28490 : job kept 28490 = true := by decide +kernel
theorem tested28490 : Done 28490 28491 := one at28490
theorem at28491 : job kept 28491 = true := by decide +kernel
theorem tested28491 : Done 28491 28492 := one at28491
theorem at28492p0 : part 28492 0 = true := by decide +kernel
theorem at28492p1 : part 28492 1 = true := by decide +kernel
theorem at28492p2 : part 28492 2 = true := by decide +kernel
theorem at28492p3 : part 28492 3 = true := by decide +kernel
theorem tested28492 : Done 28492 28493 := one (join at28492p0 at28492p1 at28492p2 at28492p3)
theorem at28493 : job kept 28493 = true := by decide +kernel
theorem tested28493 : Done 28493 28494 := one at28493
theorem at28494 : job kept 28494 = true := by decide +kernel
theorem tested28494 : Done 28494 28495 := one at28494
theorem at28495 : job kept 28495 = true := by decide +kernel
theorem tested28495 : Done 28495 28496 := one at28495
theorem at28496 : job kept 28496 = true := by decide +kernel
theorem tested28496 : Done 28496 28497 := one at28496
theorem at28497 : job kept 28497 = true := by decide +kernel
theorem tested28497 : Done 28497 28498 := one at28497
theorem at28498 : job kept 28498 = true := by decide +kernel
theorem tested28498 : Done 28498 28499 := one at28498
theorem at28499 : job kept 28499 = true := by decide +kernel
theorem tested28499 : Done 28499 28500 := one at28499
theorem at28500 : job kept 28500 = true := by decide +kernel
theorem tested28500 : Done 28500 28501 := one at28500
theorem at28501 : job kept 28501 = true := by decide +kernel
theorem tested28501 : Done 28501 28502 := one at28501
theorem at28502 : batch kept 28502 2 = true := by decide +kernel
theorem tested28502 : Done 28502 28504 := lane at28502
theorem at28504p0 : part 28504 0 = true := by decide +kernel
theorem at28504p1 : part 28504 1 = true := by decide +kernel
theorem at28504p2 : part 28504 2 = true := by decide +kernel
theorem at28504p3 : part 28504 3 = true := by decide +kernel
theorem tested28504 : Done 28504 28505 := one (join at28504p0 at28504p1 at28504p2 at28504p3)
theorem at28505 : job kept 28505 = true := by decide +kernel
theorem tested28505 : Done 28505 28506 := one at28505
theorem at28506 : job kept 28506 = true := by decide +kernel
theorem tested28506 : Done 28506 28507 := one at28506
theorem at28507 : batch kept 28507 2 = true := by decide +kernel
theorem tested28507 : Done 28507 28509 := lane at28507
theorem at28509 : job kept 28509 = true := by decide +kernel
theorem tested28509 : Done 28509 28510 := one at28509
theorem at28510p0 : part 28510 0 = true := by decide +kernel
theorem at28510p1 : part 28510 1 = true := by decide +kernel
theorem at28510p2 : part 28510 2 = true := by decide +kernel
theorem at28510p3 : part 28510 3 = true := by decide +kernel
theorem tested28510 : Done 28510 28511 := one (join at28510p0 at28510p1 at28510p2 at28510p3)
theorem at28511 : job kept 28511 = true := by decide +kernel
theorem tested28511 : Done 28511 28512 := one at28511
theorem at28512 : job kept 28512 = true := by decide +kernel
theorem tested28512 : Done 28512 28513 := one at28512
theorem at28513p0 : part 28513 0 = true := by decide +kernel
theorem at28513p1 : part 28513 1 = true := by decide +kernel
theorem at28513p2 : part 28513 2 = true := by decide +kernel
theorem at28513p3 : part 28513 3 = true := by decide +kernel
theorem tested28513 : Done 28513 28514 := one (join at28513p0 at28513p1 at28513p2 at28513p3)
theorem at28514 : batch kept 28514 2 = true := by decide +kernel
theorem tested28514 : Done 28514 28516 := lane at28514
theorem at28516p0 : part 28516 0 = true := by decide +kernel
theorem at28516p1 : part 28516 1 = true := by decide +kernel
theorem at28516p2 : part 28516 2 = true := by decide +kernel
theorem at28516p3 : part 28516 3 = true := by decide +kernel
theorem tested28516 : Done 28516 28517 := one (join at28516p0 at28516p1 at28516p2 at28516p3)
theorem at28517 : batch kept 28517 2 = true := by decide +kernel
theorem tested28517 : Done 28517 28519 := lane at28517
theorem at28519 : job kept 28519 = true := by decide +kernel
theorem tested28519 : Done 28519 28520 := one at28519
theorem at28520 : job kept 28520 = true := by decide +kernel
theorem tested28520 : Done 28520 28521 := one at28520
theorem at28521p0 : part 28521 0 = true := by decide +kernel
theorem at28521p1 : part 28521 1 = true := by decide +kernel
theorem at28521p2 : part 28521 2 = true := by decide +kernel
theorem at28521p3 : part 28521 3 = true := by decide +kernel
theorem tested28521 : Done 28521 28522 := one (join at28521p0 at28521p1 at28521p2 at28521p3)
theorem at28522 : job kept 28522 = true := by decide +kernel
theorem tested28522 : Done 28522 28523 := one at28522
theorem at28523 : job kept 28523 = true := by decide +kernel
theorem tested28523 : Done 28523 28524 := one at28523
theorem at28524p0 : part 28524 0 = true := by decide +kernel
theorem at28524p1 : part 28524 1 = true := by decide +kernel
theorem at28524p2 : part 28524 2 = true := by decide +kernel
theorem at28524p3 : part 28524 3 = true := by decide +kernel
theorem tested28524 : Done 28524 28525 := one (join at28524p0 at28524p1 at28524p2 at28524p3)
theorem at28525 : job kept 28525 = true := by decide +kernel
theorem tested28525 : Done 28525 28526 := one at28525
theorem at28526 : job kept 28526 = true := by decide +kernel
theorem tested28526 : Done 28526 28527 := one at28526
theorem at28527 : job kept 28527 = true := by decide +kernel
theorem tested28527 : Done 28527 28528 := one at28527
theorem at28528 : job kept 28528 = true := by decide +kernel
theorem tested28528 : Done 28528 28529 := one at28528
theorem at28529 : job kept 28529 = true := by decide +kernel
theorem tested28529 : Done 28529 28530 := one at28529
theorem at28530 : job kept 28530 = true := by decide +kernel
theorem tested28530 : Done 28530 28531 := one at28530
theorem at28531 : job kept 28531 = true := by decide +kernel
theorem tested28531 : Done 28531 28532 := one at28531
theorem at28532 : batch kept 28532 2 = true := by decide +kernel
theorem tested28532 : Done 28532 28534 := lane at28532
theorem at28534p0 : part 28534 0 = true := by decide +kernel
theorem at28534p1 : part 28534 1 = true := by decide +kernel
theorem at28534p2 : part 28534 2 = true := by decide +kernel
theorem at28534p3 : part 28534 3 = true := by decide +kernel
theorem tested28534 : Done 28534 28535 := one (join at28534p0 at28534p1 at28534p2 at28534p3)
theorem at28535 : job kept 28535 = true := by decide +kernel
theorem tested28535 : Done 28535 28536 := one at28535
theorem at28536p0 : part 28536 0 = true := by decide +kernel
theorem at28536p1 : part 28536 1 = true := by decide +kernel
theorem at28536p2 : part 28536 2 = true := by decide +kernel
theorem at28536p3 : part 28536 3 = true := by decide +kernel
theorem tested28536 : Done 28536 28537 := one (join at28536p0 at28536p1 at28536p2 at28536p3)
theorem at28537p0 : part 28537 0 = true := by decide +kernel
theorem at28537p1 : part 28537 1 = true := by decide +kernel
theorem at28537p2 : part 28537 2 = true := by decide +kernel
theorem at28537p3 : part 28537 3 = true := by decide +kernel
theorem tested28537 : Done 28537 28538 := one (join at28537p0 at28537p1 at28537p2 at28537p3)
theorem at28538 : batch kept 28538 2 = true := by decide +kernel
theorem tested28538 : Done 28538 28540 := lane at28538
theorem at28540p0 : part 28540 0 = true := by decide +kernel
theorem at28540p1 : part 28540 1 = true := by decide +kernel
theorem at28540p2 : part 28540 2 = true := by decide +kernel
theorem at28540p3 : part 28540 3 = true := by decide +kernel
theorem tested28540 : Done 28540 28541 := one (join at28540p0 at28540p1 at28540p2 at28540p3)
theorem at28541 : batch kept 28541 2 = true := by decide +kernel
theorem tested28541 : Done 28541 28543 := lane at28541
theorem at28543 : job kept 28543 = true := by decide +kernel
theorem tested28543 : Done 28543 28544 := one at28543
theorem at28544 : job kept 28544 = true := by decide +kernel
theorem tested28544 : Done 28544 28545 := one at28544
theorem at28545p0 : part 28545 0 = true := by decide +kernel
theorem at28545p1 : part 28545 1 = true := by decide +kernel
theorem at28545p2 : part 28545 2 = true := by decide +kernel
theorem at28545p3 : part 28545 3 = true := by decide +kernel
theorem tested28545 : Done 28545 28546 := one (join at28545p0 at28545p1 at28545p2 at28545p3)
theorem at28546p0 : part 28546 0 = true := by decide +kernel
theorem at28546p1 : part 28546 1 = true := by decide +kernel
theorem at28546p2 : part 28546 2 = true := by decide +kernel
theorem at28546p3 : part 28546 3 = true := by decide +kernel
theorem tested28546 : Done 28546 28547 := one (join at28546p0 at28546p1 at28546p2 at28546p3)
theorem at28547 : job kept 28547 = true := by decide +kernel
theorem tested28547 : Done 28547 28548 := one at28547
theorem at28548 : job kept 28548 = true := by decide +kernel
theorem tested28548 : Done 28548 28549 := one at28548
theorem at28549 : job kept 28549 = true := by decide +kernel
theorem tested28549 : Done 28549 28550 := one at28549
theorem at28550 : batch kept 28550 2 = true := by decide +kernel
theorem tested28550 : Done 28550 28552 := lane at28550
theorem at28552p0 : part 28552 0 = true := by decide +kernel
theorem at28552p1 : part 28552 1 = true := by decide +kernel
theorem at28552p2 : part 28552 2 = true := by decide +kernel
theorem at28552p3 : part 28552 3 = true := by decide +kernel
theorem tested28552 : Done 28552 28553 := one (join at28552p0 at28552p1 at28552p2 at28552p3)
theorem at28553 : job kept 28553 = true := by decide +kernel
theorem tested28553 : Done 28553 28554 := one at28553
theorem at28554p0 : part 28554 0 = true := by decide +kernel
theorem at28554p1 : part 28554 1 = true := by decide +kernel
theorem at28554p2 : part 28554 2 = true := by decide +kernel
theorem at28554p3 : part 28554 3 = true := by decide +kernel
theorem tested28554 : Done 28554 28555 := one (join at28554p0 at28554p1 at28554p2 at28554p3)
theorem at28555 : job kept 28555 = true := by decide +kernel
theorem tested28555 : Done 28555 28556 := one at28555
theorem at28556 : batch kept 28556 2 = true := by decide +kernel
theorem tested28556 : Done 28556 28558 := lane at28556
theorem at28558 : job kept 28558 = true := by decide +kernel
theorem tested28558 : Done 28558 28559 := one at28558
theorem at28559 : job kept 28559 = true := by decide +kernel
theorem tested28559 : Done 28559 28560 := one at28559
theorem at28560 : job kept 28560 = true := by decide +kernel
theorem tested28560 : Done 28560 28561 := one at28560
theorem at28561p0 : part 28561 0 = true := by decide +kernel
theorem at28561p1 : part 28561 1 = true := by decide +kernel
theorem at28561p2 : part 28561 2 = true := by decide +kernel
theorem at28561p3 : part 28561 3 = true := by decide +kernel
theorem tested28561 : Done 28561 28562 := one (join at28561p0 at28561p1 at28561p2 at28561p3)
theorem at28562 : batch kept 28562 2 = true := by decide +kernel
theorem tested28562 : Done 28562 28564 := lane at28562
theorem at28564p0 : part 28564 0 = true := by decide +kernel
theorem at28564p1 : part 28564 1 = true := by decide +kernel
theorem at28564p2 : part 28564 2 = true := by decide +kernel
theorem at28564p3 : part 28564 3 = true := by decide +kernel
theorem tested28564 : Done 28564 28565 := one (join at28564p0 at28564p1 at28564p2 at28564p3)
theorem at28565 : job kept 28565 = true := by decide +kernel
theorem tested28565 : Done 28565 28566 := one at28565
theorem at28566 : job kept 28566 = true := by decide +kernel
theorem tested28566 : Done 28566 28567 := one at28566
theorem at28567 : job kept 28567 = true := by decide +kernel
theorem tested28567 : Done 28567 28568 := one at28567
theorem at28568 : job kept 28568 = true := by decide +kernel
theorem tested28568 : Done 28568 28569 := one at28568
theorem at28569p0 : part 28569 0 = true := by decide +kernel
theorem at28569p1 : part 28569 1 = true := by decide +kernel
theorem at28569p2 : part 28569 2 = true := by decide +kernel
theorem at28569p3 : part 28569 3 = true := by decide +kernel
theorem tested28569 : Done 28569 28570 := one (join at28569p0 at28569p1 at28569p2 at28569p3)
theorem at28570 : job kept 28570 = true := by decide +kernel
theorem tested28570 : Done 28570 28571 := one at28570
theorem at28571 : job kept 28571 = true := by decide +kernel
theorem tested28571 : Done 28571 28572 := one at28571
theorem at28572 : job kept 28572 = true := by decide +kernel
theorem tested28572 : Done 28572 28573 := one at28572
theorem at28573 : job kept 28573 = true := by decide +kernel
theorem tested28573 : Done 28573 28574 := one at28573
theorem at28574 : job kept 28574 = true := by decide +kernel
theorem tested28574 : Done 28574 28575 := one at28574
theorem at28575 : job kept 28575 = true := by decide +kernel
theorem tested28575 : Done 28575 28576 := one at28575
theorem at28576p0 : part 28576 0 = true := by decide +kernel
theorem at28576p1 : part 28576 1 = true := by decide +kernel
theorem at28576p2 : part 28576 2 = true := by decide +kernel
theorem at28576p3 : part 28576 3 = true := by decide +kernel
theorem tested28576 : Done 28576 28577 := one (join at28576p0 at28576p1 at28576p2 at28576p3)
theorem at28577 : batch kept 28577 2 = true := by decide +kernel
theorem tested28577 : Done 28577 28579 := lane at28577
theorem at28579 : job kept 28579 = true := by decide +kernel
theorem tested28579 : Done 28579 28580 := one at28579
theorem at28580 : job kept 28580 = true := by decide +kernel
theorem tested28580 : Done 28580 28581 := one at28580
theorem at28581 : job kept 28581 = true := by decide +kernel
theorem tested28581 : Done 28581 28582 := one at28581
theorem at28582 : job kept 28582 = true := by decide +kernel
theorem tested28582 : Done 28582 28583 := one at28582
theorem at28583 : job kept 28583 = true := by decide +kernel
theorem tested28583 : Done 28583 28584 := one at28583
theorem at28584 : job kept 28584 = true := by decide +kernel
theorem tested28584 : Done 28584 28585 := one at28584
theorem at28585p0 : part 28585 0 = true := by decide +kernel
theorem at28585p1 : part 28585 1 = true := by decide +kernel
theorem at28585p2 : part 28585 2 = true := by decide +kernel
theorem at28585p3 : part 28585 3 = true := by decide +kernel
theorem tested28585 : Done 28585 28586 := one (join at28585p0 at28585p1 at28585p2 at28585p3)
theorem at28586 : batch kept 28586 2 = true := by decide +kernel
theorem tested28586 : Done 28586 28588 := lane at28586
theorem at28588 : job kept 28588 = true := by decide +kernel
theorem tested28588 : Done 28588 28589 := one at28588
theorem at28589 : job kept 28589 = true := by decide +kernel
theorem tested28589 : Done 28589 28590 := one at28589
theorem at28590 : job kept 28590 = true := by decide +kernel
theorem tested28590 : Done 28590 28591 := one at28590
theorem at28591 : job kept 28591 = true := by decide +kernel
theorem tested28591 : Done 28591 28592 := one at28591
theorem at28592 : job kept 28592 = true := by decide +kernel
theorem tested28592 : Done 28592 28593 := one at28592
theorem at28593 : job kept 28593 = true := by decide +kernel
theorem tested28593 : Done 28593 28594 := one at28593
theorem at28594p0 : part 28594 0 = true := by decide +kernel
theorem at28594p1 : part 28594 1 = true := by decide +kernel
theorem at28594p2 : part 28594 2 = true := by decide +kernel
theorem at28594p3 : part 28594 3 = true := by decide +kernel
theorem tested28594 : Done 28594 28595 := one (join at28594p0 at28594p1 at28594p2 at28594p3)
theorem at28595 : job kept 28595 = true := by decide +kernel
theorem tested28595 : Done 28595 28596 := one at28595
theorem at28596p0 : part 28596 0 = true := by decide +kernel
theorem at28596p1 : part 28596 1 = true := by decide +kernel
theorem at28596p2 : part 28596 2 = true := by decide +kernel
theorem at28596p3 : part 28596 3 = true := by decide +kernel
theorem tested28596 : Done 28596 28597 := one (join at28596p0 at28596p1 at28596p2 at28596p3)
theorem at28597 : job kept 28597 = true := by decide +kernel
theorem tested28597 : Done 28597 28598 := one at28597
theorem at28598 : batch kept 28598 2 = true := by decide +kernel
theorem tested28598 : Done 28598 28600 := lane at28598
theorem at28600p0 : part 28600 0 = true := by decide +kernel
theorem at28600p1 : part 28600 1 = true := by decide +kernel
theorem at28600p2 : part 28600 2 = true := by decide +kernel
theorem at28600p3 : part 28600 3 = true := by decide +kernel
theorem tested28600 : Done 28600 28601 := one (join at28600p0 at28600p1 at28600p2 at28600p3)
theorem at28601 : job kept 28601 = true := by decide +kernel
theorem tested28601 : Done 28601 28602 := one at28601
theorem at28602 : job kept 28602 = true := by decide +kernel
theorem tested28602 : Done 28602 28603 := one at28602
theorem at28603 : job kept 28603 = true := by decide +kernel
theorem tested28603 : Done 28603 28604 := one at28603
theorem at28604 : job kept 28604 = true := by decide +kernel
theorem tested28604 : Done 28604 28605 := one at28604
theorem at28605 : job kept 28605 = true := by decide +kernel
theorem tested28605 : Done 28605 28606 := one at28605
theorem at28606p0 : part 28606 0 = true := by decide +kernel
theorem at28606p1 : part 28606 1 = true := by decide +kernel
theorem at28606p2 : part 28606 2 = true := by decide +kernel
theorem at28606p3 : part 28606 3 = true := by decide +kernel
theorem tested28606 : Done 28606 28607 := one (join at28606p0 at28606p1 at28606p2 at28606p3)
theorem at28607 : job kept 28607 = true := by decide +kernel
theorem tested28607 : Done 28607 28608 := one at28607
theorem at28608 : job kept 28608 = true := by decide +kernel
theorem tested28608 : Done 28608 28609 := one at28608
theorem at28609p0 : part 28609 0 = true := by decide +kernel
theorem at28609p1 : part 28609 1 = true := by decide +kernel
theorem at28609p2 : part 28609 2 = true := by decide +kernel
theorem at28609p3 : part 28609 3 = true := by decide +kernel
theorem tested28609 : Done 28609 28610 := one (join at28609p0 at28609p1 at28609p2 at28609p3)
theorem at28610 : job kept 28610 = true := by decide +kernel
theorem tested28610 : Done 28610 28611 := one at28610
theorem at28611 : job kept 28611 = true := by decide +kernel
theorem tested28611 : Done 28611 28612 := one at28611
theorem at28612 : job kept 28612 = true := by decide +kernel
theorem tested28612 : Done 28612 28613 := one at28612
theorem at28613 : job kept 28613 = true := by decide +kernel
theorem tested28613 : Done 28613 28614 := one at28613
theorem at28614 : job kept 28614 = true := by decide +kernel
theorem tested28614 : Done 28614 28615 := one at28614
theorem at28615 : job kept 28615 = true := by decide +kernel
theorem tested28615 : Done 28615 28616 := one at28615
theorem at28616 : job kept 28616 = true := by decide +kernel
theorem tested28616 : Done 28616 28617 := one at28616
theorem at28617p0 : part 28617 0 = true := by decide +kernel
theorem at28617p1 : part 28617 1 = true := by decide +kernel
theorem at28617p2 : part 28617 2 = true := by decide +kernel
theorem at28617p3 : part 28617 3 = true := by decide +kernel
theorem tested28617 : Done 28617 28618 := one (join at28617p0 at28617p1 at28617p2 at28617p3)
theorem at28618 : job kept 28618 = true := by decide +kernel
theorem tested28618 : Done 28618 28619 := one at28618
theorem at28619 : job kept 28619 = true := by decide +kernel
theorem tested28619 : Done 28619 28620 := one at28619
theorem at28620 : job kept 28620 = true := by decide +kernel
theorem tested28620 : Done 28620 28621 := one at28620
theorem at28621 : job kept 28621 = true := by decide +kernel
theorem tested28621 : Done 28621 28622 := one at28621
theorem at28622 : batch kept 28622 2 = true := by decide +kernel
theorem tested28622 : Done 28622 28624 := lane at28622
theorem at28624p0 : part 28624 0 = true := by decide +kernel
theorem at28624p1 : part 28624 1 = true := by decide +kernel
theorem at28624p2 : part 28624 2 = true := by decide +kernel
theorem at28624p3 : part 28624 3 = true := by decide +kernel
theorem tested28624 : Done 28624 28625 := one (join at28624p0 at28624p1 at28624p2 at28624p3)
theorem at28625 : job kept 28625 = true := by decide +kernel
theorem tested28625 : Done 28625 28626 := one at28625
theorem at28626 : job kept 28626 = true := by decide +kernel
theorem tested28626 : Done 28626 28627 := one at28626
theorem at28627 : batch kept 28627 2 = true := by decide +kernel
theorem tested28627 : Done 28627 28629 := lane at28627
theorem at28629 : job kept 28629 = true := by decide +kernel
theorem tested28629 : Done 28629 28630 := one at28629
theorem at28630 : job kept 28630 = true := by decide +kernel
theorem tested28630 : Done 28630 28631 := one at28630
theorem at28631 : job kept 28631 = true := by decide +kernel
theorem tested28631 : Done 28631 28632 := one at28631
theorem at28632 : job kept 28632 = true := by decide +kernel
theorem tested28632 : Done 28632 28633 := one at28632
theorem at28633p0 : part 28633 0 = true := by decide +kernel
theorem at28633p1 : part 28633 1 = true := by decide +kernel
theorem at28633p2 : part 28633 2 = true := by decide +kernel
theorem at28633p3 : part 28633 3 = true := by decide +kernel
theorem tested28633 : Done 28633 28634 := one (join at28633p0 at28633p1 at28633p2 at28633p3)
theorem at28634 : batch kept 28634 2 = true := by decide +kernel
theorem tested28634 : Done 28634 28636 := lane at28634
theorem at28636p0 : part 28636 0 = true := by decide +kernel
theorem at28636p1 : part 28636 1 = true := by decide +kernel
theorem at28636p2 : part 28636 2 = true := by decide +kernel
theorem at28636p3 : part 28636 3 = true := by decide +kernel
theorem tested28636 : Done 28636 28637 := one (join at28636p0 at28636p1 at28636p2 at28636p3)
theorem at28637 : job kept 28637 = true := by decide +kernel
theorem tested28637 : Done 28637 28638 := one at28637
theorem at28638 : job kept 28638 = true := by decide +kernel
theorem tested28638 : Done 28638 28639 := one at28638
theorem at28639 : job kept 28639 = true := by decide +kernel
theorem tested28639 : Done 28639 28640 := one at28639
theorem at28640 : job kept 28640 = true := by decide +kernel
theorem tested28640 : Done 28640 28641 := one at28640
theorem at28641p0 : part 28641 0 = true := by decide +kernel
theorem at28641p1 : part 28641 1 = true := by decide +kernel
theorem at28641p2 : part 28641 2 = true := by decide +kernel
theorem at28641p3 : part 28641 3 = true := by decide +kernel
theorem tested28641 : Done 28641 28642 := one (join at28641p0 at28641p1 at28641p2 at28641p3)
theorem at28642 : job kept 28642 = true := by decide +kernel
theorem tested28642 : Done 28642 28643 := one at28642
theorem at28643 : job kept 28643 = true := by decide +kernel
theorem tested28643 : Done 28643 28644 := one at28643
theorem at28644p0 : part 28644 0 = true := by decide +kernel
theorem at28644p1 : part 28644 1 = true := by decide +kernel
theorem at28644p2 : part 28644 2 = true := by decide +kernel
theorem at28644p3 : part 28644 3 = true := by decide +kernel
theorem tested28644 : Done 28644 28645 := one (join at28644p0 at28644p1 at28644p2 at28644p3)
theorem at28645 : job kept 28645 = true := by decide +kernel
theorem tested28645 : Done 28645 28646 := one at28645
theorem at28646 : batch kept 28646 2 = true := by decide +kernel
theorem tested28646 : Done 28646 28648 := lane at28646
theorem at28648 : job kept 28648 = true := by decide +kernel
theorem tested28648 : Done 28648 28649 := one at28648
theorem at28649 : job kept 28649 = true := by decide +kernel
theorem tested28649 : Done 28649 28650 := one at28649
theorem at28650 : job kept 28650 = true := by decide +kernel
theorem tested28650 : Done 28650 28651 := one at28650

theorem page28472 : Done 28472 28651 :=
  (pair (pair (pair (pair (pair (pair (pair tested28472 tested28473) (pair tested28474 (pair tested28475 tested28476))) (pair (pair tested28477 tested28478) (pair tested28480 (pair tested28481 tested28482)))) (pair (pair (pair tested28483 tested28484) (pair tested28485 (pair tested28486 tested28487))) (pair (pair tested28489 tested28490) (pair tested28491 (pair tested28492 tested28493))))) (pair (pair (pair (pair tested28494 tested28495) (pair tested28496 (pair tested28497 tested28498))) (pair (pair tested28499 tested28500) (pair tested28501 (pair tested28502 tested28504)))) (pair (pair (pair tested28505 tested28506) (pair tested28507 (pair tested28509 tested28510))) (pair (pair tested28511 tested28512) (pair tested28513 (pair tested28514 tested28516)))))) (pair (pair (pair (pair (pair tested28517 tested28519) (pair tested28520 (pair tested28521 tested28522))) (pair (pair tested28523 tested28524) (pair tested28525 (pair tested28526 tested28527)))) (pair (pair (pair tested28528 tested28529) (pair tested28530 (pair tested28531 tested28532))) (pair (pair tested28534 tested28535) (pair tested28536 (pair tested28537 tested28538))))) (pair (pair (pair (pair tested28540 tested28541) (pair tested28543 (pair tested28544 tested28545))) (pair (pair tested28546 tested28547) (pair tested28548 (pair tested28549 tested28550)))) (pair (pair (pair tested28552 tested28553) (pair tested28554 (pair tested28555 tested28556))) (pair (pair tested28558 tested28559) (pair tested28560 (pair tested28561 tested28562))))))) (pair (pair (pair (pair (pair (pair tested28564 tested28565) (pair tested28566 (pair tested28567 tested28568))) (pair (pair tested28569 tested28570) (pair tested28571 (pair tested28572 tested28573)))) (pair (pair (pair tested28574 tested28575) (pair tested28576 (pair tested28577 tested28579))) (pair (pair tested28580 tested28581) (pair tested28582 (pair tested28583 tested28584))))) (pair (pair (pair (pair tested28585 tested28586) (pair tested28588 (pair tested28589 tested28590))) (pair (pair tested28591 tested28592) (pair tested28593 (pair tested28594 tested28595)))) (pair (pair (pair tested28596 tested28597) (pair tested28598 (pair tested28600 tested28601))) (pair (pair tested28602 tested28603) (pair tested28604 (pair tested28605 tested28606)))))) (pair (pair (pair (pair (pair tested28607 tested28608) (pair tested28609 (pair tested28610 tested28611))) (pair (pair tested28612 tested28613) (pair tested28614 (pair tested28615 tested28616)))) (pair (pair (pair tested28617 tested28618) (pair tested28619 (pair tested28620 tested28621))) (pair (pair tested28622 tested28624) (pair tested28625 (pair tested28626 tested28627))))) (pair (pair (pair (pair tested28629 tested28630) (pair tested28631 (pair tested28632 tested28633))) (pair (pair tested28634 tested28636) (pair tested28637 (pair tested28638 tested28639)))) (pair (pair (pair tested28640 tested28641) (pair tested28642 (pair tested28643 tested28644))) (pair (pair tested28645 tested28646) (pair tested28648 (pair tested28649 tested28650))))))))

end A366724.Junco
#print axioms A366724.Junco.page28472
