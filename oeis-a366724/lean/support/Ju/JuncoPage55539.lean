import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at55539 : job kept 55539 = true := by decide +kernel
theorem tested55539 : Done 55539 55540 := one at55539
theorem at55540p0 : part 55540 0 = true := by decide +kernel
theorem at55540p1 : part 55540 1 = true := by decide +kernel
theorem at55540p2 : part 55540 2 = true := by decide +kernel
theorem at55540p3 : part 55540 3 = true := by decide +kernel
theorem tested55540 : Done 55540 55541 := one (join at55540p0 at55540p1 at55540p2 at55540p3)
theorem at55541 : batch kept 55541 2 = true := by decide +kernel
theorem tested55541 : Done 55541 55543 := lane at55541
theorem at55543 : job kept 55543 = true := by decide +kernel
theorem tested55543 : Done 55543 55544 := one at55543
theorem at55544 : job kept 55544 = true := by decide +kernel
theorem tested55544 : Done 55544 55545 := one at55544
theorem at55545 : job kept 55545 = true := by decide +kernel
theorem tested55545 : Done 55545 55546 := one at55545
theorem at55546p0 : part 55546 0 = true := by decide +kernel
theorem at55546p1 : part 55546 1 = true := by decide +kernel
theorem at55546p2 : part 55546 2 = true := by decide +kernel
theorem at55546p3 : part 55546 3 = true := by decide +kernel
theorem tested55546 : Done 55546 55547 := one (join at55546p0 at55546p1 at55546p2 at55546p3)
theorem at55547 : batch kept 55547 2 = true := by decide +kernel
theorem tested55547 : Done 55547 55549 := lane at55547
theorem at55549 : job kept 55549 = true := by decide +kernel
theorem tested55549 : Done 55549 55550 := one at55549
theorem at55550 : batch kept 55550 2 = true := by decide +kernel
theorem tested55550 : Done 55550 55552 := lane at55550
theorem at55552 : job kept 55552 = true := by decide +kernel
theorem tested55552 : Done 55552 55553 := one at55552
theorem at55553 : job kept 55553 = true := by decide +kernel
theorem tested55553 : Done 55553 55554 := one at55553
theorem at55554 : job kept 55554 = true := by decide +kernel
theorem tested55554 : Done 55554 55555 := one at55554
theorem at55555 : job kept 55555 = true := by decide +kernel
theorem tested55555 : Done 55555 55556 := one at55555
theorem at55556 : batch kept 55556 2 = true := by decide +kernel
theorem tested55556 : Done 55556 55558 := lane at55556
theorem at55558 : job kept 55558 = true := by decide +kernel
theorem tested55558 : Done 55558 55559 := one at55558
theorem at55559 : job kept 55559 = true := by decide +kernel
theorem tested55559 : Done 55559 55560 := one at55559
theorem at55560 : job kept 55560 = true := by decide +kernel
theorem tested55560 : Done 55560 55561 := one at55560
theorem at55561p0 : part 55561 0 = true := by decide +kernel
theorem at55561p1 : part 55561 1 = true := by decide +kernel
theorem at55561p2 : part 55561 2 = true := by decide +kernel
theorem at55561p3 : part 55561 3 = true := by decide +kernel
theorem tested55561 : Done 55561 55562 := one (join at55561p0 at55561p1 at55561p2 at55561p3)
theorem at55562 : batch kept 55562 2 = true := by decide +kernel
theorem tested55562 : Done 55562 55564 := lane at55562
theorem at55564p0 : part 55564 0 = true := by decide +kernel
theorem at55564p1 : part 55564 1 = true := by decide +kernel
theorem at55564p2 : part 55564 2 = true := by decide +kernel
theorem at55564p3 : part 55564 3 = true := by decide +kernel
theorem tested55564 : Done 55564 55565 := one (join at55564p0 at55564p1 at55564p2 at55564p3)
theorem at55565 : job kept 55565 = true := by decide +kernel
theorem tested55565 : Done 55565 55566 := one at55565
theorem at55566 : job kept 55566 = true := by decide +kernel
theorem tested55566 : Done 55566 55567 := one at55566
theorem at55567 : job kept 55567 = true := by decide +kernel
theorem tested55567 : Done 55567 55568 := one at55567
theorem at55568 : job kept 55568 = true := by decide +kernel
theorem tested55568 : Done 55568 55569 := one at55568
theorem at55569 : job kept 55569 = true := by decide +kernel
theorem tested55569 : Done 55569 55570 := one at55569
theorem at55570 : job kept 55570 = true := by decide +kernel
theorem tested55570 : Done 55570 55571 := one at55570
theorem at55571 : job kept 55571 = true := by decide +kernel
theorem tested55571 : Done 55571 55572 := one at55571
theorem at55572 : job kept 55572 = true := by decide +kernel
theorem tested55572 : Done 55572 55573 := one at55572
theorem at55573 : batch kept 55573 2 = true := by decide +kernel
theorem tested55573 : Done 55573 55575 := lane at55573
theorem at55575 : job kept 55575 = true := by decide +kernel
theorem tested55575 : Done 55575 55576 := one at55575
theorem at55576p0 : part 55576 0 = true := by decide +kernel
theorem at55576p1 : part 55576 1 = true := by decide +kernel
theorem at55576p2 : part 55576 2 = true := by decide +kernel
theorem at55576p3 : part 55576 3 = true := by decide +kernel
theorem tested55576 : Done 55576 55577 := one (join at55576p0 at55576p1 at55576p2 at55576p3)
theorem at55577 : batch kept 55577 2 = true := by decide +kernel
theorem tested55577 : Done 55577 55579 := lane at55577
theorem at55579 : job kept 55579 = true := by decide +kernel
theorem tested55579 : Done 55579 55580 := one at55579
theorem at55580 : job kept 55580 = true := by decide +kernel
theorem tested55580 : Done 55580 55581 := one at55580
theorem at55581 : job kept 55581 = true := by decide +kernel
theorem tested55581 : Done 55581 55582 := one at55581
theorem at55582 : job kept 55582 = true := by decide +kernel
theorem tested55582 : Done 55582 55583 := one at55582
theorem at55583 : job kept 55583 = true := by decide +kernel
theorem tested55583 : Done 55583 55584 := one at55583
theorem at55584 : job kept 55584 = true := by decide +kernel
theorem tested55584 : Done 55584 55585 := one at55584
theorem at55585p0 : part 55585 0 = true := by decide +kernel
theorem at55585p1 : part 55585 1 = true := by decide +kernel
theorem at55585p2 : part 55585 2 = true := by decide +kernel
theorem at55585p3 : part 55585 3 = true := by decide +kernel
theorem tested55585 : Done 55585 55586 := one (join at55585p0 at55585p1 at55585p2 at55585p3)
theorem at55586 : batch kept 55586 2 = true := by decide +kernel
theorem tested55586 : Done 55586 55588 := lane at55586
theorem at55588p0 : part 55588 0 = true := by decide +kernel
theorem at55588p1 : part 55588 1 = true := by decide +kernel
theorem at55588p2 : part 55588 2 = true := by decide +kernel
theorem at55588p3 : part 55588 3 = true := by decide +kernel
theorem tested55588 : Done 55588 55589 := one (join at55588p0 at55588p1 at55588p2 at55588p3)
theorem at55589 : job kept 55589 = true := by decide +kernel
theorem tested55589 : Done 55589 55590 := one at55589
theorem at55590 : job kept 55590 = true := by decide +kernel
theorem tested55590 : Done 55590 55591 := one at55590
theorem at55591 : job kept 55591 = true := by decide +kernel
theorem tested55591 : Done 55591 55592 := one at55591
theorem at55592 : job kept 55592 = true := by decide +kernel
theorem tested55592 : Done 55592 55593 := one at55592
theorem at55593 : job kept 55593 = true := by decide +kernel
theorem tested55593 : Done 55593 55594 := one at55593
theorem at55594 : job kept 55594 = true := by decide +kernel
theorem tested55594 : Done 55594 55595 := one at55594
theorem at55595 : job kept 55595 = true := by decide +kernel
theorem tested55595 : Done 55595 55596 := one at55595
theorem at55596p0 : part 55596 0 = true := by decide +kernel
theorem at55596p1 : part 55596 1 = true := by decide +kernel
theorem at55596p2 : part 55596 2 = true := by decide +kernel
theorem at55596p3 : part 55596 3 = true := by decide +kernel
theorem tested55596 : Done 55596 55597 := one (join at55596p0 at55596p1 at55596p2 at55596p3)
theorem at55597 : batch kept 55597 2 = true := by decide +kernel
theorem tested55597 : Done 55597 55599 := lane at55597
theorem at55599 : job kept 55599 = true := by decide +kernel
theorem tested55599 : Done 55599 55600 := one at55599
theorem at55600p0 : part 55600 0 = true := by decide +kernel
theorem at55600p1 : part 55600 1 = true := by decide +kernel
theorem at55600p2 : part 55600 2 = true := by decide +kernel
theorem at55600p3 : part 55600 3 = true := by decide +kernel
theorem tested55600 : Done 55600 55601 := one (join at55600p0 at55600p1 at55600p2 at55600p3)
theorem at55601 : job kept 55601 = true := by decide +kernel
theorem tested55601 : Done 55601 55602 := one at55601
theorem at55602 : job kept 55602 = true := by decide +kernel
theorem tested55602 : Done 55602 55603 := one at55602
theorem at55603 : job kept 55603 = true := by decide +kernel
theorem tested55603 : Done 55603 55604 := one at55603
theorem at55604 : batch kept 55604 2 = true := by decide +kernel
theorem tested55604 : Done 55604 55606 := lane at55604
theorem at55606 : job kept 55606 = true := by decide +kernel
theorem tested55606 : Done 55606 55607 := one at55606
theorem at55607 : batch kept 55607 2 = true := by decide +kernel
theorem tested55607 : Done 55607 55609 := lane at55607
theorem at55609p0 : part 55609 0 = true := by decide +kernel
theorem at55609p1 : part 55609 1 = true := by decide +kernel
theorem at55609p2 : part 55609 2 = true := by decide +kernel
theorem at55609p3 : part 55609 3 = true := by decide +kernel
theorem tested55609 : Done 55609 55610 := one (join at55609p0 at55609p1 at55609p2 at55609p3)
theorem at55610 : batch kept 55610 2 = true := by decide +kernel
theorem tested55610 : Done 55610 55612 := lane at55610
theorem at55612 : job kept 55612 = true := by decide +kernel
theorem tested55612 : Done 55612 55613 := one at55612
theorem at55613 : job kept 55613 = true := by decide +kernel
theorem tested55613 : Done 55613 55614 := one at55613
theorem at55614 : job kept 55614 = true := by decide +kernel
theorem tested55614 : Done 55614 55615 := one at55614
theorem at55615 : job kept 55615 = true := by decide +kernel
theorem tested55615 : Done 55615 55616 := one at55615
theorem at55616 : job kept 55616 = true := by decide +kernel
theorem tested55616 : Done 55616 55617 := one at55616
theorem at55617 : job kept 55617 = true := by decide +kernel
theorem tested55617 : Done 55617 55618 := one at55617
theorem at55618 : job kept 55618 = true := by decide +kernel
theorem tested55618 : Done 55618 55619 := one at55618
theorem at55619 : job kept 55619 = true := by decide +kernel
theorem tested55619 : Done 55619 55620 := one at55619
theorem at55620 : job kept 55620 = true := by decide +kernel
theorem tested55620 : Done 55620 55621 := one at55620
theorem at55621 : job kept 55621 = true := by decide +kernel
theorem tested55621 : Done 55621 55622 := one at55621
theorem at55622 : batch kept 55622 2 = true := by decide +kernel
theorem tested55622 : Done 55622 55624 := lane at55622
theorem at55624p0 : part 55624 0 = true := by decide +kernel
theorem at55624p1 : part 55624 1 = true := by decide +kernel
theorem at55624p2 : part 55624 2 = true := by decide +kernel
theorem at55624p3 : part 55624 3 = true := by decide +kernel
theorem tested55624 : Done 55624 55625 := one (join at55624p0 at55624p1 at55624p2 at55624p3)
theorem at55625 : job kept 55625 = true := by decide +kernel
theorem tested55625 : Done 55625 55626 := one at55625
theorem at55626 : job kept 55626 = true := by decide +kernel
theorem tested55626 : Done 55626 55627 := one at55626
theorem at55627 : batch kept 55627 2 = true := by decide +kernel
theorem tested55627 : Done 55627 55629 := lane at55627
theorem at55629 : job kept 55629 = true := by decide +kernel
theorem tested55629 : Done 55629 55630 := one at55629
theorem at55630p0 : part 55630 0 = true := by decide +kernel
theorem at55630p1 : part 55630 1 = true := by decide +kernel
theorem at55630p2 : part 55630 2 = true := by decide +kernel
theorem at55630p3 : part 55630 3 = true := by decide +kernel
theorem tested55630 : Done 55630 55631 := one (join at55630p0 at55630p1 at55630p2 at55630p3)
theorem at55631 : batch kept 55631 2 = true := by decide +kernel
theorem tested55631 : Done 55631 55633 := lane at55631
theorem at55633 : job kept 55633 = true := by decide +kernel
theorem tested55633 : Done 55633 55634 := one at55633
theorem at55634 : job kept 55634 = true := by decide +kernel
theorem tested55634 : Done 55634 55635 := one at55634
theorem at55635 : job kept 55635 = true := by decide +kernel
theorem tested55635 : Done 55635 55636 := one at55635
theorem at55636p0 : part 55636 0 = true := by decide +kernel
theorem at55636p1 : part 55636 1 = true := by decide +kernel
theorem at55636p2 : part 55636 2 = true := by decide +kernel
theorem at55636p3 : part 55636 3 = true := by decide +kernel
theorem tested55636 : Done 55636 55637 := one (join at55636p0 at55636p1 at55636p2 at55636p3)
theorem at55637 : batch kept 55637 2 = true := by decide +kernel
theorem tested55637 : Done 55637 55639 := lane at55637
theorem at55639 : job kept 55639 = true := by decide +kernel
theorem tested55639 : Done 55639 55640 := one at55639
theorem at55640 : job kept 55640 = true := by decide +kernel
theorem tested55640 : Done 55640 55641 := one at55640
theorem at55641 : job kept 55641 = true := by decide +kernel
theorem tested55641 : Done 55641 55642 := one at55641
theorem at55642 : job kept 55642 = true := by decide +kernel
theorem tested55642 : Done 55642 55643 := one at55642
theorem at55643 : job kept 55643 = true := by decide +kernel
theorem tested55643 : Done 55643 55644 := one at55643
theorem at55644p0 : part 55644 0 = true := by decide +kernel
theorem at55644p1 : part 55644 1 = true := by decide +kernel
theorem at55644p2 : part 55644 2 = true := by decide +kernel
theorem at55644p3 : part 55644 3 = true := by decide +kernel
theorem tested55644 : Done 55644 55645 := one (join at55644p0 at55644p1 at55644p2 at55644p3)
theorem at55645 : job kept 55645 = true := by decide +kernel
theorem tested55645 : Done 55645 55646 := one at55645
theorem at55646 : batch kept 55646 2 = true := by decide +kernel
theorem tested55646 : Done 55646 55648 := lane at55646
theorem at55648 : job kept 55648 = true := by decide +kernel
theorem tested55648 : Done 55648 55649 := one at55648
theorem at55649 : job kept 55649 = true := by decide +kernel
theorem tested55649 : Done 55649 55650 := one at55649
theorem at55650 : job kept 55650 = true := by decide +kernel
theorem tested55650 : Done 55650 55651 := one at55650
theorem at55651 : job kept 55651 = true := by decide +kernel
theorem tested55651 : Done 55651 55652 := one at55651
theorem at55652 : batch kept 55652 2 = true := by decide +kernel
theorem tested55652 : Done 55652 55654 := lane at55652
theorem at55654 : job kept 55654 = true := by decide +kernel
theorem tested55654 : Done 55654 55655 := one at55654
theorem at55655 : job kept 55655 = true := by decide +kernel
theorem tested55655 : Done 55655 55656 := one at55655
theorem at55656p0 : part 55656 0 = true := by decide +kernel
theorem at55656p1 : part 55656 1 = true := by decide +kernel
theorem at55656p2 : part 55656 2 = true := by decide +kernel
theorem at55656p3 : part 55656 3 = true := by decide +kernel
theorem tested55656 : Done 55656 55657 := one (join at55656p0 at55656p1 at55656p2 at55656p3)
theorem at55657 : job kept 55657 = true := by decide +kernel
theorem tested55657 : Done 55657 55658 := one at55657
theorem at55658 : batch kept 55658 2 = true := by decide +kernel
theorem tested55658 : Done 55658 55660 := lane at55658
theorem at55660 : job kept 55660 = true := by decide +kernel
theorem tested55660 : Done 55660 55661 := one at55660
theorem at55661 : batch kept 55661 2 = true := by decide +kernel
theorem tested55661 : Done 55661 55663 := lane at55661
theorem at55663 : job kept 55663 = true := by decide +kernel
theorem tested55663 : Done 55663 55664 := one at55663
theorem at55664 : job kept 55664 = true := by decide +kernel
theorem tested55664 : Done 55664 55665 := one at55664
theorem at55665p0 : part 55665 0 = true := by decide +kernel
theorem at55665p1 : part 55665 1 = true := by decide +kernel
theorem at55665p2 : part 55665 2 = true := by decide +kernel
theorem at55665p3 : part 55665 3 = true := by decide +kernel
theorem tested55665 : Done 55665 55666 := one (join at55665p0 at55665p1 at55665p2 at55665p3)
theorem at55666p0 : part 55666 0 = true := by decide +kernel
theorem at55666p1 : part 55666 1 = true := by decide +kernel
theorem at55666p2 : part 55666 2 = true := by decide +kernel
theorem at55666p3 : part 55666 3 = true := by decide +kernel
theorem tested55666 : Done 55666 55667 := one (join at55666p0 at55666p1 at55666p2 at55666p3)
theorem at55667 : batch kept 55667 2 = true := by decide +kernel
theorem tested55667 : Done 55667 55669 := lane at55667
theorem at55669 : job kept 55669 = true := by decide +kernel
theorem tested55669 : Done 55669 55670 := one at55669
theorem at55670 : batch kept 55670 2 = true := by decide +kernel
theorem tested55670 : Done 55670 55672 := lane at55670
theorem at55672p0 : part 55672 0 = true := by decide +kernel
theorem at55672p1 : part 55672 1 = true := by decide +kernel
theorem at55672p2 : part 55672 2 = true := by decide +kernel
theorem at55672p3 : part 55672 3 = true := by decide +kernel
theorem tested55672 : Done 55672 55673 := one (join at55672p0 at55672p1 at55672p2 at55672p3)
theorem at55673 : job kept 55673 = true := by decide +kernel
theorem tested55673 : Done 55673 55674 := one at55673
theorem at55674 : job kept 55674 = true := by decide +kernel
theorem tested55674 : Done 55674 55675 := one at55674
theorem at55675 : job kept 55675 = true := by decide +kernel
theorem tested55675 : Done 55675 55676 := one at55675
theorem at55676 : batch kept 55676 2 = true := by decide +kernel
theorem tested55676 : Done 55676 55678 := lane at55676
theorem at55678 : job kept 55678 = true := by decide +kernel
theorem tested55678 : Done 55678 55679 := one at55678
theorem at55679 : job kept 55679 = true := by decide +kernel
theorem tested55679 : Done 55679 55680 := one at55679
theorem at55680p0 : part 55680 0 = true := by decide +kernel
theorem at55680p1 : part 55680 1 = true := by decide +kernel
theorem at55680p2 : part 55680 2 = true := by decide +kernel
theorem at55680p3 : part 55680 3 = true := by decide +kernel
theorem tested55680 : Done 55680 55681 := one (join at55680p0 at55680p1 at55680p2 at55680p3)
theorem at55681p0 : part 55681 0 = true := by decide +kernel
theorem at55681p1 : part 55681 1 = true := by decide +kernel
theorem at55681p2 : part 55681 2 = true := by decide +kernel
theorem at55681p3 : part 55681 3 = true := by decide +kernel
theorem tested55681 : Done 55681 55682 := one (join at55681p0 at55681p1 at55681p2 at55681p3)
theorem at55682 : batch kept 55682 2 = true := by decide +kernel
theorem tested55682 : Done 55682 55684 := lane at55682
theorem at55684p0 : part 55684 0 = true := by decide +kernel
theorem at55684p1 : part 55684 1 = true := by decide +kernel
theorem at55684p2 : part 55684 2 = true := by decide +kernel
theorem at55684p3 : part 55684 3 = true := by decide +kernel
theorem tested55684 : Done 55684 55685 := one (join at55684p0 at55684p1 at55684p2 at55684p3)
theorem at55685 : job kept 55685 = true := by decide +kernel
theorem tested55685 : Done 55685 55686 := one at55685
theorem at55686 : job kept 55686 = true := by decide +kernel
theorem tested55686 : Done 55686 55687 := one at55686
theorem at55687 : batch kept 55687 2 = true := by decide +kernel
theorem tested55687 : Done 55687 55689 := lane at55687
theorem at55689p0 : part 55689 0 = true := by decide +kernel
theorem at55689p1 : part 55689 1 = true := by decide +kernel
theorem at55689p2 : part 55689 2 = true := by decide +kernel
theorem at55689p3 : part 55689 3 = true := by decide +kernel
theorem tested55689 : Done 55689 55690 := one (join at55689p0 at55689p1 at55689p2 at55689p3)
theorem at55690 : job kept 55690 = true := by decide +kernel
theorem tested55690 : Done 55690 55691 := one at55690
theorem at55691 : batch kept 55691 2 = true := by decide +kernel
theorem tested55691 : Done 55691 55693 := lane at55691
theorem at55693 : job kept 55693 = true := by decide +kernel
theorem tested55693 : Done 55693 55694 := one at55693
theorem at55694 : batch kept 55694 2 = true := by decide +kernel
theorem tested55694 : Done 55694 55696 := lane at55694
theorem at55696p0 : part 55696 0 = true := by decide +kernel
theorem at55696p1 : part 55696 1 = true := by decide +kernel
theorem at55696p2 : part 55696 2 = true := by decide +kernel
theorem at55696p3 : part 55696 3 = true := by decide +kernel
theorem tested55696 : Done 55696 55697 := one (join at55696p0 at55696p1 at55696p2 at55696p3)
theorem at55697 : job kept 55697 = true := by decide +kernel
theorem tested55697 : Done 55697 55698 := one at55697
theorem at55698 : job kept 55698 = true := by decide +kernel
theorem tested55698 : Done 55698 55699 := one at55698
theorem at55699 : job kept 55699 = true := by decide +kernel
theorem tested55699 : Done 55699 55700 := one at55699
theorem at55700 : job kept 55700 = true := by decide +kernel
theorem tested55700 : Done 55700 55701 := one at55700
theorem at55701 : job kept 55701 = true := by decide +kernel
theorem tested55701 : Done 55701 55702 := one at55701
theorem at55702 : batch kept 55702 2 = true := by decide +kernel
theorem tested55702 : Done 55702 55704 := lane at55702
theorem at55704 : job kept 55704 = true := by decide +kernel
theorem tested55704 : Done 55704 55705 := one at55704
theorem at55705p0 : part 55705 0 = true := by decide +kernel
theorem at55705p1 : part 55705 1 = true := by decide +kernel
theorem at55705p2 : part 55705 2 = true := by decide +kernel
theorem at55705p3 : part 55705 3 = true := by decide +kernel
theorem tested55705 : Done 55705 55706 := one (join at55705p0 at55705p1 at55705p2 at55705p3)
theorem at55706 : batch kept 55706 2 = true := by decide +kernel
theorem tested55706 : Done 55706 55708 := lane at55706
theorem at55708p0 : part 55708 0 = true := by decide +kernel
theorem at55708p1 : part 55708 1 = true := by decide +kernel
theorem at55708p2 : part 55708 2 = true := by decide +kernel
theorem at55708p3 : part 55708 3 = true := by decide +kernel
theorem tested55708 : Done 55708 55709 := one (join at55708p0 at55708p1 at55708p2 at55708p3)
theorem at55709 : batch kept 55709 2 = true := by decide +kernel
theorem tested55709 : Done 55709 55711 := lane at55709
theorem at55711 : job kept 55711 = true := by decide +kernel
theorem tested55711 : Done 55711 55712 := one at55711
theorem at55712 : job kept 55712 = true := by decide +kernel
theorem tested55712 : Done 55712 55713 := one at55712
theorem at55713 : job kept 55713 = true := by decide +kernel
theorem tested55713 : Done 55713 55714 := one at55713
theorem at55714p0 : part 55714 0 = true := by decide +kernel
theorem at55714p1 : part 55714 1 = true := by decide +kernel
theorem at55714p2 : part 55714 2 = true := by decide +kernel
theorem at55714p3 : part 55714 3 = true := by decide +kernel
theorem tested55714 : Done 55714 55715 := one (join at55714p0 at55714p1 at55714p2 at55714p3)
theorem at55715 : job kept 55715 = true := by decide +kernel
theorem tested55715 : Done 55715 55716 := one at55715
theorem at55716 : job kept 55716 = true := by decide +kernel
theorem tested55716 : Done 55716 55717 := one at55716
theorem at55717 : batch kept 55717 2 = true := by decide +kernel
theorem tested55717 : Done 55717 55719 := lane at55717
theorem at55719 : job kept 55719 = true := by decide +kernel
theorem tested55719 : Done 55719 55720 := one at55719
theorem at55720 : job kept 55720 = true := by decide +kernel
theorem tested55720 : Done 55720 55721 := one at55720
theorem at55721 : job kept 55721 = true := by decide +kernel
theorem tested55721 : Done 55721 55722 := one at55721
theorem at55722 : job kept 55722 = true := by decide +kernel
theorem tested55722 : Done 55722 55723 := one at55722
theorem at55723 : batch kept 55723 2 = true := by decide +kernel
theorem tested55723 : Done 55723 55725 := lane at55723
theorem at55725 : job kept 55725 = true := by decide +kernel
theorem tested55725 : Done 55725 55726 := one at55725
theorem at55726p0 : part 55726 0 = true := by decide +kernel
theorem at55726p1 : part 55726 1 = true := by decide +kernel
theorem at55726p2 : part 55726 2 = true := by decide +kernel
theorem at55726p3 : part 55726 3 = true := by decide +kernel
theorem tested55726 : Done 55726 55727 := one (join at55726p0 at55726p1 at55726p2 at55726p3)
theorem at55727 : job kept 55727 = true := by decide +kernel
theorem tested55727 : Done 55727 55728 := one at55727
theorem at55728 : job kept 55728 = true := by decide +kernel
theorem tested55728 : Done 55728 55729 := one at55728
theorem at55729p0 : part 55729 0 = true := by decide +kernel
theorem at55729p1 : part 55729 1 = true := by decide +kernel
theorem at55729p2 : part 55729 2 = true := by decide +kernel
theorem at55729p3 : part 55729 3 = true := by decide +kernel
theorem tested55729 : Done 55729 55730 := one (join at55729p0 at55729p1 at55729p2 at55729p3)
theorem at55730 : batch kept 55730 2 = true := by decide +kernel
theorem tested55730 : Done 55730 55732 := lane at55730
theorem at55732 : job kept 55732 = true := by decide +kernel
theorem tested55732 : Done 55732 55733 := one at55732
theorem at55733 : job kept 55733 = true := by decide +kernel
theorem tested55733 : Done 55733 55734 := one at55733
theorem at55734 : job kept 55734 = true := by decide +kernel
theorem tested55734 : Done 55734 55735 := one at55734
theorem at55735 : job kept 55735 = true := by decide +kernel
theorem tested55735 : Done 55735 55736 := one at55735
theorem at55736 : job kept 55736 = true := by decide +kernel
theorem tested55736 : Done 55736 55737 := one at55736
theorem at55737 : job kept 55737 = true := by decide +kernel
theorem tested55737 : Done 55737 55738 := one at55737
theorem at55738 : job kept 55738 = true := by decide +kernel
theorem tested55738 : Done 55738 55739 := one at55738
theorem at55739 : job kept 55739 = true := by decide +kernel
theorem tested55739 : Done 55739 55740 := one at55739
theorem at55740 : job kept 55740 = true := by decide +kernel
theorem tested55740 : Done 55740 55741 := one at55740
theorem at55741 : job kept 55741 = true := by decide +kernel
theorem tested55741 : Done 55741 55742 := one at55741
theorem at55742 : batch kept 55742 2 = true := by decide +kernel
theorem tested55742 : Done 55742 55744 := lane at55742
theorem at55744p0 : part 55744 0 = true := by decide +kernel
theorem at55744p1 : part 55744 1 = true := by decide +kernel
theorem at55744p2 : part 55744 2 = true := by decide +kernel
theorem at55744p3 : part 55744 3 = true := by decide +kernel
theorem tested55744 : Done 55744 55745 := one (join at55744p0 at55744p1 at55744p2 at55744p3)
theorem at55745 : job kept 55745 = true := by decide +kernel
theorem tested55745 : Done 55745 55746 := one at55745
theorem at55746 : job kept 55746 = true := by decide +kernel
theorem tested55746 : Done 55746 55747 := one at55746
theorem at55747 : batch kept 55747 2 = true := by decide +kernel
theorem tested55747 : Done 55747 55749 := lane at55747
theorem at55749 : job kept 55749 = true := by decide +kernel
theorem tested55749 : Done 55749 55750 := one at55749
theorem at55750p0 : part 55750 0 = true := by decide +kernel
theorem at55750p1 : part 55750 1 = true := by decide +kernel
theorem at55750p2 : part 55750 2 = true := by decide +kernel
theorem at55750p3 : part 55750 3 = true := by decide +kernel
theorem tested55750 : Done 55750 55751 := one (join at55750p0 at55750p1 at55750p2 at55750p3)
theorem at55751 : job kept 55751 = true := by decide +kernel
theorem tested55751 : Done 55751 55752 := one at55751
theorem at55752 : job kept 55752 = true := by decide +kernel
theorem tested55752 : Done 55752 55753 := one at55752
theorem at55753 : job kept 55753 = true := by decide +kernel
theorem tested55753 : Done 55753 55754 := one at55753
theorem at55754 : batch kept 55754 2 = true := by decide +kernel
theorem tested55754 : Done 55754 55756 := lane at55754
theorem at55756p0 : part 55756 0 = true := by decide +kernel
theorem at55756p1 : part 55756 1 = true := by decide +kernel
theorem at55756p2 : part 55756 2 = true := by decide +kernel
theorem at55756p3 : part 55756 3 = true := by decide +kernel
theorem tested55756 : Done 55756 55757 := one (join at55756p0 at55756p1 at55756p2 at55756p3)
theorem at55757 : batch kept 55757 2 = true := by decide +kernel
theorem tested55757 : Done 55757 55759 := lane at55757
theorem at55759 : job kept 55759 = true := by decide +kernel
theorem tested55759 : Done 55759 55760 := one at55759
theorem at55760 : job kept 55760 = true := by decide +kernel
theorem tested55760 : Done 55760 55761 := one at55760
theorem at55761p0 : part 55761 0 = true := by decide +kernel
theorem at55761p1 : part 55761 1 = true := by decide +kernel
theorem at55761p2 : part 55761 2 = true := by decide +kernel
theorem at55761p3 : part 55761 3 = true := by decide +kernel
theorem tested55761 : Done 55761 55762 := one (join at55761p0 at55761p1 at55761p2 at55761p3)
theorem at55762 : batch kept 55762 2 = true := by decide +kernel
theorem tested55762 : Done 55762 55764 := lane at55762
theorem at55764p0 : part 55764 0 = true := by decide +kernel
theorem at55764p1 : part 55764 1 = true := by decide +kernel
theorem at55764p2 : part 55764 2 = true := by decide +kernel
theorem at55764p3 : part 55764 3 = true := by decide +kernel
theorem tested55764 : Done 55764 55765 := one (join at55764p0 at55764p1 at55764p2 at55764p3)
theorem at55765 : batch kept 55765 2 = true := by decide +kernel
theorem tested55765 : Done 55765 55767 := lane at55765
theorem at55767 : job kept 55767 = true := by decide +kernel
theorem tested55767 : Done 55767 55768 := one at55767
theorem at55768p0 : part 55768 0 = true := by decide +kernel
theorem at55768p1 : part 55768 1 = true := by decide +kernel
theorem at55768p2 : part 55768 2 = true := by decide +kernel
theorem at55768p3 : part 55768 3 = true := by decide +kernel
theorem tested55768 : Done 55768 55769 := one (join at55768p0 at55768p1 at55768p2 at55768p3)
theorem at55769 : job kept 55769 = true := by decide +kernel
theorem tested55769 : Done 55769 55770 := one at55769
theorem at55770 : job kept 55770 = true := by decide +kernel
theorem tested55770 : Done 55770 55771 := one at55770
theorem at55771 : job kept 55771 = true := by decide +kernel
theorem tested55771 : Done 55771 55772 := one at55771
theorem at55772 : batch kept 55772 2 = true := by decide +kernel
theorem tested55772 : Done 55772 55774 := lane at55772
theorem at55774 : job kept 55774 = true := by decide +kernel
theorem tested55774 : Done 55774 55775 := one at55774
theorem at55775 : job kept 55775 = true := by decide +kernel
theorem tested55775 : Done 55775 55776 := one at55775
theorem at55776 : job kept 55776 = true := by decide +kernel
theorem tested55776 : Done 55776 55777 := one at55776
theorem at55777p0 : part 55777 0 = true := by decide +kernel
theorem at55777p1 : part 55777 1 = true := by decide +kernel
theorem at55777p2 : part 55777 2 = true := by decide +kernel
theorem at55777p3 : part 55777 3 = true := by decide +kernel
theorem tested55777 : Done 55777 55778 := one (join at55777p0 at55777p1 at55777p2 at55777p3)

