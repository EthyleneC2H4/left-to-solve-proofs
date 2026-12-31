import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at48479 : job kept 48479 = true := by decide +kernel
theorem tested48479 : Done 48479 48480 := one at48479
theorem at48480 : job kept 48480 = true := by decide +kernel
theorem tested48480 : Done 48480 48481 := one at48480
theorem at48481p0 : part 48481 0 = true := by decide +kernel
theorem at48481p1 : part 48481 1 = true := by decide +kernel
theorem at48481p2 : part 48481 2 = true := by decide +kernel
theorem at48481p3 : part 48481 3 = true := by decide +kernel
theorem tested48481 : Done 48481 48482 := one (join at48481p0 at48481p1 at48481p2 at48481p3)
theorem at48482 : batch kept 48482 2 = true := by decide +kernel
theorem tested48482 : Done 48482 48484 := lane at48482
theorem at48484p0 : part 48484 0 = true := by decide +kernel
theorem at48484p1 : part 48484 1 = true := by decide +kernel
theorem at48484p2 : part 48484 2 = true := by decide +kernel
theorem at48484p3 : part 48484 3 = true := by decide +kernel
theorem tested48484 : Done 48484 48485 := one (join at48484p0 at48484p1 at48484p2 at48484p3)
theorem at48485 : job kept 48485 = true := by decide +kernel
theorem tested48485 : Done 48485 48486 := one at48485
theorem at48486 : job kept 48486 = true := by decide +kernel
theorem tested48486 : Done 48486 48487 := one at48486
theorem at48487 : batch kept 48487 2 = true := by decide +kernel
theorem tested48487 : Done 48487 48489 := lane at48487
theorem at48489p0 : part 48489 0 = true := by decide +kernel
theorem at48489p1 : part 48489 1 = true := by decide +kernel
theorem at48489p2 : part 48489 2 = true := by decide +kernel
theorem at48489p3 : part 48489 3 = true := by decide +kernel
theorem tested48489 : Done 48489 48490 := one (join at48489p0 at48489p1 at48489p2 at48489p3)
theorem at48490p0 : part 48490 0 = true := by decide +kernel
theorem at48490p1 : part 48490 1 = true := by decide +kernel
theorem at48490p2 : part 48490 2 = true := by decide +kernel
theorem at48490p3 : part 48490 3 = true := by decide +kernel
theorem tested48490 : Done 48490 48491 := one (join at48490p0 at48490p1 at48490p2 at48490p3)
theorem at48491 : batch kept 48491 2 = true := by decide +kernel
theorem tested48491 : Done 48491 48493 := lane at48491
theorem at48493 : batch kept 48493 2 = true := by decide +kernel
theorem tested48493 : Done 48493 48495 := lane at48493
theorem at48495 : job kept 48495 = true := by decide +kernel
theorem tested48495 : Done 48495 48496 := one at48495
theorem at48496p0 : part 48496 0 = true := by decide +kernel
theorem at48496p1 : part 48496 1 = true := by decide +kernel
theorem at48496p2 : part 48496 2 = true := by decide +kernel
theorem at48496p3 : part 48496 3 = true := by decide +kernel
theorem tested48496 : Done 48496 48497 := one (join at48496p0 at48496p1 at48496p2 at48496p3)
theorem at48497 : job kept 48497 = true := by decide +kernel
theorem tested48497 : Done 48497 48498 := one at48497
theorem at48498 : job kept 48498 = true := by decide +kernel
theorem tested48498 : Done 48498 48499 := one at48498
theorem at48499 : job kept 48499 = true := by decide +kernel
theorem tested48499 : Done 48499 48500 := one at48499
theorem at48500 : batch kept 48500 2 = true := by decide +kernel
theorem tested48500 : Done 48500 48502 := lane at48500
theorem at48502 : job kept 48502 = true := by decide +kernel
theorem tested48502 : Done 48502 48503 := one at48502
theorem at48503 : job kept 48503 = true := by decide +kernel
theorem tested48503 : Done 48503 48504 := one at48503
theorem at48504p0 : part 48504 0 = true := by decide +kernel
theorem at48504p1 : part 48504 1 = true := by decide +kernel
theorem at48504p2 : part 48504 2 = true := by decide +kernel
theorem at48504p3 : part 48504 3 = true := by decide +kernel
theorem tested48504 : Done 48504 48505 := one (join at48504p0 at48504p1 at48504p2 at48504p3)
theorem at48505p0 : part 48505 0 = true := by decide +kernel
theorem at48505p1 : part 48505 1 = true := by decide +kernel
theorem at48505p2 : part 48505 2 = true := by decide +kernel
theorem at48505p3 : part 48505 3 = true := by decide +kernel
theorem tested48505 : Done 48505 48506 := one (join at48505p0 at48505p1 at48505p2 at48505p3)
theorem at48506 : batch kept 48506 2 = true := by decide +kernel
theorem tested48506 : Done 48506 48508 := lane at48506
theorem at48508 : job kept 48508 = true := by decide +kernel
theorem tested48508 : Done 48508 48509 := one at48508
theorem at48509 : batch kept 48509 2 = true := by decide +kernel
theorem tested48509 : Done 48509 48511 := lane at48509
theorem at48511 : job kept 48511 = true := by decide +kernel
theorem tested48511 : Done 48511 48512 := one at48511
theorem at48512 : job kept 48512 = true := by decide +kernel
theorem tested48512 : Done 48512 48513 := one at48512
theorem at48513 : job kept 48513 = true := by decide +kernel
theorem tested48513 : Done 48513 48514 := one at48513
theorem at48514 : job kept 48514 = true := by decide +kernel
theorem tested48514 : Done 48514 48515 := one at48514
theorem at48515 : job kept 48515 = true := by decide +kernel
theorem tested48515 : Done 48515 48516 := one at48515
theorem at48516p0 : part 48516 0 = true := by decide +kernel
theorem at48516p1 : part 48516 1 = true := by decide +kernel
theorem at48516p2 : part 48516 2 = true := by decide +kernel
theorem at48516p3 : part 48516 3 = true := by decide +kernel
theorem tested48516 : Done 48516 48517 := one (join at48516p0 at48516p1 at48516p2 at48516p3)
theorem at48517 : batch kept 48517 2 = true := by decide +kernel
theorem tested48517 : Done 48517 48519 := lane at48517
theorem at48519 : job kept 48519 = true := by decide +kernel
theorem tested48519 : Done 48519 48520 := one at48519
theorem at48520p0 : part 48520 0 = true := by decide +kernel
theorem at48520p1 : part 48520 1 = true := by decide +kernel
theorem at48520p2 : part 48520 2 = true := by decide +kernel
theorem at48520p3 : part 48520 3 = true := by decide +kernel
theorem tested48520 : Done 48520 48521 := one (join at48520p0 at48520p1 at48520p2 at48520p3)
theorem at48521 : job kept 48521 = true := by decide +kernel
theorem tested48521 : Done 48521 48522 := one at48521
theorem at48522 : job kept 48522 = true := by decide +kernel
theorem tested48522 : Done 48522 48523 := one at48522
theorem at48523 : job kept 48523 = true := by decide +kernel
theorem tested48523 : Done 48523 48524 := one at48523
theorem at48524 : job kept 48524 = true := by decide +kernel
theorem tested48524 : Done 48524 48525 := one at48524
theorem at48525 : job kept 48525 = true := by decide +kernel
theorem tested48525 : Done 48525 48526 := one at48525
theorem at48526p0 : part 48526 0 = true := by decide +kernel
theorem at48526p1 : part 48526 1 = true := by decide +kernel
theorem at48526p2 : part 48526 2 = true := by decide +kernel
theorem at48526p3 : part 48526 3 = true := by decide +kernel
theorem tested48526 : Done 48526 48527 := one (join at48526p0 at48526p1 at48526p2 at48526p3)
theorem at48527 : batch kept 48527 2 = true := by decide +kernel
theorem tested48527 : Done 48527 48529 := lane at48527
theorem at48529p0 : part 48529 0 = true := by decide +kernel
theorem at48529p1 : part 48529 1 = true := by decide +kernel
theorem at48529p2 : part 48529 2 = true := by decide +kernel
theorem at48529p3 : part 48529 3 = true := by decide +kernel
theorem tested48529 : Done 48529 48530 := one (join at48529p0 at48529p1 at48529p2 at48529p3)
theorem at48530 : batch kept 48530 2 = true := by decide +kernel
theorem tested48530 : Done 48530 48532 := lane at48530
theorem at48532p0 : part 48532 0 = true := by decide +kernel
theorem at48532p1 : part 48532 1 = true := by decide +kernel
theorem at48532p2 : part 48532 2 = true := by decide +kernel
theorem at48532p3 : part 48532 3 = true := by decide +kernel
theorem tested48532 : Done 48532 48533 := one (join at48532p0 at48532p1 at48532p2 at48532p3)
theorem at48533 : job kept 48533 = true := by decide +kernel
theorem tested48533 : Done 48533 48534 := one at48533
theorem at48534 : job kept 48534 = true := by decide +kernel
theorem tested48534 : Done 48534 48535 := one at48534
theorem at48535 : job kept 48535 = true := by decide +kernel
theorem tested48535 : Done 48535 48536 := one at48535
theorem at48536 : job kept 48536 = true := by decide +kernel
theorem tested48536 : Done 48536 48537 := one at48536
theorem at48537 : job kept 48537 = true := by decide +kernel
theorem tested48537 : Done 48537 48538 := one at48537
theorem at48538 : job kept 48538 = true := by decide +kernel
theorem tested48538 : Done 48538 48539 := one at48538
theorem at48539 : job kept 48539 = true := by decide +kernel
theorem tested48539 : Done 48539 48540 := one at48539
theorem at48540 : job kept 48540 = true := by decide +kernel
theorem tested48540 : Done 48540 48541 := one at48540
theorem at48541 : job kept 48541 = true := by decide +kernel
theorem tested48541 : Done 48541 48542 := one at48541
theorem at48542 : batch kept 48542 2 = true := by decide +kernel
theorem tested48542 : Done 48542 48544 := lane at48542
theorem at48544p0 : part 48544 0 = true := by decide +kernel
theorem at48544p1 : part 48544 1 = true := by decide +kernel
theorem at48544p2 : part 48544 2 = true := by decide +kernel
theorem at48544p3 : part 48544 3 = true := by decide +kernel
theorem tested48544 : Done 48544 48545 := one (join at48544p0 at48544p1 at48544p2 at48544p3)
theorem at48545 : job kept 48545 = true := by decide +kernel
theorem tested48545 : Done 48545 48546 := one at48545
theorem at48546 : job kept 48546 = true := by decide +kernel
theorem tested48546 : Done 48546 48547 := one at48546
theorem at48547 : job kept 48547 = true := by decide +kernel
theorem tested48547 : Done 48547 48548 := one at48547
theorem at48548 : batch kept 48548 2 = true := by decide +kernel
theorem tested48548 : Done 48548 48550 := lane at48548
theorem at48550 : job kept 48550 = true := by decide +kernel
theorem tested48550 : Done 48550 48551 := one at48550
theorem at48551 : job kept 48551 = true := by decide +kernel
theorem tested48551 : Done 48551 48552 := one at48551
theorem at48552 : job kept 48552 = true := by decide +kernel
theorem tested48552 : Done 48552 48553 := one at48552
theorem at48553p0 : part 48553 0 = true := by decide +kernel
theorem at48553p1 : part 48553 1 = true := by decide +kernel
theorem at48553p2 : part 48553 2 = true := by decide +kernel
theorem at48553p3 : part 48553 3 = true := by decide +kernel
theorem tested48553 : Done 48553 48554 := one (join at48553p0 at48553p1 at48553p2 at48553p3)
theorem at48554 : batch kept 48554 2 = true := by decide +kernel
theorem tested48554 : Done 48554 48556 := lane at48554
theorem at48556p0 : part 48556 0 = true := by decide +kernel
theorem at48556p1 : part 48556 1 = true := by decide +kernel
theorem at48556p2 : part 48556 2 = true := by decide +kernel
theorem at48556p3 : part 48556 3 = true := by decide +kernel
theorem tested48556 : Done 48556 48557 := one (join at48556p0 at48556p1 at48556p2 at48556p3)
theorem at48557 : batch kept 48557 2 = true := by decide +kernel
theorem tested48557 : Done 48557 48559 := lane at48557
theorem at48559 : job kept 48559 = true := by decide +kernel
theorem tested48559 : Done 48559 48560 := one at48559
theorem at48560 : job kept 48560 = true := by decide +kernel
theorem tested48560 : Done 48560 48561 := one at48560
theorem at48561p0 : part 48561 0 = true := by decide +kernel
theorem at48561p1 : part 48561 1 = true := by decide +kernel
theorem at48561p2 : part 48561 2 = true := by decide +kernel
theorem at48561p3 : part 48561 3 = true := by decide +kernel
theorem tested48561 : Done 48561 48562 := one (join at48561p0 at48561p1 at48561p2 at48561p3)
theorem at48562 : job kept 48562 = true := by decide +kernel
theorem tested48562 : Done 48562 48563 := one at48562
theorem at48563 : job kept 48563 = true := by decide +kernel
theorem tested48563 : Done 48563 48564 := one at48563
theorem at48564 : job kept 48564 = true := by decide +kernel
theorem tested48564 : Done 48564 48565 := one at48564
theorem at48565 : job kept 48565 = true := by decide +kernel
theorem tested48565 : Done 48565 48566 := one at48565
theorem at48566 : batch kept 48566 2 = true := by decide +kernel
theorem tested48566 : Done 48566 48568 := lane at48566
theorem at48568p0 : part 48568 0 = true := by decide +kernel
theorem at48568p1 : part 48568 1 = true := by decide +kernel
theorem at48568p2 : part 48568 2 = true := by decide +kernel
theorem at48568p3 : part 48568 3 = true := by decide +kernel
theorem tested48568 : Done 48568 48569 := one (join at48568p0 at48568p1 at48568p2 at48568p3)
theorem at48569 : job kept 48569 = true := by decide +kernel
theorem tested48569 : Done 48569 48570 := one at48569
theorem at48570 : job kept 48570 = true := by decide +kernel
theorem tested48570 : Done 48570 48571 := one at48570
theorem at48571 : job kept 48571 = true := by decide +kernel
theorem tested48571 : Done 48571 48572 := one at48571
theorem at48572 : batch kept 48572 2 = true := by decide +kernel
theorem tested48572 : Done 48572 48574 := lane at48572
theorem at48574p0 : part 48574 0 = true := by decide +kernel
theorem at48574p1 : part 48574 1 = true := by decide +kernel
theorem at48574p2 : part 48574 2 = true := by decide +kernel
theorem at48574p3 : part 48574 3 = true := by decide +kernel
theorem tested48574 : Done 48574 48575 := one (join at48574p0 at48574p1 at48574p2 at48574p3)
theorem at48575 : job kept 48575 = true := by decide +kernel
theorem tested48575 : Done 48575 48576 := one at48575
theorem at48576 : job kept 48576 = true := by decide +kernel
theorem tested48576 : Done 48576 48577 := one at48576
theorem at48577 : job kept 48577 = true := by decide +kernel
theorem tested48577 : Done 48577 48578 := one at48577
theorem at48578 : job kept 48578 = true := by decide +kernel
theorem tested48578 : Done 48578 48579 := one at48578
theorem at48579 : job kept 48579 = true := by decide +kernel
theorem tested48579 : Done 48579 48580 := one at48579
theorem at48580p0 : part 48580 0 = true := by decide +kernel
theorem at48580p1 : part 48580 1 = true := by decide +kernel
theorem at48580p2 : part 48580 2 = true := by decide +kernel
theorem at48580p3 : part 48580 3 = true := by decide +kernel
theorem tested48580 : Done 48580 48581 := one (join at48580p0 at48580p1 at48580p2 at48580p3)
theorem at48581 : job kept 48581 = true := by decide +kernel
theorem tested48581 : Done 48581 48582 := one at48581
theorem at48582 : job kept 48582 = true := by decide +kernel
theorem tested48582 : Done 48582 48583 := one at48582
theorem at48583 : batch kept 48583 2 = true := by decide +kernel
theorem tested48583 : Done 48583 48585 := lane at48583
theorem at48585 : job kept 48585 = true := by decide +kernel
theorem tested48585 : Done 48585 48586 := one at48585
theorem at48586p0 : part 48586 0 = true := by decide +kernel
theorem at48586p1 : part 48586 1 = true := by decide +kernel
theorem at48586p2 : part 48586 2 = true := by decide +kernel
theorem at48586p3 : part 48586 3 = true := by decide +kernel
theorem tested48586 : Done 48586 48587 := one (join at48586p0 at48586p1 at48586p2 at48586p3)
theorem at48587 : job kept 48587 = true := by decide +kernel
theorem tested48587 : Done 48587 48588 := one at48587
theorem at48588 : job kept 48588 = true := by decide +kernel
theorem tested48588 : Done 48588 48589 := one at48588
theorem at48589 : job kept 48589 = true := by decide +kernel
theorem tested48589 : Done 48589 48590 := one at48589
theorem at48590 : batch kept 48590 2 = true := by decide +kernel
theorem tested48590 : Done 48590 48592 := lane at48590
theorem at48592 : job kept 48592 = true := by decide +kernel
theorem tested48592 : Done 48592 48593 := one at48592
theorem at48593 : job kept 48593 = true := by decide +kernel
theorem tested48593 : Done 48593 48594 := one at48593
theorem at48594 : job kept 48594 = true := by decide +kernel
theorem tested48594 : Done 48594 48595 := one at48594
theorem at48595 : job kept 48595 = true := by decide +kernel
theorem tested48595 : Done 48595 48596 := one at48595
theorem at48596 : job kept 48596 = true := by decide +kernel
theorem tested48596 : Done 48596 48597 := one at48596
theorem at48597 : job kept 48597 = true := by decide +kernel
theorem tested48597 : Done 48597 48598 := one at48597
theorem at48598 : job kept 48598 = true := by decide +kernel
theorem tested48598 : Done 48598 48599 := one at48598
theorem at48599 : job kept 48599 = true := by decide +kernel
theorem tested48599 : Done 48599 48600 := one at48599
theorem at48600 : job kept 48600 = true := by decide +kernel
theorem tested48600 : Done 48600 48601 := one at48600
theorem at48601p0 : part 48601 0 = true := by decide +kernel
theorem at48601p1 : part 48601 1 = true := by decide +kernel
theorem at48601p2 : part 48601 2 = true := by decide +kernel
theorem at48601p3 : part 48601 3 = true := by decide +kernel
theorem tested48601 : Done 48601 48602 := one (join at48601p0 at48601p1 at48601p2 at48601p3)
theorem at48602 : batch kept 48602 2 = true := by decide +kernel
theorem tested48602 : Done 48602 48604 := lane at48602
theorem at48604p0 : part 48604 0 = true := by decide +kernel
theorem at48604p1 : part 48604 1 = true := by decide +kernel
theorem at48604p2 : part 48604 2 = true := by decide +kernel
theorem at48604p3 : part 48604 3 = true := by decide +kernel
theorem tested48604 : Done 48604 48605 := one (join at48604p0 at48604p1 at48604p2 at48604p3)
theorem at48605 : job kept 48605 = true := by decide +kernel
theorem tested48605 : Done 48605 48606 := one at48605
theorem at48606 : job kept 48606 = true := by decide +kernel
theorem tested48606 : Done 48606 48607 := one at48606
theorem at48607 : job kept 48607 = true := by decide +kernel
theorem tested48607 : Done 48607 48608 := one at48607
theorem at48608 : job kept 48608 = true := by decide +kernel
theorem tested48608 : Done 48608 48609 := one at48608
theorem at48609p0 : part 48609 0 = true := by decide +kernel
theorem at48609p1 : part 48609 1 = true := by decide +kernel
theorem at48609p2 : part 48609 2 = true := by decide +kernel
theorem at48609p3 : part 48609 3 = true := by decide +kernel
theorem tested48609 : Done 48609 48610 := one (join at48609p0 at48609p1 at48609p2 at48609p3)
theorem at48610p0 : part 48610 0 = true := by decide +kernel
theorem at48610p1 : part 48610 1 = true := by decide +kernel
theorem at48610p2 : part 48610 2 = true := by decide +kernel
theorem at48610p3 : part 48610 3 = true := by decide +kernel
theorem tested48610 : Done 48610 48611 := one (join at48610p0 at48610p1 at48610p2 at48610p3)
theorem at48611 : batch kept 48611 2 = true := by decide +kernel
theorem tested48611 : Done 48611 48613 := lane at48611
theorem at48613 : job kept 48613 = true := by decide +kernel
theorem tested48613 : Done 48613 48614 := one at48613
theorem at48614 : job kept 48614 = true := by decide +kernel
theorem tested48614 : Done 48614 48615 := one at48614
theorem at48615 : job kept 48615 = true := by decide +kernel
theorem tested48615 : Done 48615 48616 := one at48615
theorem at48616p0 : part 48616 0 = true := by decide +kernel
theorem at48616p1 : part 48616 1 = true := by decide +kernel
theorem at48616p2 : part 48616 2 = true := by decide +kernel
theorem at48616p3 : part 48616 3 = true := by decide +kernel
theorem tested48616 : Done 48616 48617 := one (join at48616p0 at48616p1 at48616p2 at48616p3)
theorem at48617 : job kept 48617 = true := by decide +kernel
theorem tested48617 : Done 48617 48618 := one at48617
theorem at48618 : job kept 48618 = true := by decide +kernel
theorem tested48618 : Done 48618 48619 := one at48618
theorem at48619 : job kept 48619 = true := by decide +kernel
theorem tested48619 : Done 48619 48620 := one at48619
theorem at48620 : job kept 48620 = true := by decide +kernel
theorem tested48620 : Done 48620 48621 := one at48620
theorem at48621 : job kept 48621 = true := by decide +kernel
theorem tested48621 : Done 48621 48622 := one at48621
theorem at48622 : job kept 48622 = true := by decide +kernel
theorem tested48622 : Done 48622 48623 := one at48622
theorem at48623 : job kept 48623 = true := by decide +kernel
theorem tested48623 : Done 48623 48624 := one at48623
theorem at48624p0 : part 48624 0 = true := by decide +kernel
theorem at48624p1 : part 48624 1 = true := by decide +kernel
theorem at48624p2 : part 48624 2 = true := by decide +kernel
theorem at48624p3 : part 48624 3 = true := by decide +kernel
theorem tested48624 : Done 48624 48625 := one (join at48624p0 at48624p1 at48624p2 at48624p3)
theorem at48625p0 : part 48625 0 = true := by decide +kernel
theorem at48625p1 : part 48625 1 = true := by decide +kernel
theorem at48625p2 : part 48625 2 = true := by decide +kernel
theorem at48625p3 : part 48625 3 = true := by decide +kernel
theorem tested48625 : Done 48625 48626 := one (join at48625p0 at48625p1 at48625p2 at48625p3)
theorem at48626 : batch kept 48626 2 = true := by decide +kernel
theorem tested48626 : Done 48626 48628 := lane at48626
theorem at48628p0 : part 48628 0 = true := by decide +kernel
theorem at48628p1 : part 48628 1 = true := by decide +kernel
theorem at48628p2 : part 48628 2 = true := by decide +kernel
theorem at48628p3 : part 48628 3 = true := by decide +kernel
theorem tested48628 : Done 48628 48629 := one (join at48628p0 at48628p1 at48628p2 at48628p3)
theorem at48629 : job kept 48629 = true := by decide +kernel
theorem tested48629 : Done 48629 48630 := one at48629
theorem at48630 : job kept 48630 = true := by decide +kernel
theorem tested48630 : Done 48630 48631 := one at48630
theorem at48631 : job kept 48631 = true := by decide +kernel
theorem tested48631 : Done 48631 48632 := one at48631
theorem at48632 : job kept 48632 = true := by decide +kernel
theorem tested48632 : Done 48632 48633 := one at48632
theorem at48633 : job kept 48633 = true := by decide +kernel
theorem tested48633 : Done 48633 48634 := one at48633
theorem at48634 : job kept 48634 = true := by decide +kernel
theorem tested48634 : Done 48634 48635 := one at48634
theorem at48635 : job kept 48635 = true := by decide +kernel
theorem tested48635 : Done 48635 48636 := one at48635
theorem at48636 : job kept 48636 = true := by decide +kernel
theorem tested48636 : Done 48636 48637 := one at48636
theorem at48637 : job kept 48637 = true := by decide +kernel
theorem tested48637 : Done 48637 48638 := one at48637
theorem at48638 : batch kept 48638 2 = true := by decide +kernel
theorem tested48638 : Done 48638 48640 := lane at48638
theorem at48640p0 : part 48640 0 = true := by decide +kernel
theorem at48640p1 : part 48640 1 = true := by decide +kernel
theorem at48640p2 : part 48640 2 = true := by decide +kernel
theorem at48640p3 : part 48640 3 = true := by decide +kernel
theorem tested48640 : Done 48640 48641 := one (join at48640p0 at48640p1 at48640p2 at48640p3)
theorem at48641 : job kept 48641 = true := by decide +kernel
theorem tested48641 : Done 48641 48642 := one at48641
theorem at48642 : job kept 48642 = true := by decide +kernel
theorem tested48642 : Done 48642 48643 := one at48642
theorem at48643 : job kept 48643 = true := by decide +kernel
theorem tested48643 : Done 48643 48644 := one at48643
theorem at48644 : job kept 48644 = true := by decide +kernel
theorem tested48644 : Done 48644 48645 := one at48644
theorem at48645 : job kept 48645 = true := by decide +kernel
theorem tested48645 : Done 48645 48646 := one at48645
theorem at48646 : job kept 48646 = true := by decide +kernel
theorem tested48646 : Done 48646 48647 := one at48646
theorem at48647 : batch kept 48647 2 = true := by decide +kernel
theorem tested48647 : Done 48647 48649 := lane at48647
theorem at48649p0 : part 48649 0 = true := by decide +kernel
theorem at48649p1 : part 48649 1 = true := by decide +kernel
theorem at48649p2 : part 48649 2 = true := by decide +kernel
theorem at48649p3 : part 48649 3 = true := by decide +kernel
theorem tested48649 : Done 48649 48650 := one (join at48649p0 at48649p1 at48649p2 at48649p3)
theorem at48650 : job kept 48650 = true := by decide +kernel
theorem tested48650 : Done 48650 48651 := one at48650
theorem at48651 : job kept 48651 = true := by decide +kernel
theorem tested48651 : Done 48651 48652 := one at48651
theorem at48652p0 : part 48652 0 = true := by decide +kernel
theorem at48652p1 : part 48652 1 = true := by decide +kernel
theorem at48652p2 : part 48652 2 = true := by decide +kernel
theorem at48652p3 : part 48652 3 = true := by decide +kernel
theorem tested48652 : Done 48652 48653 := one (join at48652p0 at48652p1 at48652p2 at48652p3)
theorem at48653 : job kept 48653 = true := by decide +kernel
theorem tested48653 : Done 48653 48654 := one at48653
theorem at48654 : job kept 48654 = true := by decide +kernel
theorem tested48654 : Done 48654 48655 := one at48654
theorem at48655 : job kept 48655 = true := by decide +kernel
theorem tested48655 : Done 48655 48656 := one at48655
theorem at48656 : job kept 48656 = true := by decide +kernel
theorem tested48656 : Done 48656 48657 := one at48656
theorem at48657 : job kept 48657 = true := by decide +kernel
theorem tested48657 : Done 48657 48658 := one at48657
theorem at48658 : job kept 48658 = true := by decide +kernel
theorem tested48658 : Done 48658 48659 := one at48658
theorem at48659 : job kept 48659 = true := by decide +kernel
theorem tested48659 : Done 48659 48660 := one at48659
theorem at48660 : job kept 48660 = true := by decide +kernel
theorem tested48660 : Done 48660 48661 := one at48660
theorem at48661 : job kept 48661 = true := by decide +kernel
theorem tested48661 : Done 48661 48662 := one at48661
theorem at48662 : batch kept 48662 2 = true := by decide +kernel
theorem tested48662 : Done 48662 48664 := lane at48662
theorem at48664p0 : part 48664 0 = true := by decide +kernel
theorem at48664p1 : part 48664 1 = true := by decide +kernel
theorem at48664p2 : part 48664 2 = true := by decide +kernel
theorem at48664p3 : part 48664 3 = true := by decide +kernel
theorem tested48664 : Done 48664 48665 := one (join at48664p0 at48664p1 at48664p2 at48664p3)
theorem at48665 : job kept 48665 = true := by decide +kernel
theorem tested48665 : Done 48665 48666 := one at48665
theorem at48666 : job kept 48666 = true := by decide +kernel
theorem tested48666 : Done 48666 48667 := one at48666
theorem at48667 : batch kept 48667 2 = true := by decide +kernel
theorem tested48667 : Done 48667 48669 := lane at48667
theorem at48669 : job kept 48669 = true := by decide +kernel
theorem tested48669 : Done 48669 48670 := one at48669
theorem at48670p0 : part 48670 0 = true := by decide +kernel
theorem at48670p1 : part 48670 1 = true := by decide +kernel
theorem at48670p2 : part 48670 2 = true := by decide +kernel
theorem at48670p3 : part 48670 3 = true := by decide +kernel
theorem tested48670 : Done 48670 48671 := one (join at48670p0 at48670p1 at48670p2 at48670p3)
theorem at48671 : job kept 48671 = true := by decide +kernel
theorem tested48671 : Done 48671 48672 := one at48671
theorem at48672 : job kept 48672 = true := by decide +kernel
theorem tested48672 : Done 48672 48673 := one at48672
theorem at48673p0 : part 48673 0 = true := by decide +kernel
theorem at48673p1 : part 48673 1 = true := by decide +kernel
theorem at48673p2 : part 48673 2 = true := by decide +kernel
theorem at48673p3 : part 48673 3 = true := by decide +kernel
theorem tested48673 : Done 48673 48674 := one (join at48673p0 at48673p1 at48673p2 at48673p3)
theorem at48674 : batch kept 48674 2 = true := by decide +kernel
theorem tested48674 : Done 48674 48676 := lane at48674
theorem at48676p0 : part 48676 0 = true := by decide +kernel
theorem at48676p1 : part 48676 1 = true := by decide +kernel
theorem at48676p2 : part 48676 2 = true := by decide +kernel
theorem at48676p3 : part 48676 3 = true := by decide +kernel
theorem tested48676 : Done 48676 48677 := one (join at48676p0 at48676p1 at48676p2 at48676p3)
theorem at48677 : batch kept 48677 2 = true := by decide +kernel
theorem tested48677 : Done 48677 48679 := lane at48677
theorem at48679 : job kept 48679 = true := by decide +kernel
theorem tested48679 : Done 48679 48680 := one at48679
theorem at48680 : job kept 48680 = true := by decide +kernel
theorem tested48680 : Done 48680 48681 := one at48680
theorem at48681 : job kept 48681 = true := by decide +kernel
theorem tested48681 : Done 48681 48682 := one at48681
theorem at48682 : job kept 48682 = true := by decide +kernel
theorem tested48682 : Done 48682 48683 := one at48682
theorem at48683 : job kept 48683 = true := by decide +kernel
theorem tested48683 : Done 48683 48684 := one at48683
theorem at48684p0 : part 48684 0 = true := by decide +kernel
theorem at48684p1 : part 48684 1 = true := by decide +kernel
theorem at48684p2 : part 48684 2 = true := by decide +kernel
theorem at48684p3 : part 48684 3 = true := by decide +kernel
theorem tested48684 : Done 48684 48685 := one (join at48684p0 at48684p1 at48684p2 at48684p3)
theorem at48685 : job kept 48685 = true := by decide +kernel
theorem tested48685 : Done 48685 48686 := one at48685
theorem at48686 : job kept 48686 = true := by decide +kernel
theorem tested48686 : Done 48686 48687 := one at48686
theorem at48687 : job kept 48687 = true := by decide +kernel
theorem tested48687 : Done 48687 48688 := one at48687
theorem at48688 : job kept 48688 = true := by decide +kernel
theorem tested48688 : Done 48688 48689 := one at48688
theorem at48689 : job kept 48689 = true := by decide +kernel
theorem tested48689 : Done 48689 48690 := one at48689
theorem at48690 : job kept 48690 = true := by decide +kernel
theorem tested48690 : Done 48690 48691 := one at48690
theorem at48691 : job kept 48691 = true := by decide +kernel
theorem tested48691 : Done 48691 48692 := one at48691
theorem at48692 : batch kept 48692 2 = true := by decide +kernel
theorem tested48692 : Done 48692 48694 := lane at48692

