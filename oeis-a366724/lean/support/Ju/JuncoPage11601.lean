import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at11601p0 : part 11601 0 = true := by decide +kernel
theorem at11601p1 : part 11601 1 = true := by decide +kernel
theorem at11601p2 : part 11601 2 = true := by decide +kernel
theorem at11601p3 : part 11601 3 = true := by decide +kernel
theorem tested11601 : Done 11601 11602 := one (join at11601p0 at11601p1 at11601p2 at11601p3)
theorem at11602 : job kept 11602 = true := by decide +kernel
theorem tested11602 : Done 11602 11603 := one at11602
theorem at11603 : job kept 11603 = true := by decide +kernel
theorem tested11603 : Done 11603 11604 := one at11603
theorem at11604p0 : part 11604 0 = true := by decide +kernel
theorem at11604p1 : part 11604 1 = true := by decide +kernel
theorem at11604p2 : part 11604 2 = true := by decide +kernel
theorem at11604p3 : part 11604 3 = true := by decide +kernel
theorem tested11604 : Done 11604 11605 := one (join at11604p0 at11604p1 at11604p2 at11604p3)
theorem at11605 : job kept 11605 = true := by decide +kernel
theorem tested11605 : Done 11605 11606 := one at11605
theorem at11606 : job kept 11606 = true := by decide +kernel
theorem tested11606 : Done 11606 11607 := one at11606
theorem at11607 : job kept 11607 = true := by decide +kernel
theorem tested11607 : Done 11607 11608 := one at11607
theorem at11608p0 : part 11608 0 = true := by decide +kernel
theorem at11608p1 : part 11608 1 = true := by decide +kernel
theorem at11608p2 : part 11608 2 = true := by decide +kernel
theorem at11608p3 : part 11608 3 = true := by decide +kernel
theorem tested11608 : Done 11608 11609 := one (join at11608p0 at11608p1 at11608p2 at11608p3)
theorem at11609 : job kept 11609 = true := by decide +kernel
theorem tested11609 : Done 11609 11610 := one at11609
theorem at11610 : job kept 11610 = true := by decide +kernel
theorem tested11610 : Done 11610 11611 := one at11610
theorem at11611 : job kept 11611 = true := by decide +kernel
theorem tested11611 : Done 11611 11612 := one at11611
theorem at11612 : batch kept 11612 2 = true := by decide +kernel
theorem tested11612 : Done 11612 11614 := lane at11612
theorem at11614p0 : part 11614 0 = true := by decide +kernel
theorem at11614p1 : part 11614 1 = true := by decide +kernel
theorem at11614p2 : part 11614 2 = true := by decide +kernel
theorem at11614p3 : part 11614 3 = true := by decide +kernel
theorem tested11614 : Done 11614 11615 := one (join at11614p0 at11614p1 at11614p2 at11614p3)
theorem at11615 : job kept 11615 = true := by decide +kernel
theorem tested11615 : Done 11615 11616 := one at11615
theorem at11616p0 : part 11616 0 = true := by decide +kernel
theorem at11616p1 : part 11616 1 = true := by decide +kernel
theorem at11616p2 : part 11616 2 = true := by decide +kernel
theorem at11616p3 : part 11616 3 = true := by decide +kernel
theorem tested11616 : Done 11616 11617 := one (join at11616p0 at11616p1 at11616p2 at11616p3)
theorem at11617p0 : part 11617 0 = true := by decide +kernel
theorem at11617p1 : part 11617 1 = true := by decide +kernel
theorem at11617p2 : part 11617 2 = true := by decide +kernel
theorem at11617p3 : part 11617 3 = true := by decide +kernel
theorem tested11617 : Done 11617 11618 := one (join at11617p0 at11617p1 at11617p2 at11617p3)
theorem at11618 : job kept 11618 = true := by decide +kernel
theorem tested11618 : Done 11618 11619 := one at11618
theorem at11619 : job kept 11619 = true := by decide +kernel
theorem tested11619 : Done 11619 11620 := one at11619
theorem at11620p0 : part 11620 0 = true := by decide +kernel
theorem at11620p1 : part 11620 1 = true := by decide +kernel
theorem at11620p2 : part 11620 2 = true := by decide +kernel
theorem at11620p3 : part 11620 3 = true := by decide +kernel
theorem tested11620 : Done 11620 11621 := one (join at11620p0 at11620p1 at11620p2 at11620p3)
theorem at11621 : job kept 11621 = true := by decide +kernel
theorem tested11621 : Done 11621 11622 := one at11621
theorem at11622 : job kept 11622 = true := by decide +kernel
theorem tested11622 : Done 11622 11623 := one at11622
theorem at11623 : job kept 11623 = true := by decide +kernel
theorem tested11623 : Done 11623 11624 := one at11623
theorem at11624 : job kept 11624 = true := by decide +kernel
theorem tested11624 : Done 11624 11625 := one at11624
theorem at11625p0 : part 11625 0 = true := by decide +kernel
theorem at11625p1 : part 11625 1 = true := by decide +kernel
theorem at11625p2 : part 11625 2 = true := by decide +kernel
theorem at11625p3 : part 11625 3 = true := by decide +kernel
theorem tested11625 : Done 11625 11626 := one (join at11625p0 at11625p1 at11625p2 at11625p3)
theorem at11626p0 : part 11626 0 = true := by decide +kernel
theorem at11626p1 : part 11626 1 = true := by decide +kernel
theorem at11626p2 : part 11626 2 = true := by decide +kernel
theorem at11626p3 : part 11626 3 = true := by decide +kernel
theorem tested11626 : Done 11626 11627 := one (join at11626p0 at11626p1 at11626p2 at11626p3)
theorem at11627 : job kept 11627 = true := by decide +kernel
theorem tested11627 : Done 11627 11628 := one at11627
theorem at11628 : job kept 11628 = true := by decide +kernel
theorem tested11628 : Done 11628 11629 := one at11628
theorem at11629 : job kept 11629 = true := by decide +kernel
theorem tested11629 : Done 11629 11630 := one at11629
theorem at11630 : batch kept 11630 2 = true := by decide +kernel
theorem tested11630 : Done 11630 11632 := lane at11630
theorem at11632 : job kept 11632 = true := by decide +kernel
theorem tested11632 : Done 11632 11633 := one at11632
theorem at11633 : job kept 11633 = true := by decide +kernel
theorem tested11633 : Done 11633 11634 := one at11633
theorem at11634 : job kept 11634 = true := by decide +kernel
theorem tested11634 : Done 11634 11635 := one at11634
theorem at11635 : job kept 11635 = true := by decide +kernel
theorem tested11635 : Done 11635 11636 := one at11635
theorem at11636 : job kept 11636 = true := by decide +kernel
theorem tested11636 : Done 11636 11637 := one at11636
theorem at11637 : job kept 11637 = true := by decide +kernel
theorem tested11637 : Done 11637 11638 := one at11637
theorem at11638 : job kept 11638 = true := by decide +kernel
theorem tested11638 : Done 11638 11639 := one at11638
theorem at11639 : job kept 11639 = true := by decide +kernel
theorem tested11639 : Done 11639 11640 := one at11639
theorem at11640p0 : part 11640 0 = true := by decide +kernel
theorem at11640p1 : part 11640 1 = true := by decide +kernel
theorem at11640p2 : part 11640 2 = true := by decide +kernel
theorem at11640p3 : part 11640 3 = true := by decide +kernel
theorem tested11640 : Done 11640 11641 := one (join at11640p0 at11640p1 at11640p2 at11640p3)
theorem at11641p0 : part 11641 0 = true := by decide +kernel
theorem at11641p1 : part 11641 1 = true := by decide +kernel
theorem at11641p2 : part 11641 2 = true := by decide +kernel
theorem at11641p3 : part 11641 3 = true := by decide +kernel
theorem tested11641 : Done 11641 11642 := one (join at11641p0 at11641p1 at11641p2 at11641p3)
theorem at11642 : job kept 11642 = true := by decide +kernel
theorem tested11642 : Done 11642 11643 := one at11642
theorem at11643 : job kept 11643 = true := by decide +kernel
theorem tested11643 : Done 11643 11644 := one at11643
theorem at11644p0 : part 11644 0 = true := by decide +kernel
theorem at11644p1 : part 11644 1 = true := by decide +kernel
theorem at11644p2 : part 11644 2 = true := by decide +kernel
theorem at11644p3 : part 11644 3 = true := by decide +kernel
theorem tested11644 : Done 11644 11645 := one (join at11644p0 at11644p1 at11644p2 at11644p3)
theorem at11645 : job kept 11645 = true := by decide +kernel
theorem tested11645 : Done 11645 11646 := one at11645
theorem at11646 : job kept 11646 = true := by decide +kernel
theorem tested11646 : Done 11646 11647 := one at11646
theorem at11647 : job kept 11647 = true := by decide +kernel
theorem tested11647 : Done 11647 11648 := one at11647
theorem at11648 : job kept 11648 = true := by decide +kernel
theorem tested11648 : Done 11648 11649 := one at11648
theorem at11649p0 : part 11649 0 = true := by decide +kernel
theorem at11649p1 : part 11649 1 = true := by decide +kernel
theorem at11649p2 : part 11649 2 = true := by decide +kernel
theorem at11649p3 : part 11649 3 = true := by decide +kernel
theorem tested11649 : Done 11649 11650 := one (join at11649p0 at11649p1 at11649p2 at11649p3)
theorem at11650p0 : part 11650 0 = true := by decide +kernel
theorem at11650p1 : part 11650 1 = true := by decide +kernel
theorem at11650p2 : part 11650 2 = true := by decide +kernel
theorem at11650p3 : part 11650 3 = true := by decide +kernel
theorem tested11650 : Done 11650 11651 := one (join at11650p0 at11650p1 at11650p2 at11650p3)
theorem at11651 : job kept 11651 = true := by decide +kernel
theorem tested11651 : Done 11651 11652 := one at11651
theorem at11652 : job kept 11652 = true := by decide +kernel
theorem tested11652 : Done 11652 11653 := one at11652
theorem at11653 : job kept 11653 = true := by decide +kernel
theorem tested11653 : Done 11653 11654 := one at11653
theorem at11654 : job kept 11654 = true := by decide +kernel
theorem tested11654 : Done 11654 11655 := one at11654
theorem at11655 : job kept 11655 = true := by decide +kernel
theorem tested11655 : Done 11655 11656 := one at11655
theorem at11656p0 : part 11656 0 = true := by decide +kernel
theorem at11656p1 : part 11656 1 = true := by decide +kernel
theorem at11656p2 : part 11656 2 = true := by decide +kernel
theorem at11656p3 : part 11656 3 = true := by decide +kernel
theorem tested11656 : Done 11656 11657 := one (join at11656p0 at11656p1 at11656p2 at11656p3)
theorem at11657 : job kept 11657 = true := by decide +kernel
theorem tested11657 : Done 11657 11658 := one at11657
theorem at11658 : job kept 11658 = true := by decide +kernel
theorem tested11658 : Done 11658 11659 := one at11658
theorem at11659 : job kept 11659 = true := by decide +kernel
theorem tested11659 : Done 11659 11660 := one at11659
theorem at11660 : job kept 11660 = true := by decide +kernel
theorem tested11660 : Done 11660 11661 := one at11660
theorem at11661 : job kept 11661 = true := by decide +kernel
theorem tested11661 : Done 11661 11662 := one at11661
theorem at11662 : job kept 11662 = true := by decide +kernel
theorem tested11662 : Done 11662 11663 := one at11662
theorem at11663 : job kept 11663 = true := by decide +kernel
theorem tested11663 : Done 11663 11664 := one at11663
theorem at11664p0 : part 11664 0 = true := by decide +kernel
theorem at11664p1 : part 11664 1 = true := by decide +kernel
theorem at11664p2 : part 11664 2 = true := by decide +kernel
theorem at11664p3 : part 11664 3 = true := by decide +kernel
theorem tested11664 : Done 11664 11665 := one (join at11664p0 at11664p1 at11664p2 at11664p3)
theorem at11665p0 : part 11665 0 = true := by decide +kernel
theorem at11665p1 : part 11665 1 = true := by decide +kernel
theorem at11665p2 : part 11665 2 = true := by decide +kernel
theorem at11665p3 : part 11665 3 = true := by decide +kernel
theorem tested11665 : Done 11665 11666 := one (join at11665p0 at11665p1 at11665p2 at11665p3)
theorem at11666 : batch kept 11666 2 = true := by decide +kernel
theorem tested11666 : Done 11666 11668 := lane at11666
theorem at11668p0 : part 11668 0 = true := by decide +kernel
theorem at11668p1 : part 11668 1 = true := by decide +kernel
theorem at11668p2 : part 11668 2 = true := by decide +kernel
theorem at11668p3 : part 11668 3 = true := by decide +kernel
theorem tested11668 : Done 11668 11669 := one (join at11668p0 at11668p1 at11668p2 at11668p3)
theorem at11669 : job kept 11669 = true := by decide +kernel
theorem tested11669 : Done 11669 11670 := one at11669
theorem at11670 : job kept 11670 = true := by decide +kernel
theorem tested11670 : Done 11670 11671 := one at11670
theorem at11671 : job kept 11671 = true := by decide +kernel
theorem tested11671 : Done 11671 11672 := one at11671
theorem at11672 : job kept 11672 = true := by decide +kernel
theorem tested11672 : Done 11672 11673 := one at11672
theorem at11673 : job kept 11673 = true := by decide +kernel
theorem tested11673 : Done 11673 11674 := one at11673
theorem at11674p0 : part 11674 0 = true := by decide +kernel
theorem at11674p1 : part 11674 1 = true := by decide +kernel
theorem at11674p2 : part 11674 2 = true := by decide +kernel
theorem at11674p3 : part 11674 3 = true := by decide +kernel
theorem tested11674 : Done 11674 11675 := one (join at11674p0 at11674p1 at11674p2 at11674p3)
theorem at11675 : job kept 11675 = true := by decide +kernel
theorem tested11675 : Done 11675 11676 := one at11675
theorem at11676 : job kept 11676 = true := by decide +kernel
theorem tested11676 : Done 11676 11677 := one at11676
theorem at11677 : job kept 11677 = true := by decide +kernel
theorem tested11677 : Done 11677 11678 := one at11677
theorem at11678 : job kept 11678 = true := by decide +kernel
theorem tested11678 : Done 11678 11679 := one at11678
theorem at11679 : job kept 11679 = true := by decide +kernel
theorem tested11679 : Done 11679 11680 := one at11679
theorem at11680p0 : part 11680 0 = true := by decide +kernel
theorem at11680p1 : part 11680 1 = true := by decide +kernel
theorem at11680p2 : part 11680 2 = true := by decide +kernel
theorem at11680p3 : part 11680 3 = true := by decide +kernel
theorem tested11680 : Done 11680 11681 := one (join at11680p0 at11680p1 at11680p2 at11680p3)
theorem at11681 : job kept 11681 = true := by decide +kernel
theorem tested11681 : Done 11681 11682 := one at11681
theorem at11682 : job kept 11682 = true := by decide +kernel
theorem tested11682 : Done 11682 11683 := one at11682
theorem at11683 : job kept 11683 = true := by decide +kernel
theorem tested11683 : Done 11683 11684 := one at11683
theorem at11684 : job kept 11684 = true := by decide +kernel
theorem tested11684 : Done 11684 11685 := one at11684
theorem at11685 : job kept 11685 = true := by decide +kernel
theorem tested11685 : Done 11685 11686 := one at11685
theorem at11686p0 : part 11686 0 = true := by decide +kernel
theorem at11686p1 : part 11686 1 = true := by decide +kernel
theorem at11686p2 : part 11686 2 = true := by decide +kernel
theorem at11686p3 : part 11686 3 = true := by decide +kernel
theorem tested11686 : Done 11686 11687 := one (join at11686p0 at11686p1 at11686p2 at11686p3)
theorem at11687 : job kept 11687 = true := by decide +kernel
theorem tested11687 : Done 11687 11688 := one at11687
theorem at11688 : job kept 11688 = true := by decide +kernel
theorem tested11688 : Done 11688 11689 := one at11688
theorem at11689p0 : part 11689 0 = true := by decide +kernel
theorem at11689p1 : part 11689 1 = true := by decide +kernel
theorem at11689p2 : part 11689 2 = true := by decide +kernel
theorem at11689p3 : part 11689 3 = true := by decide +kernel
theorem tested11689 : Done 11689 11690 := one (join at11689p0 at11689p1 at11689p2 at11689p3)
theorem at11690 : job kept 11690 = true := by decide +kernel
theorem tested11690 : Done 11690 11691 := one at11690
theorem at11691 : job kept 11691 = true := by decide +kernel
theorem tested11691 : Done 11691 11692 := one at11691
theorem at11692p0 : part 11692 0 = true := by decide +kernel
theorem at11692p1 : part 11692 1 = true := by decide +kernel
theorem at11692p2 : part 11692 2 = true := by decide +kernel
theorem at11692p3 : part 11692 3 = true := by decide +kernel
theorem tested11692 : Done 11692 11693 := one (join at11692p0 at11692p1 at11692p2 at11692p3)
theorem at11693 : job kept 11693 = true := by decide +kernel
theorem tested11693 : Done 11693 11694 := one at11693
theorem at11694 : job kept 11694 = true := by decide +kernel
theorem tested11694 : Done 11694 11695 := one at11694
theorem at11695 : job kept 11695 = true := by decide +kernel
theorem tested11695 : Done 11695 11696 := one at11695
theorem at11696 : job kept 11696 = true := by decide +kernel
theorem tested11696 : Done 11696 11697 := one at11696
theorem at11697 : job kept 11697 = true := by decide +kernel
theorem tested11697 : Done 11697 11698 := one at11697
theorem at11698 : job kept 11698 = true := by decide +kernel
theorem tested11698 : Done 11698 11699 := one at11698
theorem at11699 : job kept 11699 = true := by decide +kernel
theorem tested11699 : Done 11699 11700 := one at11699
theorem at11700 : job kept 11700 = true := by decide +kernel
theorem tested11700 : Done 11700 11701 := one at11700
theorem at11701 : job kept 11701 = true := by decide +kernel
theorem tested11701 : Done 11701 11702 := one at11701
theorem at11702 : batch kept 11702 2 = true := by decide +kernel
theorem tested11702 : Done 11702 11704 := lane at11702
theorem at11704p0 : part 11704 0 = true := by decide +kernel
theorem at11704p1 : part 11704 1 = true := by decide +kernel
theorem at11704p2 : part 11704 2 = true := by decide +kernel
theorem at11704p3 : part 11704 3 = true := by decide +kernel
theorem tested11704 : Done 11704 11705 := one (join at11704p0 at11704p1 at11704p2 at11704p3)
theorem at11705 : job kept 11705 = true := by decide +kernel
theorem tested11705 : Done 11705 11706 := one at11705
theorem at11706p0 : part 11706 0 = true := by decide +kernel
theorem at11706p1 : part 11706 1 = true := by decide +kernel
theorem at11706p2 : part 11706 2 = true := by decide +kernel
theorem at11706p3 : part 11706 3 = true := by decide +kernel
theorem tested11706 : Done 11706 11707 := one (join at11706p0 at11706p1 at11706p2 at11706p3)
theorem at11707 : batch kept 11707 2 = true := by decide +kernel
theorem tested11707 : Done 11707 11709 := lane at11707
theorem at11709 : job kept 11709 = true := by decide +kernel
theorem tested11709 : Done 11709 11710 := one at11709
theorem at11710p0 : part 11710 0 = true := by decide +kernel
theorem at11710p1 : part 11710 1 = true := by decide +kernel
theorem at11710p2 : part 11710 2 = true := by decide +kernel
theorem at11710p3 : part 11710 3 = true := by decide +kernel
theorem tested11710 : Done 11710 11711 := one (join at11710p0 at11710p1 at11710p2 at11710p3)
theorem at11711 : job kept 11711 = true := by decide +kernel
theorem tested11711 : Done 11711 11712 := one at11711
theorem at11712 : job kept 11712 = true := by decide +kernel
theorem tested11712 : Done 11712 11713 := one at11712
theorem at11713p0 : part 11713 0 = true := by decide +kernel
theorem at11713p1 : part 11713 1 = true := by decide +kernel
theorem at11713p2 : part 11713 2 = true := by decide +kernel
theorem at11713p3 : part 11713 3 = true := by decide +kernel
theorem tested11713 : Done 11713 11714 := one (join at11713p0 at11713p1 at11713p2 at11713p3)
theorem at11714 : job kept 11714 = true := by decide +kernel
theorem tested11714 : Done 11714 11715 := one at11714
theorem at11715 : job kept 11715 = true := by decide +kernel
theorem tested11715 : Done 11715 11716 := one at11715
theorem at11716p0 : part 11716 0 = true := by decide +kernel
theorem at11716p1 : part 11716 1 = true := by decide +kernel
theorem at11716p2 : part 11716 2 = true := by decide +kernel
theorem at11716p3 : part 11716 3 = true := by decide +kernel
theorem tested11716 : Done 11716 11717 := one (join at11716p0 at11716p1 at11716p2 at11716p3)
theorem at11717 : batch kept 11717 2 = true := by decide +kernel
theorem tested11717 : Done 11717 11719 := lane at11717
theorem at11719 : job kept 11719 = true := by decide +kernel
theorem tested11719 : Done 11719 11720 := one at11719
theorem at11720 : job kept 11720 = true := by decide +kernel
theorem tested11720 : Done 11720 11721 := one at11720
theorem at11721p0 : part 11721 0 = true := by decide +kernel
theorem at11721p1 : part 11721 1 = true := by decide +kernel
theorem at11721p2 : part 11721 2 = true := by decide +kernel
theorem at11721p3 : part 11721 3 = true := by decide +kernel
theorem tested11721 : Done 11721 11722 := one (join at11721p0 at11721p1 at11721p2 at11721p3)
theorem at11722 : job kept 11722 = true := by decide +kernel
theorem tested11722 : Done 11722 11723 := one at11722
theorem at11723 : job kept 11723 = true := by decide +kernel
theorem tested11723 : Done 11723 11724 := one at11723
theorem at11724p0 : part 11724 0 = true := by decide +kernel
theorem at11724p1 : part 11724 1 = true := by decide +kernel
theorem at11724p2 : part 11724 2 = true := by decide +kernel
theorem at11724p3 : part 11724 3 = true := by decide +kernel
theorem tested11724 : Done 11724 11725 := one (join at11724p0 at11724p1 at11724p2 at11724p3)
theorem at11725 : job kept 11725 = true := by decide +kernel
theorem tested11725 : Done 11725 11726 := one at11725
theorem at11726 : job kept 11726 = true := by decide +kernel
theorem tested11726 : Done 11726 11727 := one at11726
theorem at11727 : job kept 11727 = true := by decide +kernel
theorem tested11727 : Done 11727 11728 := one at11727
theorem at11728 : job kept 11728 = true := by decide +kernel
theorem tested11728 : Done 11728 11729 := one at11728
theorem at11729 : job kept 11729 = true := by decide +kernel
theorem tested11729 : Done 11729 11730 := one at11729
theorem at11730 : job kept 11730 = true := by decide +kernel
theorem tested11730 : Done 11730 11731 := one at11730
theorem at11731 : job kept 11731 = true := by decide +kernel
theorem tested11731 : Done 11731 11732 := one at11731
theorem at11732 : job kept 11732 = true := by decide +kernel
theorem tested11732 : Done 11732 11733 := one at11732
theorem at11733 : job kept 11733 = true := by decide +kernel
theorem tested11733 : Done 11733 11734 := one at11733
theorem at11734p0 : part 11734 0 = true := by decide +kernel
theorem at11734p1 : part 11734 1 = true := by decide +kernel
theorem at11734p2 : part 11734 2 = true := by decide +kernel
theorem at11734p3 : part 11734 3 = true := by decide +kernel
theorem tested11734 : Done 11734 11735 := one (join at11734p0 at11734p1 at11734p2 at11734p3)
theorem at11735 : job kept 11735 = true := by decide +kernel
theorem tested11735 : Done 11735 11736 := one at11735
theorem at11736 : job kept 11736 = true := by decide +kernel
theorem tested11736 : Done 11736 11737 := one at11736
theorem at11737p0 : part 11737 0 = true := by decide +kernel
theorem at11737p1 : part 11737 1 = true := by decide +kernel
theorem at11737p2 : part 11737 2 = true := by decide +kernel
theorem at11737p3 : part 11737 3 = true := by decide +kernel
theorem tested11737 : Done 11737 11738 := one (join at11737p0 at11737p1 at11737p2 at11737p3)
theorem at11738 : batch kept 11738 2 = true := by decide +kernel
theorem tested11738 : Done 11738 11740 := lane at11738
theorem at11740p0 : part 11740 0 = true := by decide +kernel
theorem at11740p1 : part 11740 1 = true := by decide +kernel
theorem at11740p2 : part 11740 2 = true := by decide +kernel
theorem at11740p3 : part 11740 3 = true := by decide +kernel
theorem tested11740 : Done 11740 11741 := one (join at11740p0 at11740p1 at11740p2 at11740p3)
theorem at11741 : job kept 11741 = true := by decide +kernel
theorem tested11741 : Done 11741 11742 := one at11741
theorem at11742 : job kept 11742 = true := by decide +kernel
theorem tested11742 : Done 11742 11743 := one at11742
theorem at11743 : job kept 11743 = true := by decide +kernel
theorem tested11743 : Done 11743 11744 := one at11743
theorem at11744 : job kept 11744 = true := by decide +kernel
theorem tested11744 : Done 11744 11745 := one at11744
theorem at11745p0 : part 11745 0 = true := by decide +kernel
theorem at11745p1 : part 11745 1 = true := by decide +kernel
theorem at11745p2 : part 11745 2 = true := by decide +kernel
theorem at11745p3 : part 11745 3 = true := by decide +kernel
theorem tested11745 : Done 11745 11746 := one (join at11745p0 at11745p1 at11745p2 at11745p3)
theorem at11746p0 : part 11746 0 = true := by decide +kernel
theorem at11746p1 : part 11746 1 = true := by decide +kernel
theorem at11746p2 : part 11746 2 = true := by decide +kernel
theorem at11746p3 : part 11746 3 = true := by decide +kernel
theorem tested11746 : Done 11746 11747 := one (join at11746p0 at11746p1 at11746p2 at11746p3)
theorem at11747 : job kept 11747 = true := by decide +kernel
theorem tested11747 : Done 11747 11748 := one at11747
theorem at11748 : job kept 11748 = true := by decide +kernel
theorem tested11748 : Done 11748 11749 := one at11748
theorem at11749 : job kept 11749 = true := by decide +kernel
theorem tested11749 : Done 11749 11750 := one at11749
theorem at11750 : job kept 11750 = true := by decide +kernel
theorem tested11750 : Done 11750 11751 := one at11750
theorem at11751 : job kept 11751 = true := by decide +kernel
theorem tested11751 : Done 11751 11752 := one at11751
theorem at11752p0 : part 11752 0 = true := by decide +kernel
theorem at11752p1 : part 11752 1 = true := by decide +kernel
theorem at11752p2 : part 11752 2 = true := by decide +kernel
theorem at11752p3 : part 11752 3 = true := by decide +kernel
theorem tested11752 : Done 11752 11753 := one (join at11752p0 at11752p1 at11752p2 at11752p3)
theorem at11753 : job kept 11753 = true := by decide +kernel
theorem tested11753 : Done 11753 11754 := one at11753
theorem at11754 : job kept 11754 = true := by decide +kernel
theorem tested11754 : Done 11754 11755 := one at11754
theorem at11755 : job kept 11755 = true := by decide +kernel
theorem tested11755 : Done 11755 11756 := one at11755
theorem at11756 : batch kept 11756 2 = true := by decide +kernel
theorem tested11756 : Done 11756 11758 := lane at11756
theorem at11758 : job kept 11758 = true := by decide +kernel
theorem tested11758 : Done 11758 11759 := one at11758
theorem at11759 : job kept 11759 = true := by decide +kernel
theorem tested11759 : Done 11759 11760 := one at11759
theorem at11760 : job kept 11760 = true := by decide +kernel
theorem tested11760 : Done 11760 11761 := one at11760
theorem at11761p0 : part 11761 0 = true := by decide +kernel
theorem at11761p1 : part 11761 1 = true := by decide +kernel
theorem at11761p2 : part 11761 2 = true := by decide +kernel
theorem at11761p3 : part 11761 3 = true := by decide +kernel
theorem tested11761 : Done 11761 11762 := one (join at11761p0 at11761p1 at11761p2 at11761p3)
theorem at11762 : batch kept 11762 2 = true := by decide +kernel
theorem tested11762 : Done 11762 11764 := lane at11762
theorem at11764p0 : part 11764 0 = true := by decide +kernel
theorem at11764p1 : part 11764 1 = true := by decide +kernel
theorem at11764p2 : part 11764 2 = true := by decide +kernel
theorem at11764p3 : part 11764 3 = true := by decide +kernel
theorem tested11764 : Done 11764 11765 := one (join at11764p0 at11764p1 at11764p2 at11764p3)
theorem at11765 : job kept 11765 = true := by decide +kernel
theorem tested11765 : Done 11765 11766 := one at11765
theorem at11766 : job kept 11766 = true := by decide +kernel
theorem tested11766 : Done 11766 11767 := one at11766

