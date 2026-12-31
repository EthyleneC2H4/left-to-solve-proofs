import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at46541 : batch kept 46541 2 = true := by decide +kernel
theorem tested46541 : Done 46541 46543 := lane at46541
theorem at46543 : job kept 46543 = true := by decide +kernel
theorem tested46543 : Done 46543 46544 := one at46543
theorem at46544 : job kept 46544 = true := by decide +kernel
theorem tested46544 : Done 46544 46545 := one at46544
theorem at46545p0 : part 46545 0 = true := by decide +kernel
theorem at46545p1 : part 46545 1 = true := by decide +kernel
theorem at46545p2 : part 46545 2 = true := by decide +kernel
theorem at46545p3 : part 46545 3 = true := by decide +kernel
theorem tested46545 : Done 46545 46546 := one (join at46545p0 at46545p1 at46545p2 at46545p3)
theorem at46546 : job kept 46546 = true := by decide +kernel
theorem tested46546 : Done 46546 46547 := one at46546
theorem at46547 : batch kept 46547 2 = true := by decide +kernel
theorem tested46547 : Done 46547 46549 := lane at46547
theorem at46549 : job kept 46549 = true := by decide +kernel
theorem tested46549 : Done 46549 46550 := one at46549
theorem at46550 : job kept 46550 = true := by decide +kernel
theorem tested46550 : Done 46550 46551 := one at46550
theorem at46551 : job kept 46551 = true := by decide +kernel
theorem tested46551 : Done 46551 46552 := one at46551
theorem at46552p0 : part 46552 0 = true := by decide +kernel
theorem at46552p1 : part 46552 1 = true := by decide +kernel
theorem at46552p2 : part 46552 2 = true := by decide +kernel
theorem at46552p3 : part 46552 3 = true := by decide +kernel
theorem tested46552 : Done 46552 46553 := one (join at46552p0 at46552p1 at46552p2 at46552p3)
theorem at46553 : job kept 46553 = true := by decide +kernel
theorem tested46553 : Done 46553 46554 := one at46553
theorem at46554 : job kept 46554 = true := by decide +kernel
theorem tested46554 : Done 46554 46555 := one at46554
theorem at46555 : job kept 46555 = true := by decide +kernel
theorem tested46555 : Done 46555 46556 := one at46555
theorem at46556 : job kept 46556 = true := by decide +kernel
theorem tested46556 : Done 46556 46557 := one at46556
theorem at46557 : job kept 46557 = true := by decide +kernel
theorem tested46557 : Done 46557 46558 := one at46557
theorem at46558 : job kept 46558 = true := by decide +kernel
theorem tested46558 : Done 46558 46559 := one at46558
theorem at46559 : job kept 46559 = true := by decide +kernel
theorem tested46559 : Done 46559 46560 := one at46559
theorem at46560 : job kept 46560 = true := by decide +kernel
theorem tested46560 : Done 46560 46561 := one at46560
theorem at46561p0 : part 46561 0 = true := by decide +kernel
theorem at46561p1 : part 46561 1 = true := by decide +kernel
theorem at46561p2 : part 46561 2 = true := by decide +kernel
theorem at46561p3 : part 46561 3 = true := by decide +kernel
theorem tested46561 : Done 46561 46562 := one (join at46561p0 at46561p1 at46561p2 at46561p3)
theorem at46562 : batch kept 46562 2 = true := by decide +kernel
theorem tested46562 : Done 46562 46564 := lane at46562
theorem at46564p0 : part 46564 0 = true := by decide +kernel
theorem at46564p1 : part 46564 1 = true := by decide +kernel
theorem at46564p2 : part 46564 2 = true := by decide +kernel
theorem at46564p3 : part 46564 3 = true := by decide +kernel
theorem tested46564 : Done 46564 46565 := one (join at46564p0 at46564p1 at46564p2 at46564p3)
theorem at46565 : job kept 46565 = true := by decide +kernel
theorem tested46565 : Done 46565 46566 := one at46565
theorem at46566 : job kept 46566 = true := by decide +kernel
theorem tested46566 : Done 46566 46567 := one at46566
theorem at46567 : batch kept 46567 2 = true := by decide +kernel
theorem tested46567 : Done 46567 46569 := lane at46567
theorem at46569 : job kept 46569 = true := by decide +kernel
theorem tested46569 : Done 46569 46570 := one at46569
theorem at46570p0 : part 46570 0 = true := by decide +kernel
theorem at46570p1 : part 46570 1 = true := by decide +kernel
theorem at46570p2 : part 46570 2 = true := by decide +kernel
theorem at46570p3 : part 46570 3 = true := by decide +kernel
theorem tested46570 : Done 46570 46571 := one (join at46570p0 at46570p1 at46570p2 at46570p3)
theorem at46571 : job kept 46571 = true := by decide +kernel
theorem tested46571 : Done 46571 46572 := one at46571
theorem at46572 : job kept 46572 = true := by decide +kernel
theorem tested46572 : Done 46572 46573 := one at46572
theorem at46573 : job kept 46573 = true := by decide +kernel
theorem tested46573 : Done 46573 46574 := one at46573
theorem at46574 : batch kept 46574 2 = true := by decide +kernel
theorem tested46574 : Done 46574 46576 := lane at46574
theorem at46576p0 : part 46576 0 = true := by decide +kernel
theorem at46576p1 : part 46576 1 = true := by decide +kernel
theorem at46576p2 : part 46576 2 = true := by decide +kernel
theorem at46576p3 : part 46576 3 = true := by decide +kernel
theorem tested46576 : Done 46576 46577 := one (join at46576p0 at46576p1 at46576p2 at46576p3)
theorem at46577 : job kept 46577 = true := by decide +kernel
theorem tested46577 : Done 46577 46578 := one at46577
theorem at46578 : job kept 46578 = true := by decide +kernel
theorem tested46578 : Done 46578 46579 := one at46578
theorem at46579 : job kept 46579 = true := by decide +kernel
theorem tested46579 : Done 46579 46580 := one at46579
theorem at46580 : job kept 46580 = true := by decide +kernel
theorem tested46580 : Done 46580 46581 := one at46580
theorem at46581 : job kept 46581 = true := by decide +kernel
theorem tested46581 : Done 46581 46582 := one at46581
theorem at46582 : job kept 46582 = true := by decide +kernel
theorem tested46582 : Done 46582 46583 := one at46582
theorem at46583 : job kept 46583 = true := by decide +kernel
theorem tested46583 : Done 46583 46584 := one at46583
theorem at46584p0 : part 46584 0 = true := by decide +kernel
theorem at46584p1 : part 46584 1 = true := by decide +kernel
theorem at46584p2 : part 46584 2 = true := by decide +kernel
theorem at46584p3 : part 46584 3 = true := by decide +kernel
theorem tested46584 : Done 46584 46585 := one (join at46584p0 at46584p1 at46584p2 at46584p3)
theorem at46585p0 : part 46585 0 = true := by decide +kernel
theorem at46585p1 : part 46585 1 = true := by decide +kernel
theorem at46585p2 : part 46585 2 = true := by decide +kernel
theorem at46585p3 : part 46585 3 = true := by decide +kernel
theorem tested46585 : Done 46585 46586 := one (join at46585p0 at46585p1 at46585p2 at46585p3)
theorem at46586 : batch kept 46586 2 = true := by decide +kernel
theorem tested46586 : Done 46586 46588 := lane at46586
theorem at46588 : job kept 46588 = true := by decide +kernel
theorem tested46588 : Done 46588 46589 := one at46588
theorem at46589 : job kept 46589 = true := by decide +kernel
theorem tested46589 : Done 46589 46590 := one at46589
theorem at46590 : job kept 46590 = true := by decide +kernel
theorem tested46590 : Done 46590 46591 := one at46590
theorem at46591 : job kept 46591 = true := by decide +kernel
theorem tested46591 : Done 46591 46592 := one at46591
theorem at46592 : job kept 46592 = true := by decide +kernel
theorem tested46592 : Done 46592 46593 := one at46592
theorem at46593 : job kept 46593 = true := by decide +kernel
theorem tested46593 : Done 46593 46594 := one at46593
theorem at46594p0 : part 46594 0 = true := by decide +kernel
theorem at46594p1 : part 46594 1 = true := by decide +kernel
theorem at46594p2 : part 46594 2 = true := by decide +kernel
theorem at46594p3 : part 46594 3 = true := by decide +kernel
theorem tested46594 : Done 46594 46595 := one (join at46594p0 at46594p1 at46594p2 at46594p3)
theorem at46595 : job kept 46595 = true := by decide +kernel
theorem tested46595 : Done 46595 46596 := one at46595
theorem at46596 : job kept 46596 = true := by decide +kernel
theorem tested46596 : Done 46596 46597 := one at46596
theorem at46597 : batch kept 46597 2 = true := by decide +kernel
theorem tested46597 : Done 46597 46599 := lane at46597
theorem at46599 : job kept 46599 = true := by decide +kernel
theorem tested46599 : Done 46599 46600 := one at46599
theorem at46600p0 : part 46600 0 = true := by decide +kernel
theorem at46600p1 : part 46600 1 = true := by decide +kernel
theorem at46600p2 : part 46600 2 = true := by decide +kernel
theorem at46600p3 : part 46600 3 = true := by decide +kernel
theorem tested46600 : Done 46600 46601 := one (join at46600p0 at46600p1 at46600p2 at46600p3)
theorem at46601 : job kept 46601 = true := by decide +kernel
theorem tested46601 : Done 46601 46602 := one at46601
theorem at46602 : batch kept 46602 2 = true := by decide +kernel
theorem tested46602 : Done 46602 46604 := lane at46602
theorem at46604 : job kept 46604 = true := by decide +kernel
theorem tested46604 : Done 46604 46605 := one at46604
theorem at46605 : job kept 46605 = true := by decide +kernel
theorem tested46605 : Done 46605 46606 := one at46605
theorem at46606 : job kept 46606 = true := by decide +kernel
theorem tested46606 : Done 46606 46607 := one at46606
theorem at46607 : job kept 46607 = true := by decide +kernel
theorem tested46607 : Done 46607 46608 := one at46607
theorem at46608 : job kept 46608 = true := by decide +kernel
theorem tested46608 : Done 46608 46609 := one at46608
theorem at46609p0 : part 46609 0 = true := by decide +kernel
theorem at46609p1 : part 46609 1 = true := by decide +kernel
theorem at46609p2 : part 46609 2 = true := by decide +kernel
theorem at46609p3 : part 46609 3 = true := by decide +kernel
theorem tested46609 : Done 46609 46610 := one (join at46609p0 at46609p1 at46609p2 at46609p3)
theorem at46610 : batch kept 46610 2 = true := by decide +kernel
theorem tested46610 : Done 46610 46612 := lane at46610
theorem at46612p0 : part 46612 0 = true := by decide +kernel
theorem at46612p1 : part 46612 1 = true := by decide +kernel
theorem at46612p2 : part 46612 2 = true := by decide +kernel
theorem at46612p3 : part 46612 3 = true := by decide +kernel
theorem tested46612 : Done 46612 46613 := one (join at46612p0 at46612p1 at46612p2 at46612p3)
theorem at46613 : job kept 46613 = true := by decide +kernel
theorem tested46613 : Done 46613 46614 := one at46613
theorem at46614 : job kept 46614 = true := by decide +kernel
theorem tested46614 : Done 46614 46615 := one at46614
theorem at46615 : job kept 46615 = true := by decide +kernel
theorem tested46615 : Done 46615 46616 := one at46615
theorem at46616 : job kept 46616 = true := by decide +kernel
theorem tested46616 : Done 46616 46617 := one at46616
theorem at46617 : job kept 46617 = true := by decide +kernel
theorem tested46617 : Done 46617 46618 := one at46617
theorem at46618 : job kept 46618 = true := by decide +kernel
theorem tested46618 : Done 46618 46619 := one at46618
theorem at46619 : job kept 46619 = true := by decide +kernel
theorem tested46619 : Done 46619 46620 := one at46619
theorem at46620 : job kept 46620 = true := by decide +kernel
theorem tested46620 : Done 46620 46621 := one at46620
theorem at46621 : job kept 46621 = true := by decide +kernel
theorem tested46621 : Done 46621 46622 := one at46621
theorem at46622 : batch kept 46622 2 = true := by decide +kernel
theorem tested46622 : Done 46622 46624 := lane at46622
theorem at46624p0 : part 46624 0 = true := by decide +kernel
theorem at46624p1 : part 46624 1 = true := by decide +kernel
theorem at46624p2 : part 46624 2 = true := by decide +kernel
theorem at46624p3 : part 46624 3 = true := by decide +kernel
theorem tested46624 : Done 46624 46625 := one (join at46624p0 at46624p1 at46624p2 at46624p3)
theorem at46625 : job kept 46625 = true := by decide +kernel
theorem tested46625 : Done 46625 46626 := one at46625
theorem at46626p0 : part 46626 0 = true := by decide +kernel
theorem at46626p1 : part 46626 1 = true := by decide +kernel
theorem at46626p2 : part 46626 2 = true := by decide +kernel
theorem at46626p3 : part 46626 3 = true := by decide +kernel
theorem tested46626 : Done 46626 46627 := one (join at46626p0 at46626p1 at46626p2 at46626p3)
theorem at46627 : batch kept 46627 2 = true := by decide +kernel
theorem tested46627 : Done 46627 46629 := lane at46627
theorem at46629 : job kept 46629 = true := by decide +kernel
theorem tested46629 : Done 46629 46630 := one at46629
theorem at46630 : job kept 46630 = true := by decide +kernel
theorem tested46630 : Done 46630 46631 := one at46630
theorem at46631 : batch kept 46631 2 = true := by decide +kernel
theorem tested46631 : Done 46631 46633 := lane at46631
theorem at46633p0 : part 46633 0 = true := by decide +kernel
theorem at46633p1 : part 46633 1 = true := by decide +kernel
theorem at46633p2 : part 46633 2 = true := by decide +kernel
theorem at46633p3 : part 46633 3 = true := by decide +kernel
theorem tested46633 : Done 46633 46634 := one (join at46633p0 at46633p1 at46633p2 at46633p3)
theorem at46634 : job kept 46634 = true := by decide +kernel
theorem tested46634 : Done 46634 46635 := one at46634
theorem at46635 : job kept 46635 = true := by decide +kernel
theorem tested46635 : Done 46635 46636 := one at46635
theorem at46636p0 : part 46636 0 = true := by decide +kernel
theorem at46636p1 : part 46636 1 = true := by decide +kernel
theorem at46636p2 : part 46636 2 = true := by decide +kernel
theorem at46636p3 : part 46636 3 = true := by decide +kernel
theorem tested46636 : Done 46636 46637 := one (join at46636p0 at46636p1 at46636p2 at46636p3)
theorem at46637 : batch kept 46637 2 = true := by decide +kernel
theorem tested46637 : Done 46637 46639 := lane at46637
theorem at46639 : job kept 46639 = true := by decide +kernel
theorem tested46639 : Done 46639 46640 := one at46639
theorem at46640 : job kept 46640 = true := by decide +kernel
theorem tested46640 : Done 46640 46641 := one at46640
theorem at46641 : job kept 46641 = true := by decide +kernel
theorem tested46641 : Done 46641 46642 := one at46641
theorem at46642 : job kept 46642 = true := by decide +kernel
theorem tested46642 : Done 46642 46643 := one at46642
theorem at46643 : job kept 46643 = true := by decide +kernel
theorem tested46643 : Done 46643 46644 := one at46643
theorem at46644p0 : part 46644 0 = true := by decide +kernel
theorem at46644p1 : part 46644 1 = true := by decide +kernel
theorem at46644p2 : part 46644 2 = true := by decide +kernel
theorem at46644p3 : part 46644 3 = true := by decide +kernel
theorem tested46644 : Done 46644 46645 := one (join at46644p0 at46644p1 at46644p2 at46644p3)
theorem at46645 : job kept 46645 = true := by decide +kernel
theorem tested46645 : Done 46645 46646 := one at46645
theorem at46646 : batch kept 46646 2 = true := by decide +kernel
theorem tested46646 : Done 46646 46648 := lane at46646
theorem at46648 : job kept 46648 = true := by decide +kernel
theorem tested46648 : Done 46648 46649 := one at46648
theorem at46649 : job kept 46649 = true := by decide +kernel
theorem tested46649 : Done 46649 46650 := one at46649
theorem at46650 : job kept 46650 = true := by decide +kernel
theorem tested46650 : Done 46650 46651 := one at46650
theorem at46651 : job kept 46651 = true := by decide +kernel
theorem tested46651 : Done 46651 46652 := one at46651
theorem at46652 : batch kept 46652 2 = true := by decide +kernel
theorem tested46652 : Done 46652 46654 := lane at46652
theorem at46654p0 : part 46654 0 = true := by decide +kernel
theorem at46654p1 : part 46654 1 = true := by decide +kernel
theorem at46654p2 : part 46654 2 = true := by decide +kernel
theorem at46654p3 : part 46654 3 = true := by decide +kernel
theorem tested46654 : Done 46654 46655 := one (join at46654p0 at46654p1 at46654p2 at46654p3)
theorem at46655 : job kept 46655 = true := by decide +kernel
theorem tested46655 : Done 46655 46656 := one at46655
theorem at46656p0 : part 46656 0 = true := by decide +kernel
theorem at46656p1 : part 46656 1 = true := by decide +kernel
theorem at46656p2 : part 46656 2 = true := by decide +kernel
theorem at46656p3 : part 46656 3 = true := by decide +kernel
theorem tested46656 : Done 46656 46657 := one (join at46656p0 at46656p1 at46656p2 at46656p3)
theorem at46657p0 : part 46657 0 = true := by decide +kernel
theorem at46657p1 : part 46657 1 = true := by decide +kernel
theorem at46657p2 : part 46657 2 = true := by decide +kernel
theorem at46657p3 : part 46657 3 = true := by decide +kernel
theorem tested46657 : Done 46657 46658 := one (join at46657p0 at46657p1 at46657p2 at46657p3)
theorem at46658 : batch kept 46658 2 = true := by decide +kernel
theorem tested46658 : Done 46658 46660 := lane at46658
theorem at46660p0 : part 46660 0 = true := by decide +kernel
theorem at46660p1 : part 46660 1 = true := by decide +kernel
theorem at46660p2 : part 46660 2 = true := by decide +kernel
theorem at46660p3 : part 46660 3 = true := by decide +kernel
theorem tested46660 : Done 46660 46661 := one (join at46660p0 at46660p1 at46660p2 at46660p3)
theorem at46661 : batch kept 46661 2 = true := by decide +kernel
theorem tested46661 : Done 46661 46663 := lane at46661
theorem at46663 : job kept 46663 = true := by decide +kernel
theorem tested46663 : Done 46663 46664 := one at46663
theorem at46664 : job kept 46664 = true := by decide +kernel
theorem tested46664 : Done 46664 46665 := one at46664
theorem at46665 : job kept 46665 = true := by decide +kernel
theorem tested46665 : Done 46665 46666 := one at46665
theorem at46666 : job kept 46666 = true := by decide +kernel
theorem tested46666 : Done 46666 46667 := one at46666
theorem at46667 : job kept 46667 = true := by decide +kernel
theorem tested46667 : Done 46667 46668 := one at46667
theorem at46668 : job kept 46668 = true := by decide +kernel
theorem tested46668 : Done 46668 46669 := one at46668
theorem at46669 : job kept 46669 = true := by decide +kernel
theorem tested46669 : Done 46669 46670 := one at46669
theorem at46670 : job kept 46670 = true := by decide +kernel
theorem tested46670 : Done 46670 46671 := one at46670
theorem at46671 : job kept 46671 = true := by decide +kernel
theorem tested46671 : Done 46671 46672 := one at46671
theorem at46672 : job kept 46672 = true := by decide +kernel
theorem tested46672 : Done 46672 46673 := one at46672
theorem at46673 : job kept 46673 = true := by decide +kernel
theorem tested46673 : Done 46673 46674 := one at46673
theorem at46674 : job kept 46674 = true := by decide +kernel
theorem tested46674 : Done 46674 46675 := one at46674
theorem at46675 : job kept 46675 = true := by decide +kernel
theorem tested46675 : Done 46675 46676 := one at46675
theorem at46676 : batch kept 46676 2 = true := by decide +kernel
theorem tested46676 : Done 46676 46678 := lane at46676
theorem at46678 : job kept 46678 = true := by decide +kernel
theorem tested46678 : Done 46678 46679 := one at46678
theorem at46679 : job kept 46679 = true := by decide +kernel
theorem tested46679 : Done 46679 46680 := one at46679
theorem at46680 : job kept 46680 = true := by decide +kernel
theorem tested46680 : Done 46680 46681 := one at46680
theorem at46681p0 : part 46681 0 = true := by decide +kernel
theorem at46681p1 : part 46681 1 = true := by decide +kernel
theorem at46681p2 : part 46681 2 = true := by decide +kernel
theorem at46681p3 : part 46681 3 = true := by decide +kernel
theorem tested46681 : Done 46681 46682 := one (join at46681p0 at46681p1 at46681p2 at46681p3)
theorem at46682 : batch kept 46682 2 = true := by decide +kernel
theorem tested46682 : Done 46682 46684 := lane at46682
theorem at46684p0 : part 46684 0 = true := by decide +kernel
theorem at46684p1 : part 46684 1 = true := by decide +kernel
theorem at46684p2 : part 46684 2 = true := by decide +kernel
theorem at46684p3 : part 46684 3 = true := by decide +kernel
theorem tested46684 : Done 46684 46685 := one (join at46684p0 at46684p1 at46684p2 at46684p3)
theorem at46685 : job kept 46685 = true := by decide +kernel
theorem tested46685 : Done 46685 46686 := one at46685
theorem at46686 : job kept 46686 = true := by decide +kernel
theorem tested46686 : Done 46686 46687 := one at46686
theorem at46687 : batch kept 46687 2 = true := by decide +kernel
theorem tested46687 : Done 46687 46689 := lane at46687
theorem at46689p0 : part 46689 0 = true := by decide +kernel
theorem at46689p1 : part 46689 1 = true := by decide +kernel
theorem at46689p2 : part 46689 2 = true := by decide +kernel
theorem at46689p3 : part 46689 3 = true := by decide +kernel
theorem tested46689 : Done 46689 46690 := one (join at46689p0 at46689p1 at46689p2 at46689p3)
theorem at46690 : job kept 46690 = true := by decide +kernel
theorem tested46690 : Done 46690 46691 := one at46690
theorem at46691 : job kept 46691 = true := by decide +kernel
theorem tested46691 : Done 46691 46692 := one at46691
theorem at46692 : job kept 46692 = true := by decide +kernel
theorem tested46692 : Done 46692 46693 := one at46692
theorem at46693 : batch kept 46693 2 = true := by decide +kernel
theorem tested46693 : Done 46693 46695 := lane at46693
theorem at46695 : job kept 46695 = true := by decide +kernel
theorem tested46695 : Done 46695 46696 := one at46695
theorem at46696p0 : part 46696 0 = true := by decide +kernel
theorem at46696p1 : part 46696 1 = true := by decide +kernel
theorem at46696p2 : part 46696 2 = true := by decide +kernel
theorem at46696p3 : part 46696 3 = true := by decide +kernel
theorem tested46696 : Done 46696 46697 := one (join at46696p0 at46696p1 at46696p2 at46696p3)
theorem at46697 : job kept 46697 = true := by decide +kernel
theorem tested46697 : Done 46697 46698 := one at46697
theorem at46698 : job kept 46698 = true := by decide +kernel
theorem tested46698 : Done 46698 46699 := one at46698
theorem at46699 : job kept 46699 = true := by decide +kernel
theorem tested46699 : Done 46699 46700 := one at46699
theorem at46700 : batch kept 46700 2 = true := by decide +kernel
theorem tested46700 : Done 46700 46702 := lane at46700
theorem at46702 : job kept 46702 = true := by decide +kernel
theorem tested46702 : Done 46702 46703 := one at46702
theorem at46703 : job kept 46703 = true := by decide +kernel
theorem tested46703 : Done 46703 46704 := one at46703
theorem at46704 : job kept 46704 = true := by decide +kernel
theorem tested46704 : Done 46704 46705 := one at46704
theorem at46705p0 : part 46705 0 = true := by decide +kernel
theorem at46705p1 : part 46705 1 = true := by decide +kernel
theorem at46705p2 : part 46705 2 = true := by decide +kernel
theorem at46705p3 : part 46705 3 = true := by decide +kernel
theorem tested46705 : Done 46705 46706 := one (join at46705p0 at46705p1 at46705p2 at46705p3)
theorem at46706 : batch kept 46706 2 = true := by decide +kernel
theorem tested46706 : Done 46706 46708 := lane at46706
theorem at46708 : job kept 46708 = true := by decide +kernel
theorem tested46708 : Done 46708 46709 := one at46708
theorem at46709 : job kept 46709 = true := by decide +kernel
theorem tested46709 : Done 46709 46710 := one at46709
theorem at46710 : job kept 46710 = true := by decide +kernel
theorem tested46710 : Done 46710 46711 := one at46710
theorem at46711 : job kept 46711 = true := by decide +kernel
theorem tested46711 : Done 46711 46712 := one at46711
theorem at46712 : job kept 46712 = true := by decide +kernel
theorem tested46712 : Done 46712 46713 := one at46712
theorem at46713 : job kept 46713 = true := by decide +kernel
theorem tested46713 : Done 46713 46714 := one at46713
theorem at46714 : job kept 46714 = true := by decide +kernel
theorem tested46714 : Done 46714 46715 := one at46714
theorem at46715 : job kept 46715 = true := by decide +kernel
theorem tested46715 : Done 46715 46716 := one at46715
theorem at46716 : job kept 46716 = true := by decide +kernel
theorem tested46716 : Done 46716 46717 := one at46716
theorem at46717 : batch kept 46717 2 = true := by decide +kernel
theorem tested46717 : Done 46717 46719 := lane at46717
theorem at46719 : job kept 46719 = true := by decide +kernel
theorem tested46719 : Done 46719 46720 := one at46719
theorem at46720p0 : part 46720 0 = true := by decide +kernel
theorem at46720p1 : part 46720 1 = true := by decide +kernel
theorem at46720p2 : part 46720 2 = true := by decide +kernel
theorem at46720p3 : part 46720 3 = true := by decide +kernel
theorem tested46720 : Done 46720 46721 := one (join at46720p0 at46720p1 at46720p2 at46720p3)
theorem at46721 : job kept 46721 = true := by decide +kernel
theorem tested46721 : Done 46721 46722 := one at46721
theorem at46722 : batch kept 46722 2 = true := by decide +kernel
theorem tested46722 : Done 46722 46724 := lane at46722
theorem at46724 : job kept 46724 = true := by decide +kernel
theorem tested46724 : Done 46724 46725 := one at46724
theorem at46725 : job kept 46725 = true := by decide +kernel
theorem tested46725 : Done 46725 46726 := one at46725
theorem at46726p0 : part 46726 0 = true := by decide +kernel
theorem at46726p1 : part 46726 1 = true := by decide +kernel
theorem at46726p2 : part 46726 2 = true := by decide +kernel
theorem at46726p3 : part 46726 3 = true := by decide +kernel
theorem tested46726 : Done 46726 46727 := one (join at46726p0 at46726p1 at46726p2 at46726p3)
theorem at46727 : batch kept 46727 2 = true := by decide +kernel
theorem tested46727 : Done 46727 46729 := lane at46727
theorem at46729p0 : part 46729 0 = true := by decide +kernel
theorem at46729p1 : part 46729 1 = true := by decide +kernel
theorem at46729p2 : part 46729 2 = true := by decide +kernel
theorem at46729p3 : part 46729 3 = true := by decide +kernel
theorem tested46729 : Done 46729 46730 := one (join at46729p0 at46729p1 at46729p2 at46729p3)
theorem at46730 : job kept 46730 = true := by decide +kernel
theorem tested46730 : Done 46730 46731 := one at46730
theorem at46731 : job kept 46731 = true := by decide +kernel
theorem tested46731 : Done 46731 46732 := one at46731
theorem at46732 : job kept 46732 = true := by decide +kernel
theorem tested46732 : Done 46732 46733 := one at46732
theorem at46733 : job kept 46733 = true := by decide +kernel
theorem tested46733 : Done 46733 46734 := one at46733
theorem at46734p0 : part 46734 0 = true := by decide +kernel
theorem at46734p1 : part 46734 1 = true := by decide +kernel
theorem at46734p2 : part 46734 2 = true := by decide +kernel
theorem at46734p3 : part 46734 3 = true := by decide +kernel
theorem tested46734 : Done 46734 46735 := one (join at46734p0 at46734p1 at46734p2 at46734p3)
theorem at46735 : job kept 46735 = true := by decide +kernel
theorem tested46735 : Done 46735 46736 := one at46735
theorem at46736 : job kept 46736 = true := by decide +kernel
theorem tested46736 : Done 46736 46737 := one at46736
theorem at46737 : job kept 46737 = true := by decide +kernel
theorem tested46737 : Done 46737 46738 := one at46737
theorem at46738 : job kept 46738 = true := by decide +kernel
theorem tested46738 : Done 46738 46739 := one at46738
theorem at46739 : job kept 46739 = true := by decide +kernel
theorem tested46739 : Done 46739 46740 := one at46739
theorem at46740p0 : part 46740 0 = true := by decide +kernel
theorem at46740p1 : part 46740 1 = true := by decide +kernel
theorem at46740p2 : part 46740 2 = true := by decide +kernel
theorem at46740p3 : part 46740 3 = true := by decide +kernel
theorem tested46740 : Done 46740 46741 := one (join at46740p0 at46740p1 at46740p2 at46740p3)
theorem at46741 : job kept 46741 = true := by decide +kernel
theorem tested46741 : Done 46741 46742 := one at46741
theorem at46742 : batch kept 46742 2 = true := by decide +kernel
theorem tested46742 : Done 46742 46744 := lane at46742
theorem at46744p0 : part 46744 0 = true := by decide +kernel
theorem at46744p1 : part 46744 1 = true := by decide +kernel
theorem at46744p2 : part 46744 2 = true := by decide +kernel
theorem at46744p3 : part 46744 3 = true := by decide +kernel
theorem tested46744 : Done 46744 46745 := one (join at46744p0 at46744p1 at46744p2 at46744p3)
theorem at46745 : job kept 46745 = true := by decide +kernel
theorem tested46745 : Done 46745 46746 := one at46745
theorem at46746 : job kept 46746 = true := by decide +kernel
theorem tested46746 : Done 46746 46747 := one at46746
theorem at46747 : job kept 46747 = true := by decide +kernel
theorem tested46747 : Done 46747 46748 := one at46747
theorem at46748 : batch kept 46748 2 = true := by decide +kernel
theorem tested46748 : Done 46748 46750 := lane at46748
theorem at46750 : job kept 46750 = true := by decide +kernel
theorem tested46750 : Done 46750 46751 := one at46750
theorem at46751 : job kept 46751 = true := by decide +kernel
theorem tested46751 : Done 46751 46752 := one at46751
theorem at46752 : job kept 46752 = true := by decide +kernel
theorem tested46752 : Done 46752 46753 := one at46752
theorem at46753 : job kept 46753 = true := by decide +kernel
theorem tested46753 : Done 46753 46754 := one at46753
theorem at46754 : job kept 46754 = true := by decide +kernel
theorem tested46754 : Done 46754 46755 := one at46754
theorem at46755 : job kept 46755 = true := by decide +kernel
theorem tested46755 : Done 46755 46756 := one at46755
theorem at46756p0 : part 46756 0 = true := by decide +kernel
theorem at46756p1 : part 46756 1 = true := by decide +kernel
theorem at46756p2 : part 46756 2 = true := by decide +kernel
theorem at46756p3 : part 46756 3 = true := by decide +kernel
theorem tested46756 : Done 46756 46757 := one (join at46756p0 at46756p1 at46756p2 at46756p3)

