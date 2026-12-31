import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at57491 : job kept 57491 = true := by decide +kernel
theorem tested57491 : Done 57491 57492 := one at57491
theorem at57492 : job kept 57492 = true := by decide +kernel
theorem tested57492 : Done 57492 57493 := one at57492
theorem at57493 : batch kept 57493 2 = true := by decide +kernel
theorem tested57493 : Done 57493 57495 := lane at57493
theorem at57495 : job kept 57495 = true := by decide +kernel
theorem tested57495 : Done 57495 57496 := one at57495
theorem at57496p0 : part 57496 0 = true := by decide +kernel
theorem at57496p1 : part 57496 1 = true := by decide +kernel
theorem at57496p2 : part 57496 2 = true := by decide +kernel
theorem at57496p3 : part 57496 3 = true := by decide +kernel
theorem tested57496 : Done 57496 57497 := one (join at57496p0 at57496p1 at57496p2 at57496p3)
theorem at57497 : job kept 57497 = true := by decide +kernel
theorem tested57497 : Done 57497 57498 := one at57497
theorem at57498 : job kept 57498 = true := by decide +kernel
theorem tested57498 : Done 57498 57499 := one at57498
theorem at57499 : job kept 57499 = true := by decide +kernel
theorem tested57499 : Done 57499 57500 := one at57499
theorem at57500 : batch kept 57500 2 = true := by decide +kernel
theorem tested57500 : Done 57500 57502 := lane at57500
theorem at57502 : batch kept 57502 2 = true := by decide +kernel
theorem tested57502 : Done 57502 57504 := lane at57502
theorem at57504p0 : part 57504 0 = true := by decide +kernel
theorem at57504p1 : part 57504 1 = true := by decide +kernel
theorem at57504p2 : part 57504 2 = true := by decide +kernel
theorem at57504p3 : part 57504 3 = true := by decide +kernel
theorem tested57504 : Done 57504 57505 := one (join at57504p0 at57504p1 at57504p2 at57504p3)
theorem at57505p0 : part 57505 0 = true := by decide +kernel
theorem at57505p1 : part 57505 1 = true := by decide +kernel
theorem at57505p2 : part 57505 2 = true := by decide +kernel
theorem at57505p3 : part 57505 3 = true := by decide +kernel
theorem tested57505 : Done 57505 57506 := one (join at57505p0 at57505p1 at57505p2 at57505p3)
theorem at57506 : batch kept 57506 2 = true := by decide +kernel
theorem tested57506 : Done 57506 57508 := lane at57506
theorem at57508 : job kept 57508 = true := by decide +kernel
theorem tested57508 : Done 57508 57509 := one at57508
theorem at57509 : batch kept 57509 2 = true := by decide +kernel
theorem tested57509 : Done 57509 57511 := lane at57509
theorem at57511 : job kept 57511 = true := by decide +kernel
theorem tested57511 : Done 57511 57512 := one at57511
theorem at57512 : job kept 57512 = true := by decide +kernel
theorem tested57512 : Done 57512 57513 := one at57512
theorem at57513 : job kept 57513 = true := by decide +kernel
theorem tested57513 : Done 57513 57514 := one at57513
theorem at57514p0 : part 57514 0 = true := by decide +kernel
theorem at57514p1 : part 57514 1 = true := by decide +kernel
theorem at57514p2 : part 57514 2 = true := by decide +kernel
theorem at57514p3 : part 57514 3 = true := by decide +kernel
theorem tested57514 : Done 57514 57515 := one (join at57514p0 at57514p1 at57514p2 at57514p3)
theorem at57515 : job kept 57515 = true := by decide +kernel
theorem tested57515 : Done 57515 57516 := one at57515
theorem at57516 : job kept 57516 = true := by decide +kernel
theorem tested57516 : Done 57516 57517 := one at57516
theorem at57517 : batch kept 57517 2 = true := by decide +kernel
theorem tested57517 : Done 57517 57519 := lane at57517
theorem at57519 : job kept 57519 = true := by decide +kernel
theorem tested57519 : Done 57519 57520 := one at57519
theorem at57520p0 : part 57520 0 = true := by decide +kernel
theorem at57520p1 : part 57520 1 = true := by decide +kernel
theorem at57520p2 : part 57520 2 = true := by decide +kernel
theorem at57520p3 : part 57520 3 = true := by decide +kernel
theorem tested57520 : Done 57520 57521 := one (join at57520p0 at57520p1 at57520p2 at57520p3)
theorem at57521 : job kept 57521 = true := by decide +kernel
theorem tested57521 : Done 57521 57522 := one at57521
theorem at57522 : batch kept 57522 2 = true := by decide +kernel
theorem tested57522 : Done 57522 57524 := lane at57522
theorem at57524 : job kept 57524 = true := by decide +kernel
theorem tested57524 : Done 57524 57525 := one at57524
theorem at57525 : job kept 57525 = true := by decide +kernel
theorem tested57525 : Done 57525 57526 := one at57525
theorem at57526 : job kept 57526 = true := by decide +kernel
theorem tested57526 : Done 57526 57527 := one at57526
theorem at57527 : job kept 57527 = true := by decide +kernel
theorem tested57527 : Done 57527 57528 := one at57527
theorem at57528 : job kept 57528 = true := by decide +kernel
theorem tested57528 : Done 57528 57529 := one at57528
theorem at57529p0 : part 57529 0 = true := by decide +kernel
theorem at57529p1 : part 57529 1 = true := by decide +kernel
theorem at57529p2 : part 57529 2 = true := by decide +kernel
theorem at57529p3 : part 57529 3 = true := by decide +kernel
theorem tested57529 : Done 57529 57530 := one (join at57529p0 at57529p1 at57529p2 at57529p3)
theorem at57530 : batch kept 57530 2 = true := by decide +kernel
theorem tested57530 : Done 57530 57532 := lane at57530
theorem at57532p0 : part 57532 0 = true := by decide +kernel
theorem at57532p1 : part 57532 1 = true := by decide +kernel
theorem at57532p2 : part 57532 2 = true := by decide +kernel
theorem at57532p3 : part 57532 3 = true := by decide +kernel
theorem tested57532 : Done 57532 57533 := one (join at57532p0 at57532p1 at57532p2 at57532p3)
theorem at57533 : job kept 57533 = true := by decide +kernel
theorem tested57533 : Done 57533 57534 := one at57533
theorem at57534 : job kept 57534 = true := by decide +kernel
theorem tested57534 : Done 57534 57535 := one at57534
theorem at57535 : job kept 57535 = true := by decide +kernel
theorem tested57535 : Done 57535 57536 := one at57535
theorem at57536 : job kept 57536 = true := by decide +kernel
theorem tested57536 : Done 57536 57537 := one at57536
theorem at57537 : job kept 57537 = true := by decide +kernel
theorem tested57537 : Done 57537 57538 := one at57537
theorem at57538 : job kept 57538 = true := by decide +kernel
theorem tested57538 : Done 57538 57539 := one at57538
theorem at57539 : job kept 57539 = true := by decide +kernel
theorem tested57539 : Done 57539 57540 := one at57539
theorem at57540 : job kept 57540 = true := by decide +kernel
theorem tested57540 : Done 57540 57541 := one at57540
theorem at57541 : job kept 57541 = true := by decide +kernel
theorem tested57541 : Done 57541 57542 := one at57541
theorem at57542 : batch kept 57542 2 = true := by decide +kernel
theorem tested57542 : Done 57542 57544 := lane at57542
theorem at57544p0 : part 57544 0 = true := by decide +kernel
theorem at57544p1 : part 57544 1 = true := by decide +kernel
theorem at57544p2 : part 57544 2 = true := by decide +kernel
theorem at57544p3 : part 57544 3 = true := by decide +kernel
theorem tested57544 : Done 57544 57545 := one (join at57544p0 at57544p1 at57544p2 at57544p3)
theorem at57545 : job kept 57545 = true := by decide +kernel
theorem tested57545 : Done 57545 57546 := one at57545
theorem at57546 : job kept 57546 = true := by decide +kernel
theorem tested57546 : Done 57546 57547 := one at57546
theorem at57547 : batch kept 57547 2 = true := by decide +kernel
theorem tested57547 : Done 57547 57549 := lane at57547
theorem at57549 : job kept 57549 = true := by decide +kernel
theorem tested57549 : Done 57549 57550 := one at57549
theorem at57550 : job kept 57550 = true := by decide +kernel
theorem tested57550 : Done 57550 57551 := one at57550
theorem at57551 : batch kept 57551 2 = true := by decide +kernel
theorem tested57551 : Done 57551 57553 := lane at57551
theorem at57553p0 : part 57553 0 = true := by decide +kernel
theorem at57553p1 : part 57553 1 = true := by decide +kernel
theorem at57553p2 : part 57553 2 = true := by decide +kernel
theorem at57553p3 : part 57553 3 = true := by decide +kernel
theorem tested57553 : Done 57553 57554 := one (join at57553p0 at57553p1 at57553p2 at57553p3)
theorem at57554 : batch kept 57554 2 = true := by decide +kernel
theorem tested57554 : Done 57554 57556 := lane at57554
theorem at57556p0 : part 57556 0 = true := by decide +kernel
theorem at57556p1 : part 57556 1 = true := by decide +kernel
theorem at57556p2 : part 57556 2 = true := by decide +kernel
theorem at57556p3 : part 57556 3 = true := by decide +kernel
theorem tested57556 : Done 57556 57557 := one (join at57556p0 at57556p1 at57556p2 at57556p3)
theorem at57557 : batch kept 57557 2 = true := by decide +kernel
theorem tested57557 : Done 57557 57559 := lane at57557
theorem at57559 : job kept 57559 = true := by decide +kernel
theorem tested57559 : Done 57559 57560 := one at57559
theorem at57560 : job kept 57560 = true := by decide +kernel
theorem tested57560 : Done 57560 57561 := one at57560
theorem at57561p0 : part 57561 0 = true := by decide +kernel
theorem at57561p1 : part 57561 1 = true := by decide +kernel
theorem at57561p2 : part 57561 2 = true := by decide +kernel
theorem at57561p3 : part 57561 3 = true := by decide +kernel
theorem tested57561 : Done 57561 57562 := one (join at57561p0 at57561p1 at57561p2 at57561p3)
theorem at57562 : job kept 57562 = true := by decide +kernel
theorem tested57562 : Done 57562 57563 := one at57562
theorem at57563 : job kept 57563 = true := by decide +kernel
theorem tested57563 : Done 57563 57564 := one at57563
theorem at57564 : job kept 57564 = true := by decide +kernel
theorem tested57564 : Done 57564 57565 := one at57564
theorem at57565 : batch kept 57565 2 = true := by decide +kernel
theorem tested57565 : Done 57565 57567 := lane at57565
theorem at57567 : job kept 57567 = true := by decide +kernel
theorem tested57567 : Done 57567 57568 := one at57567
theorem at57568 : job kept 57568 = true := by decide +kernel
theorem tested57568 : Done 57568 57569 := one at57568
theorem at57569 : job kept 57569 = true := by decide +kernel
theorem tested57569 : Done 57569 57570 := one at57569
theorem at57570 : job kept 57570 = true := by decide +kernel
theorem tested57570 : Done 57570 57571 := one at57570
theorem at57571 : job kept 57571 = true := by decide +kernel
theorem tested57571 : Done 57571 57572 := one at57571
theorem at57572 : batch kept 57572 2 = true := by decide +kernel
theorem tested57572 : Done 57572 57574 := lane at57572
theorem at57574p0 : part 57574 0 = true := by decide +kernel
theorem at57574p1 : part 57574 1 = true := by decide +kernel
theorem at57574p2 : part 57574 2 = true := by decide +kernel
theorem at57574p3 : part 57574 3 = true := by decide +kernel
theorem tested57574 : Done 57574 57575 := one (join at57574p0 at57574p1 at57574p2 at57574p3)
theorem at57575 : job kept 57575 = true := by decide +kernel
theorem tested57575 : Done 57575 57576 := one at57575
theorem at57576p0 : part 57576 0 = true := by decide +kernel
theorem at57576p1 : part 57576 1 = true := by decide +kernel
theorem at57576p2 : part 57576 2 = true := by decide +kernel
theorem at57576p3 : part 57576 3 = true := by decide +kernel
theorem tested57576 : Done 57576 57577 := one (join at57576p0 at57576p1 at57576p2 at57576p3)
theorem at57577p0 : part 57577 0 = true := by decide +kernel
theorem at57577p1 : part 57577 1 = true := by decide +kernel
theorem at57577p2 : part 57577 2 = true := by decide +kernel
theorem at57577p3 : part 57577 3 = true := by decide +kernel
theorem tested57577 : Done 57577 57578 := one (join at57577p0 at57577p1 at57577p2 at57577p3)
theorem at57578 : batch kept 57578 2 = true := by decide +kernel
theorem tested57578 : Done 57578 57580 := lane at57578
theorem at57580 : job kept 57580 = true := by decide +kernel
theorem tested57580 : Done 57580 57581 := one at57580
theorem at57581 : batch kept 57581 2 = true := by decide +kernel
theorem tested57581 : Done 57581 57583 := lane at57581
theorem at57583 : job kept 57583 = true := by decide +kernel
theorem tested57583 : Done 57583 57584 := one at57583
theorem at57584 : job kept 57584 = true := by decide +kernel
theorem tested57584 : Done 57584 57585 := one at57584
theorem at57585 : job kept 57585 = true := by decide +kernel
theorem tested57585 : Done 57585 57586 := one at57585
theorem at57586 : job kept 57586 = true := by decide +kernel
theorem tested57586 : Done 57586 57587 := one at57586
theorem at57587 : job kept 57587 = true := by decide +kernel
theorem tested57587 : Done 57587 57588 := one at57587
theorem at57588 : job kept 57588 = true := by decide +kernel
theorem tested57588 : Done 57588 57589 := one at57588
theorem at57589 : job kept 57589 = true := by decide +kernel
theorem tested57589 : Done 57589 57590 := one at57589
theorem at57590 : job kept 57590 = true := by decide +kernel
theorem tested57590 : Done 57590 57591 := one at57590
theorem at57591 : job kept 57591 = true := by decide +kernel
theorem tested57591 : Done 57591 57592 := one at57591
theorem at57592 : job kept 57592 = true := by decide +kernel
theorem tested57592 : Done 57592 57593 := one at57592
theorem at57593 : job kept 57593 = true := by decide +kernel
theorem tested57593 : Done 57593 57594 := one at57593
theorem at57594 : job kept 57594 = true := by decide +kernel
theorem tested57594 : Done 57594 57595 := one at57594
theorem at57595 : job kept 57595 = true := by decide +kernel
theorem tested57595 : Done 57595 57596 := one at57595
theorem at57596 : batch kept 57596 2 = true := by decide +kernel
theorem tested57596 : Done 57596 57598 := lane at57596
theorem at57598 : job kept 57598 = true := by decide +kernel
theorem tested57598 : Done 57598 57599 := one at57598
theorem at57599 : job kept 57599 = true := by decide +kernel
theorem tested57599 : Done 57599 57600 := one at57599
theorem at57600 : job kept 57600 = true := by decide +kernel
theorem tested57600 : Done 57600 57601 := one at57600
theorem at57601p0 : part 57601 0 = true := by decide +kernel
theorem at57601p1 : part 57601 1 = true := by decide +kernel
theorem at57601p2 : part 57601 2 = true := by decide +kernel
theorem at57601p3 : part 57601 3 = true := by decide +kernel
theorem tested57601 : Done 57601 57602 := one (join at57601p0 at57601p1 at57601p2 at57601p3)
theorem at57602 : batch kept 57602 2 = true := by decide +kernel
theorem tested57602 : Done 57602 57604 := lane at57602
theorem at57604p0 : part 57604 0 = true := by decide +kernel
theorem at57604p1 : part 57604 1 = true := by decide +kernel
theorem at57604p2 : part 57604 2 = true := by decide +kernel
theorem at57604p3 : part 57604 3 = true := by decide +kernel
theorem tested57604 : Done 57604 57605 := one (join at57604p0 at57604p1 at57604p2 at57604p3)
theorem at57605 : job kept 57605 = true := by decide +kernel
theorem tested57605 : Done 57605 57606 := one at57605
theorem at57606 : job kept 57606 = true := by decide +kernel
theorem tested57606 : Done 57606 57607 := one at57606
theorem at57607 : batch kept 57607 2 = true := by decide +kernel
theorem tested57607 : Done 57607 57609 := lane at57607
theorem at57609p0 : part 57609 0 = true := by decide +kernel
theorem at57609p1 : part 57609 1 = true := by decide +kernel
theorem at57609p2 : part 57609 2 = true := by decide +kernel
theorem at57609p3 : part 57609 3 = true := by decide +kernel
theorem tested57609 : Done 57609 57610 := one (join at57609p0 at57609p1 at57609p2 at57609p3)
theorem at57610 : job kept 57610 = true := by decide +kernel
theorem tested57610 : Done 57610 57611 := one at57610
theorem at57611 : job kept 57611 = true := by decide +kernel
theorem tested57611 : Done 57611 57612 := one at57611
theorem at57612 : job kept 57612 = true := by decide +kernel
theorem tested57612 : Done 57612 57613 := one at57612
theorem at57613 : batch kept 57613 2 = true := by decide +kernel
theorem tested57613 : Done 57613 57615 := lane at57613
theorem at57615 : job kept 57615 = true := by decide +kernel
theorem tested57615 : Done 57615 57616 := one at57615
theorem at57616p0 : part 57616 0 = true := by decide +kernel
theorem at57616p1 : part 57616 1 = true := by decide +kernel
theorem at57616p2 : part 57616 2 = true := by decide +kernel
theorem at57616p3 : part 57616 3 = true := by decide +kernel
theorem tested57616 : Done 57616 57617 := one (join at57616p0 at57616p1 at57616p2 at57616p3)
theorem at57617 : batch kept 57617 2 = true := by decide +kernel
theorem tested57617 : Done 57617 57619 := lane at57617
theorem at57619 : job kept 57619 = true := by decide +kernel
theorem tested57619 : Done 57619 57620 := one at57619
theorem at57620 : batch kept 57620 2 = true := by decide +kernel
theorem tested57620 : Done 57620 57622 := lane at57620
theorem at57622 : batch kept 57622 2 = true := by decide +kernel
theorem tested57622 : Done 57622 57624 := lane at57622
theorem at57624 : job kept 57624 = true := by decide +kernel
theorem tested57624 : Done 57624 57625 := one at57624
theorem at57625p0 : part 57625 0 = true := by decide +kernel
theorem at57625p1 : part 57625 1 = true := by decide +kernel
theorem at57625p2 : part 57625 2 = true := by decide +kernel
theorem at57625p3 : part 57625 3 = true := by decide +kernel
theorem tested57625 : Done 57625 57626 := one (join at57625p0 at57625p1 at57625p2 at57625p3)
theorem at57626 : batch kept 57626 2 = true := by decide +kernel
theorem tested57626 : Done 57626 57628 := lane at57626
theorem at57628 : job kept 57628 = true := by decide +kernel
theorem tested57628 : Done 57628 57629 := one at57628
theorem at57629 : job kept 57629 = true := by decide +kernel
theorem tested57629 : Done 57629 57630 := one at57629
theorem at57630 : job kept 57630 = true := by decide +kernel
theorem tested57630 : Done 57630 57631 := one at57630
theorem at57631 : job kept 57631 = true := by decide +kernel
theorem tested57631 : Done 57631 57632 := one at57631
theorem at57632 : job kept 57632 = true := by decide +kernel
theorem tested57632 : Done 57632 57633 := one at57632
theorem at57633 : job kept 57633 = true := by decide +kernel
theorem tested57633 : Done 57633 57634 := one at57633
theorem at57634 : job kept 57634 = true := by decide +kernel
theorem tested57634 : Done 57634 57635 := one at57634
theorem at57635 : job kept 57635 = true := by decide +kernel
theorem tested57635 : Done 57635 57636 := one at57635
theorem at57636 : job kept 57636 = true := by decide +kernel
theorem tested57636 : Done 57636 57637 := one at57636
theorem at57637 : batch kept 57637 2 = true := by decide +kernel
theorem tested57637 : Done 57637 57639 := lane at57637
theorem at57639 : job kept 57639 = true := by decide +kernel
theorem tested57639 : Done 57639 57640 := one at57639
theorem at57640p0 : part 57640 0 = true := by decide +kernel
theorem at57640p1 : part 57640 1 = true := by decide +kernel
theorem at57640p2 : part 57640 2 = true := by decide +kernel
theorem at57640p3 : part 57640 3 = true := by decide +kernel
theorem tested57640 : Done 57640 57641 := one (join at57640p0 at57640p1 at57640p2 at57640p3)
theorem at57641 : job kept 57641 = true := by decide +kernel
theorem tested57641 : Done 57641 57642 := one at57641
theorem at57642 : batch kept 57642 2 = true := by decide +kernel
theorem tested57642 : Done 57642 57644 := lane at57642
theorem at57644 : job kept 57644 = true := by decide +kernel
theorem tested57644 : Done 57644 57645 := one at57644
theorem at57645 : job kept 57645 = true := by decide +kernel
theorem tested57645 : Done 57645 57646 := one at57645
theorem at57646p0 : part 57646 0 = true := by decide +kernel
theorem at57646p1 : part 57646 1 = true := by decide +kernel
theorem at57646p2 : part 57646 2 = true := by decide +kernel
theorem at57646p3 : part 57646 3 = true := by decide +kernel
theorem tested57646 : Done 57646 57647 := one (join at57646p0 at57646p1 at57646p2 at57646p3)
theorem at57647 : batch kept 57647 2 = true := by decide +kernel
theorem tested57647 : Done 57647 57649 := lane at57647
theorem at57649p0 : part 57649 0 = true := by decide +kernel
theorem at57649p1 : part 57649 1 = true := by decide +kernel
theorem at57649p2 : part 57649 2 = true := by decide +kernel
theorem at57649p3 : part 57649 3 = true := by decide +kernel
theorem tested57649 : Done 57649 57650 := one (join at57649p0 at57649p1 at57649p2 at57649p3)
theorem at57650 : job kept 57650 = true := by decide +kernel
theorem tested57650 : Done 57650 57651 := one at57650
theorem at57651 : job kept 57651 = true := by decide +kernel
theorem tested57651 : Done 57651 57652 := one at57651
theorem at57652 : job kept 57652 = true := by decide +kernel
theorem tested57652 : Done 57652 57653 := one at57652
theorem at57653 : job kept 57653 = true := by decide +kernel
theorem tested57653 : Done 57653 57654 := one at57653
theorem at57654 : job kept 57654 = true := by decide +kernel
theorem tested57654 : Done 57654 57655 := one at57654
theorem at57655 : job kept 57655 = true := by decide +kernel
theorem tested57655 : Done 57655 57656 := one at57655
theorem at57656 : job kept 57656 = true := by decide +kernel
theorem tested57656 : Done 57656 57657 := one at57656
theorem at57657 : job kept 57657 = true := by decide +kernel
theorem tested57657 : Done 57657 57658 := one at57657
theorem at57658 : job kept 57658 = true := by decide +kernel
theorem tested57658 : Done 57658 57659 := one at57658
theorem at57659 : job kept 57659 = true := by decide +kernel
theorem tested57659 : Done 57659 57660 := one at57659
theorem at57660 : job kept 57660 = true := by decide +kernel
theorem tested57660 : Done 57660 57661 := one at57660
theorem at57661 : job kept 57661 = true := by decide +kernel
theorem tested57661 : Done 57661 57662 := one at57661
theorem at57662 : batch kept 57662 2 = true := by decide +kernel
theorem tested57662 : Done 57662 57664 := lane at57662
theorem at57664p0 : part 57664 0 = true := by decide +kernel
theorem at57664p1 : part 57664 1 = true := by decide +kernel
theorem at57664p2 : part 57664 2 = true := by decide +kernel
theorem at57664p3 : part 57664 3 = true := by decide +kernel
theorem tested57664 : Done 57664 57665 := one (join at57664p0 at57664p1 at57664p2 at57664p3)
theorem at57665 : job kept 57665 = true := by decide +kernel
theorem tested57665 : Done 57665 57666 := one at57665
theorem at57666 : job kept 57666 = true := by decide +kernel
theorem tested57666 : Done 57666 57667 := one at57666
theorem at57667 : job kept 57667 = true := by decide +kernel
theorem tested57667 : Done 57667 57668 := one at57667
theorem at57668 : batch kept 57668 2 = true := by decide +kernel
theorem tested57668 : Done 57668 57670 := lane at57668
theorem at57670 : job kept 57670 = true := by decide +kernel
theorem tested57670 : Done 57670 57671 := one at57670
theorem at57671 : job kept 57671 = true := by decide +kernel
theorem tested57671 : Done 57671 57672 := one at57671
theorem at57672 : job kept 57672 = true := by decide +kernel
theorem tested57672 : Done 57672 57673 := one at57672
theorem at57673 : job kept 57673 = true := by decide +kernel
theorem tested57673 : Done 57673 57674 := one at57673
theorem at57674 : batch kept 57674 2 = true := by decide +kernel
theorem tested57674 : Done 57674 57676 := lane at57674
theorem at57676p0 : part 57676 0 = true := by decide +kernel
theorem at57676p1 : part 57676 1 = true := by decide +kernel
theorem at57676p2 : part 57676 2 = true := by decide +kernel
theorem at57676p3 : part 57676 3 = true := by decide +kernel
theorem tested57676 : Done 57676 57677 := one (join at57676p0 at57676p1 at57676p2 at57676p3)
theorem at57677 : batch kept 57677 2 = true := by decide +kernel
theorem tested57677 : Done 57677 57679 := lane at57677
theorem at57679 : job kept 57679 = true := by decide +kernel
theorem tested57679 : Done 57679 57680 := one at57679
theorem at57680 : job kept 57680 = true := by decide +kernel
theorem tested57680 : Done 57680 57681 := one at57680
theorem at57681p0 : part 57681 0 = true := by decide +kernel
theorem at57681p1 : part 57681 1 = true := by decide +kernel
theorem at57681p2 : part 57681 2 = true := by decide +kernel
theorem at57681p3 : part 57681 3 = true := by decide +kernel
theorem tested57681 : Done 57681 57682 := one (join at57681p0 at57681p1 at57681p2 at57681p3)
theorem at57682 : job kept 57682 = true := by decide +kernel
theorem tested57682 : Done 57682 57683 := one at57682
theorem at57683 : job kept 57683 = true := by decide +kernel
theorem tested57683 : Done 57683 57684 := one at57683
theorem at57684 : job kept 57684 = true := by decide +kernel
theorem tested57684 : Done 57684 57685 := one at57684
theorem at57685 : job kept 57685 = true := by decide +kernel
theorem tested57685 : Done 57685 57686 := one at57685
theorem at57686 : batch kept 57686 2 = true := by decide +kernel
theorem tested57686 : Done 57686 57688 := lane at57686
theorem at57688 : job kept 57688 = true := by decide +kernel
theorem tested57688 : Done 57688 57689 := one at57688
theorem at57689 : job kept 57689 = true := by decide +kernel
theorem tested57689 : Done 57689 57690 := one at57689
theorem at57690 : job kept 57690 = true := by decide +kernel
theorem tested57690 : Done 57690 57691 := one at57690
theorem at57691 : job kept 57691 = true := by decide +kernel
theorem tested57691 : Done 57691 57692 := one at57691
theorem at57692 : batch kept 57692 2 = true := by decide +kernel
theorem tested57692 : Done 57692 57694 := lane at57692
theorem at57694 : job kept 57694 = true := by decide +kernel
theorem tested57694 : Done 57694 57695 := one at57694
theorem at57695 : job kept 57695 = true := by decide +kernel
theorem tested57695 : Done 57695 57696 := one at57695
theorem at57696p0 : part 57696 0 = true := by decide +kernel
theorem at57696p1 : part 57696 1 = true := by decide +kernel
theorem at57696p2 : part 57696 2 = true := by decide +kernel
theorem at57696p3 : part 57696 3 = true := by decide +kernel
theorem tested57696 : Done 57696 57697 := one (join at57696p0 at57696p1 at57696p2 at57696p3)
theorem at57697 : job kept 57697 = true := by decide +kernel
theorem tested57697 : Done 57697 57698 := one at57697
theorem at57698 : batch kept 57698 2 = true := by decide +kernel
theorem tested57698 : Done 57698 57700 := lane at57698
theorem at57700p0 : part 57700 0 = true := by decide +kernel
theorem at57700p1 : part 57700 1 = true := by decide +kernel
theorem at57700p2 : part 57700 2 = true := by decide +kernel
theorem at57700p3 : part 57700 3 = true := by decide +kernel
theorem tested57700 : Done 57700 57701 := one (join at57700p0 at57700p1 at57700p2 at57700p3)
theorem at57701 : batch kept 57701 2 = true := by decide +kernel
theorem tested57701 : Done 57701 57703 := lane at57701
theorem at57703 : job kept 57703 = true := by decide +kernel
theorem tested57703 : Done 57703 57704 := one at57703
theorem at57704 : job kept 57704 = true := by decide +kernel
theorem tested57704 : Done 57704 57705 := one at57704
theorem at57705 : job kept 57705 = true := by decide +kernel
theorem tested57705 : Done 57705 57706 := one at57705
theorem at57706 : job kept 57706 = true := by decide +kernel
theorem tested57706 : Done 57706 57707 := one at57706
theorem at57707 : batch kept 57707 2 = true := by decide +kernel
theorem tested57707 : Done 57707 57709 := lane at57707
theorem at57709 : job kept 57709 = true := by decide +kernel
theorem tested57709 : Done 57709 57710 := one at57709
theorem at57710 : batch kept 57710 2 = true := by decide +kernel
theorem tested57710 : Done 57710 57712 := lane at57710
theorem at57712 : job kept 57712 = true := by decide +kernel
theorem tested57712 : Done 57712 57713 := one at57712
theorem at57713 : job kept 57713 = true := by decide +kernel
theorem tested57713 : Done 57713 57714 := one at57713
theorem at57714 : job kept 57714 = true := by decide +kernel
theorem tested57714 : Done 57714 57715 := one at57714
theorem at57715 : job kept 57715 = true := by decide +kernel
theorem tested57715 : Done 57715 57716 := one at57715
theorem at57716 : job kept 57716 = true := by decide +kernel
theorem tested57716 : Done 57716 57717 := one at57716
theorem at57717 : job kept 57717 = true := by decide +kernel
theorem tested57717 : Done 57717 57718 := one at57717
theorem at57718 : batch kept 57718 2 = true := by decide +kernel
theorem tested57718 : Done 57718 57720 := lane at57718
theorem at57720 : job kept 57720 = true := by decide +kernel
theorem tested57720 : Done 57720 57721 := one at57720
theorem at57721p0 : part 57721 0 = true := by decide +kernel
theorem at57721p1 : part 57721 1 = true := by decide +kernel
theorem at57721p2 : part 57721 2 = true := by decide +kernel
theorem at57721p3 : part 57721 3 = true := by decide +kernel
theorem tested57721 : Done 57721 57722 := one (join at57721p0 at57721p1 at57721p2 at57721p3)
theorem at57722 : batch kept 57722 2 = true := by decide +kernel
theorem tested57722 : Done 57722 57724 := lane at57722
theorem at57724p0 : part 57724 0 = true := by decide +kernel
theorem at57724p1 : part 57724 1 = true := by decide +kernel
theorem at57724p2 : part 57724 2 = true := by decide +kernel
theorem at57724p3 : part 57724 3 = true := by decide +kernel
theorem tested57724 : Done 57724 57725 := one (join at57724p0 at57724p1 at57724p2 at57724p3)
theorem at57725 : batch kept 57725 2 = true := by decide +kernel
theorem tested57725 : Done 57725 57727 := lane at57725
theorem at57727 : batch kept 57727 2 = true := by decide +kernel
theorem tested57727 : Done 57727 57729 := lane at57727
theorem at57729 : job kept 57729 = true := by decide +kernel
theorem tested57729 : Done 57729 57730 := one at57729
theorem at57730 : job kept 57730 = true := by decide +kernel
theorem tested57730 : Done 57730 57731 := one at57730
theorem at57731 : job kept 57731 = true := by decide +kernel
theorem tested57731 : Done 57731 57732 := one at57731
theorem at57732 : job kept 57732 = true := by decide +kernel
theorem tested57732 : Done 57732 57733 := one at57732
theorem at57733 : batch kept 57733 2 = true := by decide +kernel
theorem tested57733 : Done 57733 57735 := lane at57733
theorem at57735 : job kept 57735 = true := by decide +kernel
theorem tested57735 : Done 57735 57736 := one at57735
theorem at57736p0 : part 57736 0 = true := by decide +kernel
theorem at57736p1 : part 57736 1 = true := by decide +kernel
theorem at57736p2 : part 57736 2 = true := by decide +kernel
theorem at57736p3 : part 57736 3 = true := by decide +kernel
theorem tested57736 : Done 57736 57737 := one (join at57736p0 at57736p1 at57736p2 at57736p3)
theorem at57737 : job kept 57737 = true := by decide +kernel
theorem tested57737 : Done 57737 57738 := one at57737
theorem at57738 : job kept 57738 = true := by decide +kernel
theorem tested57738 : Done 57738 57739 := one at57738
theorem at57739 : job kept 57739 = true := by decide +kernel
theorem tested57739 : Done 57739 57740 := one at57739
theorem at57740 : batch kept 57740 2 = true := by decide +kernel
theorem tested57740 : Done 57740 57742 := lane at57740
theorem at57742 : job kept 57742 = true := by decide +kernel
theorem tested57742 : Done 57742 57743 := one at57742

