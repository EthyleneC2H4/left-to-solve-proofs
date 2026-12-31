import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at13610 : job kept 13610 = true := by decide +kernel
theorem tested13610 : Done 13610 13611 := one at13610
theorem at13611 : job kept 13611 = true := by decide +kernel
theorem tested13611 : Done 13611 13612 := one at13611
theorem at13612 : job kept 13612 = true := by decide +kernel
theorem tested13612 : Done 13612 13613 := one at13612
theorem at13613 : job kept 13613 = true := by decide +kernel
theorem tested13613 : Done 13613 13614 := one at13613
theorem at13614p0 : part 13614 0 = true := by decide +kernel
theorem at13614p1 : part 13614 1 = true := by decide +kernel
theorem at13614p2 : part 13614 2 = true := by decide +kernel
theorem at13614p3 : part 13614 3 = true := by decide +kernel
theorem tested13614 : Done 13614 13615 := one (join at13614p0 at13614p1 at13614p2 at13614p3)
theorem at13615 : job kept 13615 = true := by decide +kernel
theorem tested13615 : Done 13615 13616 := one at13615
theorem at13616 : job kept 13616 = true := by decide +kernel
theorem tested13616 : Done 13616 13617 := one at13616
theorem at13617p0 : part 13617 0 = true := by decide +kernel
theorem at13617p1 : part 13617 1 = true := by decide +kernel
theorem at13617p2 : part 13617 2 = true := by decide +kernel
theorem at13617p3 : part 13617 3 = true := by decide +kernel
theorem tested13617 : Done 13617 13618 := one (join at13617p0 at13617p1 at13617p2 at13617p3)
theorem at13618 : job kept 13618 = true := by decide +kernel
theorem tested13618 : Done 13618 13619 := one at13618
theorem at13619 : job kept 13619 = true := by decide +kernel
theorem tested13619 : Done 13619 13620 := one at13619
theorem at13620 : job kept 13620 = true := by decide +kernel
theorem tested13620 : Done 13620 13621 := one at13620
theorem at13621 : job kept 13621 = true := by decide +kernel
theorem tested13621 : Done 13621 13622 := one at13621
theorem at13622 : batch kept 13622 2 = true := by decide +kernel
theorem tested13622 : Done 13622 13624 := lane at13622
theorem at13624p0 : part 13624 0 = true := by decide +kernel
theorem at13624p1 : part 13624 1 = true := by decide +kernel
theorem at13624p2 : part 13624 2 = true := by decide +kernel
theorem at13624p3 : part 13624 3 = true := by decide +kernel
theorem tested13624 : Done 13624 13625 := one (join at13624p0 at13624p1 at13624p2 at13624p3)
theorem at13625 : job kept 13625 = true := by decide +kernel
theorem tested13625 : Done 13625 13626 := one at13625
theorem at13626 : job kept 13626 = true := by decide +kernel
theorem tested13626 : Done 13626 13627 := one at13626
theorem at13627 : job kept 13627 = true := by decide +kernel
theorem tested13627 : Done 13627 13628 := one at13627
theorem at13628 : job kept 13628 = true := by decide +kernel
theorem tested13628 : Done 13628 13629 := one at13628
theorem at13629 : job kept 13629 = true := by decide +kernel
theorem tested13629 : Done 13629 13630 := one at13629
theorem at13630p0 : part 13630 0 = true := by decide +kernel
theorem at13630p1 : part 13630 1 = true := by decide +kernel
theorem at13630p2 : part 13630 2 = true := by decide +kernel
theorem at13630p3 : part 13630 3 = true := by decide +kernel
theorem tested13630 : Done 13630 13631 := one (join at13630p0 at13630p1 at13630p2 at13630p3)
theorem at13631 : job kept 13631 = true := by decide +kernel
theorem tested13631 : Done 13631 13632 := one at13631
theorem at13632 : job kept 13632 = true := by decide +kernel
theorem tested13632 : Done 13632 13633 := one at13632
theorem at13633p0 : part 13633 0 = true := by decide +kernel
theorem at13633p1 : part 13633 1 = true := by decide +kernel
theorem at13633p2 : part 13633 2 = true := by decide +kernel
theorem at13633p3 : part 13633 3 = true := by decide +kernel
theorem tested13633 : Done 13633 13634 := one (join at13633p0 at13633p1 at13633p2 at13633p3)
theorem at13634 : job kept 13634 = true := by decide +kernel
theorem tested13634 : Done 13634 13635 := one at13634
theorem at13635 : job kept 13635 = true := by decide +kernel
theorem tested13635 : Done 13635 13636 := one at13635
theorem at13636p0 : part 13636 0 = true := by decide +kernel
theorem at13636p1 : part 13636 1 = true := by decide +kernel
theorem at13636p2 : part 13636 2 = true := by decide +kernel
theorem at13636p3 : part 13636 3 = true := by decide +kernel
theorem tested13636 : Done 13636 13637 := one (join at13636p0 at13636p1 at13636p2 at13636p3)
theorem at13637 : job kept 13637 = true := by decide +kernel
theorem tested13637 : Done 13637 13638 := one at13637
theorem at13638 : job kept 13638 = true := by decide +kernel
theorem tested13638 : Done 13638 13639 := one at13638
theorem at13639 : job kept 13639 = true := by decide +kernel
theorem tested13639 : Done 13639 13640 := one at13639
theorem at13640 : job kept 13640 = true := by decide +kernel
theorem tested13640 : Done 13640 13641 := one at13640
theorem at13641p0 : part 13641 0 = true := by decide +kernel
theorem at13641p1 : part 13641 1 = true := by decide +kernel
theorem at13641p2 : part 13641 2 = true := by decide +kernel
theorem at13641p3 : part 13641 3 = true := by decide +kernel
theorem tested13641 : Done 13641 13642 := one (join at13641p0 at13641p1 at13641p2 at13641p3)
theorem at13642 : job kept 13642 = true := by decide +kernel
theorem tested13642 : Done 13642 13643 := one at13642
theorem at13643 : job kept 13643 = true := by decide +kernel
theorem tested13643 : Done 13643 13644 := one at13643
theorem at13644p0 : part 13644 0 = true := by decide +kernel
theorem at13644p1 : part 13644 1 = true := by decide +kernel
theorem at13644p2 : part 13644 2 = true := by decide +kernel
theorem at13644p3 : part 13644 3 = true := by decide +kernel
theorem tested13644 : Done 13644 13645 := one (join at13644p0 at13644p1 at13644p2 at13644p3)
theorem at13645 : job kept 13645 = true := by decide +kernel
theorem tested13645 : Done 13645 13646 := one at13645
theorem at13646 : batch kept 13646 2 = true := by decide +kernel
theorem tested13646 : Done 13646 13648 := lane at13646
theorem at13648 : job kept 13648 = true := by decide +kernel
theorem tested13648 : Done 13648 13649 := one at13648
theorem at13649 : job kept 13649 = true := by decide +kernel
theorem tested13649 : Done 13649 13650 := one at13649
theorem at13650 : job kept 13650 = true := by decide +kernel
theorem tested13650 : Done 13650 13651 := one at13650
theorem at13651 : job kept 13651 = true := by decide +kernel
theorem tested13651 : Done 13651 13652 := one at13651
theorem at13652 : batch kept 13652 2 = true := by decide +kernel
theorem tested13652 : Done 13652 13654 := lane at13652
theorem at13654p0 : part 13654 0 = true := by decide +kernel
theorem at13654p1 : part 13654 1 = true := by decide +kernel
theorem at13654p2 : part 13654 2 = true := by decide +kernel
theorem at13654p3 : part 13654 3 = true := by decide +kernel
theorem tested13654 : Done 13654 13655 := one (join at13654p0 at13654p1 at13654p2 at13654p3)
theorem at13655 : job kept 13655 = true := by decide +kernel
theorem tested13655 : Done 13655 13656 := one at13655
theorem at13656p0 : part 13656 0 = true := by decide +kernel
theorem at13656p1 : part 13656 1 = true := by decide +kernel
theorem at13656p2 : part 13656 2 = true := by decide +kernel
theorem at13656p3 : part 13656 3 = true := by decide +kernel
theorem tested13656 : Done 13656 13657 := one (join at13656p0 at13656p1 at13656p2 at13656p3)
theorem at13657p0 : part 13657 0 = true := by decide +kernel
theorem at13657p1 : part 13657 1 = true := by decide +kernel
theorem at13657p2 : part 13657 2 = true := by decide +kernel
theorem at13657p3 : part 13657 3 = true := by decide +kernel
theorem tested13657 : Done 13657 13658 := one (join at13657p0 at13657p1 at13657p2 at13657p3)
theorem at13658 : job kept 13658 = true := by decide +kernel
theorem tested13658 : Done 13658 13659 := one at13658
theorem at13659 : job kept 13659 = true := by decide +kernel
theorem tested13659 : Done 13659 13660 := one at13659
theorem at13660p0 : part 13660 0 = true := by decide +kernel
theorem at13660p1 : part 13660 1 = true := by decide +kernel
theorem at13660p2 : part 13660 2 = true := by decide +kernel
theorem at13660p3 : part 13660 3 = true := by decide +kernel
theorem tested13660 : Done 13660 13661 := one (join at13660p0 at13660p1 at13660p2 at13660p3)
theorem at13661 : batch kept 13661 2 = true := by decide +kernel
theorem tested13661 : Done 13661 13663 := lane at13661
theorem at13663 : job kept 13663 = true := by decide +kernel
theorem tested13663 : Done 13663 13664 := one at13663
theorem at13664 : job kept 13664 = true := by decide +kernel
theorem tested13664 : Done 13664 13665 := one at13664
theorem at13665p0 : part 13665 0 = true := by decide +kernel
theorem at13665p1 : part 13665 1 = true := by decide +kernel
theorem at13665p2 : part 13665 2 = true := by decide +kernel
theorem at13665p3 : part 13665 3 = true := by decide +kernel
theorem tested13665 : Done 13665 13666 := one (join at13665p0 at13665p1 at13665p2 at13665p3)
theorem at13666p0 : part 13666 0 = true := by decide +kernel
theorem at13666p1 : part 13666 1 = true := by decide +kernel
theorem at13666p2 : part 13666 2 = true := by decide +kernel
theorem at13666p3 : part 13666 3 = true := by decide +kernel
theorem tested13666 : Done 13666 13667 := one (join at13666p0 at13666p1 at13666p2 at13666p3)
theorem at13667 : job kept 13667 = true := by decide +kernel
theorem tested13667 : Done 13667 13668 := one at13667
theorem at13668 : job kept 13668 = true := by decide +kernel
theorem tested13668 : Done 13668 13669 := one at13668
theorem at13669 : job kept 13669 = true := by decide +kernel
theorem tested13669 : Done 13669 13670 := one at13669
theorem at13670 : job kept 13670 = true := by decide +kernel
theorem tested13670 : Done 13670 13671 := one at13670
theorem at13671 : job kept 13671 = true := by decide +kernel
theorem tested13671 : Done 13671 13672 := one at13671
theorem at13672p0 : part 13672 0 = true := by decide +kernel
theorem at13672p1 : part 13672 1 = true := by decide +kernel
theorem at13672p2 : part 13672 2 = true := by decide +kernel
theorem at13672p3 : part 13672 3 = true := by decide +kernel
theorem tested13672 : Done 13672 13673 := one (join at13672p0 at13672p1 at13672p2 at13672p3)
theorem at13673 : job kept 13673 = true := by decide +kernel
theorem tested13673 : Done 13673 13674 := one at13673
theorem at13674 : job kept 13674 = true := by decide +kernel
theorem tested13674 : Done 13674 13675 := one at13674
theorem at13675 : job kept 13675 = true := by decide +kernel
theorem tested13675 : Done 13675 13676 := one at13675
theorem at13676 : job kept 13676 = true := by decide +kernel
theorem tested13676 : Done 13676 13677 := one at13676
theorem at13677 : job kept 13677 = true := by decide +kernel
theorem tested13677 : Done 13677 13678 := one at13677
theorem at13678 : job kept 13678 = true := by decide +kernel
theorem tested13678 : Done 13678 13679 := one at13678
theorem at13679 : job kept 13679 = true := by decide +kernel
theorem tested13679 : Done 13679 13680 := one at13679
theorem at13680p0 : part 13680 0 = true := by decide +kernel
theorem at13680p1 : part 13680 1 = true := by decide +kernel
theorem at13680p2 : part 13680 2 = true := by decide +kernel
theorem at13680p3 : part 13680 3 = true := by decide +kernel
theorem tested13680 : Done 13680 13681 := one (join at13680p0 at13680p1 at13680p2 at13680p3)
theorem at13681p0 : part 13681 0 = true := by decide +kernel
theorem at13681p1 : part 13681 1 = true := by decide +kernel
theorem at13681p2 : part 13681 2 = true := by decide +kernel
theorem at13681p3 : part 13681 3 = true := by decide +kernel
theorem tested13681 : Done 13681 13682 := one (join at13681p0 at13681p1 at13681p2 at13681p3)
theorem at13682 : batch kept 13682 2 = true := by decide +kernel
theorem tested13682 : Done 13682 13684 := lane at13682
theorem at13684p0 : part 13684 0 = true := by decide +kernel
theorem at13684p1 : part 13684 1 = true := by decide +kernel
theorem at13684p2 : part 13684 2 = true := by decide +kernel
theorem at13684p3 : part 13684 3 = true := by decide +kernel
theorem tested13684 : Done 13684 13685 := one (join at13684p0 at13684p1 at13684p2 at13684p3)
theorem at13685 : job kept 13685 = true := by decide +kernel
theorem tested13685 : Done 13685 13686 := one at13685
theorem at13686p0 : part 13686 0 = true := by decide +kernel
theorem at13686p1 : part 13686 1 = true := by decide +kernel
theorem at13686p2 : part 13686 2 = true := by decide +kernel
theorem at13686p3 : part 13686 3 = true := by decide +kernel
theorem tested13686 : Done 13686 13687 := one (join at13686p0 at13686p1 at13686p2 at13686p3)
theorem at13687 : job kept 13687 = true := by decide +kernel
theorem tested13687 : Done 13687 13688 := one at13687
theorem at13688 : job kept 13688 = true := by decide +kernel
theorem tested13688 : Done 13688 13689 := one at13688
theorem at13689p0 : part 13689 0 = true := by decide +kernel
theorem at13689p1 : part 13689 1 = true := by decide +kernel
theorem at13689p2 : part 13689 2 = true := by decide +kernel
theorem at13689p3 : part 13689 3 = true := by decide +kernel
theorem tested13689 : Done 13689 13690 := one (join at13689p0 at13689p1 at13689p2 at13689p3)
theorem at13690 : job kept 13690 = true := by decide +kernel
theorem tested13690 : Done 13690 13691 := one at13690
theorem at13691 : job kept 13691 = true := by decide +kernel
theorem tested13691 : Done 13691 13692 := one at13691
theorem at13692 : job kept 13692 = true := by decide +kernel
theorem tested13692 : Done 13692 13693 := one at13692
theorem at13693 : job kept 13693 = true := by decide +kernel
theorem tested13693 : Done 13693 13694 := one at13693
theorem at13694 : job kept 13694 = true := by decide +kernel
theorem tested13694 : Done 13694 13695 := one at13694
theorem at13695 : job kept 13695 = true := by decide +kernel
theorem tested13695 : Done 13695 13696 := one at13695
theorem at13696p0 : part 13696 0 = true := by decide +kernel
theorem at13696p1 : part 13696 1 = true := by decide +kernel
theorem at13696p2 : part 13696 2 = true := by decide +kernel
theorem at13696p3 : part 13696 3 = true := by decide +kernel
theorem tested13696 : Done 13696 13697 := one (join at13696p0 at13696p1 at13696p2 at13696p3)
theorem at13697 : job kept 13697 = true := by decide +kernel
theorem tested13697 : Done 13697 13698 := one at13697
theorem at13698 : job kept 13698 = true := by decide +kernel
theorem tested13698 : Done 13698 13699 := one at13698
theorem at13699 : job kept 13699 = true := by decide +kernel
theorem tested13699 : Done 13699 13700 := one at13699
theorem at13700 : job kept 13700 = true := by decide +kernel
theorem tested13700 : Done 13700 13701 := one at13700
theorem at13701 : job kept 13701 = true := by decide +kernel
theorem tested13701 : Done 13701 13702 := one at13701
theorem at13702 : job kept 13702 = true := by decide +kernel
theorem tested13702 : Done 13702 13703 := one at13702
theorem at13703 : job kept 13703 = true := by decide +kernel
theorem tested13703 : Done 13703 13704 := one at13703
theorem at13704p0 : part 13704 0 = true := by decide +kernel
theorem at13704p1 : part 13704 1 = true := by decide +kernel
theorem at13704p2 : part 13704 2 = true := by decide +kernel
theorem at13704p3 : part 13704 3 = true := by decide +kernel
theorem tested13704 : Done 13704 13705 := one (join at13704p0 at13704p1 at13704p2 at13704p3)
theorem at13705p0 : part 13705 0 = true := by decide +kernel
theorem at13705p1 : part 13705 1 = true := by decide +kernel
theorem at13705p2 : part 13705 2 = true := by decide +kernel
theorem at13705p3 : part 13705 3 = true := by decide +kernel
theorem tested13705 : Done 13705 13706 := one (join at13705p0 at13705p1 at13705p2 at13705p3)
theorem at13706 : batch kept 13706 2 = true := by decide +kernel
theorem tested13706 : Done 13706 13708 := lane at13706
theorem at13708p0 : part 13708 0 = true := by decide +kernel
theorem at13708p1 : part 13708 1 = true := by decide +kernel
theorem at13708p2 : part 13708 2 = true := by decide +kernel
theorem at13708p3 : part 13708 3 = true := by decide +kernel
theorem tested13708 : Done 13708 13709 := one (join at13708p0 at13708p1 at13708p2 at13708p3)
theorem at13709 : job kept 13709 = true := by decide +kernel
theorem tested13709 : Done 13709 13710 := one at13709
theorem at13710 : job kept 13710 = true := by decide +kernel
theorem tested13710 : Done 13710 13711 := one at13710
theorem at13711 : job kept 13711 = true := by decide +kernel
theorem tested13711 : Done 13711 13712 := one at13711
theorem at13712 : job kept 13712 = true := by decide +kernel
theorem tested13712 : Done 13712 13713 := one at13712
theorem at13713 : job kept 13713 = true := by decide +kernel
theorem tested13713 : Done 13713 13714 := one at13713
theorem at13714p0 : part 13714 0 = true := by decide +kernel
theorem at13714p1 : part 13714 1 = true := by decide +kernel
theorem at13714p2 : part 13714 2 = true := by decide +kernel
theorem at13714p3 : part 13714 3 = true := by decide +kernel
theorem tested13714 : Done 13714 13715 := one (join at13714p0 at13714p1 at13714p2 at13714p3)
theorem at13715 : job kept 13715 = true := by decide +kernel
theorem tested13715 : Done 13715 13716 := one at13715
theorem at13716p0 : part 13716 0 = true := by decide +kernel
theorem at13716p1 : part 13716 1 = true := by decide +kernel
theorem at13716p2 : part 13716 2 = true := by decide +kernel
theorem at13716p3 : part 13716 3 = true := by decide +kernel
theorem tested13716 : Done 13716 13717 := one (join at13716p0 at13716p1 at13716p2 at13716p3)
theorem at13717 : batch kept 13717 2 = true := by decide +kernel
theorem tested13717 : Done 13717 13719 := lane at13717
theorem at13719 : job kept 13719 = true := by decide +kernel
theorem tested13719 : Done 13719 13720 := one at13719
theorem at13720p0 : part 13720 0 = true := by decide +kernel
theorem at13720p1 : part 13720 1 = true := by decide +kernel
theorem at13720p2 : part 13720 2 = true := by decide +kernel
theorem at13720p3 : part 13720 3 = true := by decide +kernel
theorem tested13720 : Done 13720 13721 := one (join at13720p0 at13720p1 at13720p2 at13720p3)
theorem at13721 : job kept 13721 = true := by decide +kernel
theorem tested13721 : Done 13721 13722 := one at13721
theorem at13722 : job kept 13722 = true := by decide +kernel
theorem tested13722 : Done 13722 13723 := one at13722
theorem at13723 : job kept 13723 = true := by decide +kernel
theorem tested13723 : Done 13723 13724 := one at13723
theorem at13724 : job kept 13724 = true := by decide +kernel
theorem tested13724 : Done 13724 13725 := one at13724
theorem at13725 : job kept 13725 = true := by decide +kernel
theorem tested13725 : Done 13725 13726 := one at13725
theorem at13726p0 : part 13726 0 = true := by decide +kernel
theorem at13726p1 : part 13726 1 = true := by decide +kernel
theorem at13726p2 : part 13726 2 = true := by decide +kernel
theorem at13726p3 : part 13726 3 = true := by decide +kernel
theorem tested13726 : Done 13726 13727 := one (join at13726p0 at13726p1 at13726p2 at13726p3)
theorem at13727 : job kept 13727 = true := by decide +kernel
theorem tested13727 : Done 13727 13728 := one at13727
theorem at13728 : job kept 13728 = true := by decide +kernel
theorem tested13728 : Done 13728 13729 := one at13728
theorem at13729p0 : part 13729 0 = true := by decide +kernel
theorem at13729p1 : part 13729 1 = true := by decide +kernel
theorem at13729p2 : part 13729 2 = true := by decide +kernel
theorem at13729p3 : part 13729 3 = true := by decide +kernel
theorem tested13729 : Done 13729 13730 := one (join at13729p0 at13729p1 at13729p2 at13729p3)
theorem at13730 : job kept 13730 = true := by decide +kernel
theorem tested13730 : Done 13730 13731 := one at13730
theorem at13731 : job kept 13731 = true := by decide +kernel
theorem tested13731 : Done 13731 13732 := one at13731
theorem at13732p0 : part 13732 0 = true := by decide +kernel
theorem at13732p1 : part 13732 1 = true := by decide +kernel
theorem at13732p2 : part 13732 2 = true := by decide +kernel
theorem at13732p3 : part 13732 3 = true := by decide +kernel
theorem tested13732 : Done 13732 13733 := one (join at13732p0 at13732p1 at13732p2 at13732p3)
theorem at13733 : job kept 13733 = true := by decide +kernel
theorem tested13733 : Done 13733 13734 := one at13733
theorem at13734 : job kept 13734 = true := by decide +kernel
theorem tested13734 : Done 13734 13735 := one at13734
theorem at13735 : job kept 13735 = true := by decide +kernel
theorem tested13735 : Done 13735 13736 := one at13735
theorem at13736 : job kept 13736 = true := by decide +kernel
theorem tested13736 : Done 13736 13737 := one at13736
theorem at13737 : job kept 13737 = true := by decide +kernel
theorem tested13737 : Done 13737 13738 := one at13737
theorem at13738 : job kept 13738 = true := by decide +kernel
theorem tested13738 : Done 13738 13739 := one at13738
theorem at13739 : job kept 13739 = true := by decide +kernel
theorem tested13739 : Done 13739 13740 := one at13739
theorem at13740p0 : part 13740 0 = true := by decide +kernel
theorem at13740p1 : part 13740 1 = true := by decide +kernel
theorem at13740p2 : part 13740 2 = true := by decide +kernel
theorem at13740p3 : part 13740 3 = true := by decide +kernel
theorem tested13740 : Done 13740 13741 := one (join at13740p0 at13740p1 at13740p2 at13740p3)
theorem at13741 : job kept 13741 = true := by decide +kernel
theorem tested13741 : Done 13741 13742 := one at13741
theorem at13742 : batch kept 13742 2 = true := by decide +kernel
theorem tested13742 : Done 13742 13744 := lane at13742
theorem at13744p0 : part 13744 0 = true := by decide +kernel
theorem at13744p1 : part 13744 1 = true := by decide +kernel
theorem at13744p2 : part 13744 2 = true := by decide +kernel
theorem at13744p3 : part 13744 3 = true := by decide +kernel
theorem tested13744 : Done 13744 13745 := one (join at13744p0 at13744p1 at13744p2 at13744p3)
theorem at13745 : job kept 13745 = true := by decide +kernel
theorem tested13745 : Done 13745 13746 := one at13745
theorem at13746 : job kept 13746 = true := by decide +kernel
theorem tested13746 : Done 13746 13747 := one at13746
theorem at13747 : job kept 13747 = true := by decide +kernel
theorem tested13747 : Done 13747 13748 := one at13747
theorem at13748 : job kept 13748 = true := by decide +kernel
theorem tested13748 : Done 13748 13749 := one at13748
theorem at13749 : job kept 13749 = true := by decide +kernel
theorem tested13749 : Done 13749 13750 := one at13749
theorem at13750p0 : part 13750 0 = true := by decide +kernel
theorem at13750p1 : part 13750 1 = true := by decide +kernel
theorem at13750p2 : part 13750 2 = true := by decide +kernel
theorem at13750p3 : part 13750 3 = true := by decide +kernel
theorem tested13750 : Done 13750 13751 := one (join at13750p0 at13750p1 at13750p2 at13750p3)
theorem at13751 : job kept 13751 = true := by decide +kernel
theorem tested13751 : Done 13751 13752 := one at13751
theorem at13752 : job kept 13752 = true := by decide +kernel
theorem tested13752 : Done 13752 13753 := one at13752
theorem at13753p0 : part 13753 0 = true := by decide +kernel
theorem at13753p1 : part 13753 1 = true := by decide +kernel
theorem at13753p2 : part 13753 2 = true := by decide +kernel
theorem at13753p3 : part 13753 3 = true := by decide +kernel
theorem tested13753 : Done 13753 13754 := one (join at13753p0 at13753p1 at13753p2 at13753p3)
theorem at13754 : job kept 13754 = true := by decide +kernel
theorem tested13754 : Done 13754 13755 := one at13754
theorem at13755 : job kept 13755 = true := by decide +kernel
theorem tested13755 : Done 13755 13756 := one at13755
theorem at13756p0 : part 13756 0 = true := by decide +kernel
theorem at13756p1 : part 13756 1 = true := by decide +kernel
theorem at13756p2 : part 13756 2 = true := by decide +kernel
theorem at13756p3 : part 13756 3 = true := by decide +kernel
theorem tested13756 : Done 13756 13757 := one (join at13756p0 at13756p1 at13756p2 at13756p3)
theorem at13757 : job kept 13757 = true := by decide +kernel
theorem tested13757 : Done 13757 13758 := one at13757
theorem at13758 : job kept 13758 = true := by decide +kernel
theorem tested13758 : Done 13758 13759 := one at13758
theorem at13759 : job kept 13759 = true := by decide +kernel
theorem tested13759 : Done 13759 13760 := one at13759
theorem at13760 : job kept 13760 = true := by decide +kernel
theorem tested13760 : Done 13760 13761 := one at13760
theorem at13761p0 : part 13761 0 = true := by decide +kernel
theorem at13761p1 : part 13761 1 = true := by decide +kernel
theorem at13761p2 : part 13761 2 = true := by decide +kernel
theorem at13761p3 : part 13761 3 = true := by decide +kernel
theorem tested13761 : Done 13761 13762 := one (join at13761p0 at13761p1 at13761p2 at13761p3)
theorem at13762 : job kept 13762 = true := by decide +kernel
theorem tested13762 : Done 13762 13763 := one at13762
theorem at13763 : job kept 13763 = true := by decide +kernel
theorem tested13763 : Done 13763 13764 := one at13763
theorem at13764p0 : part 13764 0 = true := by decide +kernel
theorem at13764p1 : part 13764 1 = true := by decide +kernel
theorem at13764p2 : part 13764 2 = true := by decide +kernel
theorem at13764p3 : part 13764 3 = true := by decide +kernel
theorem tested13764 : Done 13764 13765 := one (join at13764p0 at13764p1 at13764p2 at13764p3)
theorem at13765 : job kept 13765 = true := by decide +kernel
theorem tested13765 : Done 13765 13766 := one at13765
theorem at13766 : batch kept 13766 2 = true := by decide +kernel
theorem tested13766 : Done 13766 13768 := lane at13766
theorem at13768p0 : part 13768 0 = true := by decide +kernel
theorem at13768p1 : part 13768 1 = true := by decide +kernel
theorem at13768p2 : part 13768 2 = true := by decide +kernel
theorem at13768p3 : part 13768 3 = true := by decide +kernel
theorem tested13768 : Done 13768 13769 := one (join at13768p0 at13768p1 at13768p2 at13768p3)
theorem at13769 : job kept 13769 = true := by decide +kernel
theorem tested13769 : Done 13769 13770 := one at13769
theorem at13770 : job kept 13770 = true := by decide +kernel
theorem tested13770 : Done 13770 13771 := one at13770
theorem at13771 : job kept 13771 = true := by decide +kernel
theorem tested13771 : Done 13771 13772 := one at13771
theorem at13772 : batch kept 13772 2 = true := by decide +kernel
theorem tested13772 : Done 13772 13774 := lane at13772
theorem at13774p0 : part 13774 0 = true := by decide +kernel
theorem at13774p1 : part 13774 1 = true := by decide +kernel
theorem at13774p2 : part 13774 2 = true := by decide +kernel
theorem at13774p3 : part 13774 3 = true := by decide +kernel
theorem tested13774 : Done 13774 13775 := one (join at13774p0 at13774p1 at13774p2 at13774p3)
theorem at13775 : job kept 13775 = true := by decide +kernel
theorem tested13775 : Done 13775 13776 := one at13775
theorem at13776p0 : part 13776 0 = true := by decide +kernel
theorem at13776p1 : part 13776 1 = true := by decide +kernel
theorem at13776p2 : part 13776 2 = true := by decide +kernel
theorem at13776p3 : part 13776 3 = true := by decide +kernel
theorem tested13776 : Done 13776 13777 := one (join at13776p0 at13776p1 at13776p2 at13776p3)
theorem at13777p0 : part 13777 0 = true := by decide +kernel
theorem at13777p1 : part 13777 1 = true := by decide +kernel
theorem at13777p2 : part 13777 2 = true := by decide +kernel
theorem at13777p3 : part 13777 3 = true := by decide +kernel
theorem tested13777 : Done 13777 13778 := one (join at13777p0 at13777p1 at13777p2 at13777p3)

