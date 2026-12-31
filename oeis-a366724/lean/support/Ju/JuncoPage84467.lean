import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at84467 : batch kept 84467 2 = true := by decide +kernel
theorem tested84467 : Done 84467 84469 := lane at84467
theorem at84469 : batch kept 84469 2 = true := by decide +kernel
theorem tested84469 : Done 84469 84471 := lane at84469
theorem at84471 : job kept 84471 = true := by decide +kernel
theorem tested84471 : Done 84471 84472 := one at84471
theorem at84472 : batch kept 84472 2 = true := by decide +kernel
theorem tested84472 : Done 84472 84474 := lane at84472
theorem at84474 : batch kept 84474 2 = true := by decide +kernel
theorem tested84474 : Done 84474 84476 := lane at84474
theorem at84476 : batch kept 84476 2 = true := by decide +kernel
theorem tested84476 : Done 84476 84478 := lane at84476
theorem at84478 : batch kept 84478 2 = true := by decide +kernel
theorem tested84478 : Done 84478 84480 := lane at84478
theorem at84480 : job kept 84480 = true := by decide +kernel
theorem tested84480 : Done 84480 84481 := one at84480
theorem at84481 : job kept 84481 = true := by decide +kernel
theorem tested84481 : Done 84481 84482 := one at84481
theorem at84482 : batch kept 84482 2 = true := by decide +kernel
theorem tested84482 : Done 84482 84484 := lane at84482
theorem at84484p0 : part 84484 0 = true := by decide +kernel
theorem at84484p1 : part 84484 1 = true := by decide +kernel
theorem at84484p2 : part 84484 2 = true := by decide +kernel
theorem at84484p3 : part 84484 3 = true := by decide +kernel
theorem tested84484 : Done 84484 84485 := one (join at84484p0 at84484p1 at84484p2 at84484p3)
theorem at84485 : batch kept 84485 4 = true := by decide +kernel
theorem tested84485 : Done 84485 84489 := lane at84485
theorem at84489 : job kept 84489 = true := by decide +kernel
theorem tested84489 : Done 84489 84490 := one at84489
theorem at84490 : batch kept 84490 2 = true := by decide +kernel
theorem tested84490 : Done 84490 84492 := lane at84490
theorem at84492 : batch kept 84492 3 = true := by decide +kernel
theorem tested84492 : Done 84492 84495 := lane at84492
theorem at84495 : job kept 84495 = true := by decide +kernel
theorem tested84495 : Done 84495 84496 := one at84495
theorem at84496p0 : part 84496 0 = true := by decide +kernel
theorem at84496p1 : part 84496 1 = true := by decide +kernel
theorem at84496p2 : part 84496 2 = true := by decide +kernel
theorem at84496p3 : part 84496 3 = true := by decide +kernel
theorem tested84496 : Done 84496 84497 := one (join at84496p0 at84496p1 at84496p2 at84496p3)
theorem at84497 : batch kept 84497 2 = true := by decide +kernel
theorem tested84497 : Done 84497 84499 := lane at84497
theorem at84499 : batch kept 84499 2 = true := by decide +kernel
theorem tested84499 : Done 84499 84501 := lane at84499
theorem at84501 : batch kept 84501 3 = true := by decide +kernel
theorem tested84501 : Done 84501 84504 := lane at84501
theorem at84504 : job kept 84504 = true := by decide +kernel
theorem tested84504 : Done 84504 84505 := one at84504
theorem at84505p0 : part 84505 0 = true := by decide +kernel
theorem at84505p1 : part 84505 1 = true := by decide +kernel
theorem at84505p2 : part 84505 2 = true := by decide +kernel
theorem at84505p3 : part 84505 3 = true := by decide +kernel
theorem tested84505 : Done 84505 84506 := one (join at84505p0 at84505p1 at84505p2 at84505p3)
theorem at84506 : batch kept 84506 2 = true := by decide +kernel
theorem tested84506 : Done 84506 84508 := lane at84506
theorem at84508 : batch kept 84508 2 = true := by decide +kernel
theorem tested84508 : Done 84508 84510 := lane at84508
theorem at84510 : batch kept 84510 2 = true := by decide +kernel
theorem tested84510 : Done 84510 84512 := lane at84510
theorem at84512 : batch kept 84512 2 = true := by decide +kernel
theorem tested84512 : Done 84512 84514 := lane at84512
theorem at84514 : batch kept 84514 2 = true := by decide +kernel
theorem tested84514 : Done 84514 84516 := lane at84514
theorem at84516 : job kept 84516 = true := by decide +kernel
theorem tested84516 : Done 84516 84517 := one at84516
theorem at84517 : batch kept 84517 3 = true := by decide +kernel
theorem tested84517 : Done 84517 84520 := lane at84517
theorem at84520 : job kept 84520 = true := by decide +kernel
theorem tested84520 : Done 84520 84521 := one at84520
theorem at84521 : batch kept 84521 3 = true := by decide +kernel
theorem tested84521 : Done 84521 84524 := lane at84521
theorem at84524 : batch kept 84524 2 = true := by decide +kernel
theorem tested84524 : Done 84524 84526 := lane at84524
theorem at84526 : job kept 84526 = true := by decide +kernel
theorem tested84526 : Done 84526 84527 := one at84526
theorem at84527 : batch kept 84527 2 = true := by decide +kernel
theorem tested84527 : Done 84527 84529 := lane at84527
theorem at84529 : job kept 84529 = true := by decide +kernel
theorem tested84529 : Done 84529 84530 := one at84529
theorem at84530 : batch kept 84530 2 = true := by decide +kernel
theorem tested84530 : Done 84530 84532 := lane at84530
theorem at84532 : batch kept 84532 2 = true := by decide +kernel
theorem tested84532 : Done 84532 84534 := lane at84532
theorem at84534 : job kept 84534 = true := by decide +kernel
theorem tested84534 : Done 84534 84535 := one at84534
theorem at84535 : batch kept 84535 3 = true := by decide +kernel
theorem tested84535 : Done 84535 84538 := lane at84535
theorem at84538 : batch kept 84538 2 = true := by decide +kernel
theorem tested84538 : Done 84538 84540 := lane at84538
theorem at84540 : job kept 84540 = true := by decide +kernel
theorem tested84540 : Done 84540 84541 := one at84540
theorem at84541 : batch kept 84541 3 = true := by decide +kernel
theorem tested84541 : Done 84541 84544 := lane at84541
theorem at84544 : job kept 84544 = true := by decide +kernel
theorem tested84544 : Done 84544 84545 := one at84544
theorem at84545 : batch kept 84545 2 = true := by decide +kernel
theorem tested84545 : Done 84545 84547 := lane at84545
theorem at84547 : batch kept 84547 3 = true := by decide +kernel
theorem tested84547 : Done 84547 84550 := lane at84547
theorem at84550 : batch kept 84550 2 = true := by decide +kernel
theorem tested84550 : Done 84550 84552 := lane at84550
theorem at84552 : job kept 84552 = true := by decide +kernel
theorem tested84552 : Done 84552 84553 := one at84552
theorem at84553 : job kept 84553 = true := by decide +kernel
theorem tested84553 : Done 84553 84554 := one at84553
theorem at84554 : batch kept 84554 2 = true := by decide +kernel
theorem tested84554 : Done 84554 84556 := lane at84554
theorem at84556 : job kept 84556 = true := by decide +kernel
theorem tested84556 : Done 84556 84557 := one at84556
theorem at84557 : batch kept 84557 3 = true := by decide +kernel
theorem tested84557 : Done 84557 84560 := lane at84557
theorem at84560 : job kept 84560 = true := by decide +kernel
theorem tested84560 : Done 84560 84561 := one at84560
theorem at84561 : job kept 84561 = true := by decide +kernel
theorem tested84561 : Done 84561 84562 := one at84561
theorem at84562 : batch kept 84562 2 = true := by decide +kernel
theorem tested84562 : Done 84562 84564 := lane at84562
theorem at84564 : job kept 84564 = true := by decide +kernel
theorem tested84564 : Done 84564 84565 := one at84564
theorem at84565 : batch kept 84565 3 = true := by decide +kernel
theorem tested84565 : Done 84565 84568 := lane at84565
theorem at84568 : job kept 84568 = true := by decide +kernel
theorem tested84568 : Done 84568 84569 := one at84568
theorem at84569 : batch kept 84569 2 = true := by decide +kernel
theorem tested84569 : Done 84569 84571 := lane at84569
theorem at84571 : batch kept 84571 3 = true := by decide +kernel
theorem tested84571 : Done 84571 84574 := lane at84571
theorem at84574 : batch kept 84574 2 = true := by decide +kernel
theorem tested84574 : Done 84574 84576 := lane at84574
theorem at84576 : job kept 84576 = true := by decide +kernel
theorem tested84576 : Done 84576 84577 := one at84576
theorem at84577 : batch kept 84577 2 = true := by decide +kernel
theorem tested84577 : Done 84577 84579 := lane at84577
theorem at84579 : job kept 84579 = true := by decide +kernel
theorem tested84579 : Done 84579 84580 := one at84579
theorem at84580 : job kept 84580 = true := by decide +kernel
theorem tested84580 : Done 84580 84581 := one at84580
theorem at84581 : batch kept 84581 4 = true := by decide +kernel
theorem tested84581 : Done 84581 84585 := lane at84581
theorem at84585 : job kept 84585 = true := by decide +kernel
theorem tested84585 : Done 84585 84586 := one at84585
theorem at84586 : batch kept 84586 2 = true := by decide +kernel
theorem tested84586 : Done 84586 84588 := lane at84586
theorem at84588 : job kept 84588 = true := by decide +kernel
theorem tested84588 : Done 84588 84589 := one at84588
theorem at84589 : batch kept 84589 2 = true := by decide +kernel
theorem tested84589 : Done 84589 84591 := lane at84589
theorem at84591 : batch kept 84591 2 = true := by decide +kernel
theorem tested84591 : Done 84591 84593 := lane at84591
theorem at84593 : batch kept 84593 2 = true := by decide +kernel
theorem tested84593 : Done 84593 84595 := lane at84593
theorem at84595 : batch kept 84595 3 = true := by decide +kernel
theorem tested84595 : Done 84595 84598 := lane at84595
theorem at84598 : batch kept 84598 3 = true := by decide +kernel
theorem tested84598 : Done 84598 84601 := lane at84598
theorem at84601p0 : part 84601 0 = true := by decide +kernel
theorem at84601p1 : part 84601 1 = true := by decide +kernel
theorem at84601p2 : part 84601 2 = true := by decide +kernel
theorem at84601p3 : part 84601 3 = true := by decide +kernel
theorem tested84601 : Done 84601 84602 := one (join at84601p0 at84601p1 at84601p2 at84601p3)
theorem at84602 : batch kept 84602 2 = true := by decide +kernel
theorem tested84602 : Done 84602 84604 := lane at84602
theorem at84604p0 : part 84604 0 = true := by decide +kernel
theorem at84604p1 : part 84604 1 = true := by decide +kernel
theorem at84604p2 : part 84604 2 = true := by decide +kernel
theorem at84604p3 : part 84604 3 = true := by decide +kernel
theorem tested84604 : Done 84604 84605 := one (join at84604p0 at84604p1 at84604p2 at84604p3)
theorem at84605 : batch kept 84605 3 = true := by decide +kernel
theorem tested84605 : Done 84605 84608 := lane at84605
theorem at84608 : job kept 84608 = true := by decide +kernel
theorem tested84608 : Done 84608 84609 := one at84608
theorem at84609 : job kept 84609 = true := by decide +kernel
theorem tested84609 : Done 84609 84610 := one at84609
theorem at84610 : job kept 84610 = true := by decide +kernel
theorem tested84610 : Done 84610 84611 := one at84610
theorem at84611 : batch kept 84611 4 = true := by decide +kernel
theorem tested84611 : Done 84611 84615 := lane at84611
theorem at84615 : job kept 84615 = true := by decide +kernel
theorem tested84615 : Done 84615 84616 := one at84615
theorem at84616 : job kept 84616 = true := by decide +kernel
theorem tested84616 : Done 84616 84617 := one at84616
theorem at84617 : batch kept 84617 2 = true := by decide +kernel
theorem tested84617 : Done 84617 84619 := lane at84617
theorem at84619 : batch kept 84619 3 = true := by decide +kernel
theorem tested84619 : Done 84619 84622 := lane at84619
theorem at84622 : batch kept 84622 2 = true := by decide +kernel
theorem tested84622 : Done 84622 84624 := lane at84622
theorem at84624 : job kept 84624 = true := by decide +kernel
theorem tested84624 : Done 84624 84625 := one at84624
theorem at84625p0 : part 84625 0 = true := by decide +kernel
theorem at84625p1 : part 84625 1 = true := by decide +kernel
theorem at84625p2 : part 84625 2 = true := by decide +kernel
theorem at84625p3 : part 84625 3 = true := by decide +kernel
theorem tested84625 : Done 84625 84626 := one (join at84625p0 at84625p1 at84625p2 at84625p3)
theorem at84626 : batch kept 84626 3 = true := by decide +kernel
theorem tested84626 : Done 84626 84629 := lane at84626
theorem at84629 : batch kept 84629 2 = true := by decide +kernel
theorem tested84629 : Done 84629 84631 := lane at84629
theorem at84631 : batch kept 84631 2 = true := by decide +kernel
theorem tested84631 : Done 84631 84633 := lane at84631
theorem at84633 : job kept 84633 = true := by decide +kernel
theorem tested84633 : Done 84633 84634 := one at84633
theorem at84634 : batch kept 84634 2 = true := by decide +kernel
theorem tested84634 : Done 84634 84636 := lane at84634
theorem at84636 : job kept 84636 = true := by decide +kernel
theorem tested84636 : Done 84636 84637 := one at84636
theorem at84637 : batch kept 84637 3 = true := by decide +kernel
theorem tested84637 : Done 84637 84640 := lane at84637
theorem at84640 : job kept 84640 = true := by decide +kernel
theorem tested84640 : Done 84640 84641 := one at84640
theorem at84641 : batch kept 84641 3 = true := by decide +kernel
theorem tested84641 : Done 84641 84644 := lane at84641
theorem at84644 : batch kept 84644 2 = true := by decide +kernel
theorem tested84644 : Done 84644 84646 := lane at84644
theorem at84646 : job kept 84646 = true := by decide +kernel
theorem tested84646 : Done 84646 84647 := one at84646
theorem at84647 : batch kept 84647 2 = true := by decide +kernel
theorem tested84647 : Done 84647 84649 := lane at84647
theorem at84649 : job kept 84649 = true := by decide +kernel
theorem tested84649 : Done 84649 84650 := one at84649
theorem at84650 : batch kept 84650 2 = true := by decide +kernel
theorem tested84650 : Done 84650 84652 := lane at84650
theorem at84652 : job kept 84652 = true := by decide +kernel
theorem tested84652 : Done 84652 84653 := one at84652
theorem at84653 : batch kept 84653 3 = true := by decide +kernel
theorem tested84653 : Done 84653 84656 := lane at84653
theorem at84656 : batch kept 84656 2 = true := by decide +kernel
theorem tested84656 : Done 84656 84658 := lane at84656
theorem at84658 : batch kept 84658 2 = true := by decide +kernel
theorem tested84658 : Done 84658 84660 := lane at84658
theorem at84660 : job kept 84660 = true := by decide +kernel
theorem tested84660 : Done 84660 84661 := one at84660
theorem at84661 : batch kept 84661 3 = true := by decide +kernel
theorem tested84661 : Done 84661 84664 := lane at84661
theorem at84664p0 : part 84664 0 = true := by decide +kernel
theorem at84664p1 : part 84664 1 = true := by decide +kernel
theorem at84664p2 : part 84664 2 = true := by decide +kernel
theorem at84664p3 : part 84664 3 = true := by decide +kernel
theorem tested84664 : Done 84664 84665 := one (join at84664p0 at84664p1 at84664p2 at84664p3)
theorem at84665 : batch kept 84665 2 = true := by decide +kernel
theorem tested84665 : Done 84665 84667 := lane at84665
theorem at84667 : batch kept 84667 3 = true := by decide +kernel
theorem tested84667 : Done 84667 84670 := lane at84667
theorem at84670 : batch kept 84670 2 = true := by decide +kernel
theorem tested84670 : Done 84670 84672 := lane at84670
theorem at84672 : job kept 84672 = true := by decide +kernel
theorem tested84672 : Done 84672 84673 := one at84672
theorem at84673 : job kept 84673 = true := by decide +kernel
theorem tested84673 : Done 84673 84674 := one at84673
theorem at84674 : batch kept 84674 2 = true := by decide +kernel
theorem tested84674 : Done 84674 84676 := lane at84674
theorem at84676 : job kept 84676 = true := by decide +kernel
theorem tested84676 : Done 84676 84677 := one at84676
theorem at84677 : batch kept 84677 3 = true := by decide +kernel
theorem tested84677 : Done 84677 84680 := lane at84677
theorem at84680 : job kept 84680 = true := by decide +kernel
theorem tested84680 : Done 84680 84681 := one at84680
theorem at84681 : job kept 84681 = true := by decide +kernel
theorem tested84681 : Done 84681 84682 := one at84681
theorem at84682 : batch kept 84682 2 = true := by decide +kernel
theorem tested84682 : Done 84682 84684 := lane at84682
theorem at84684 : job kept 84684 = true := by decide +kernel
theorem tested84684 : Done 84684 84685 := one at84684
theorem at84685 : batch kept 84685 3 = true := by decide +kernel
theorem tested84685 : Done 84685 84688 := lane at84685
theorem at84688 : job kept 84688 = true := by decide +kernel
theorem tested84688 : Done 84688 84689 := one at84688
theorem at84689 : batch kept 84689 2 = true := by decide +kernel
theorem tested84689 : Done 84689 84691 := lane at84689
theorem at84691 : batch kept 84691 3 = true := by decide +kernel
theorem tested84691 : Done 84691 84694 := lane at84691
theorem at84694 : job kept 84694 = true := by decide +kernel
theorem tested84694 : Done 84694 84695 := one at84694
theorem at84695 : batch kept 84695 2 = true := by decide +kernel
theorem tested84695 : Done 84695 84697 := lane at84695
theorem at84697 : batch kept 84697 2 = true := by decide +kernel
theorem tested84697 : Done 84697 84699 := lane at84697
theorem at84699 : job kept 84699 = true := by decide +kernel
theorem tested84699 : Done 84699 84700 := one at84699
theorem at84700 : job kept 84700 = true := by decide +kernel
theorem tested84700 : Done 84700 84701 := one at84700
theorem at84701 : batch kept 84701 4 = true := by decide +kernel
theorem tested84701 : Done 84701 84705 := lane at84701
theorem at84705 : job kept 84705 = true := by decide +kernel
theorem tested84705 : Done 84705 84706 := one at84705
theorem at84706 : job kept 84706 = true := by decide +kernel
theorem tested84706 : Done 84706 84707 := one at84706
theorem at84707 : batch kept 84707 2 = true := by decide +kernel
theorem tested84707 : Done 84707 84709 := lane at84707
theorem at84709 : batch kept 84709 2 = true := by decide +kernel
theorem tested84709 : Done 84709 84711 := lane at84709
theorem at84711 : batch kept 84711 2 = true := by decide +kernel
theorem tested84711 : Done 84711 84713 := lane at84711
theorem at84713 : batch kept 84713 2 = true := by decide +kernel
theorem tested84713 : Done 84713 84715 := lane at84713
theorem at84715 : batch kept 84715 3 = true := by decide +kernel
theorem tested84715 : Done 84715 84718 := lane at84715
theorem at84718 : batch kept 84718 2 = true := by decide +kernel
theorem tested84718 : Done 84718 84720 := lane at84718
theorem at84720 : job kept 84720 = true := by decide +kernel
theorem tested84720 : Done 84720 84721 := one at84720
theorem at84721 : job kept 84721 = true := by decide +kernel
theorem tested84721 : Done 84721 84722 := one at84721
theorem at84722 : batch kept 84722 2 = true := by decide +kernel
theorem tested84722 : Done 84722 84724 := lane at84722
theorem at84724 : job kept 84724 = true := by decide +kernel
theorem tested84724 : Done 84724 84725 := one at84724
theorem at84725 : batch kept 84725 4 = true := by decide +kernel
theorem tested84725 : Done 84725 84729 := lane at84725
theorem at84729 : job kept 84729 = true := by decide +kernel
theorem tested84729 : Done 84729 84730 := one at84729
theorem at84730 : job kept 84730 = true := by decide +kernel
theorem tested84730 : Done 84730 84731 := one at84730
theorem at84731 : batch kept 84731 4 = true := by decide +kernel
theorem tested84731 : Done 84731 84735 := lane at84731
theorem at84735 : job kept 84735 = true := by decide +kernel
theorem tested84735 : Done 84735 84736 := one at84735
theorem at84736p0 : part 84736 0 = true := by decide +kernel
theorem at84736p1 : part 84736 1 = true := by decide +kernel
theorem at84736p2 : part 84736 2 = true := by decide +kernel
theorem at84736p3 : part 84736 3 = true := by decide +kernel
theorem tested84736 : Done 84736 84737 := one (join at84736p0 at84736p1 at84736p2 at84736p3)
theorem at84737 : batch kept 84737 3 = true := by decide +kernel
theorem tested84737 : Done 84737 84740 := lane at84737
theorem at84740 : batch kept 84740 2 = true := by decide +kernel
theorem tested84740 : Done 84740 84742 := lane at84740
theorem at84742 : batch kept 84742 2 = true := by decide +kernel
theorem tested84742 : Done 84742 84744 := lane at84742
theorem at84744 : job kept 84744 = true := by decide +kernel
theorem tested84744 : Done 84744 84745 := one at84744
theorem at84745 : job kept 84745 = true := by decide +kernel
theorem tested84745 : Done 84745 84746 := one at84745
theorem at84746 : batch kept 84746 2 = true := by decide +kernel
theorem tested84746 : Done 84746 84748 := lane at84746
theorem at84748 : job kept 84748 = true := by decide +kernel
theorem tested84748 : Done 84748 84749 := one at84748
theorem at84749 : batch kept 84749 2 = true := by decide +kernel
theorem tested84749 : Done 84749 84751 := lane at84749
theorem at84751 : batch kept 84751 2 = true := by decide +kernel
theorem tested84751 : Done 84751 84753 := lane at84751
theorem at84753 : job kept 84753 = true := by decide +kernel
theorem tested84753 : Done 84753 84754 := one at84753
theorem at84754 : batch kept 84754 2 = true := by decide +kernel
theorem tested84754 : Done 84754 84756 := lane at84754
theorem at84756 : job kept 84756 = true := by decide +kernel
theorem tested84756 : Done 84756 84757 := one at84756
theorem at84757 : batch kept 84757 3 = true := by decide +kernel
theorem tested84757 : Done 84757 84760 := lane at84757
theorem at84760 : job kept 84760 = true := by decide +kernel
theorem tested84760 : Done 84760 84761 := one at84760
theorem at84761 : batch kept 84761 3 = true := by decide +kernel
theorem tested84761 : Done 84761 84764 := lane at84761
theorem at84764 : batch kept 84764 2 = true := by decide +kernel
theorem tested84764 : Done 84764 84766 := lane at84764
theorem at84766 : batch kept 84766 2 = true := by decide +kernel
theorem tested84766 : Done 84766 84768 := lane at84766
theorem at84768 : job kept 84768 = true := by decide +kernel
theorem tested84768 : Done 84768 84769 := one at84768
theorem at84769p0 : part 84769 0 = true := by decide +kernel
theorem at84769p1 : part 84769 1 = true := by decide +kernel
theorem at84769p2 : part 84769 2 = true := by decide +kernel
theorem at84769p3 : part 84769 3 = true := by decide +kernel
theorem tested84769 : Done 84769 84770 := one (join at84769p0 at84769p1 at84769p2 at84769p3)
theorem at84770 : batch kept 84770 2 = true := by decide +kernel
theorem tested84770 : Done 84770 84772 := lane at84770
theorem at84772 : job kept 84772 = true := by decide +kernel
theorem tested84772 : Done 84772 84773 := one at84772
theorem at84773 : batch kept 84773 3 = true := by decide +kernel
theorem tested84773 : Done 84773 84776 := lane at84773
theorem at84776 : batch kept 84776 2 = true := by decide +kernel
theorem tested84776 : Done 84776 84778 := lane at84776
theorem at84778 : batch kept 84778 2 = true := by decide +kernel
theorem tested84778 : Done 84778 84780 := lane at84778
theorem at84780 : batch kept 84780 3 = true := by decide +kernel
theorem tested84780 : Done 84780 84783 := lane at84780
theorem at84783 : job kept 84783 = true := by decide +kernel
theorem tested84783 : Done 84783 84784 := one at84783
theorem at84784 : job kept 84784 = true := by decide +kernel
theorem tested84784 : Done 84784 84785 := one at84784
theorem at84785 : job kept 84785 = true := by decide +kernel
theorem tested84785 : Done 84785 84786 := one at84785
theorem at84786 : job kept 84786 = true := by decide +kernel
theorem tested84786 : Done 84786 84787 := one at84786
theorem at84787 : batch kept 84787 3 = true := by decide +kernel
theorem tested84787 : Done 84787 84790 := lane at84787
theorem at84790 : job kept 84790 = true := by decide +kernel
theorem tested84790 : Done 84790 84791 := one at84790
theorem at84791 : batch kept 84791 2 = true := by decide +kernel
theorem tested84791 : Done 84791 84793 := lane at84791
theorem at84793 : job kept 84793 = true := by decide +kernel
theorem tested84793 : Done 84793 84794 := one at84793
theorem at84794 : batch kept 84794 2 = true := by decide +kernel
theorem tested84794 : Done 84794 84796 := lane at84794
theorem at84796 : job kept 84796 = true := by decide +kernel
theorem tested84796 : Done 84796 84797 := one at84796
theorem at84797 : batch kept 84797 3 = true := by decide +kernel
theorem tested84797 : Done 84797 84800 := lane at84797
theorem at84800 : job kept 84800 = true := by decide +kernel
theorem tested84800 : Done 84800 84801 := one at84800
theorem at84801 : job kept 84801 = true := by decide +kernel
theorem tested84801 : Done 84801 84802 := one at84801
theorem at84802 : batch kept 84802 2 = true := by decide +kernel
theorem tested84802 : Done 84802 84804 := lane at84802
theorem at84804 : job kept 84804 = true := by decide +kernel
theorem tested84804 : Done 84804 84805 := one at84804
theorem at84805 : batch kept 84805 3 = true := by decide +kernel
theorem tested84805 : Done 84805 84808 := lane at84805
theorem at84808 : batch kept 84808 2 = true := by decide +kernel
theorem tested84808 : Done 84808 84810 := lane at84808
theorem at84810 : job kept 84810 = true := by decide +kernel
theorem tested84810 : Done 84810 84811 := one at84810
theorem at84811 : batch kept 84811 2 = true := by decide +kernel
theorem tested84811 : Done 84811 84813 := lane at84811
theorem at84813 : job kept 84813 = true := by decide +kernel
theorem tested84813 : Done 84813 84814 := one at84813
theorem at84814 : job kept 84814 = true := by decide +kernel
theorem tested84814 : Done 84814 84815 := one at84814
theorem at84815 : batch kept 84815 2 = true := by decide +kernel
theorem tested84815 : Done 84815 84817 := lane at84815
theorem at84817 : job kept 84817 = true := by decide +kernel
theorem tested84817 : Done 84817 84818 := one at84817
theorem at84818 : batch kept 84818 2 = true := by decide +kernel
theorem tested84818 : Done 84818 84820 := lane at84818
theorem at84820 : job kept 84820 = true := by decide +kernel
theorem tested84820 : Done 84820 84821 := one at84820
theorem at84821 : batch kept 84821 4 = true := by decide +kernel
theorem tested84821 : Done 84821 84825 := lane at84821
theorem at84825 : job kept 84825 = true := by decide +kernel
theorem tested84825 : Done 84825 84826 := one at84825
theorem at84826 : batch kept 84826 2 = true := by decide +kernel
theorem tested84826 : Done 84826 84828 := lane at84826
theorem at84828 : batch kept 84828 2 = true := by decide +kernel
theorem tested84828 : Done 84828 84830 := lane at84828
theorem at84830 : batch kept 84830 2 = true := by decide +kernel
theorem tested84830 : Done 84830 84832 := lane at84830
theorem at84832 : job kept 84832 = true := by decide +kernel
theorem tested84832 : Done 84832 84833 := one at84832
theorem at84833 : batch kept 84833 2 = true := by decide +kernel
theorem tested84833 : Done 84833 84835 := lane at84833
theorem at84835 : batch kept 84835 3 = true := by decide +kernel
theorem tested84835 : Done 84835 84838 := lane at84835
theorem at84838 : batch kept 84838 2 = true := by decide +kernel
theorem tested84838 : Done 84838 84840 := lane at84838
theorem at84840 : job kept 84840 = true := by decide +kernel
theorem tested84840 : Done 84840 84841 := one at84840
theorem at84841p0 : part 84841 0 = true := by decide +kernel
theorem at84841p1 : part 84841 1 = true := by decide +kernel
theorem at84841p2 : part 84841 2 = true := by decide +kernel
theorem at84841p3 : part 84841 3 = true := by decide +kernel
theorem tested84841 : Done 84841 84842 := one (join at84841p0 at84841p1 at84841p2 at84841p3)
theorem at84842 : batch kept 84842 2 = true := by decide +kernel
theorem tested84842 : Done 84842 84844 := lane at84842
theorem at84844 : job kept 84844 = true := by decide +kernel
theorem tested84844 : Done 84844 84845 := one at84844
theorem at84845 : batch kept 84845 3 = true := by decide +kernel
theorem tested84845 : Done 84845 84848 := lane at84845
theorem at84848 : job kept 84848 = true := by decide +kernel
theorem tested84848 : Done 84848 84849 := one at84848
theorem at84849 : job kept 84849 = true := by decide +kernel
theorem tested84849 : Done 84849 84850 := one at84849
theorem at84850 : batch kept 84850 2 = true := by decide +kernel
theorem tested84850 : Done 84850 84852 := lane at84850
theorem at84852 : batch kept 84852 3 = true := by decide +kernel
theorem tested84852 : Done 84852 84855 := lane at84852
theorem at84855 : job kept 84855 = true := by decide +kernel
theorem tested84855 : Done 84855 84856 := one at84855
theorem at84856p0 : part 84856 0 = true := by decide +kernel
theorem at84856p1 : part 84856 1 = true := by decide +kernel
theorem at84856p2 : part 84856 2 = true := by decide +kernel
theorem at84856p3 : part 84856 3 = true := by decide +kernel
theorem tested84856 : Done 84856 84857 := one (join at84856p0 at84856p1 at84856p2 at84856p3)
theorem at84857 : batch kept 84857 3 = true := by decide +kernel
theorem tested84857 : Done 84857 84860 := lane at84857
theorem at84860 : batch kept 84860 2 = true := by decide +kernel
theorem tested84860 : Done 84860 84862 := lane at84860
theorem at84862 : batch kept 84862 2 = true := by decide +kernel
theorem tested84862 : Done 84862 84864 := lane at84862
theorem at84864 : job kept 84864 = true := by decide +kernel
theorem tested84864 : Done 84864 84865 := one at84864
theorem at84865 : job kept 84865 = true := by decide +kernel
theorem tested84865 : Done 84865 84866 := one at84865
theorem at84866 : batch kept 84866 2 = true := by decide +kernel
theorem tested84866 : Done 84866 84868 := lane at84866
theorem at84868 : batch kept 84868 2 = true := by decide +kernel
theorem tested84868 : Done 84868 84870 := lane at84868
theorem at84870 : batch kept 84870 2 = true := by decide +kernel
theorem tested84870 : Done 84870 84872 := lane at84870
theorem at84872 : batch kept 84872 2 = true := by decide +kernel
theorem tested84872 : Done 84872 84874 := lane at84872
theorem at84874 : job kept 84874 = true := by decide +kernel
theorem tested84874 : Done 84874 84875 := one at84874
theorem at84875 : job kept 84875 = true := by decide +kernel
theorem tested84875 : Done 84875 84876 := one at84875
theorem at84876 : job kept 84876 = true := by decide +kernel
theorem tested84876 : Done 84876 84877 := one at84876
theorem at84877 : batch kept 84877 3 = true := by decide +kernel
theorem tested84877 : Done 84877 84880 := lane at84877
theorem at84880 : job kept 84880 = true := by decide +kernel
theorem tested84880 : Done 84880 84881 := one at84880
theorem at84881 : batch kept 84881 2 = true := by decide +kernel
theorem tested84881 : Done 84881 84883 := lane at84881
theorem at84883 : batch kept 84883 3 = true := by decide +kernel
theorem tested84883 : Done 84883 84886 := lane at84883
theorem at84886 : batch kept 84886 2 = true := by decide +kernel
theorem tested84886 : Done 84886 84888 := lane at84886
theorem at84888 : job kept 84888 = true := by decide +kernel
theorem tested84888 : Done 84888 84889 := one at84888
theorem at84889 : job kept 84889 = true := by decide +kernel
theorem tested84889 : Done 84889 84890 := one at84889
theorem at84890 : batch kept 84890 2 = true := by decide +kernel
theorem tested84890 : Done 84890 84892 := lane at84890
theorem at84892 : batch kept 84892 2 = true := by decide +kernel
theorem tested84892 : Done 84892 84894 := lane at84892
theorem at84894 : job kept 84894 = true := by decide +kernel
theorem tested84894 : Done 84894 84895 := one at84894
theorem at84895 : batch kept 84895 2 = true := by decide +kernel
theorem tested84895 : Done 84895 84897 := lane at84895
theorem at84897 : job kept 84897 = true := by decide +kernel
theorem tested84897 : Done 84897 84898 := one at84897
theorem at84898 : batch kept 84898 2 = true := by decide +kernel
theorem tested84898 : Done 84898 84900 := lane at84898
theorem at84900 : batch kept 84900 2 = true := by decide +kernel
theorem tested84900 : Done 84900 84902 := lane at84900
theorem at84902 : batch kept 84902 2 = true := by decide +kernel
theorem tested84902 : Done 84902 84904 := lane at84902
theorem at84904p0 : part 84904 0 = true := by decide +kernel
theorem at84904p1 : part 84904 1 = true := by decide +kernel
theorem at84904p2 : part 84904 2 = true := by decide +kernel
theorem at84904p3 : part 84904 3 = true := by decide +kernel
theorem tested84904 : Done 84904 84905 := one (join at84904p0 at84904p1 at84904p2 at84904p3)
theorem at84905 : batch kept 84905 2 = true := by decide +kernel
theorem tested84905 : Done 84905 84907 := lane at84905
theorem at84907 : batch kept 84907 3 = true := by decide +kernel
theorem tested84907 : Done 84907 84910 := lane at84907
theorem at84910 : batch kept 84910 2 = true := by decide +kernel
theorem tested84910 : Done 84910 84912 := lane at84910
theorem at84912 : job kept 84912 = true := by decide +kernel
theorem tested84912 : Done 84912 84913 := one at84912
theorem at84913 : job kept 84913 = true := by decide +kernel
theorem tested84913 : Done 84913 84914 := one at84913
theorem at84914 : batch kept 84914 2 = true := by decide +kernel
theorem tested84914 : Done 84914 84916 := lane at84914
theorem at84916p0 : part 84916 0 = true := by decide +kernel
theorem at84916p1 : part 84916 1 = true := by decide +kernel
theorem at84916p2 : part 84916 2 = true := by decide +kernel
theorem at84916p3 : part 84916 3 = true := by decide +kernel
theorem tested84916 : Done 84916 84917 := one (join at84916p0 at84916p1 at84916p2 at84916p3)
theorem at84917 : batch kept 84917 2 = true := by decide +kernel
theorem tested84917 : Done 84917 84919 := lane at84917
theorem at84919 : batch kept 84919 2 = true := by decide +kernel
theorem tested84919 : Done 84919 84921 := lane at84919
theorem at84921 : job kept 84921 = true := by decide +kernel
theorem tested84921 : Done 84921 84922 := one at84921
theorem at84922 : batch kept 84922 2 = true := by decide +kernel
theorem tested84922 : Done 84922 84924 := lane at84922
theorem at84924 : job kept 84924 = true := by decide +kernel
theorem tested84924 : Done 84924 84925 := one at84924
theorem at84925 : batch kept 84925 3 = true := by decide +kernel
theorem tested84925 : Done 84925 84928 := lane at84925
theorem at84928 : batch kept 84928 2 = true := by decide +kernel
theorem tested84928 : Done 84928 84930 := lane at84928
theorem at84930 : job kept 84930 = true := by decide +kernel
theorem tested84930 : Done 84930 84931 := one at84930
theorem at84931 : batch kept 84931 3 = true := by decide +kernel
theorem tested84931 : Done 84931 84934 := lane at84931
theorem at84934 : batch kept 84934 2 = true := by decide +kernel
theorem tested84934 : Done 84934 84936 := lane at84934
theorem at84936 : job kept 84936 = true := by decide +kernel
theorem tested84936 : Done 84936 84937 := one at84936
theorem at84937 : job kept 84937 = true := by decide +kernel
theorem tested84937 : Done 84937 84938 := one at84937
theorem at84938 : batch kept 84938 2 = true := by decide +kernel
theorem tested84938 : Done 84938 84940 := lane at84938
theorem at84940 : job kept 84940 = true := by decide +kernel
theorem tested84940 : Done 84940 84941 := one at84940
theorem at84941 : batch kept 84941 4 = true := by decide +kernel
theorem tested84941 : Done 84941 84945 := lane at84941
theorem at84945 : job kept 84945 = true := by decide +kernel
theorem tested84945 : Done 84945 84946 := one at84945
theorem at84946 : job kept 84946 = true := by decide +kernel
theorem tested84946 : Done 84946 84947 := one at84946