theorem page57491 : Done 57491 57743 :=
  (pair (pair (pair (pair (pair (pair (pair tested57491 (pair tested57492 tested57493)) (pair tested57495 (pair tested57496 tested57497))) (pair (pair tested57498 (pair tested57499 tested57500)) (pair (pair tested57502 tested57504) (pair tested57505 tested57506)))) (pair (pair (pair tested57508 (pair tested57509 tested57511)) (pair tested57512 (pair tested57513 tested57514))) (pair (pair tested57515 (pair tested57516 tested57517)) (pair (pair tested57519 tested57520) (pair tested57521 tested57522))))) (pair (pair (pair (pair tested57524 (pair tested57525 tested57526)) (pair tested57527 (pair tested57528 tested57529))) (pair (pair tested57530 (pair tested57532 tested57533)) (pair (pair tested57534 tested57535) (pair tested57536 tested57537)))) (pair (pair (pair tested57538 (pair tested57539 tested57540)) (pair tested57541 (pair tested57542 tested57544))) (pair (pair tested57545 (pair tested57546 tested57547)) (pair (pair tested57549 tested57550) (pair tested57551 tested57553)))))) (pair (pair (pair (pair (pair tested57554 (pair tested57556 tested57557)) (pair tested57559 (pair tested57560 tested57561))) (pair (pair tested57562 (pair tested57563 tested57564)) (pair (pair tested57565 tested57567) (pair tested57568 tested57569)))) (pair (pair (pair tested57570 (pair tested57571 tested57572)) (pair tested57574 (pair tested57575 tested57576))) (pair (pair tested57577 (pair tested57578 tested57580)) (pair (pair tested57581 tested57583) (pair tested57584 tested57585))))) (pair (pair (pair (pair tested57586 (pair tested57587 tested57588)) (pair tested57589 (pair tested57590 tested57591))) (pair (pair tested57592 (pair tested57593 tested57594)) (pair (pair tested57595 tested57596) (pair tested57598 tested57599)))) (pair (pair (pair tested57600 (pair tested57601 tested57602)) (pair tested57604 (pair tested57605 tested57606))) (pair (pair tested57607 (pair tested57609 tested57610)) (pair (pair tested57611 tested57612) (pair tested57613 tested57615))))))) (pair (pair (pair (pair (pair (pair tested57616 (pair tested57617 tested57619)) (pair tested57620 (pair tested57622 tested57624))) (pair (pair tested57625 (pair tested57626 tested57628)) (pair (pair tested57629 tested57630) (pair tested57631 tested57632)))) (pair (pair (pair tested57633 (pair tested57634 tested57635)) (pair tested57636 (pair tested57637 tested57639))) (pair (pair tested57640 (pair tested57641 tested57642)) (pair (pair tested57644 tested57645) (pair tested57646 tested57647))))) (pair (pair (pair (pair tested57649 (pair tested57650 tested57651)) (pair tested57652 (pair tested57653 tested57654))) (pair (pair tested57655 (pair tested57656 tested57657)) (pair (pair tested57658 tested57659) (pair tested57660 tested57661)))) (pair (pair (pair tested57662 (pair tested57664 tested57665)) (pair tested57666 (pair tested57667 tested57668))) (pair (pair tested57670 (pair tested57671 tested57672)) (pair (pair tested57673 tested57674) (pair tested57676 tested57677)))))) (pair (pair (pair (pair (pair tested57679 (pair tested57680 tested57681)) (pair tested57682 (pair tested57683 tested57684))) (pair (pair tested57685 (pair tested57686 tested57688)) (pair (pair tested57689 tested57690) (pair tested57691 tested57692)))) (pair (pair (pair tested57694 (pair tested57695 tested57696)) (pair tested57697 (pair tested57698 tested57700))) (pair (pair tested57701 (pair tested57703 tested57704)) (pair (pair tested57705 tested57706) (pair tested57707 tested57709))))) (pair (pair (pair (pair tested57710 (pair tested57712 tested57713)) (pair tested57714 (pair tested57715 tested57716))) (pair (pair tested57717 (pair tested57718 tested57720)) (pair (pair tested57721 tested57722) (pair tested57724 tested57725)))) (pair (pair (pair tested57727 (pair tested57729 tested57730)) (pair tested57731 (pair tested57732 tested57733))) (pair (pair tested57735 (pair tested57736 tested57737)) (pair (pair tested57738 tested57739) (pair tested57740 tested57742))))))))

end A366724.Junco
#print axioms A366724.Junco.page57491
