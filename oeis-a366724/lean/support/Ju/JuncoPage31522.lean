import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at31522 : job kept 31522 = true := by decide +kernel
theorem tested31522 : Done 31522 31523 := one at31522
theorem at31523 : job kept 31523 = true := by decide +kernel
theorem tested31523 : Done 31523 31524 := one at31523
theorem at31524p0 : part 31524 0 = true := by decide +kernel
theorem at31524p1 : part 31524 1 = true := by decide +kernel
theorem at31524p2 : part 31524 2 = true := by decide +kernel
theorem at31524p3 : part 31524 3 = true := by decide +kernel
theorem tested31524 : Done 31524 31525 := one (join at31524p0 at31524p1 at31524p2 at31524p3)
theorem at31525 : job kept 31525 = true := by decide +kernel
theorem tested31525 : Done 31525 31526 := one at31525
theorem at31526 : batch kept 31526 2 = true := by decide +kernel
theorem tested31526 : Done 31526 31528 := lane at31526
theorem at31528 : job kept 31528 = true := by decide +kernel
theorem tested31528 : Done 31528 31529 := one at31528
theorem at31529 : job kept 31529 = true := by decide +kernel
theorem tested31529 : Done 31529 31530 := one at31529
theorem at31530 : job kept 31530 = true := by decide +kernel
theorem tested31530 : Done 31530 31531 := one at31530
theorem at31531 : job kept 31531 = true := by decide +kernel
theorem tested31531 : Done 31531 31532 := one at31531
theorem at31532 : batch kept 31532 2 = true := by decide +kernel
theorem tested31532 : Done 31532 31534 := lane at31532
theorem at31534p0 : part 31534 0 = true := by decide +kernel
theorem at31534p1 : part 31534 1 = true := by decide +kernel
theorem at31534p2 : part 31534 2 = true := by decide +kernel
theorem at31534p3 : part 31534 3 = true := by decide +kernel
theorem tested31534 : Done 31534 31535 := one (join at31534p0 at31534p1 at31534p2 at31534p3)
theorem at31535 : job kept 31535 = true := by decide +kernel
theorem tested31535 : Done 31535 31536 := one at31535
theorem at31536p0 : part 31536 0 = true := by decide +kernel
theorem at31536p1 : part 31536 1 = true := by decide +kernel
theorem at31536p2 : part 31536 2 = true := by decide +kernel
theorem at31536p3 : part 31536 3 = true := by decide +kernel
theorem tested31536 : Done 31536 31537 := one (join at31536p0 at31536p1 at31536p2 at31536p3)
theorem at31537p0 : part 31537 0 = true := by decide +kernel
theorem at31537p1 : part 31537 1 = true := by decide +kernel
theorem at31537p2 : part 31537 2 = true := by decide +kernel
theorem at31537p3 : part 31537 3 = true := by decide +kernel
theorem tested31537 : Done 31537 31538 := one (join at31537p0 at31537p1 at31537p2 at31537p3)
theorem at31538 : batch kept 31538 2 = true := by decide +kernel
theorem tested31538 : Done 31538 31540 := lane at31538
theorem at31540p0 : part 31540 0 = true := by decide +kernel
theorem at31540p1 : part 31540 1 = true := by decide +kernel
theorem at31540p2 : part 31540 2 = true := by decide +kernel
theorem at31540p3 : part 31540 3 = true := by decide +kernel
theorem tested31540 : Done 31540 31541 := one (join at31540p0 at31540p1 at31540p2 at31540p3)
theorem at31541 : job kept 31541 = true := by decide +kernel
theorem tested31541 : Done 31541 31542 := one at31541
theorem at31542 : job kept 31542 = true := by decide +kernel
theorem tested31542 : Done 31542 31543 := one at31542
theorem at31543 : job kept 31543 = true := by decide +kernel
theorem tested31543 : Done 31543 31544 := one at31543
theorem at31544 : job kept 31544 = true := by decide +kernel
theorem tested31544 : Done 31544 31545 := one at31544
theorem at31545 : job kept 31545 = true := by decide +kernel
theorem tested31545 : Done 31545 31546 := one at31545
theorem at31546p0 : part 31546 0 = true := by decide +kernel
theorem at31546p1 : part 31546 1 = true := by decide +kernel
theorem at31546p2 : part 31546 2 = true := by decide +kernel
theorem at31546p3 : part 31546 3 = true := by decide +kernel
theorem tested31546 : Done 31546 31547 := one (join at31546p0 at31546p1 at31546p2 at31546p3)
theorem at31547 : job kept 31547 = true := by decide +kernel
theorem tested31547 : Done 31547 31548 := one at31547
theorem at31548 : job kept 31548 = true := by decide +kernel
theorem tested31548 : Done 31548 31549 := one at31548
theorem at31549 : job kept 31549 = true := by decide +kernel
theorem tested31549 : Done 31549 31550 := one at31549
theorem at31550 : job kept 31550 = true := by decide +kernel
theorem tested31550 : Done 31550 31551 := one at31550
theorem at31551 : job kept 31551 = true := by decide +kernel
theorem tested31551 : Done 31551 31552 := one at31551
theorem at31552 : job kept 31552 = true := by decide +kernel
theorem tested31552 : Done 31552 31553 := one at31552
theorem at31553 : job kept 31553 = true := by decide +kernel
theorem tested31553 : Done 31553 31554 := one at31553
theorem at31554 : job kept 31554 = true := by decide +kernel
theorem tested31554 : Done 31554 31555 := one at31554
theorem at31555 : job kept 31555 = true := by decide +kernel
theorem tested31555 : Done 31555 31556 := one at31555
theorem at31556 : job kept 31556 = true := by decide +kernel
theorem tested31556 : Done 31556 31557 := one at31556
theorem at31557 : job kept 31557 = true := by decide +kernel
theorem tested31557 : Done 31557 31558 := one at31557
theorem at31558 : job kept 31558 = true := by decide +kernel
theorem tested31558 : Done 31558 31559 := one at31558
theorem at31559 : job kept 31559 = true := by decide +kernel
theorem tested31559 : Done 31559 31560 := one at31559
theorem at31560 : job kept 31560 = true := by decide +kernel
theorem tested31560 : Done 31560 31561 := one at31560
theorem at31561p0 : part 31561 0 = true := by decide +kernel
theorem at31561p1 : part 31561 1 = true := by decide +kernel
theorem at31561p2 : part 31561 2 = true := by decide +kernel
theorem at31561p3 : part 31561 3 = true := by decide +kernel
theorem tested31561 : Done 31561 31562 := one (join at31561p0 at31561p1 at31561p2 at31561p3)
theorem at31562 : batch kept 31562 2 = true := by decide +kernel
theorem tested31562 : Done 31562 31564 := lane at31562
theorem at31564p0 : part 31564 0 = true := by decide +kernel
theorem at31564p1 : part 31564 1 = true := by decide +kernel
theorem at31564p2 : part 31564 2 = true := by decide +kernel
theorem at31564p3 : part 31564 3 = true := by decide +kernel
theorem tested31564 : Done 31564 31565 := one (join at31564p0 at31564p1 at31564p2 at31564p3)
theorem at31565 : job kept 31565 = true := by decide +kernel
theorem tested31565 : Done 31565 31566 := one at31565
theorem at31566 : job kept 31566 = true := by decide +kernel
theorem tested31566 : Done 31566 31567 := one at31566
theorem at31567 : batch kept 31567 2 = true := by decide +kernel
theorem tested31567 : Done 31567 31569 := lane at31567
theorem at31569p0 : part 31569 0 = true := by decide +kernel
theorem at31569p1 : part 31569 1 = true := by decide +kernel
theorem at31569p2 : part 31569 2 = true := by decide +kernel
theorem at31569p3 : part 31569 3 = true := by decide +kernel
theorem tested31569 : Done 31569 31570 := one (join at31569p0 at31569p1 at31569p2 at31569p3)
theorem at31570 : job kept 31570 = true := by decide +kernel
theorem tested31570 : Done 31570 31571 := one at31570
theorem at31571 : job kept 31571 = true := by decide +kernel
theorem tested31571 : Done 31571 31572 := one at31571
theorem at31572 : job kept 31572 = true := by decide +kernel
theorem tested31572 : Done 31572 31573 := one at31572
theorem at31573 : batch kept 31573 2 = true := by decide +kernel
theorem tested31573 : Done 31573 31575 := lane at31573
theorem at31575 : job kept 31575 = true := by decide +kernel
theorem tested31575 : Done 31575 31576 := one at31575
theorem at31576p0 : part 31576 0 = true := by decide +kernel
theorem at31576p1 : part 31576 1 = true := by decide +kernel
theorem at31576p2 : part 31576 2 = true := by decide +kernel
theorem at31576p3 : part 31576 3 = true := by decide +kernel
theorem tested31576 : Done 31576 31577 := one (join at31576p0 at31576p1 at31576p2 at31576p3)
theorem at31577 : job kept 31577 = true := by decide +kernel
theorem tested31577 : Done 31577 31578 := one at31577
theorem at31578 : job kept 31578 = true := by decide +kernel
theorem tested31578 : Done 31578 31579 := one at31578
theorem at31579 : job kept 31579 = true := by decide +kernel
theorem tested31579 : Done 31579 31580 := one at31579
theorem at31580 : batch kept 31580 2 = true := by decide +kernel
theorem tested31580 : Done 31580 31582 := lane at31580
theorem at31582 : job kept 31582 = true := by decide +kernel
theorem tested31582 : Done 31582 31583 := one at31582
theorem at31583 : job kept 31583 = true := by decide +kernel
theorem tested31583 : Done 31583 31584 := one at31583
theorem at31584 : job kept 31584 = true := by decide +kernel
theorem tested31584 : Done 31584 31585 := one at31584
theorem at31585p0 : part 31585 0 = true := by decide +kernel
theorem at31585p1 : part 31585 1 = true := by decide +kernel
theorem at31585p2 : part 31585 2 = true := by decide +kernel
theorem at31585p3 : part 31585 3 = true := by decide +kernel
theorem tested31585 : Done 31585 31586 := one (join at31585p0 at31585p1 at31585p2 at31585p3)
theorem at31586 : job kept 31586 = true := by decide +kernel
theorem tested31586 : Done 31586 31587 := one at31586
theorem at31587 : job kept 31587 = true := by decide +kernel
theorem tested31587 : Done 31587 31588 := one at31587
theorem at31588 : job kept 31588 = true := by decide +kernel
theorem tested31588 : Done 31588 31589 := one at31588
theorem at31589 : job kept 31589 = true := by decide +kernel
theorem tested31589 : Done 31589 31590 := one at31589
theorem at31590 : job kept 31590 = true := by decide +kernel
theorem tested31590 : Done 31590 31591 := one at31590
theorem at31591 : job kept 31591 = true := by decide +kernel
theorem tested31591 : Done 31591 31592 := one at31591
theorem at31592 : job kept 31592 = true := by decide +kernel
theorem tested31592 : Done 31592 31593 := one at31592
theorem at31593 : job kept 31593 = true := by decide +kernel
theorem tested31593 : Done 31593 31594 := one at31593
theorem at31594p0 : part 31594 0 = true := by decide +kernel
theorem at31594p1 : part 31594 1 = true := by decide +kernel
theorem at31594p2 : part 31594 2 = true := by decide +kernel
theorem at31594p3 : part 31594 3 = true := by decide +kernel
theorem tested31594 : Done 31594 31595 := one (join at31594p0 at31594p1 at31594p2 at31594p3)
theorem at31595 : job kept 31595 = true := by decide +kernel
theorem tested31595 : Done 31595 31596 := one at31595
theorem at31596p0 : part 31596 0 = true := by decide +kernel
theorem at31596p1 : part 31596 1 = true := by decide +kernel
theorem at31596p2 : part 31596 2 = true := by decide +kernel
theorem at31596p3 : part 31596 3 = true := by decide +kernel
theorem tested31596 : Done 31596 31597 := one (join at31596p0 at31596p1 at31596p2 at31596p3)
theorem at31597 : job kept 31597 = true := by decide +kernel
theorem tested31597 : Done 31597 31598 := one at31597
theorem at31598 : job kept 31598 = true := by decide +kernel
theorem tested31598 : Done 31598 31599 := one at31598
theorem at31599 : job kept 31599 = true := by decide +kernel
theorem tested31599 : Done 31599 31600 := one at31599
theorem at31600p0 : part 31600 0 = true := by decide +kernel
theorem at31600p1 : part 31600 1 = true := by decide +kernel
theorem at31600p2 : part 31600 2 = true := by decide +kernel
theorem at31600p3 : part 31600 3 = true := by decide +kernel
theorem tested31600 : Done 31600 31601 := one (join at31600p0 at31600p1 at31600p2 at31600p3)
theorem at31601 : job kept 31601 = true := by decide +kernel
theorem tested31601 : Done 31601 31602 := one at31601
theorem at31602 : job kept 31602 = true := by decide +kernel
theorem tested31602 : Done 31602 31603 := one at31602
theorem at31603 : job kept 31603 = true := by decide +kernel
theorem tested31603 : Done 31603 31604 := one at31603
theorem at31604 : job kept 31604 = true := by decide +kernel
theorem tested31604 : Done 31604 31605 := one at31604
theorem at31605 : job kept 31605 = true := by decide +kernel
theorem tested31605 : Done 31605 31606 := one at31605
theorem at31606p0 : part 31606 0 = true := by decide +kernel
theorem at31606p1 : part 31606 1 = true := by decide +kernel
theorem at31606p2 : part 31606 2 = true := by decide +kernel
theorem at31606p3 : part 31606 3 = true := by decide +kernel
theorem tested31606 : Done 31606 31607 := one (join at31606p0 at31606p1 at31606p2 at31606p3)
theorem at31607 : job kept 31607 = true := by decide +kernel
theorem tested31607 : Done 31607 31608 := one at31607
theorem at31608 : job kept 31608 = true := by decide +kernel
theorem tested31608 : Done 31608 31609 := one at31608
theorem at31609p0 : part 31609 0 = true := by decide +kernel
theorem at31609p1 : part 31609 1 = true := by decide +kernel
theorem at31609p2 : part 31609 2 = true := by decide +kernel
theorem at31609p3 : part 31609 3 = true := by decide +kernel
theorem tested31609 : Done 31609 31610 := one (join at31609p0 at31609p1 at31609p2 at31609p3)
theorem at31610 : job kept 31610 = true := by decide +kernel
theorem tested31610 : Done 31610 31611 := one at31610
theorem at31611 : job kept 31611 = true := by decide +kernel
theorem tested31611 : Done 31611 31612 := one at31611
theorem at31612 : job kept 31612 = true := by decide +kernel
theorem tested31612 : Done 31612 31613 := one at31612
theorem at31613 : job kept 31613 = true := by decide +kernel
theorem tested31613 : Done 31613 31614 := one at31613
theorem at31614p0 : part 31614 0 = true := by decide +kernel
theorem at31614p1 : part 31614 1 = true := by decide +kernel
theorem at31614p2 : part 31614 2 = true := by decide +kernel
theorem at31614p3 : part 31614 3 = true := by decide +kernel
theorem tested31614 : Done 31614 31615 := one (join at31614p0 at31614p1 at31614p2 at31614p3)
theorem at31615 : job kept 31615 = true := by decide +kernel
theorem tested31615 : Done 31615 31616 := one at31615
theorem at31616 : job kept 31616 = true := by decide +kernel
theorem tested31616 : Done 31616 31617 := one at31616
theorem at31617 : job kept 31617 = true := by decide +kernel
theorem tested31617 : Done 31617 31618 := one at31617
theorem at31618 : job kept 31618 = true := by decide +kernel
theorem tested31618 : Done 31618 31619 := one at31618
theorem at31619 : job kept 31619 = true := by decide +kernel
theorem tested31619 : Done 31619 31620 := one at31619
theorem at31620p0 : part 31620 0 = true := by decide +kernel
theorem at31620p1 : part 31620 1 = true := by decide +kernel
theorem at31620p2 : part 31620 2 = true := by decide +kernel
theorem at31620p3 : part 31620 3 = true := by decide +kernel
theorem tested31620 : Done 31620 31621 := one (join at31620p0 at31620p1 at31620p2 at31620p3)
theorem at31621 : job kept 31621 = true := by decide +kernel
theorem tested31621 : Done 31621 31622 := one at31621
theorem at31622 : batch kept 31622 2 = true := by decide +kernel
theorem tested31622 : Done 31622 31624 := lane at31622
theorem at31624p0 : part 31624 0 = true := by decide +kernel
theorem at31624p1 : part 31624 1 = true := by decide +kernel
theorem at31624p2 : part 31624 2 = true := by decide +kernel
theorem at31624p3 : part 31624 3 = true := by decide +kernel
theorem tested31624 : Done 31624 31625 := one (join at31624p0 at31624p1 at31624p2 at31624p3)
theorem at31625 : job kept 31625 = true := by decide +kernel
theorem tested31625 : Done 31625 31626 := one at31625
theorem at31626 : job kept 31626 = true := by decide +kernel
theorem tested31626 : Done 31626 31627 := one at31626
theorem at31627 : job kept 31627 = true := by decide +kernel
theorem tested31627 : Done 31627 31628 := one at31627
theorem at31628 : job kept 31628 = true := by decide +kernel
theorem tested31628 : Done 31628 31629 := one at31628
theorem at31629 : job kept 31629 = true := by decide +kernel
theorem tested31629 : Done 31629 31630 := one at31629
theorem at31630 : job kept 31630 = true := by decide +kernel
theorem tested31630 : Done 31630 31631 := one at31630
theorem at31631 : job kept 31631 = true := by decide +kernel
theorem tested31631 : Done 31631 31632 := one at31631
theorem at31632 : job kept 31632 = true := by decide +kernel
theorem tested31632 : Done 31632 31633 := one at31632
theorem at31633p0 : part 31633 0 = true := by decide +kernel
theorem at31633p1 : part 31633 1 = true := by decide +kernel
theorem at31633p2 : part 31633 2 = true := by decide +kernel
theorem at31633p3 : part 31633 3 = true := by decide +kernel
theorem tested31633 : Done 31633 31634 := one (join at31633p0 at31633p1 at31633p2 at31633p3)
theorem at31634 : job kept 31634 = true := by decide +kernel
theorem tested31634 : Done 31634 31635 := one at31634
theorem at31635 : job kept 31635 = true := by decide +kernel
theorem tested31635 : Done 31635 31636 := one at31635
theorem at31636p0 : part 31636 0 = true := by decide +kernel
theorem at31636p1 : part 31636 1 = true := by decide +kernel
theorem at31636p2 : part 31636 2 = true := by decide +kernel
theorem at31636p3 : part 31636 3 = true := by decide +kernel
theorem tested31636 : Done 31636 31637 := one (join at31636p0 at31636p1 at31636p2 at31636p3)
theorem at31637 : batch kept 31637 2 = true := by decide +kernel
theorem tested31637 : Done 31637 31639 := lane at31637
theorem at31639 : job kept 31639 = true := by decide +kernel
theorem tested31639 : Done 31639 31640 := one at31639
theorem at31640 : job kept 31640 = true := by decide +kernel
theorem tested31640 : Done 31640 31641 := one at31640
theorem at31641p0 : part 31641 0 = true := by decide +kernel
theorem at31641p1 : part 31641 1 = true := by decide +kernel
theorem at31641p2 : part 31641 2 = true := by decide +kernel
theorem at31641p3 : part 31641 3 = true := by decide +kernel
theorem tested31641 : Done 31641 31642 := one (join at31641p0 at31641p1 at31641p2 at31641p3)
theorem at31642 : job kept 31642 = true := by decide +kernel
theorem tested31642 : Done 31642 31643 := one at31642
theorem at31643 : job kept 31643 = true := by decide +kernel
theorem tested31643 : Done 31643 31644 := one at31643
theorem at31644 : job kept 31644 = true := by decide +kernel
theorem tested31644 : Done 31644 31645 := one at31644
theorem at31645 : job kept 31645 = true := by decide +kernel
theorem tested31645 : Done 31645 31646 := one at31645
theorem at31646 : batch kept 31646 2 = true := by decide +kernel
theorem tested31646 : Done 31646 31648 := lane at31646
theorem at31648p0 : part 31648 0 = true := by decide +kernel
theorem at31648p1 : part 31648 1 = true := by decide +kernel
theorem at31648p2 : part 31648 2 = true := by decide +kernel
theorem at31648p3 : part 31648 3 = true := by decide +kernel
theorem tested31648 : Done 31648 31649 := one (join at31648p0 at31648p1 at31648p2 at31648p3)
theorem at31649 : job kept 31649 = true := by decide +kernel
theorem tested31649 : Done 31649 31650 := one at31649
theorem at31650 : job kept 31650 = true := by decide +kernel
theorem tested31650 : Done 31650 31651 := one at31650
theorem at31651 : job kept 31651 = true := by decide +kernel
theorem tested31651 : Done 31651 31652 := one at31651
theorem at31652 : batch kept 31652 2 = true := by decide +kernel
theorem tested31652 : Done 31652 31654 := lane at31652
theorem at31654p0 : part 31654 0 = true := by decide +kernel
theorem at31654p1 : part 31654 1 = true := by decide +kernel
theorem at31654p2 : part 31654 2 = true := by decide +kernel
theorem at31654p3 : part 31654 3 = true := by decide +kernel
theorem tested31654 : Done 31654 31655 := one (join at31654p0 at31654p1 at31654p2 at31654p3)
theorem at31655 : job kept 31655 = true := by decide +kernel
theorem tested31655 : Done 31655 31656 := one at31655
theorem at31656p0 : part 31656 0 = true := by decide +kernel
theorem at31656p1 : part 31656 1 = true := by decide +kernel
theorem at31656p2 : part 31656 2 = true := by decide +kernel
theorem at31656p3 : part 31656 3 = true := by decide +kernel
theorem tested31656 : Done 31656 31657 := one (join at31656p0 at31656p1 at31656p2 at31656p3)
theorem at31657p0 : part 31657 0 = true := by decide +kernel
theorem at31657p1 : part 31657 1 = true := by decide +kernel
theorem at31657p2 : part 31657 2 = true := by decide +kernel
theorem at31657p3 : part 31657 3 = true := by decide +kernel
theorem tested31657 : Done 31657 31658 := one (join at31657p0 at31657p1 at31657p2 at31657p3)
theorem at31658 : batch kept 31658 2 = true := by decide +kernel
theorem tested31658 : Done 31658 31660 := lane at31658
theorem at31660p0 : part 31660 0 = true := by decide +kernel
theorem at31660p1 : part 31660 1 = true := by decide +kernel
theorem at31660p2 : part 31660 2 = true := by decide +kernel
theorem at31660p3 : part 31660 3 = true := by decide +kernel
theorem tested31660 : Done 31660 31661 := one (join at31660p0 at31660p1 at31660p2 at31660p3)
theorem at31661 : job kept 31661 = true := by decide +kernel
theorem tested31661 : Done 31661 31662 := one at31661
theorem at31662 : job kept 31662 = true := by decide +kernel
theorem tested31662 : Done 31662 31663 := one at31662
theorem at31663 : job kept 31663 = true := by decide +kernel
theorem tested31663 : Done 31663 31664 := one at31663
theorem at31664 : job kept 31664 = true := by decide +kernel
theorem tested31664 : Done 31664 31665 := one at31664
theorem at31665 : job kept 31665 = true := by decide +kernel
theorem tested31665 : Done 31665 31666 := one at31665
theorem at31666p0 : part 31666 0 = true := by decide +kernel
theorem at31666p1 : part 31666 1 = true := by decide +kernel
theorem at31666p2 : part 31666 2 = true := by decide +kernel
theorem at31666p3 : part 31666 3 = true := by decide +kernel
theorem tested31666 : Done 31666 31667 := one (join at31666p0 at31666p1 at31666p2 at31666p3)
theorem at31667 : job kept 31667 = true := by decide +kernel
theorem tested31667 : Done 31667 31668 := one at31667
theorem at31668 : job kept 31668 = true := by decide +kernel
theorem tested31668 : Done 31668 31669 := one at31668
theorem at31669 : job kept 31669 = true := by decide +kernel
theorem tested31669 : Done 31669 31670 := one at31669
theorem at31670 : job kept 31670 = true := by decide +kernel
theorem tested31670 : Done 31670 31671 := one at31670
theorem at31671 : job kept 31671 = true := by decide +kernel
theorem tested31671 : Done 31671 31672 := one at31671
theorem at31672 : job kept 31672 = true := by decide +kernel
theorem tested31672 : Done 31672 31673 := one at31672
theorem at31673 : job kept 31673 = true := by decide +kernel
theorem tested31673 : Done 31673 31674 := one at31673
theorem at31674 : job kept 31674 = true := by decide +kernel
theorem tested31674 : Done 31674 31675 := one at31674
theorem at31675 : job kept 31675 = true := by decide +kernel
theorem tested31675 : Done 31675 31676 := one at31675
theorem at31676 : job kept 31676 = true := by decide +kernel
theorem tested31676 : Done 31676 31677 := one at31676
theorem at31677 : job kept 31677 = true := by decide +kernel
theorem tested31677 : Done 31677 31678 := one at31677
theorem at31678 : job kept 31678 = true := by decide +kernel
theorem tested31678 : Done 31678 31679 := one at31678
theorem at31679 : job kept 31679 = true := by decide +kernel
theorem tested31679 : Done 31679 31680 := one at31679
theorem at31680 : job kept 31680 = true := by decide +kernel
theorem tested31680 : Done 31680 31681 := one at31680
theorem at31681p0 : part 31681 0 = true := by decide +kernel
theorem at31681p1 : part 31681 1 = true := by decide +kernel
theorem at31681p2 : part 31681 2 = true := by decide +kernel
theorem at31681p3 : part 31681 3 = true := by decide +kernel
theorem tested31681 : Done 31681 31682 := one (join at31681p0 at31681p1 at31681p2 at31681p3)
theorem at31682 : batch kept 31682 2 = true := by decide +kernel
theorem tested31682 : Done 31682 31684 := lane at31682
theorem at31684p0 : part 31684 0 = true := by decide +kernel
theorem at31684p1 : part 31684 1 = true := by decide +kernel
theorem at31684p2 : part 31684 2 = true := by decide +kernel
theorem at31684p3 : part 31684 3 = true := by decide +kernel
theorem tested31684 : Done 31684 31685 := one (join at31684p0 at31684p1 at31684p2 at31684p3)
theorem at31685 : job kept 31685 = true := by decide +kernel
theorem tested31685 : Done 31685 31686 := one at31685
theorem at31686 : job kept 31686 = true := by decide +kernel
theorem tested31686 : Done 31686 31687 := one at31686
theorem at31687 : job kept 31687 = true := by decide +kernel
theorem tested31687 : Done 31687 31688 := one at31687
theorem at31688 : job kept 31688 = true := by decide +kernel
theorem tested31688 : Done 31688 31689 := one at31688
theorem at31689p0 : part 31689 0 = true := by decide +kernel
theorem at31689p1 : part 31689 1 = true := by decide +kernel
theorem at31689p2 : part 31689 2 = true := by decide +kernel
theorem at31689p3 : part 31689 3 = true := by decide +kernel
theorem tested31689 : Done 31689 31690 := one (join at31689p0 at31689p1 at31689p2 at31689p3)
theorem at31690p0 : part 31690 0 = true := by decide +kernel
theorem at31690p1 : part 31690 1 = true := by decide +kernel
theorem at31690p2 : part 31690 2 = true := by decide +kernel
theorem at31690p3 : part 31690 3 = true := by decide +kernel
theorem tested31690 : Done 31690 31691 := one (join at31690p0 at31690p1 at31690p2 at31690p3)
theorem at31691 : job kept 31691 = true := by decide +kernel
theorem tested31691 : Done 31691 31692 := one at31691
theorem at31692 : job kept 31692 = true := by decide +kernel
theorem tested31692 : Done 31692 31693 := one at31692
theorem at31693 : batch kept 31693 2 = true := by decide +kernel
theorem tested31693 : Done 31693 31695 := lane at31693
theorem at31695 : job kept 31695 = true := by decide +kernel
theorem tested31695 : Done 31695 31696 := one at31695
theorem at31696p0 : part 31696 0 = true := by decide +kernel
theorem at31696p1 : part 31696 1 = true := by decide +kernel
theorem at31696p2 : part 31696 2 = true := by decide +kernel
theorem at31696p3 : part 31696 3 = true := by decide +kernel
theorem tested31696 : Done 31696 31697 := one (join at31696p0 at31696p1 at31696p2 at31696p3)
theorem at31697 : job kept 31697 = true := by decide +kernel
theorem tested31697 : Done 31697 31698 := one at31697
theorem at31698 : job kept 31698 = true := by decide +kernel
theorem tested31698 : Done 31698 31699 := one at31698
theorem at31699 : job kept 31699 = true := by decide +kernel
theorem tested31699 : Done 31699 31700 := one at31699
theorem at31700 : job kept 31700 = true := by decide +kernel
theorem tested31700 : Done 31700 31701 := one at31700
theorem at31701 : job kept 31701 = true := by decide +kernel
theorem tested31701 : Done 31701 31702 := one at31701
theorem at31702 : job kept 31702 = true := by decide +kernel
theorem tested31702 : Done 31702 31703 := one at31702
theorem at31703 : job kept 31703 = true := by decide +kernel
theorem tested31703 : Done 31703 31704 := one at31703
theorem at31704p0 : part 31704 0 = true := by decide +kernel
theorem at31704p1 : part 31704 1 = true := by decide +kernel
theorem at31704p2 : part 31704 2 = true := by decide +kernel
theorem at31704p3 : part 31704 3 = true := by decide +kernel
theorem tested31704 : Done 31704 31705 := one (join at31704p0 at31704p1 at31704p2 at31704p3)