theorem page48479 : Done 48479 48694 :=
  (pair (pair (pair (pair (pair (pair (pair tested48479 tested48480) (pair tested48481 (pair tested48482 tested48484))) (pair (pair tested48485 (pair tested48486 tested48487)) (pair tested48489 (pair tested48490 tested48491)))) (pair (pair (pair tested48493 (pair tested48495 tested48496)) (pair tested48497 (pair tested48498 tested48499))) (pair (pair tested48500 (pair tested48502 tested48503)) (pair tested48504 (pair tested48505 tested48506))))) (pair (pair (pair (pair tested48508 tested48509) (pair tested48511 (pair tested48512 tested48513))) (pair (pair tested48514 (pair tested48515 tested48516)) (pair tested48517 (pair tested48519 tested48520)))) (pair (pair (pair tested48521 (pair tested48522 tested48523)) (pair tested48524 (pair tested48525 tested48526))) (pair (pair tested48527 (pair tested48529 tested48530)) (pair tested48532 (pair tested48533 tested48534)))))) (pair (pair (pair (pair (pair tested48535 tested48536) (pair tested48537 (pair tested48538 tested48539))) (pair (pair tested48540 (pair tested48541 tested48542)) (pair tested48544 (pair tested48545 tested48546)))) (pair (pair (pair tested48547 (pair tested48548 tested48550)) (pair tested48551 (pair tested48552 tested48553))) (pair (pair tested48554 (pair tested48556 tested48557)) (pair tested48559 (pair tested48560 tested48561))))) (pair (pair (pair (pair tested48562 (pair tested48563 tested48564)) (pair tested48565 (pair tested48566 tested48568))) (pair (pair tested48569 (pair tested48570 tested48571)) (pair tested48572 (pair tested48574 tested48575)))) (pair (pair (pair tested48576 (pair tested48577 tested48578)) (pair tested48579 (pair tested48580 tested48581))) (pair (pair tested48582 (pair tested48583 tested48585)) (pair tested48586 (pair tested48587 tested48588))))))) (pair (pair (pair (pair (pair (pair tested48589 tested48590) (pair tested48592 (pair tested48593 tested48594))) (pair (pair tested48595 (pair tested48596 tested48597)) (pair tested48598 (pair tested48599 tested48600)))) (pair (pair (pair tested48601 (pair tested48602 tested48604)) (pair tested48605 (pair tested48606 tested48607))) (pair (pair tested48608 (pair tested48609 tested48610)) (pair tested48611 (pair tested48613 tested48614))))) (pair (pair (pair (pair tested48615 (pair tested48616 tested48617)) (pair tested48618 (pair tested48619 tested48620))) (pair (pair tested48621 (pair tested48622 tested48623)) (pair tested48624 (pair tested48625 tested48626)))) (pair (pair (pair tested48628 (pair tested48629 tested48630)) (pair tested48631 (pair tested48632 tested48633))) (pair (pair tested48634 (pair tested48635 tested48636)) (pair tested48637 (pair tested48638 tested48640)))))) (pair (pair (pair (pair (pair tested48641 tested48642) (pair tested48643 (pair tested48644 tested48645))) (pair (pair tested48646 (pair tested48647 tested48649)) (pair tested48650 (pair tested48651 tested48652)))) (pair (pair (pair tested48653 (pair tested48654 tested48655)) (pair tested48656 (pair tested48657 tested48658))) (pair (pair tested48659 (pair tested48660 tested48661)) (pair tested48662 (pair tested48664 tested48665))))) (pair (pair (pair (pair tested48666 (pair tested48667 tested48669)) (pair tested48670 (pair tested48671 tested48672))) (pair (pair tested48673 (pair tested48674 tested48676)) (pair tested48677 (pair tested48679 tested48680)))) (pair (pair (pair tested48681 (pair tested48682 tested48683)) (pair tested48684 (pair tested48685 tested48686))) (pair (pair tested48687 (pair tested48688 tested48689)) (pair tested48690 (pair tested48691 tested48692))))))))

end A366724.Junco
#print axioms A366724.Junco.page48479