theorem page13610 : Done 13610 13778 :=
  (pair (pair (pair (pair (pair (pair (pair tested13610 tested13611) (pair tested13612 tested13613)) (pair (pair tested13614 tested13615) (pair tested13616 (pair tested13617 tested13618)))) (pair (pair (pair tested13619 tested13620) (pair tested13621 (pair tested13622 tested13624))) (pair (pair tested13625 tested13626) (pair tested13627 (pair tested13628 tested13629))))) (pair (pair (pair (pair tested13630 tested13631) (pair tested13632 (pair tested13633 tested13634))) (pair (pair tested13635 tested13636) (pair tested13637 (pair tested13638 tested13639)))) (pair (pair (pair tested13640 tested13641) (pair tested13642 (pair tested13643 tested13644))) (pair (pair tested13645 tested13646) (pair tested13648 (pair tested13649 tested13650)))))) (pair (pair (pair (pair (pair tested13651 tested13652) (pair tested13654 (pair tested13655 tested13656))) (pair (pair tested13657 tested13658) (pair tested13659 (pair tested13660 tested13661)))) (pair (pair (pair tested13663 tested13664) (pair tested13665 (pair tested13666 tested13667))) (pair (pair tested13668 tested13669) (pair tested13670 (pair tested13671 tested13672))))) (pair (pair (pair (pair tested13673 tested13674) (pair tested13675 (pair tested13676 tested13677))) (pair (pair tested13678 tested13679) (pair tested13680 (pair tested13681 tested13682)))) (pair (pair (pair tested13684 tested13685) (pair tested13686 (pair tested13687 tested13688))) (pair (pair tested13689 tested13690) (pair tested13691 (pair tested13692 tested13693))))))) (pair (pair (pair (pair (pair (pair tested13694 tested13695) (pair tested13696 tested13697)) (pair (pair tested13698 tested13699) (pair tested13700 (pair tested13701 tested13702)))) (pair (pair (pair tested13703 tested13704) (pair tested13705 (pair tested13706 tested13708))) (pair (pair tested13709 tested13710) (pair tested13711 (pair tested13712 tested13713))))) (pair (pair (pair (pair tested13714 tested13715) (pair tested13716 (pair tested13717 tested13719))) (pair (pair tested13720 tested13721) (pair tested13722 (pair tested13723 tested13724)))) (pair (pair (pair tested13725 tested13726) (pair tested13727 (pair tested13728 tested13729))) (pair (pair tested13730 tested13731) (pair tested13732 (pair tested13733 tested13734)))))) (pair (pair (pair (pair (pair tested13735 tested13736) (pair tested13737 (pair tested13738 tested13739))) (pair (pair tested13740 tested13741) (pair tested13742 (pair tested13744 tested13745)))) (pair (pair (pair tested13746 tested13747) (pair tested13748 (pair tested13749 tested13750))) (pair (pair tested13751 tested13752) (pair tested13753 (pair tested13754 tested13755))))) (pair (pair (pair (pair tested13756 tested13757) (pair tested13758 (pair tested13759 tested13760))) (pair (pair tested13761 tested13762) (pair tested13763 (pair tested13764 tested13765)))) (pair (pair (pair tested13766 tested13768) (pair tested13769 (pair tested13770 tested13771))) (pair (pair tested13772 tested13774) (pair tested13775 (pair tested13776 tested13777))))))))

end A366724.Junco
#print axioms A366724.Junco.page13610