theorem page55539 : Done 55539 55778 :=
  (pair (pair (pair (pair (pair (pair (pair tested55539 (pair tested55540 tested55541)) (pair tested55543 (pair tested55544 tested55545))) (pair (pair tested55546 (pair tested55547 tested55549)) (pair tested55550 (pair tested55552 tested55553)))) (pair (pair (pair tested55554 (pair tested55555 tested55556)) (pair tested55558 (pair tested55559 tested55560))) (pair (pair tested55561 (pair tested55562 tested55564)) (pair tested55565 (pair tested55566 tested55567))))) (pair (pair (pair (pair tested55568 (pair tested55569 tested55570)) (pair tested55571 (pair tested55572 tested55573))) (pair (pair tested55575 (pair tested55576 tested55577)) (pair tested55579 (pair tested55580 tested55581)))) (pair (pair (pair tested55582 (pair tested55583 tested55584)) (pair tested55585 (pair tested55586 tested55588))) (pair (pair tested55589 (pair tested55590 tested55591)) (pair (pair tested55592 tested55593) (pair tested55594 tested55595)))))) (pair (pair (pair (pair (pair tested55596 (pair tested55597 tested55599)) (pair tested55600 (pair tested55601 tested55602))) (pair (pair tested55603 (pair tested55604 tested55606)) (pair tested55607 (pair tested55609 tested55610)))) (pair (pair (pair tested55612 (pair tested55613 tested55614)) (pair tested55615 (pair tested55616 tested55617))) (pair (pair tested55618 (pair tested55619 tested55620)) (pair (pair tested55621 tested55622) (pair tested55624 tested55625))))) (pair (pair (pair (pair tested55626 (pair tested55627 tested55629)) (pair tested55630 (pair tested55631 tested55633))) (pair (pair tested55634 (pair tested55635 tested55636)) (pair tested55637 (pair tested55639 tested55640)))) (pair (pair (pair tested55641 (pair tested55642 tested55643)) (pair tested55644 (pair tested55645 tested55646))) (pair (pair tested55648 (pair tested55649 tested55650)) (pair (pair tested55651 tested55652) (pair tested55654 tested55655))))))) (pair (pair (pair (pair (pair (pair tested55656 (pair tested55657 tested55658)) (pair tested55660 (pair tested55661 tested55663))) (pair (pair tested55664 (pair tested55665 tested55666)) (pair tested55667 (pair tested55669 tested55670)))) (pair (pair (pair tested55672 (pair tested55673 tested55674)) (pair tested55675 (pair tested55676 tested55678))) (pair (pair tested55679 (pair tested55680 tested55681)) (pair (pair tested55682 tested55684) (pair tested55685 tested55686))))) (pair (pair (pair (pair tested55687 (pair tested55689 tested55690)) (pair tested55691 (pair tested55693 tested55694))) (pair (pair tested55696 (pair tested55697 tested55698)) (pair tested55699 (pair tested55700 tested55701)))) (pair (pair (pair tested55702 (pair tested55704 tested55705)) (pair tested55706 (pair tested55708 tested55709))) (pair (pair tested55711 (pair tested55712 tested55713)) (pair (pair tested55714 tested55715) (pair tested55716 tested55717)))))) (pair (pair (pair (pair (pair tested55719 (pair tested55720 tested55721)) (pair tested55722 (pair tested55723 tested55725))) (pair (pair tested55726 (pair tested55727 tested55728)) (pair tested55729 (pair tested55730 tested55732)))) (pair (pair (pair tested55733 (pair tested55734 tested55735)) (pair tested55736 (pair tested55737 tested55738))) (pair (pair tested55739 (pair tested55740 tested55741)) (pair (pair tested55742 tested55744) (pair tested55745 tested55746))))) (pair (pair (pair (pair tested55747 (pair tested55749 tested55750)) (pair tested55751 (pair tested55752 tested55753))) (pair (pair tested55754 (pair tested55756 tested55757)) (pair tested55759 (pair tested55760 tested55761)))) (pair (pair (pair tested55762 (pair tested55764 tested55765)) (pair tested55767 (pair tested55768 tested55769))) (pair (pair tested55770 (pair tested55771 tested55772)) (pair (pair tested55774 tested55775) (pair tested55776 tested55777))))))))

end A366724.Junco
#print axioms A366724.Junco.page55539
