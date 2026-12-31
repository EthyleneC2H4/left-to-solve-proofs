import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at51577p0 : part 51577 0 = true := by decide +kernel
theorem at51577p1 : part 51577 1 = true := by decide +kernel
theorem at51577p2 : part 51577 2 = true := by decide +kernel
theorem at51577p3 : part 51577 3 = true := by decide +kernel
theorem tested51577 : Done 51577 51578 := one (join at51577p0 at51577p1 at51577p2 at51577p3)
theorem at51578 : batch kept 51578 2 = true := by decide +kernel
theorem tested51578 : Done 51578 51580 := lane at51578
theorem at51580 : job kept 51580 = true := by decide +kernel
theorem tested51580 : Done 51580 51581 := one at51580
theorem at51581 : batch kept 51581 2 = true := by decide +kernel
theorem tested51581 : Done 51581 51583 := lane at51581
theorem at51583 : job kept 51583 = true := by decide +kernel
theorem tested51583 : Done 51583 51584 := one at51583
theorem at51584 : job kept 51584 = true := by decide +kernel
theorem tested51584 : Done 51584 51585 := one at51584
theorem at51585p0 : part 51585 0 = true := by decide +kernel
theorem at51585p1 : part 51585 1 = true := by decide +kernel
theorem at51585p2 : part 51585 2 = true := by decide +kernel
theorem at51585p3 : part 51585 3 = true := by decide +kernel
theorem tested51585 : Done 51585 51586 := one (join at51585p0 at51585p1 at51585p2 at51585p3)
theorem at51586 : job kept 51586 = true := by decide +kernel
theorem tested51586 : Done 51586 51587 := one at51586
theorem at51587 : batch kept 51587 2 = true := by decide +kernel
theorem tested51587 : Done 51587 51589 := lane at51587
theorem at51589 : job kept 51589 = true := by decide +kernel
theorem tested51589 : Done 51589 51590 := one at51589
theorem at51590 : batch kept 51590 2 = true := by decide +kernel
theorem tested51590 : Done 51590 51592 := lane at51590
theorem at51592p0 : part 51592 0 = true := by decide +kernel
theorem at51592p1 : part 51592 1 = true := by decide +kernel
theorem at51592p2 : part 51592 2 = true := by decide +kernel
theorem at51592p3 : part 51592 3 = true := by decide +kernel
theorem tested51592 : Done 51592 51593 := one (join at51592p0 at51592p1 at51592p2 at51592p3)
theorem at51593 : job kept 51593 = true := by decide +kernel
theorem tested51593 : Done 51593 51594 := one at51593
theorem at51594 : job kept 51594 = true := by decide +kernel
theorem tested51594 : Done 51594 51595 := one at51594
theorem at51595 : job kept 51595 = true := by decide +kernel
theorem tested51595 : Done 51595 51596 := one at51595
theorem at51596 : batch kept 51596 2 = true := by decide +kernel
theorem tested51596 : Done 51596 51598 := lane at51596
theorem at51598 : job kept 51598 = true := by decide +kernel
theorem tested51598 : Done 51598 51599 := one at51598
theorem at51599 : job kept 51599 = true := by decide +kernel
theorem tested51599 : Done 51599 51600 := one at51599
theorem at51600 : job kept 51600 = true := by decide +kernel
theorem tested51600 : Done 51600 51601 := one at51600
theorem at51601p0 : part 51601 0 = true := by decide +kernel
theorem at51601p1 : part 51601 1 = true := by decide +kernel
theorem at51601p2 : part 51601 2 = true := by decide +kernel
theorem at51601p3 : part 51601 3 = true := by decide +kernel
theorem tested51601 : Done 51601 51602 := one (join at51601p0 at51601p1 at51601p2 at51601p3)
theorem at51602 : batch kept 51602 2 = true := by decide +kernel
theorem tested51602 : Done 51602 51604 := lane at51602
theorem at51604p0 : part 51604 0 = true := by decide +kernel
theorem at51604p1 : part 51604 1 = true := by decide +kernel
theorem at51604p2 : part 51604 2 = true := by decide +kernel
theorem at51604p3 : part 51604 3 = true := by decide +kernel
theorem tested51604 : Done 51604 51605 := one (join at51604p0 at51604p1 at51604p2 at51604p3)
theorem at51605 : job kept 51605 = true := by decide +kernel
theorem tested51605 : Done 51605 51606 := one at51605
theorem at51606 : job kept 51606 = true := by decide +kernel
theorem tested51606 : Done 51606 51607 := one at51606
theorem at51607 : batch kept 51607 2 = true := by decide +kernel
theorem tested51607 : Done 51607 51609 := lane at51607
theorem at51609 : job kept 51609 = true := by decide +kernel
theorem tested51609 : Done 51609 51610 := one at51609
theorem at51610p0 : part 51610 0 = true := by decide +kernel
theorem at51610p1 : part 51610 1 = true := by decide +kernel
theorem at51610p2 : part 51610 2 = true := by decide +kernel
theorem at51610p3 : part 51610 3 = true := by decide +kernel
theorem tested51610 : Done 51610 51611 := one (join at51610p0 at51610p1 at51610p2 at51610p3)
theorem at51611 : job kept 51611 = true := by decide +kernel
theorem tested51611 : Done 51611 51612 := one at51611
theorem at51612 : job kept 51612 = true := by decide +kernel
theorem tested51612 : Done 51612 51613 := one at51612
theorem at51613 : job kept 51613 = true := by decide +kernel
theorem tested51613 : Done 51613 51614 := one at51613
theorem at51614 : batch kept 51614 2 = true := by decide +kernel
theorem tested51614 : Done 51614 51616 := lane at51614
theorem at51616p0 : part 51616 0 = true := by decide +kernel
theorem at51616p1 : part 51616 1 = true := by decide +kernel
theorem at51616p2 : part 51616 2 = true := by decide +kernel
theorem at51616p3 : part 51616 3 = true := by decide +kernel
theorem tested51616 : Done 51616 51617 := one (join at51616p0 at51616p1 at51616p2 at51616p3)
theorem at51617 : batch kept 51617 2 = true := by decide +kernel
theorem tested51617 : Done 51617 51619 := lane at51617
theorem at51619 : job kept 51619 = true := by decide +kernel
theorem tested51619 : Done 51619 51620 := one at51619
theorem at51620 : job kept 51620 = true := by decide +kernel
theorem tested51620 : Done 51620 51621 := one at51620
theorem at51621 : job kept 51621 = true := by decide +kernel
theorem tested51621 : Done 51621 51622 := one at51621
theorem at51622 : batch kept 51622 2 = true := by decide +kernel
theorem tested51622 : Done 51622 51624 := lane at51622
theorem at51624p0 : part 51624 0 = true := by decide +kernel
theorem at51624p1 : part 51624 1 = true := by decide +kernel
theorem at51624p2 : part 51624 2 = true := by decide +kernel
theorem at51624p3 : part 51624 3 = true := by decide +kernel
theorem tested51624 : Done 51624 51625 := one (join at51624p0 at51624p1 at51624p2 at51624p3)
theorem at51625p0 : part 51625 0 = true := by decide +kernel
theorem at51625p1 : part 51625 1 = true := by decide +kernel
theorem at51625p2 : part 51625 2 = true := by decide +kernel
theorem at51625p3 : part 51625 3 = true := by decide +kernel
theorem tested51625 : Done 51625 51626 := one (join at51625p0 at51625p1 at51625p2 at51625p3)
theorem at51626 : batch kept 51626 2 = true := by decide +kernel
theorem tested51626 : Done 51626 51628 := lane at51626
theorem at51628 : job kept 51628 = true := by decide +kernel
theorem tested51628 : Done 51628 51629 := one at51628
theorem at51629 : job kept 51629 = true := by decide +kernel
theorem tested51629 : Done 51629 51630 := one at51629
theorem at51630 : job kept 51630 = true := by decide +kernel
theorem tested51630 : Done 51630 51631 := one at51630
theorem at51631 : job kept 51631 = true := by decide +kernel
theorem tested51631 : Done 51631 51632 := one at51631
theorem at51632 : job kept 51632 = true := by decide +kernel
theorem tested51632 : Done 51632 51633 := one at51632
theorem at51633 : job kept 51633 = true := by decide +kernel
theorem tested51633 : Done 51633 51634 := one at51633
theorem at51634p0 : part 51634 0 = true := by decide +kernel
theorem at51634p1 : part 51634 1 = true := by decide +kernel
theorem at51634p2 : part 51634 2 = true := by decide +kernel
theorem at51634p3 : part 51634 3 = true := by decide +kernel
theorem tested51634 : Done 51634 51635 := one (join at51634p0 at51634p1 at51634p2 at51634p3)
theorem at51635 : job kept 51635 = true := by decide +kernel
theorem tested51635 : Done 51635 51636 := one at51635
theorem at51636 : job kept 51636 = true := by decide +kernel
theorem tested51636 : Done 51636 51637 := one at51636
theorem at51637 : batch kept 51637 2 = true := by decide +kernel
theorem tested51637 : Done 51637 51639 := lane at51637
theorem at51639 : job kept 51639 = true := by decide +kernel
theorem tested51639 : Done 51639 51640 := one at51639
theorem at51640p0 : part 51640 0 = true := by decide +kernel
theorem at51640p1 : part 51640 1 = true := by decide +kernel
theorem at51640p2 : part 51640 2 = true := by decide +kernel
theorem at51640p3 : part 51640 3 = true := by decide +kernel
theorem tested51640 : Done 51640 51641 := one (join at51640p0 at51640p1 at51640p2 at51640p3)
theorem at51641 : job kept 51641 = true := by decide +kernel
theorem tested51641 : Done 51641 51642 := one at51641
theorem at51642 : batch kept 51642 2 = true := by decide +kernel
theorem tested51642 : Done 51642 51644 := lane at51642
theorem at51644 : job kept 51644 = true := by decide +kernel
theorem tested51644 : Done 51644 51645 := one at51644
theorem at51645 : job kept 51645 = true := by decide +kernel
theorem tested51645 : Done 51645 51646 := one at51645
theorem at51646 : job kept 51646 = true := by decide +kernel
theorem tested51646 : Done 51646 51647 := one at51646
theorem at51647 : job kept 51647 = true := by decide +kernel
theorem tested51647 : Done 51647 51648 := one at51647
theorem at51648 : job kept 51648 = true := by decide +kernel
theorem tested51648 : Done 51648 51649 := one at51648
theorem at51649p0 : part 51649 0 = true := by decide +kernel
theorem at51649p1 : part 51649 1 = true := by decide +kernel
theorem at51649p2 : part 51649 2 = true := by decide +kernel
theorem at51649p3 : part 51649 3 = true := by decide +kernel
theorem tested51649 : Done 51649 51650 := one (join at51649p0 at51649p1 at51649p2 at51649p3)
theorem at51650 : batch kept 51650 2 = true := by decide +kernel
theorem tested51650 : Done 51650 51652 := lane at51650
theorem at51652p0 : part 51652 0 = true := by decide +kernel
theorem at51652p1 : part 51652 1 = true := by decide +kernel
theorem at51652p2 : part 51652 2 = true := by decide +kernel
theorem at51652p3 : part 51652 3 = true := by decide +kernel
theorem tested51652 : Done 51652 51653 := one (join at51652p0 at51652p1 at51652p2 at51652p3)
theorem at51653 : job kept 51653 = true := by decide +kernel
theorem tested51653 : Done 51653 51654 := one at51653
theorem at51654 : job kept 51654 = true := by decide +kernel
theorem tested51654 : Done 51654 51655 := one at51654
theorem at51655 : job kept 51655 = true := by decide +kernel
theorem tested51655 : Done 51655 51656 := one at51655
theorem at51656 : job kept 51656 = true := by decide +kernel
theorem tested51656 : Done 51656 51657 := one at51656
theorem at51657 : job kept 51657 = true := by decide +kernel
theorem tested51657 : Done 51657 51658 := one at51657
theorem at51658 : job kept 51658 = true := by decide +kernel
theorem tested51658 : Done 51658 51659 := one at51658
theorem at51659 : job kept 51659 = true := by decide +kernel
theorem tested51659 : Done 51659 51660 := one at51659
theorem at51660 : job kept 51660 = true := by decide +kernel
theorem tested51660 : Done 51660 51661 := one at51660
theorem at51661 : job kept 51661 = true := by decide +kernel
theorem tested51661 : Done 51661 51662 := one at51661
theorem at51662 : batch kept 51662 2 = true := by decide +kernel
theorem tested51662 : Done 51662 51664 := lane at51662
theorem at51664p0 : part 51664 0 = true := by decide +kernel
theorem at51664p1 : part 51664 1 = true := by decide +kernel
theorem at51664p2 : part 51664 2 = true := by decide +kernel
theorem at51664p3 : part 51664 3 = true := by decide +kernel
theorem tested51664 : Done 51664 51665 := one (join at51664p0 at51664p1 at51664p2 at51664p3)
theorem at51665 : job kept 51665 = true := by decide +kernel
theorem tested51665 : Done 51665 51666 := one at51665
theorem at51666 : job kept 51666 = true := by decide +kernel
theorem tested51666 : Done 51666 51667 := one at51666
theorem at51667 : batch kept 51667 2 = true := by decide +kernel
theorem tested51667 : Done 51667 51669 := lane at51667
theorem at51669 : job kept 51669 = true := by decide +kernel
theorem tested51669 : Done 51669 51670 := one at51669
theorem at51670 : job kept 51670 = true := by decide +kernel
theorem tested51670 : Done 51670 51671 := one at51670
theorem at51671 : batch kept 51671 2 = true := by decide +kernel
theorem tested51671 : Done 51671 51673 := lane at51671
theorem at51673p0 : part 51673 0 = true := by decide +kernel
theorem at51673p1 : part 51673 1 = true := by decide +kernel
theorem at51673p2 : part 51673 2 = true := by decide +kernel
theorem at51673p3 : part 51673 3 = true := by decide +kernel
theorem tested51673 : Done 51673 51674 := one (join at51673p0 at51673p1 at51673p2 at51673p3)
theorem at51674 : job kept 51674 = true := by decide +kernel
theorem tested51674 : Done 51674 51675 := one at51674
theorem at51675 : job kept 51675 = true := by decide +kernel
theorem tested51675 : Done 51675 51676 := one at51675
theorem at51676p0 : part 51676 0 = true := by decide +kernel
theorem at51676p1 : part 51676 1 = true := by decide +kernel
theorem at51676p2 : part 51676 2 = true := by decide +kernel
theorem at51676p3 : part 51676 3 = true := by decide +kernel
theorem tested51676 : Done 51676 51677 := one (join at51676p0 at51676p1 at51676p2 at51676p3)
theorem at51677 : batch kept 51677 2 = true := by decide +kernel
theorem tested51677 : Done 51677 51679 := lane at51677
theorem at51679 : job kept 51679 = true := by decide +kernel
theorem tested51679 : Done 51679 51680 := one at51679
theorem at51680 : job kept 51680 = true := by decide +kernel
theorem tested51680 : Done 51680 51681 := one at51680
theorem at51681 : job kept 51681 = true := by decide +kernel
theorem tested51681 : Done 51681 51682 := one at51681
theorem at51682 : job kept 51682 = true := by decide +kernel
theorem tested51682 : Done 51682 51683 := one at51682
theorem at51683 : job kept 51683 = true := by decide +kernel
theorem tested51683 : Done 51683 51684 := one at51683
theorem at51684p0 : part 51684 0 = true := by decide +kernel
theorem at51684p1 : part 51684 1 = true := by decide +kernel
theorem at51684p2 : part 51684 2 = true := by decide +kernel
theorem at51684p3 : part 51684 3 = true := by decide +kernel
theorem tested51684 : Done 51684 51685 := one (join at51684p0 at51684p1 at51684p2 at51684p3)
theorem at51685 : batch kept 51685 2 = true := by decide +kernel
theorem tested51685 : Done 51685 51687 := lane at51685
theorem at51687 : job kept 51687 = true := by decide +kernel
theorem tested51687 : Done 51687 51688 := one at51687
theorem at51688 : job kept 51688 = true := by decide +kernel
theorem tested51688 : Done 51688 51689 := one at51688
theorem at51689 : job kept 51689 = true := by decide +kernel
theorem tested51689 : Done 51689 51690 := one at51689
theorem at51690 : job kept 51690 = true := by decide +kernel
theorem tested51690 : Done 51690 51691 := one at51690
theorem at51691 : job kept 51691 = true := by decide +kernel
theorem tested51691 : Done 51691 51692 := one at51691
theorem at51692 : batch kept 51692 2 = true := by decide +kernel
theorem tested51692 : Done 51692 51694 := lane at51692
theorem at51694p0 : part 51694 0 = true := by decide +kernel
theorem at51694p1 : part 51694 1 = true := by decide +kernel
theorem at51694p2 : part 51694 2 = true := by decide +kernel
theorem at51694p3 : part 51694 3 = true := by decide +kernel
theorem tested51694 : Done 51694 51695 := one (join at51694p0 at51694p1 at51694p2 at51694p3)
theorem at51695 : job kept 51695 = true := by decide +kernel
theorem tested51695 : Done 51695 51696 := one at51695
theorem at51696p0 : part 51696 0 = true := by decide +kernel
theorem at51696p1 : part 51696 1 = true := by decide +kernel
theorem at51696p2 : part 51696 2 = true := by decide +kernel
theorem at51696p3 : part 51696 3 = true := by decide +kernel
theorem tested51696 : Done 51696 51697 := one (join at51696p0 at51696p1 at51696p2 at51696p3)
theorem at51697p0 : part 51697 0 = true := by decide +kernel
theorem at51697p1 : part 51697 1 = true := by decide +kernel
theorem at51697p2 : part 51697 2 = true := by decide +kernel
theorem at51697p3 : part 51697 3 = true := by decide +kernel
theorem tested51697 : Done 51697 51698 := one (join at51697p0 at51697p1 at51697p2 at51697p3)
theorem at51698 : batch kept 51698 2 = true := by decide +kernel
theorem tested51698 : Done 51698 51700 := lane at51698
theorem at51700p0 : part 51700 0 = true := by decide +kernel
theorem at51700p1 : part 51700 1 = true := by decide +kernel
theorem at51700p2 : part 51700 2 = true := by decide +kernel
theorem at51700p3 : part 51700 3 = true := by decide +kernel
theorem tested51700 : Done 51700 51701 := one (join at51700p0 at51700p1 at51700p2 at51700p3)
theorem at51701 : batch kept 51701 2 = true := by decide +kernel
theorem tested51701 : Done 51701 51703 := lane at51701
theorem at51703 : job kept 51703 = true := by decide +kernel
theorem tested51703 : Done 51703 51704 := one at51703
theorem at51704 : job kept 51704 = true := by decide +kernel
theorem tested51704 : Done 51704 51705 := one at51704
theorem at51705 : job kept 51705 = true := by decide +kernel
theorem tested51705 : Done 51705 51706 := one at51705
theorem at51706 : job kept 51706 = true := by decide +kernel
theorem tested51706 : Done 51706 51707 := one at51706
theorem at51707 : job kept 51707 = true := by decide +kernel
theorem tested51707 : Done 51707 51708 := one at51707
theorem at51708 : job kept 51708 = true := by decide +kernel
theorem tested51708 : Done 51708 51709 := one at51708
theorem at51709 : job kept 51709 = true := by decide +kernel
theorem tested51709 : Done 51709 51710 := one at51709
theorem at51710 : job kept 51710 = true := by decide +kernel
theorem tested51710 : Done 51710 51711 := one at51710
theorem at51711 : job kept 51711 = true := by decide +kernel
theorem tested51711 : Done 51711 51712 := one at51711
theorem at51712 : job kept 51712 = true := by decide +kernel
theorem tested51712 : Done 51712 51713 := one at51712
theorem at51713 : job kept 51713 = true := by decide +kernel
theorem tested51713 : Done 51713 51714 := one at51713
theorem at51714 : job kept 51714 = true := by decide +kernel
theorem tested51714 : Done 51714 51715 := one at51714
theorem at51715 : job kept 51715 = true := by decide +kernel
theorem tested51715 : Done 51715 51716 := one at51715
theorem at51716 : batch kept 51716 2 = true := by decide +kernel
theorem tested51716 : Done 51716 51718 := lane at51716
theorem at51718 : job kept 51718 = true := by decide +kernel
theorem tested51718 : Done 51718 51719 := one at51718
theorem at51719 : job kept 51719 = true := by decide +kernel
theorem tested51719 : Done 51719 51720 := one at51719
theorem at51720 : job kept 51720 = true := by decide +kernel
theorem tested51720 : Done 51720 51721 := one at51720
theorem at51721p0 : part 51721 0 = true := by decide +kernel
theorem at51721p1 : part 51721 1 = true := by decide +kernel
theorem at51721p2 : part 51721 2 = true := by decide +kernel
theorem at51721p3 : part 51721 3 = true := by decide +kernel
theorem tested51721 : Done 51721 51722 := one (join at51721p0 at51721p1 at51721p2 at51721p3)
theorem at51722 : batch kept 51722 2 = true := by decide +kernel
theorem tested51722 : Done 51722 51724 := lane at51722
theorem at51724p0 : part 51724 0 = true := by decide +kernel
theorem at51724p1 : part 51724 1 = true := by decide +kernel
theorem at51724p2 : part 51724 2 = true := by decide +kernel
theorem at51724p3 : part 51724 3 = true := by decide +kernel
theorem tested51724 : Done 51724 51725 := one (join at51724p0 at51724p1 at51724p2 at51724p3)
theorem at51725 : job kept 51725 = true := by decide +kernel
theorem tested51725 : Done 51725 51726 := one at51725
theorem at51726 : job kept 51726 = true := by decide +kernel
theorem tested51726 : Done 51726 51727 := one at51726
theorem at51727 : batch kept 51727 2 = true := by decide +kernel
theorem tested51727 : Done 51727 51729 := lane at51727
theorem at51729p0 : part 51729 0 = true := by decide +kernel
theorem at51729p1 : part 51729 1 = true := by decide +kernel
theorem at51729p2 : part 51729 2 = true := by decide +kernel
theorem at51729p3 : part 51729 3 = true := by decide +kernel
theorem tested51729 : Done 51729 51730 := one (join at51729p0 at51729p1 at51729p2 at51729p3)
theorem at51730 : job kept 51730 = true := by decide +kernel
theorem tested51730 : Done 51730 51731 := one at51730
theorem at51731 : job kept 51731 = true := by decide +kernel
theorem tested51731 : Done 51731 51732 := one at51731
theorem at51732 : job kept 51732 = true := by decide +kernel
theorem tested51732 : Done 51732 51733 := one at51732
theorem at51733 : batch kept 51733 2 = true := by decide +kernel
theorem tested51733 : Done 51733 51735 := lane at51733
theorem at51735 : job kept 51735 = true := by decide +kernel
theorem tested51735 : Done 51735 51736 := one at51735
theorem at51736p0 : part 51736 0 = true := by decide +kernel
theorem at51736p1 : part 51736 1 = true := by decide +kernel
theorem at51736p2 : part 51736 2 = true := by decide +kernel
theorem at51736p3 : part 51736 3 = true := by decide +kernel
theorem tested51736 : Done 51736 51737 := one (join at51736p0 at51736p1 at51736p2 at51736p3)
theorem at51737 : job kept 51737 = true := by decide +kernel
theorem tested51737 : Done 51737 51738 := one at51737
theorem at51738 : job kept 51738 = true := by decide +kernel
theorem tested51738 : Done 51738 51739 := one at51738
theorem at51739 : job kept 51739 = true := by decide +kernel
theorem tested51739 : Done 51739 51740 := one at51739
theorem at51740 : batch kept 51740 2 = true := by decide +kernel
theorem tested51740 : Done 51740 51742 := lane at51740
theorem at51742 : job kept 51742 = true := by decide +kernel
theorem tested51742 : Done 51742 51743 := one at51742
theorem at51743 : job kept 51743 = true := by decide +kernel
theorem tested51743 : Done 51743 51744 := one at51743
theorem at51744 : job kept 51744 = true := by decide +kernel
theorem tested51744 : Done 51744 51745 := one at51744
theorem at51745p0 : part 51745 0 = true := by decide +kernel
theorem at51745p1 : part 51745 1 = true := by decide +kernel
theorem at51745p2 : part 51745 2 = true := by decide +kernel
theorem at51745p3 : part 51745 3 = true := by decide +kernel
theorem tested51745 : Done 51745 51746 := one (join at51745p0 at51745p1 at51745p2 at51745p3)
theorem at51746 : batch kept 51746 2 = true := by decide +kernel
theorem tested51746 : Done 51746 51748 := lane at51746
theorem at51748 : job kept 51748 = true := by decide +kernel
theorem tested51748 : Done 51748 51749 := one at51748
theorem at51749 : job kept 51749 = true := by decide +kernel
theorem tested51749 : Done 51749 51750 := one at51749
theorem at51750 : job kept 51750 = true := by decide +kernel
theorem tested51750 : Done 51750 51751 := one at51750
theorem at51751 : job kept 51751 = true := by decide +kernel
theorem tested51751 : Done 51751 51752 := one at51751
theorem at51752 : job kept 51752 = true := by decide +kernel
theorem tested51752 : Done 51752 51753 := one at51752
theorem at51753 : job kept 51753 = true := by decide +kernel
theorem tested51753 : Done 51753 51754 := one at51753
theorem at51754 : job kept 51754 = true := by decide +kernel
theorem tested51754 : Done 51754 51755 := one at51754
theorem at51755 : job kept 51755 = true := by decide +kernel
theorem tested51755 : Done 51755 51756 := one at51755
theorem at51756 : job kept 51756 = true := by decide +kernel
theorem tested51756 : Done 51756 51757 := one at51756
theorem at51757 : batch kept 51757 2 = true := by decide +kernel
theorem tested51757 : Done 51757 51759 := lane at51757
theorem at51759 : job kept 51759 = true := by decide +kernel
theorem tested51759 : Done 51759 51760 := one at51759
theorem at51760p0 : part 51760 0 = true := by decide +kernel
theorem at51760p1 : part 51760 1 = true := by decide +kernel
theorem at51760p2 : part 51760 2 = true := by decide +kernel
theorem at51760p3 : part 51760 3 = true := by decide +kernel
theorem tested51760 : Done 51760 51761 := one (join at51760p0 at51760p1 at51760p2 at51760p3)
theorem at51761 : job kept 51761 = true := by decide +kernel
theorem tested51761 : Done 51761 51762 := one at51761
theorem at51762 : batch kept 51762 2 = true := by decide +kernel
theorem tested51762 : Done 51762 51764 := lane at51762
theorem at51764 : job kept 51764 = true := by decide +kernel
theorem tested51764 : Done 51764 51765 := one at51764
theorem at51765 : job kept 51765 = true := by decide +kernel
theorem tested51765 : Done 51765 51766 := one at51765
theorem at51766p0 : part 51766 0 = true := by decide +kernel
theorem at51766p1 : part 51766 1 = true := by decide +kernel
theorem at51766p2 : part 51766 2 = true := by decide +kernel
theorem at51766p3 : part 51766 3 = true := by decide +kernel
theorem tested51766 : Done 51766 51767 := one (join at51766p0 at51766p1 at51766p2 at51766p3)
theorem at51767 : batch kept 51767 2 = true := by decide +kernel
theorem tested51767 : Done 51767 51769 := lane at51767
theorem at51769p0 : part 51769 0 = true := by decide +kernel
theorem at51769p1 : part 51769 1 = true := by decide +kernel
theorem at51769p2 : part 51769 2 = true := by decide +kernel
theorem at51769p3 : part 51769 3 = true := by decide +kernel
theorem tested51769 : Done 51769 51770 := one (join at51769p0 at51769p1 at51769p2 at51769p3)
theorem at51770 : batch kept 51770 2 = true := by decide +kernel
theorem tested51770 : Done 51770 51772 := lane at51770
theorem at51772 : job kept 51772 = true := by decide +kernel
theorem tested51772 : Done 51772 51773 := one at51772
theorem at51773 : job kept 51773 = true := by decide +kernel
theorem tested51773 : Done 51773 51774 := one at51773
theorem at51774 : job kept 51774 = true := by decide +kernel
theorem tested51774 : Done 51774 51775 := one at51774
theorem at51775 : job kept 51775 = true := by decide +kernel
theorem tested51775 : Done 51775 51776 := one at51775
theorem at51776 : job kept 51776 = true := by decide +kernel
theorem tested51776 : Done 51776 51777 := one at51776
theorem at51777 : job kept 51777 = true := by decide +kernel
theorem tested51777 : Done 51777 51778 := one at51777
theorem at51778 : job kept 51778 = true := by decide +kernel
theorem tested51778 : Done 51778 51779 := one at51778
theorem at51779 : job kept 51779 = true := by decide +kernel
theorem tested51779 : Done 51779 51780 := one at51779
theorem at51780 : job kept 51780 = true := by decide +kernel
theorem tested51780 : Done 51780 51781 := one at51780
theorem at51781 : job kept 51781 = true := by decide +kernel
theorem tested51781 : Done 51781 51782 := one at51781
theorem at51782 : batch kept 51782 2 = true := by decide +kernel
theorem tested51782 : Done 51782 51784 := lane at51782
theorem at51784p0 : part 51784 0 = true := by decide +kernel
theorem at51784p1 : part 51784 1 = true := by decide +kernel
theorem at51784p2 : part 51784 2 = true := by decide +kernel
theorem at51784p3 : part 51784 3 = true := by decide +kernel
theorem tested51784 : Done 51784 51785 := one (join at51784p0 at51784p1 at51784p2 at51784p3)
theorem at51785 : job kept 51785 = true := by decide +kernel
theorem tested51785 : Done 51785 51786 := one at51785
theorem at51786 : job kept 51786 = true := by decide +kernel
theorem tested51786 : Done 51786 51787 := one at51786
theorem at51787 : job kept 51787 = true := by decide +kernel
theorem tested51787 : Done 51787 51788 := one at51787
theorem at51788 : batch kept 51788 2 = true := by decide +kernel
theorem tested51788 : Done 51788 51790 := lane at51788
theorem at51790 : job kept 51790 = true := by decide +kernel
theorem tested51790 : Done 51790 51791 := one at51790
theorem at51791 : job kept 51791 = true := by decide +kernel
theorem tested51791 : Done 51791 51792 := one at51791
theorem at51792 : job kept 51792 = true := by decide +kernel
theorem tested51792 : Done 51792 51793 := one at51792
theorem at51793 : job kept 51793 = true := by decide +kernel
theorem tested51793 : Done 51793 51794 := one at51793
theorem at51794 : job kept 51794 = true := by decide +kernel
theorem tested51794 : Done 51794 51795 := one at51794
theorem at51795 : job kept 51795 = true := by decide +kernel
theorem tested51795 : Done 51795 51796 := one at51795
theorem at51796p0 : part 51796 0 = true := by decide +kernel
theorem at51796p1 : part 51796 1 = true := by decide +kernel
theorem at51796p2 : part 51796 2 = true := by decide +kernel
theorem at51796p3 : part 51796 3 = true := by decide +kernel
theorem tested51796 : Done 51796 51797 := one (join at51796p0 at51796p1 at51796p2 at51796p3)
theorem at51797 : batch kept 51797 2 = true := by decide +kernel
theorem tested51797 : Done 51797 51799 := lane at51797
theorem at51799 : job kept 51799 = true := by decide +kernel
theorem tested51799 : Done 51799 51800 := one at51799
theorem at51800 : job kept 51800 = true := by decide +kernel
theorem tested51800 : Done 51800 51801 := one at51800
theorem at51801p0 : part 51801 0 = true := by decide +kernel
theorem at51801p1 : part 51801 1 = true := by decide +kernel
theorem at51801p2 : part 51801 2 = true := by decide +kernel
theorem at51801p3 : part 51801 3 = true := by decide +kernel
theorem tested51801 : Done 51801 51802 := one (join at51801p0 at51801p1 at51801p2 at51801p3)
theorem at51802 : job kept 51802 = true := by decide +kernel
theorem tested51802 : Done 51802 51803 := one at51802

