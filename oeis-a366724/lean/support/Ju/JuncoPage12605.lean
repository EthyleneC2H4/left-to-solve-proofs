import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at12605 : job kept 12605 = true := by decide +kernel
theorem tested12605 : Done 12605 12606 := one at12605
theorem at12606p0 : part 12606 0 = true := by decide +kernel
theorem at12606p1 : part 12606 1 = true := by decide +kernel
theorem at12606p2 : part 12606 2 = true := by decide +kernel
theorem at12606p3 : part 12606 3 = true := by decide +kernel
theorem tested12606 : Done 12606 12607 := one (join at12606p0 at12606p1 at12606p2 at12606p3)
theorem at12607 : job kept 12607 = true := by decide +kernel
theorem tested12607 : Done 12607 12608 := one at12607
theorem at12608 : job kept 12608 = true := by decide +kernel
theorem tested12608 : Done 12608 12609 := one at12608
theorem at12609p0 : part 12609 0 = true := by decide +kernel
theorem at12609p1 : part 12609 1 = true := by decide +kernel
theorem at12609p2 : part 12609 2 = true := by decide +kernel
theorem at12609p3 : part 12609 3 = true := by decide +kernel
theorem tested12609 : Done 12609 12610 := one (join at12609p0 at12609p1 at12609p2 at12609p3)
theorem at12610 : job kept 12610 = true := by decide +kernel
theorem tested12610 : Done 12610 12611 := one at12610
theorem at12611 : job kept 12611 = true := by decide +kernel
theorem tested12611 : Done 12611 12612 := one at12611
theorem at12612 : job kept 12612 = true := by decide +kernel
theorem tested12612 : Done 12612 12613 := one at12612
theorem at12613 : job kept 12613 = true := by decide +kernel
theorem tested12613 : Done 12613 12614 := one at12613
theorem at12614 : job kept 12614 = true := by decide +kernel
theorem tested12614 : Done 12614 12615 := one at12614
theorem at12615 : job kept 12615 = true := by decide +kernel
theorem tested12615 : Done 12615 12616 := one at12615
theorem at12616p0 : part 12616 0 = true := by decide +kernel
theorem at12616p1 : part 12616 1 = true := by decide +kernel
theorem at12616p2 : part 12616 2 = true := by decide +kernel
theorem at12616p3 : part 12616 3 = true := by decide +kernel
theorem tested12616 : Done 12616 12617 := one (join at12616p0 at12616p1 at12616p2 at12616p3)
theorem at12617 : job kept 12617 = true := by decide +kernel
theorem tested12617 : Done 12617 12618 := one at12617
theorem at12618 : job kept 12618 = true := by decide +kernel
theorem tested12618 : Done 12618 12619 := one at12618
theorem at12619 : job kept 12619 = true := by decide +kernel
theorem tested12619 : Done 12619 12620 := one at12619
theorem at12620 : job kept 12620 = true := by decide +kernel
theorem tested12620 : Done 12620 12621 := one at12620
theorem at12621 : job kept 12621 = true := by decide +kernel
theorem tested12621 : Done 12621 12622 := one at12621
theorem at12622 : job kept 12622 = true := by decide +kernel
theorem tested12622 : Done 12622 12623 := one at12622
theorem at12623 : job kept 12623 = true := by decide +kernel
theorem tested12623 : Done 12623 12624 := one at12623
theorem at12624p0 : part 12624 0 = true := by decide +kernel
theorem at12624p1 : part 12624 1 = true := by decide +kernel
theorem at12624p2 : part 12624 2 = true := by decide +kernel
theorem at12624p3 : part 12624 3 = true := by decide +kernel
theorem tested12624 : Done 12624 12625 := one (join at12624p0 at12624p1 at12624p2 at12624p3)
theorem at12625p0 : part 12625 0 = true := by decide +kernel
theorem at12625p1 : part 12625 1 = true := by decide +kernel
theorem at12625p2 : part 12625 2 = true := by decide +kernel
theorem at12625p3 : part 12625 3 = true := by decide +kernel
theorem tested12625 : Done 12625 12626 := one (join at12625p0 at12625p1 at12625p2 at12625p3)
theorem at12626 : batch kept 12626 2 = true := by decide +kernel
theorem tested12626 : Done 12626 12628 := lane at12626
theorem at12628p0 : part 12628 0 = true := by decide +kernel
theorem at12628p1 : part 12628 1 = true := by decide +kernel
theorem at12628p2 : part 12628 2 = true := by decide +kernel
theorem at12628p3 : part 12628 3 = true := by decide +kernel
theorem tested12628 : Done 12628 12629 := one (join at12628p0 at12628p1 at12628p2 at12628p3)
theorem at12629 : job kept 12629 = true := by decide +kernel
theorem tested12629 : Done 12629 12630 := one at12629
theorem at12630 : job kept 12630 = true := by decide +kernel
theorem tested12630 : Done 12630 12631 := one at12630
theorem at12631 : job kept 12631 = true := by decide +kernel
theorem tested12631 : Done 12631 12632 := one at12631
theorem at12632 : job kept 12632 = true := by decide +kernel
theorem tested12632 : Done 12632 12633 := one at12632
theorem at12633 : job kept 12633 = true := by decide +kernel
theorem tested12633 : Done 12633 12634 := one at12633
theorem at12634p0 : part 12634 0 = true := by decide +kernel
theorem at12634p1 : part 12634 1 = true := by decide +kernel
theorem at12634p2 : part 12634 2 = true := by decide +kernel
theorem at12634p3 : part 12634 3 = true := by decide +kernel
theorem tested12634 : Done 12634 12635 := one (join at12634p0 at12634p1 at12634p2 at12634p3)
theorem at12635 : job kept 12635 = true := by decide +kernel
theorem tested12635 : Done 12635 12636 := one at12635
theorem at12636p0 : part 12636 0 = true := by decide +kernel
theorem at12636p1 : part 12636 1 = true := by decide +kernel
theorem at12636p2 : part 12636 2 = true := by decide +kernel
theorem at12636p3 : part 12636 3 = true := by decide +kernel
theorem tested12636 : Done 12636 12637 := one (join at12636p0 at12636p1 at12636p2 at12636p3)
theorem at12637 : job kept 12637 = true := by decide +kernel
theorem tested12637 : Done 12637 12638 := one at12637
theorem at12638 : batch kept 12638 2 = true := by decide +kernel
theorem tested12638 : Done 12638 12640 := lane at12638
theorem at12640p0 : part 12640 0 = true := by decide +kernel
theorem at12640p1 : part 12640 1 = true := by decide +kernel
theorem at12640p2 : part 12640 2 = true := by decide +kernel
theorem at12640p3 : part 12640 3 = true := by decide +kernel
theorem tested12640 : Done 12640 12641 := one (join at12640p0 at12640p1 at12640p2 at12640p3)
theorem at12641 : job kept 12641 = true := by decide +kernel
theorem tested12641 : Done 12641 12642 := one at12641
theorem at12642 : job kept 12642 = true := by decide +kernel
theorem tested12642 : Done 12642 12643 := one at12642
theorem at12643 : job kept 12643 = true := by decide +kernel
theorem tested12643 : Done 12643 12644 := one at12643
theorem at12644 : job kept 12644 = true := by decide +kernel
theorem tested12644 : Done 12644 12645 := one at12644
theorem at12645 : job kept 12645 = true := by decide +kernel
theorem tested12645 : Done 12645 12646 := one at12645
theorem at12646p0 : part 12646 0 = true := by decide +kernel
theorem at12646p1 : part 12646 1 = true := by decide +kernel
theorem at12646p2 : part 12646 2 = true := by decide +kernel
theorem at12646p3 : part 12646 3 = true := by decide +kernel
theorem tested12646 : Done 12646 12647 := one (join at12646p0 at12646p1 at12646p2 at12646p3)
theorem at12647 : job kept 12647 = true := by decide +kernel
theorem tested12647 : Done 12647 12648 := one at12647
theorem at12648 : job kept 12648 = true := by decide +kernel
theorem tested12648 : Done 12648 12649 := one at12648
theorem at12649p0 : part 12649 0 = true := by decide +kernel
theorem at12649p1 : part 12649 1 = true := by decide +kernel
theorem at12649p2 : part 12649 2 = true := by decide +kernel
theorem at12649p3 : part 12649 3 = true := by decide +kernel
theorem tested12649 : Done 12649 12650 := one (join at12649p0 at12649p1 at12649p2 at12649p3)
theorem at12650 : job kept 12650 = true := by decide +kernel
theorem tested12650 : Done 12650 12651 := one at12650
theorem at12651 : job kept 12651 = true := by decide +kernel
theorem tested12651 : Done 12651 12652 := one at12651
theorem at12652 : job kept 12652 = true := by decide +kernel
theorem tested12652 : Done 12652 12653 := one at12652
theorem at12653 : job kept 12653 = true := by decide +kernel
theorem tested12653 : Done 12653 12654 := one at12653
theorem at12654 : job kept 12654 = true := by decide +kernel
theorem tested12654 : Done 12654 12655 := one at12654
theorem at12655 : job kept 12655 = true := by decide +kernel
theorem tested12655 : Done 12655 12656 := one at12655
theorem at12656 : job kept 12656 = true := by decide +kernel
theorem tested12656 : Done 12656 12657 := one at12656
theorem at12657p0 : part 12657 0 = true := by decide +kernel
theorem at12657p1 : part 12657 1 = true := by decide +kernel
theorem at12657p2 : part 12657 2 = true := by decide +kernel
theorem at12657p3 : part 12657 3 = true := by decide +kernel
theorem tested12657 : Done 12657 12658 := one (join at12657p0 at12657p1 at12657p2 at12657p3)
theorem at12658 : job kept 12658 = true := by decide +kernel
theorem tested12658 : Done 12658 12659 := one at12658
theorem at12659 : job kept 12659 = true := by decide +kernel
theorem tested12659 : Done 12659 12660 := one at12659
theorem at12660p0 : part 12660 0 = true := by decide +kernel
theorem at12660p1 : part 12660 1 = true := by decide +kernel
theorem at12660p2 : part 12660 2 = true := by decide +kernel
theorem at12660p3 : part 12660 3 = true := by decide +kernel
theorem tested12660 : Done 12660 12661 := one (join at12660p0 at12660p1 at12660p2 at12660p3)
theorem at12661 : job kept 12661 = true := by decide +kernel
theorem tested12661 : Done 12661 12662 := one at12661
theorem at12662 : batch kept 12662 2 = true := by decide +kernel
theorem tested12662 : Done 12662 12664 := lane at12662
theorem at12664p0 : part 12664 0 = true := by decide +kernel
theorem at12664p1 : part 12664 1 = true := by decide +kernel
theorem at12664p2 : part 12664 2 = true := by decide +kernel
theorem at12664p3 : part 12664 3 = true := by decide +kernel
theorem tested12664 : Done 12664 12665 := one (join at12664p0 at12664p1 at12664p2 at12664p3)
theorem at12665 : job kept 12665 = true := by decide +kernel
theorem tested12665 : Done 12665 12666 := one at12665
theorem at12666 : job kept 12666 = true := by decide +kernel
theorem tested12666 : Done 12666 12667 := one at12666
theorem at12667 : batch kept 12667 2 = true := by decide +kernel
theorem tested12667 : Done 12667 12669 := lane at12667
theorem at12669 : job kept 12669 = true := by decide +kernel
theorem tested12669 : Done 12669 12670 := one at12669
theorem at12670 : job kept 12670 = true := by decide +kernel
theorem tested12670 : Done 12670 12671 := one at12670
theorem at12671 : job kept 12671 = true := by decide +kernel
theorem tested12671 : Done 12671 12672 := one at12671
theorem at12672 : job kept 12672 = true := by decide +kernel
theorem tested12672 : Done 12672 12673 := one at12672
theorem at12673p0 : part 12673 0 = true := by decide +kernel
theorem at12673p1 : part 12673 1 = true := by decide +kernel
theorem at12673p2 : part 12673 2 = true := by decide +kernel
theorem at12673p3 : part 12673 3 = true := by decide +kernel
theorem tested12673 : Done 12673 12674 := one (join at12673p0 at12673p1 at12673p2 at12673p3)
theorem at12674 : batch kept 12674 2 = true := by decide +kernel
theorem tested12674 : Done 12674 12676 := lane at12674
theorem at12676p0 : part 12676 0 = true := by decide +kernel
theorem at12676p1 : part 12676 1 = true := by decide +kernel
theorem at12676p2 : part 12676 2 = true := by decide +kernel
theorem at12676p3 : part 12676 3 = true := by decide +kernel
theorem tested12676 : Done 12676 12677 := one (join at12676p0 at12676p1 at12676p2 at12676p3)
theorem at12677 : job kept 12677 = true := by decide +kernel
theorem tested12677 : Done 12677 12678 := one at12677
theorem at12678 : job kept 12678 = true := by decide +kernel
theorem tested12678 : Done 12678 12679 := one at12678
theorem at12679 : job kept 12679 = true := by decide +kernel
theorem tested12679 : Done 12679 12680 := one at12679
theorem at12680 : job kept 12680 = true := by decide +kernel
theorem tested12680 : Done 12680 12681 := one at12680
theorem at12681p0 : part 12681 0 = true := by decide +kernel
theorem at12681p1 : part 12681 1 = true := by decide +kernel
theorem at12681p2 : part 12681 2 = true := by decide +kernel
theorem at12681p3 : part 12681 3 = true := by decide +kernel
theorem tested12681 : Done 12681 12682 := one (join at12681p0 at12681p1 at12681p2 at12681p3)
theorem at12682 : job kept 12682 = true := by decide +kernel
theorem tested12682 : Done 12682 12683 := one at12682
theorem at12683 : job kept 12683 = true := by decide +kernel
theorem tested12683 : Done 12683 12684 := one at12683
theorem at12684 : job kept 12684 = true := by decide +kernel
theorem tested12684 : Done 12684 12685 := one at12684
theorem at12685 : job kept 12685 = true := by decide +kernel
theorem tested12685 : Done 12685 12686 := one at12685
theorem at12686 : job kept 12686 = true := by decide +kernel
theorem tested12686 : Done 12686 12687 := one at12686
theorem at12687 : job kept 12687 = true := by decide +kernel
theorem tested12687 : Done 12687 12688 := one at12687
theorem at12688 : job kept 12688 = true := by decide +kernel
theorem tested12688 : Done 12688 12689 := one at12688
theorem at12689 : job kept 12689 = true := by decide +kernel
theorem tested12689 : Done 12689 12690 := one at12689
theorem at12690 : job kept 12690 = true := by decide +kernel
theorem tested12690 : Done 12690 12691 := one at12690
theorem at12691 : job kept 12691 = true := by decide +kernel
theorem tested12691 : Done 12691 12692 := one at12691
theorem at12692 : job kept 12692 = true := by decide +kernel
theorem tested12692 : Done 12692 12693 := one at12692
theorem at12693 : job kept 12693 = true := by decide +kernel
theorem tested12693 : Done 12693 12694 := one at12693
theorem at12694p0 : part 12694 0 = true := by decide +kernel
theorem at12694p1 : part 12694 1 = true := by decide +kernel
theorem at12694p2 : part 12694 2 = true := by decide +kernel
theorem at12694p3 : part 12694 3 = true := by decide +kernel
theorem tested12694 : Done 12694 12695 := one (join at12694p0 at12694p1 at12694p2 at12694p3)
theorem at12695 : job kept 12695 = true := by decide +kernel
theorem tested12695 : Done 12695 12696 := one at12695
theorem at12696p0 : part 12696 0 = true := by decide +kernel
theorem at12696p1 : part 12696 1 = true := by decide +kernel
theorem at12696p2 : part 12696 2 = true := by decide +kernel
theorem at12696p3 : part 12696 3 = true := by decide +kernel
theorem tested12696 : Done 12696 12697 := one (join at12696p0 at12696p1 at12696p2 at12696p3)
theorem at12697p0 : part 12697 0 = true := by decide +kernel
theorem at12697p1 : part 12697 1 = true := by decide +kernel
theorem at12697p2 : part 12697 2 = true := by decide +kernel
theorem at12697p3 : part 12697 3 = true := by decide +kernel
theorem tested12697 : Done 12697 12698 := one (join at12697p0 at12697p1 at12697p2 at12697p3)
theorem at12698 : job kept 12698 = true := by decide +kernel
theorem tested12698 : Done 12698 12699 := one at12698
theorem at12699 : job kept 12699 = true := by decide +kernel
theorem tested12699 : Done 12699 12700 := one at12699
theorem at12700p0 : part 12700 0 = true := by decide +kernel
theorem at12700p1 : part 12700 1 = true := by decide +kernel
theorem at12700p2 : part 12700 2 = true := by decide +kernel
theorem at12700p3 : part 12700 3 = true := by decide +kernel
theorem tested12700 : Done 12700 12701 := one (join at12700p0 at12700p1 at12700p2 at12700p3)
theorem at12701 : batch kept 12701 2 = true := by decide +kernel
theorem tested12701 : Done 12701 12703 := lane at12701
theorem at12703 : job kept 12703 = true := by decide +kernel
theorem tested12703 : Done 12703 12704 := one at12703
theorem at12704 : job kept 12704 = true := by decide +kernel
theorem tested12704 : Done 12704 12705 := one at12704
theorem at12705p0 : part 12705 0 = true := by decide +kernel
theorem at12705p1 : part 12705 1 = true := by decide +kernel
theorem at12705p2 : part 12705 2 = true := by decide +kernel
theorem at12705p3 : part 12705 3 = true := by decide +kernel
theorem tested12705 : Done 12705 12706 := one (join at12705p0 at12705p1 at12705p2 at12705p3)
theorem at12706p0 : part 12706 0 = true := by decide +kernel
theorem at12706p1 : part 12706 1 = true := by decide +kernel
theorem at12706p2 : part 12706 2 = true := by decide +kernel
theorem at12706p3 : part 12706 3 = true := by decide +kernel
theorem tested12706 : Done 12706 12707 := one (join at12706p0 at12706p1 at12706p2 at12706p3)
theorem at12707 : job kept 12707 = true := by decide +kernel
theorem tested12707 : Done 12707 12708 := one at12707
theorem at12708 : job kept 12708 = true := by decide +kernel
theorem tested12708 : Done 12708 12709 := one at12708
theorem at12709 : job kept 12709 = true := by decide +kernel
theorem tested12709 : Done 12709 12710 := one at12709
theorem at12710 : job kept 12710 = true := by decide +kernel
theorem tested12710 : Done 12710 12711 := one at12710
theorem at12711 : job kept 12711 = true := by decide +kernel
theorem tested12711 : Done 12711 12712 := one at12711
theorem at12712 : job kept 12712 = true := by decide +kernel
theorem tested12712 : Done 12712 12713 := one at12712
theorem at12713 : job kept 12713 = true := by decide +kernel
theorem tested12713 : Done 12713 12714 := one at12713
theorem at12714p0 : part 12714 0 = true := by decide +kernel
theorem at12714p1 : part 12714 1 = true := by decide +kernel
theorem at12714p2 : part 12714 2 = true := by decide +kernel
theorem at12714p3 : part 12714 3 = true := by decide +kernel
theorem tested12714 : Done 12714 12715 := one (join at12714p0 at12714p1 at12714p2 at12714p3)
theorem at12715 : job kept 12715 = true := by decide +kernel
theorem tested12715 : Done 12715 12716 := one at12715
theorem at12716 : batch kept 12716 2 = true := by decide +kernel
theorem tested12716 : Done 12716 12718 := lane at12716
theorem at12718 : job kept 12718 = true := by decide +kernel
theorem tested12718 : Done 12718 12719 := one at12718
theorem at12719 : job kept 12719 = true := by decide +kernel
theorem tested12719 : Done 12719 12720 := one at12719
theorem at12720p0 : part 12720 0 = true := by decide +kernel
theorem at12720p1 : part 12720 1 = true := by decide +kernel
theorem at12720p2 : part 12720 2 = true := by decide +kernel
theorem at12720p3 : part 12720 3 = true := by decide +kernel
theorem tested12720 : Done 12720 12721 := one (join at12720p0 at12720p1 at12720p2 at12720p3)
theorem at12721p0 : part 12721 0 = true := by decide +kernel
theorem at12721p1 : part 12721 1 = true := by decide +kernel
theorem at12721p2 : part 12721 2 = true := by decide +kernel
theorem at12721p3 : part 12721 3 = true := by decide +kernel
theorem tested12721 : Done 12721 12722 := one (join at12721p0 at12721p1 at12721p2 at12721p3)
theorem at12722 : batch kept 12722 2 = true := by decide +kernel
theorem tested12722 : Done 12722 12724 := lane at12722
theorem at12724p0 : part 12724 0 = true := by decide +kernel
theorem at12724p1 : part 12724 1 = true := by decide +kernel
theorem at12724p2 : part 12724 2 = true := by decide +kernel
theorem at12724p3 : part 12724 3 = true := by decide +kernel
theorem tested12724 : Done 12724 12725 := one (join at12724p0 at12724p1 at12724p2 at12724p3)
theorem at12725 : job kept 12725 = true := by decide +kernel
theorem tested12725 : Done 12725 12726 := one at12725
theorem at12726 : job kept 12726 = true := by decide +kernel
theorem tested12726 : Done 12726 12727 := one at12726
theorem at12727 : job kept 12727 = true := by decide +kernel
theorem tested12727 : Done 12727 12728 := one at12727
theorem at12728 : job kept 12728 = true := by decide +kernel
theorem tested12728 : Done 12728 12729 := one at12728
theorem at12729p0 : part 12729 0 = true := by decide +kernel
theorem at12729p1 : part 12729 1 = true := by decide +kernel
theorem at12729p2 : part 12729 2 = true := by decide +kernel
theorem at12729p3 : part 12729 3 = true := by decide +kernel
theorem tested12729 : Done 12729 12730 := one (join at12729p0 at12729p1 at12729p2 at12729p3)
theorem at12730 : job kept 12730 = true := by decide +kernel
theorem tested12730 : Done 12730 12731 := one at12730
theorem at12731 : job kept 12731 = true := by decide +kernel
theorem tested12731 : Done 12731 12732 := one at12731
theorem at12732 : job kept 12732 = true := by decide +kernel
theorem tested12732 : Done 12732 12733 := one at12732
theorem at12733 : job kept 12733 = true := by decide +kernel
theorem tested12733 : Done 12733 12734 := one at12733
theorem at12734 : job kept 12734 = true := by decide +kernel
theorem tested12734 : Done 12734 12735 := one at12734
theorem at12735 : job kept 12735 = true := by decide +kernel
theorem tested12735 : Done 12735 12736 := one at12735
theorem at12736p0 : part 12736 0 = true := by decide +kernel
theorem at12736p1 : part 12736 1 = true := by decide +kernel
theorem at12736p2 : part 12736 2 = true := by decide +kernel
theorem at12736p3 : part 12736 3 = true := by decide +kernel
theorem tested12736 : Done 12736 12737 := one (join at12736p0 at12736p1 at12736p2 at12736p3)
theorem at12737 : job kept 12737 = true := by decide +kernel
theorem tested12737 : Done 12737 12738 := one at12737
theorem at12738 : job kept 12738 = true := by decide +kernel
theorem tested12738 : Done 12738 12739 := one at12738
theorem at12739 : job kept 12739 = true := by decide +kernel
theorem tested12739 : Done 12739 12740 := one at12739
theorem at12740 : job kept 12740 = true := by decide +kernel
theorem tested12740 : Done 12740 12741 := one at12740
theorem at12741 : job kept 12741 = true := by decide +kernel
theorem tested12741 : Done 12741 12742 := one at12741
theorem at12742 : job kept 12742 = true := by decide +kernel
theorem tested12742 : Done 12742 12743 := one at12742
theorem at12743 : job kept 12743 = true := by decide +kernel
theorem tested12743 : Done 12743 12744 := one at12743
theorem at12744 : job kept 12744 = true := by decide +kernel
theorem tested12744 : Done 12744 12745 := one at12744
theorem at12745p0 : part 12745 0 = true := by decide +kernel
theorem at12745p1 : part 12745 1 = true := by decide +kernel
theorem at12745p2 : part 12745 2 = true := by decide +kernel
theorem at12745p3 : part 12745 3 = true := by decide +kernel
theorem tested12745 : Done 12745 12746 := one (join at12745p0 at12745p1 at12745p2 at12745p3)
theorem at12746 : job kept 12746 = true := by decide +kernel
theorem tested12746 : Done 12746 12747 := one at12746
theorem at12747 : job kept 12747 = true := by decide +kernel
theorem tested12747 : Done 12747 12748 := one at12747
theorem at12748p0 : part 12748 0 = true := by decide +kernel
theorem at12748p1 : part 12748 1 = true := by decide +kernel
theorem at12748p2 : part 12748 2 = true := by decide +kernel
theorem at12748p3 : part 12748 3 = true := by decide +kernel
theorem tested12748 : Done 12748 12749 := one (join at12748p0 at12748p1 at12748p2 at12748p3)
theorem at12749 : job kept 12749 = true := by decide +kernel
theorem tested12749 : Done 12749 12750 := one at12749
theorem at12750 : job kept 12750 = true := by decide +kernel
theorem tested12750 : Done 12750 12751 := one at12750
theorem at12751 : job kept 12751 = true := by decide +kernel
theorem tested12751 : Done 12751 12752 := one at12751
theorem at12752 : job kept 12752 = true := by decide +kernel
theorem tested12752 : Done 12752 12753 := one at12752
theorem at12753p0 : part 12753 0 = true := by decide +kernel
theorem at12753p1 : part 12753 1 = true := by decide +kernel
theorem at12753p2 : part 12753 2 = true := by decide +kernel
theorem at12753p3 : part 12753 3 = true := by decide +kernel
theorem tested12753 : Done 12753 12754 := one (join at12753p0 at12753p1 at12753p2 at12753p3)
theorem at12754p0 : part 12754 0 = true := by decide +kernel
theorem at12754p1 : part 12754 1 = true := by decide +kernel
theorem at12754p2 : part 12754 2 = true := by decide +kernel
theorem at12754p3 : part 12754 3 = true := by decide +kernel
theorem tested12754 : Done 12754 12755 := one (join at12754p0 at12754p1 at12754p2 at12754p3)
theorem at12755 : job kept 12755 = true := by decide +kernel
theorem tested12755 : Done 12755 12756 := one at12755
theorem at12756p0 : part 12756 0 = true := by decide +kernel
theorem at12756p1 : part 12756 1 = true := by decide +kernel
theorem at12756p2 : part 12756 2 = true := by decide +kernel
theorem at12756p3 : part 12756 3 = true := by decide +kernel
theorem tested12756 : Done 12756 12757 := one (join at12756p0 at12756p1 at12756p2 at12756p3)
theorem at12757 : batch kept 12757 2 = true := by decide +kernel
theorem tested12757 : Done 12757 12759 := lane at12757
theorem at12759 : job kept 12759 = true := by decide +kernel
theorem tested12759 : Done 12759 12760 := one at12759
theorem at12760p0 : part 12760 0 = true := by decide +kernel
theorem at12760p1 : part 12760 1 = true := by decide +kernel
theorem at12760p2 : part 12760 2 = true := by decide +kernel
theorem at12760p3 : part 12760 3 = true := by decide +kernel
theorem tested12760 : Done 12760 12761 := one (join at12760p0 at12760p1 at12760p2 at12760p3)
theorem at12761 : job kept 12761 = true := by decide +kernel
theorem tested12761 : Done 12761 12762 := one at12761
theorem at12762 : job kept 12762 = true := by decide +kernel
theorem tested12762 : Done 12762 12763 := one at12762
theorem at12763 : job kept 12763 = true := by decide +kernel
theorem tested12763 : Done 12763 12764 := one at12763
theorem at12764 : job kept 12764 = true := by decide +kernel
theorem tested12764 : Done 12764 12765 := one at12764
theorem at12765 : job kept 12765 = true := by decide +kernel
theorem tested12765 : Done 12765 12766 := one at12765
theorem at12766p0 : part 12766 0 = true := by decide +kernel
theorem at12766p1 : part 12766 1 = true := by decide +kernel
theorem at12766p2 : part 12766 2 = true := by decide +kernel
theorem at12766p3 : part 12766 3 = true := by decide +kernel
theorem tested12766 : Done 12766 12767 := one (join at12766p0 at12766p1 at12766p2 at12766p3)
theorem at12767 : job kept 12767 = true := by decide +kernel
theorem tested12767 : Done 12767 12768 := one at12767
theorem at12768 : job kept 12768 = true := by decide +kernel
theorem tested12768 : Done 12768 12769 := one at12768
theorem at12769p0 : part 12769 0 = true := by decide +kernel
theorem at12769p1 : part 12769 1 = true := by decide +kernel
theorem at12769p2 : part 12769 2 = true := by decide +kernel
theorem at12769p3 : part 12769 3 = true := by decide +kernel
theorem tested12769 : Done 12769 12770 := one (join at12769p0 at12769p1 at12769p2 at12769p3)
theorem at12770 : job kept 12770 = true := by decide +kernel
theorem tested12770 : Done 12770 12771 := one at12770