theorem page84467 : Done 84467 84947 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested84467 tested84469) (pair tested84471 tested84472)) (pair (pair tested84474 tested84476) (pair tested84478 tested84480))) (pair (pair (pair tested84481 tested84482) (pair tested84484 tested84485)) (pair (pair tested84489 tested84490) (pair tested84492 tested84495)))) (pair (pair (pair (pair tested84496 tested84497) (pair tested84499 tested84501)) (pair (pair tested84504 tested84505) (pair tested84506 tested84508))) (pair (pair (pair tested84510 tested84512) (pair tested84514 tested84516)) (pair (pair tested84517 tested84520) (pair tested84521 (pair tested84524 tested84526)))))) (pair (pair (pair (pair (pair tested84527 tested84529) (pair tested84530 tested84532)) (pair (pair tested84534 tested84535) (pair tested84538 tested84540))) (pair (pair (pair tested84541 tested84544) (pair tested84545 tested84547)) (pair (pair tested84550 tested84552) (pair tested84553 (pair tested84554 tested84556))))) (pair (pair (pair (pair tested84557 tested84560) (pair tested84561 tested84562)) (pair (pair tested84564 tested84565) (pair tested84568 tested84569))) (pair (pair (pair tested84571 tested84574) (pair tested84576 tested84577)) (pair (pair tested84579 tested84580) (pair tested84581 (pair tested84585 tested84586))))))) (pair (pair (pair (pair (pair (pair tested84588 tested84589) (pair tested84591 tested84593)) (pair (pair tested84595 tested84598) (pair tested84601 tested84602))) (pair (pair (pair tested84604 tested84605) (pair tested84608 tested84609)) (pair (pair tested84610 tested84611) (pair tested84615 (pair tested84616 tested84617))))) (pair (pair (pair (pair tested84619 tested84622) (pair tested84624 tested84625)) (pair (pair tested84626 tested84629) (pair tested84631 tested84633))) (pair (pair (pair tested84634 tested84636) (pair tested84637 tested84640)) (pair (pair tested84641 tested84644) (pair tested84646 (pair tested84647 tested84649)))))) (pair (pair (pair (pair (pair tested84650 tested84652) (pair tested84653 tested84656)) (pair (pair tested84658 tested84660) (pair tested84661 tested84664))) (pair (pair (pair tested84665 tested84667) (pair tested84670 tested84672)) (pair (pair tested84673 tested84674) (pair tested84676 (pair tested84677 tested84680))))) (pair (pair (pair (pair tested84681 tested84682) (pair tested84684 tested84685)) (pair (pair tested84688 tested84689) (pair tested84691 tested84694))) (pair (pair (pair tested84695 tested84697) (pair tested84699 tested84700)) (pair (pair tested84701 tested84705) (pair tested84706 (pair tested84707 tested84709)))))))) (pair (pair (pair (pair (pair (pair (pair tested84711 tested84713) (pair tested84715 tested84718)) (pair (pair tested84720 tested84721) (pair tested84722 tested84724))) (pair (pair (pair tested84725 tested84729) (pair tested84730 tested84731)) (pair (pair tested84735 tested84736) (pair tested84737 (pair tested84740 tested84742))))) (pair (pair (pair (pair tested84744 tested84745) (pair tested84746 tested84748)) (pair (pair tested84749 tested84751) (pair tested84753 tested84754))) (pair (pair (pair tested84756 tested84757) (pair tested84760 tested84761)) (pair (pair tested84764 tested84766) (pair tested84768 (pair tested84769 tested84770)))))) (pair (pair (pair (pair (pair tested84772 tested84773) (pair tested84776 tested84778)) (pair (pair tested84780 tested84783) (pair tested84784 tested84785))) (pair (pair (pair tested84786 tested84787) (pair tested84790 tested84791)) (pair (pair tested84793 tested84794) (pair tested84796 (pair tested84797 tested84800))))) (pair (pair (pair (pair tested84801 tested84802) (pair tested84804 tested84805)) (pair (pair tested84808 tested84810) (pair tested84811 tested84813))) (pair (pair (pair tested84814 tested84815) (pair tested84817 tested84818)) (pair (pair tested84820 tested84821) (pair tested84825 (pair tested84826 tested84828))))))) (pair (pair (pair (pair (pair (pair tested84830 tested84832) (pair tested84833 tested84835)) (pair (pair tested84838 tested84840) (pair tested84841 tested84842))) (pair (pair (pair tested84844 tested84845) (pair tested84848 tested84849)) (pair (pair tested84850 tested84852) (pair tested84855 (pair tested84856 tested84857))))) (pair (pair (pair (pair tested84860 tested84862) (pair tested84864 tested84865)) (pair (pair tested84866 tested84868) (pair tested84870 tested84872))) (pair (pair (pair tested84874 tested84875) (pair tested84876 tested84877)) (pair (pair tested84880 tested84881) (pair tested84883 (pair tested84886 tested84888)))))) (pair (pair (pair (pair (pair tested84889 tested84890) (pair tested84892 tested84894)) (pair (pair tested84895 tested84897) (pair tested84898 tested84900))) (pair (pair (pair tested84902 tested84904) (pair tested84905 tested84907)) (pair (pair tested84910 tested84912) (pair tested84913 (pair tested84914 tested84916))))) (pair (pair (pair (pair tested84917 tested84919) (pair tested84921 tested84922)) (pair (pair tested84924 tested84925) (pair tested84928 tested84930))) (pair (pair (pair tested84931 tested84934) (pair tested84936 tested84937)) (pair (pair tested84938 tested84940) (pair tested84941 (pair tested84945 tested84946)))))))))

end A366724.Junco
#print axioms A366724.Junco.page84467