theorem page51577 : Done 51577 51803 :=
  (pair (pair (pair (pair (pair (pair (pair tested51577 tested51578) (pair tested51580 (pair tested51581 tested51583))) (pair (pair tested51584 (pair tested51585 tested51586)) (pair tested51587 (pair tested51589 tested51590)))) (pair (pair (pair tested51592 (pair tested51593 tested51594)) (pair tested51595 (pair tested51596 tested51598))) (pair (pair tested51599 (pair tested51600 tested51601)) (pair tested51602 (pair tested51604 tested51605))))) (pair (pair (pair (pair tested51606 (pair tested51607 tested51609)) (pair tested51610 (pair tested51611 tested51612))) (pair (pair tested51613 (pair tested51614 tested51616)) (pair tested51617 (pair tested51619 tested51620)))) (pair (pair (pair tested51621 (pair tested51622 tested51624)) (pair tested51625 (pair tested51626 tested51628))) (pair (pair tested51629 (pair tested51630 tested51631)) (pair tested51632 (pair tested51633 tested51634)))))) (pair (pair (pair (pair (pair tested51635 (pair tested51636 tested51637)) (pair tested51639 (pair tested51640 tested51641))) (pair (pair tested51642 (pair tested51644 tested51645)) (pair tested51646 (pair tested51647 tested51648)))) (pair (pair (pair tested51649 (pair tested51650 tested51652)) (pair tested51653 (pair tested51654 tested51655))) (pair (pair tested51656 (pair tested51657 tested51658)) (pair tested51659 (pair tested51660 tested51661))))) (pair (pair (pair (pair tested51662 (pair tested51664 tested51665)) (pair tested51666 (pair tested51667 tested51669))) (pair (pair tested51670 (pair tested51671 tested51673)) (pair tested51674 (pair tested51675 tested51676)))) (pair (pair (pair tested51677 (pair tested51679 tested51680)) (pair tested51681 (pair tested51682 tested51683))) (pair (pair tested51684 (pair tested51685 tested51687)) (pair tested51688 (pair tested51689 tested51690))))))) (pair (pair (pair (pair (pair (pair tested51691 (pair tested51692 tested51694)) (pair tested51695 (pair tested51696 tested51697))) (pair (pair tested51698 (pair tested51700 tested51701)) (pair tested51703 (pair tested51704 tested51705)))) (pair (pair (pair tested51706 (pair tested51707 tested51708)) (pair tested51709 (pair tested51710 tested51711))) (pair (pair tested51712 (pair tested51713 tested51714)) (pair tested51715 (pair tested51716 tested51718))))) (pair (pair (pair (pair tested51719 (pair tested51720 tested51721)) (pair tested51722 (pair tested51724 tested51725))) (pair (pair tested51726 (pair tested51727 tested51729)) (pair tested51730 (pair tested51731 tested51732)))) (pair (pair (pair tested51733 (pair tested51735 tested51736)) (pair tested51737 (pair tested51738 tested51739))) (pair (pair tested51740 (pair tested51742 tested51743)) (pair tested51744 (pair tested51745 tested51746)))))) (pair (pair (pair (pair (pair tested51748 (pair tested51749 tested51750)) (pair tested51751 (pair tested51752 tested51753))) (pair (pair tested51754 (pair tested51755 tested51756)) (pair tested51757 (pair tested51759 tested51760)))) (pair (pair (pair tested51761 (pair tested51762 tested51764)) (pair tested51765 (pair tested51766 tested51767))) (pair (pair tested51769 (pair tested51770 tested51772)) (pair tested51773 (pair tested51774 tested51775))))) (pair (pair (pair (pair tested51776 (pair tested51777 tested51778)) (pair tested51779 (pair tested51780 tested51781))) (pair (pair tested51782 (pair tested51784 tested51785)) (pair tested51786 (pair tested51787 tested51788)))) (pair (pair (pair tested51790 (pair tested51791 tested51792)) (pair tested51793 (pair tested51794 tested51795))) (pair (pair tested51796 (pair tested51797 tested51799)) (pair tested51800 (pair tested51801 tested51802))))))))

end A366724.Junco
#print axioms A366724.Junco.page51577