theorem page12605 : Done 12605 12771 :=
  (pair (pair (pair (pair (pair (pair (pair tested12605 tested12606) (pair tested12607 tested12608)) (pair (pair tested12609 tested12610) (pair tested12611 (pair tested12612 tested12613)))) (pair (pair (pair tested12614 tested12615) (pair tested12616 (pair tested12617 tested12618))) (pair (pair tested12619 tested12620) (pair tested12621 (pair tested12622 tested12623))))) (pair (pair (pair (pair tested12624 tested12625) (pair tested12626 (pair tested12628 tested12629))) (pair (pair tested12630 tested12631) (pair tested12632 (pair tested12633 tested12634)))) (pair (pair (pair tested12635 tested12636) (pair tested12637 (pair tested12638 tested12640))) (pair (pair tested12641 tested12642) (pair tested12643 (pair tested12644 tested12645)))))) (pair (pair (pair (pair (pair tested12646 tested12647) (pair tested12648 tested12649)) (pair (pair tested12650 tested12651) (pair tested12652 (pair tested12653 tested12654)))) (pair (pair (pair tested12655 tested12656) (pair tested12657 (pair tested12658 tested12659))) (pair (pair tested12660 tested12661) (pair tested12662 (pair tested12664 tested12665))))) (pair (pair (pair (pair tested12666 tested12667) (pair tested12669 (pair tested12670 tested12671))) (pair (pair tested12672 tested12673) (pair tested12674 (pair tested12676 tested12677)))) (pair (pair (pair tested12678 tested12679) (pair tested12680 (pair tested12681 tested12682))) (pair (pair tested12683 tested12684) (pair tested12685 (pair tested12686 tested12687))))))) (pair (pair (pair (pair (pair (pair tested12688 tested12689) (pair tested12690 tested12691)) (pair (pair tested12692 tested12693) (pair tested12694 (pair tested12695 tested12696)))) (pair (pair (pair tested12697 tested12698) (pair tested12699 (pair tested12700 tested12701))) (pair (pair tested12703 tested12704) (pair tested12705 (pair tested12706 tested12707))))) (pair (pair (pair (pair tested12708 tested12709) (pair tested12710 (pair tested12711 tested12712))) (pair (pair tested12713 tested12714) (pair tested12715 (pair tested12716 tested12718)))) (pair (pair (pair tested12719 tested12720) (pair tested12721 (pair tested12722 tested12724))) (pair (pair tested12725 tested12726) (pair tested12727 (pair tested12728 tested12729)))))) (pair (pair (pair (pair (pair tested12730 tested12731) (pair tested12732 (pair tested12733 tested12734))) (pair (pair tested12735 tested12736) (pair tested12737 (pair tested12738 tested12739)))) (pair (pair (pair tested12740 tested12741) (pair tested12742 (pair tested12743 tested12744))) (pair (pair tested12745 tested12746) (pair tested12747 (pair tested12748 tested12749))))) (pair (pair (pair (pair tested12750 tested12751) (pair tested12752 (pair tested12753 tested12754))) (pair (pair tested12755 tested12756) (pair tested12757 (pair tested12759 tested12760)))) (pair (pair (pair tested12761 tested12762) (pair tested12763 (pair tested12764 tested12765))) (pair (pair tested12766 tested12767) (pair tested12768 (pair tested12769 tested12770))))))))

end A366724.Junco
#print axioms A366724.Junco.page12605