theorem page31522 : Done 31522 31705 :=
  (pair (pair (pair (pair (pair (pair (pair tested31522 tested31523) (pair tested31524 (pair tested31525 tested31526))) (pair (pair tested31528 tested31529) (pair tested31530 (pair tested31531 tested31532)))) (pair (pair (pair tested31534 tested31535) (pair tested31536 (pair tested31537 tested31538))) (pair (pair tested31540 (pair tested31541 tested31542)) (pair tested31543 (pair tested31544 tested31545))))) (pair (pair (pair (pair tested31546 tested31547) (pair tested31548 (pair tested31549 tested31550))) (pair (pair tested31551 tested31552) (pair tested31553 (pair tested31554 tested31555)))) (pair (pair (pair tested31556 tested31557) (pair tested31558 (pair tested31559 tested31560))) (pair (pair tested31561 (pair tested31562 tested31564)) (pair tested31565 (pair tested31566 tested31567)))))) (pair (pair (pair (pair (pair tested31569 tested31570) (pair tested31571 (pair tested31572 tested31573))) (pair (pair tested31575 tested31576) (pair tested31577 (pair tested31578 tested31579)))) (pair (pair (pair tested31580 tested31582) (pair tested31583 (pair tested31584 tested31585))) (pair (pair tested31586 (pair tested31587 tested31588)) (pair tested31589 (pair tested31590 tested31591))))) (pair (pair (pair (pair tested31592 tested31593) (pair tested31594 (pair tested31595 tested31596))) (pair (pair tested31597 tested31598) (pair tested31599 (pair tested31600 tested31601)))) (pair (pair (pair tested31602 tested31603) (pair tested31604 (pair tested31605 tested31606))) (pair (pair tested31607 (pair tested31608 tested31609)) (pair tested31610 (pair tested31611 tested31612))))))) (pair (pair (pair (pair (pair (pair tested31613 tested31614) (pair tested31615 (pair tested31616 tested31617))) (pair (pair tested31618 tested31619) (pair tested31620 (pair tested31621 tested31622)))) (pair (pair (pair tested31624 tested31625) (pair tested31626 (pair tested31627 tested31628))) (pair (pair tested31629 (pair tested31630 tested31631)) (pair tested31632 (pair tested31633 tested31634))))) (pair (pair (pair (pair tested31635 tested31636) (pair tested31637 (pair tested31639 tested31640))) (pair (pair tested31641 tested31642) (pair tested31643 (pair tested31644 tested31645)))) (pair (pair (pair tested31646 tested31648) (pair tested31649 (pair tested31650 tested31651))) (pair (pair tested31652 (pair tested31654 tested31655)) (pair tested31656 (pair tested31657 tested31658)))))) (pair (pair (pair (pair (pair tested31660 tested31661) (pair tested31662 (pair tested31663 tested31664))) (pair (pair tested31665 tested31666) (pair tested31667 (pair tested31668 tested31669)))) (pair (pair (pair tested31670 tested31671) (pair tested31672 (pair tested31673 tested31674))) (pair (pair tested31675 (pair tested31676 tested31677)) (pair tested31678 (pair tested31679 tested31680))))) (pair (pair (pair (pair tested31681 tested31682) (pair tested31684 (pair tested31685 tested31686))) (pair (pair tested31687 (pair tested31688 tested31689)) (pair tested31690 (pair tested31691 tested31692)))) (pair (pair (pair tested31693 tested31695) (pair tested31696 (pair tested31697 tested31698))) (pair (pair tested31699 (pair tested31700 tested31701)) (pair tested31702 (pair tested31703 tested31704))))))))

end A366724.Junco
#print axioms A366724.Junco.page31522