theorem page46541 : Done 46541 46757 :=
  (pair (pair (pair (pair (pair (pair (pair tested46541 tested46543) (pair tested46544 (pair tested46545 tested46546))) (pair (pair tested46547 (pair tested46549 tested46550)) (pair tested46551 (pair tested46552 tested46553)))) (pair (pair (pair tested46554 (pair tested46555 tested46556)) (pair tested46557 (pair tested46558 tested46559))) (pair (pair tested46560 (pair tested46561 tested46562)) (pair tested46564 (pair tested46565 tested46566))))) (pair (pair (pair (pair tested46567 (pair tested46569 tested46570)) (pair tested46571 (pair tested46572 tested46573))) (pair (pair tested46574 (pair tested46576 tested46577)) (pair tested46578 (pair tested46579 tested46580)))) (pair (pair (pair tested46581 (pair tested46582 tested46583)) (pair tested46584 (pair tested46585 tested46586))) (pair (pair tested46588 (pair tested46589 tested46590)) (pair tested46591 (pair tested46592 tested46593)))))) (pair (pair (pair (pair (pair tested46594 tested46595) (pair tested46596 (pair tested46597 tested46599))) (pair (pair tested46600 (pair tested46601 tested46602)) (pair tested46604 (pair tested46605 tested46606)))) (pair (pair (pair tested46607 (pair tested46608 tested46609)) (pair tested46610 (pair tested46612 tested46613))) (pair (pair tested46614 (pair tested46615 tested46616)) (pair tested46617 (pair tested46618 tested46619))))) (pair (pair (pair (pair tested46620 (pair tested46621 tested46622)) (pair tested46624 (pair tested46625 tested46626))) (pair (pair tested46627 (pair tested46629 tested46630)) (pair tested46631 (pair tested46633 tested46634)))) (pair (pair (pair tested46635 (pair tested46636 tested46637)) (pair tested46639 (pair tested46640 tested46641))) (pair (pair tested46642 (pair tested46643 tested46644)) (pair tested46645 (pair tested46646 tested46648))))))) (pair (pair (pair (pair (pair (pair tested46649 tested46650) (pair tested46651 (pair tested46652 tested46654))) (pair (pair tested46655 (pair tested46656 tested46657)) (pair tested46658 (pair tested46660 tested46661)))) (pair (pair (pair tested46663 (pair tested46664 tested46665)) (pair tested46666 (pair tested46667 tested46668))) (pair (pair tested46669 (pair tested46670 tested46671)) (pair tested46672 (pair tested46673 tested46674))))) (pair (pair (pair (pair tested46675 (pair tested46676 tested46678)) (pair tested46679 (pair tested46680 tested46681))) (pair (pair tested46682 (pair tested46684 tested46685)) (pair tested46686 (pair tested46687 tested46689)))) (pair (pair (pair tested46690 (pair tested46691 tested46692)) (pair tested46693 (pair tested46695 tested46696))) (pair (pair tested46697 (pair tested46698 tested46699)) (pair tested46700 (pair tested46702 tested46703)))))) (pair (pair (pair (pair (pair tested46704 tested46705) (pair tested46706 (pair tested46708 tested46709))) (pair (pair tested46710 (pair tested46711 tested46712)) (pair tested46713 (pair tested46714 tested46715)))) (pair (pair (pair tested46716 (pair tested46717 tested46719)) (pair tested46720 (pair tested46721 tested46722))) (pair (pair tested46724 (pair tested46725 tested46726)) (pair tested46727 (pair tested46729 tested46730))))) (pair (pair (pair (pair tested46731 (pair tested46732 tested46733)) (pair tested46734 (pair tested46735 tested46736))) (pair (pair tested46737 (pair tested46738 tested46739)) (pair tested46740 (pair tested46741 tested46742)))) (pair (pair (pair tested46744 (pair tested46745 tested46746)) (pair tested46747 (pair tested46748 tested46750))) (pair (pair tested46751 (pair tested46752 tested46753)) (pair tested46754 (pair tested46755 tested46756))))))))

end A366724.Junco
#print axioms A366724.Junco.page46541