theorem page11601 : Done 11601 11767 :=
  (pair (pair (pair (pair (pair (pair (pair tested11601 tested11602) (pair tested11603 tested11604)) (pair (pair tested11605 tested11606) (pair tested11607 (pair tested11608 tested11609)))) (pair (pair (pair tested11610 tested11611) (pair tested11612 (pair tested11614 tested11615))) (pair (pair tested11616 tested11617) (pair tested11618 (pair tested11619 tested11620))))) (pair (pair (pair (pair tested11621 tested11622) (pair tested11623 (pair tested11624 tested11625))) (pair (pair tested11626 tested11627) (pair tested11628 (pair tested11629 tested11630)))) (pair (pair (pair tested11632 tested11633) (pair tested11634 (pair tested11635 tested11636))) (pair (pair tested11637 tested11638) (pair tested11639 (pair tested11640 tested11641)))))) (pair (pair (pair (pair (pair tested11642 tested11643) (pair tested11644 tested11645)) (pair (pair tested11646 tested11647) (pair tested11648 (pair tested11649 tested11650)))) (pair (pair (pair tested11651 tested11652) (pair tested11653 (pair tested11654 tested11655))) (pair (pair tested11656 tested11657) (pair tested11658 (pair tested11659 tested11660))))) (pair (pair (pair (pair tested11661 tested11662) (pair tested11663 (pair tested11664 tested11665))) (pair (pair tested11666 tested11668) (pair tested11669 (pair tested11670 tested11671)))) (pair (pair (pair tested11672 tested11673) (pair tested11674 (pair tested11675 tested11676))) (pair (pair tested11677 tested11678) (pair tested11679 (pair tested11680 tested11681))))))) (pair (pair (pair (pair (pair (pair tested11682 tested11683) (pair tested11684 tested11685)) (pair (pair tested11686 tested11687) (pair tested11688 (pair tested11689 tested11690)))) (pair (pair (pair tested11691 tested11692) (pair tested11693 (pair tested11694 tested11695))) (pair (pair tested11696 tested11697) (pair tested11698 (pair tested11699 tested11700))))) (pair (pair (pair (pair tested11701 tested11702) (pair tested11704 (pair tested11705 tested11706))) (pair (pair tested11707 tested11709) (pair tested11710 (pair tested11711 tested11712)))) (pair (pair (pair tested11713 tested11714) (pair tested11715 (pair tested11716 tested11717))) (pair (pair tested11719 tested11720) (pair tested11721 (pair tested11722 tested11723)))))) (pair (pair (pair (pair (pair tested11724 tested11725) (pair tested11726 (pair tested11727 tested11728))) (pair (pair tested11729 tested11730) (pair tested11731 (pair tested11732 tested11733)))) (pair (pair (pair tested11734 tested11735) (pair tested11736 (pair tested11737 tested11738))) (pair (pair tested11740 tested11741) (pair tested11742 (pair tested11743 tested11744))))) (pair (pair (pair (pair tested11745 tested11746) (pair tested11747 (pair tested11748 tested11749))) (pair (pair tested11750 tested11751) (pair tested11752 (pair tested11753 tested11754)))) (pair (pair (pair tested11755 tested11756) (pair tested11758 (pair tested11759 tested11760))) (pair (pair tested11761 tested11762) (pair tested11764 (pair tested11765 tested11766))))))))

end A366724.Junco
#print axioms A366724.Junco.page11601
