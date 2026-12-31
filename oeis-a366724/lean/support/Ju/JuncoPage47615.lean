import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at47615 : job kept 47615 = true := by decide +kernel
theorem tested47615 : Done 47615 47616 := one at47615
theorem at47616p0 : part 47616 0 = true := by decide +kernel
theorem at47616p1 : part 47616 1 = true := by decide +kernel
theorem at47616p2 : part 47616 2 = true := by decide +kernel
theorem at47616p3 : part 47616 3 = true := by decide +kernel
theorem tested47616 : Done 47616 47617 := one (join at47616p0 at47616p1 at47616p2 at47616p3)
theorem at47617 : job kept 47617 = true := by decide +kernel
theorem tested47617 : Done 47617 47618 := one at47617
theorem at47618 : batch kept 47618 2 = true := by decide +kernel
theorem tested47618 : Done 47618 47620 := lane at47618
theorem at47620p0 : part 47620 0 = true := by decide +kernel
theorem at47620p1 : part 47620 1 = true := by decide +kernel
theorem at47620p2 : part 47620 2 = true := by decide +kernel
theorem at47620p3 : part 47620 3 = true := by decide +kernel
theorem tested47620 : Done 47620 47621 := one (join at47620p0 at47620p1 at47620p2 at47620p3)
theorem at47621 : batch kept 47621 2 = true := by decide +kernel
theorem tested47621 : Done 47621 47623 := lane at47621
theorem at47623 : job kept 47623 = true := by decide +kernel
theorem tested47623 : Done 47623 47624 := one at47623
theorem at47624 : job kept 47624 = true := by decide +kernel
theorem tested47624 : Done 47624 47625 := one at47624
theorem at47625 : job kept 47625 = true := by decide +kernel
theorem tested47625 : Done 47625 47626 := one at47625
theorem at47626 : job kept 47626 = true := by decide +kernel
theorem tested47626 : Done 47626 47627 := one at47626
theorem at47627 : batch kept 47627 2 = true := by decide +kernel
theorem tested47627 : Done 47627 47629 := lane at47627
theorem at47629 : job kept 47629 = true := by decide +kernel
theorem tested47629 : Done 47629 47630 := one at47629
theorem at47630 : batch kept 47630 2 = true := by decide +kernel
theorem tested47630 : Done 47630 47632 := lane at47630
theorem at47632 : job kept 47632 = true := by decide +kernel
theorem tested47632 : Done 47632 47633 := one at47632
theorem at47633 : job kept 47633 = true := by decide +kernel
theorem tested47633 : Done 47633 47634 := one at47633
theorem at47634p0 : part 47634 0 = true := by decide +kernel
theorem at47634p1 : part 47634 1 = true := by decide +kernel
theorem at47634p2 : part 47634 2 = true := by decide +kernel
theorem at47634p3 : part 47634 3 = true := by decide +kernel
theorem tested47634 : Done 47634 47635 := one (join at47634p0 at47634p1 at47634p2 at47634p3)
theorem at47635 : job kept 47635 = true := by decide +kernel
theorem tested47635 : Done 47635 47636 := one at47635
theorem at47636 : job kept 47636 = true := by decide +kernel
theorem tested47636 : Done 47636 47637 := one at47636
theorem at47637 : job kept 47637 = true := by decide +kernel
theorem tested47637 : Done 47637 47638 := one at47637
theorem at47638 : job kept 47638 = true := by decide +kernel
theorem tested47638 : Done 47638 47639 := one at47638
theorem at47639 : job kept 47639 = true := by decide +kernel
theorem tested47639 : Done 47639 47640 := one at47639
theorem at47640 : job kept 47640 = true := by decide +kernel
theorem tested47640 : Done 47640 47641 := one at47640
theorem at47641p0 : part 47641 0 = true := by decide +kernel
theorem at47641p1 : part 47641 1 = true := by decide +kernel
theorem at47641p2 : part 47641 2 = true := by decide +kernel
theorem at47641p3 : part 47641 3 = true := by decide +kernel
theorem tested47641 : Done 47641 47642 := one (join at47641p0 at47641p1 at47641p2 at47641p3)
theorem at47642 : batch kept 47642 2 = true := by decide +kernel
theorem tested47642 : Done 47642 47644 := lane at47642
theorem at47644p0 : part 47644 0 = true := by decide +kernel
theorem at47644p1 : part 47644 1 = true := by decide +kernel
theorem at47644p2 : part 47644 2 = true := by decide +kernel
theorem at47644p3 : part 47644 3 = true := by decide +kernel
theorem tested47644 : Done 47644 47645 := one (join at47644p0 at47644p1 at47644p2 at47644p3)
theorem at47645 : job kept 47645 = true := by decide +kernel
theorem tested47645 : Done 47645 47646 := one at47645
theorem at47646 : job kept 47646 = true := by decide +kernel
theorem tested47646 : Done 47646 47647 := one at47646
theorem at47647 : batch kept 47647 2 = true := by decide +kernel
theorem tested47647 : Done 47647 47649 := lane at47647
theorem at47649 : job kept 47649 = true := by decide +kernel
theorem tested47649 : Done 47649 47650 := one at47649
theorem at47650p0 : part 47650 0 = true := by decide +kernel
theorem at47650p1 : part 47650 1 = true := by decide +kernel
theorem at47650p2 : part 47650 2 = true := by decide +kernel
theorem at47650p3 : part 47650 3 = true := by decide +kernel
theorem tested47650 : Done 47650 47651 := one (join at47650p0 at47650p1 at47650p2 at47650p3)
theorem at47651 : job kept 47651 = true := by decide +kernel
theorem tested47651 : Done 47651 47652 := one at47651
theorem at47652 : job kept 47652 = true := by decide +kernel
theorem tested47652 : Done 47652 47653 := one at47652
theorem at47653 : batch kept 47653 2 = true := by decide +kernel
theorem tested47653 : Done 47653 47655 := lane at47653
theorem at47655 : job kept 47655 = true := by decide +kernel
theorem tested47655 : Done 47655 47656 := one at47655
theorem at47656p0 : part 47656 0 = true := by decide +kernel
theorem at47656p1 : part 47656 1 = true := by decide +kernel
theorem at47656p2 : part 47656 2 = true := by decide +kernel
theorem at47656p3 : part 47656 3 = true := by decide +kernel
theorem tested47656 : Done 47656 47657 := one (join at47656p0 at47656p1 at47656p2 at47656p3)
theorem at47657 : job kept 47657 = true := by decide +kernel
theorem tested47657 : Done 47657 47658 := one at47657
theorem at47658 : job kept 47658 = true := by decide +kernel
theorem tested47658 : Done 47658 47659 := one at47658
theorem at47659 : job kept 47659 = true := by decide +kernel
theorem tested47659 : Done 47659 47660 := one at47659
theorem at47660 : job kept 47660 = true := by decide +kernel
theorem tested47660 : Done 47660 47661 := one at47660
theorem at47661 : job kept 47661 = true := by decide +kernel
theorem tested47661 : Done 47661 47662 := one at47661
theorem at47662 : job kept 47662 = true := by decide +kernel
theorem tested47662 : Done 47662 47663 := one at47662
theorem at47663 : job kept 47663 = true := by decide +kernel
theorem tested47663 : Done 47663 47664 := one at47663
theorem at47664p0 : part 47664 0 = true := by decide +kernel
theorem at47664p1 : part 47664 1 = true := by decide +kernel
theorem at47664p2 : part 47664 2 = true := by decide +kernel
theorem at47664p3 : part 47664 3 = true := by decide +kernel
theorem tested47664 : Done 47664 47665 := one (join at47664p0 at47664p1 at47664p2 at47664p3)
theorem at47665p0 : part 47665 0 = true := by decide +kernel
theorem at47665p1 : part 47665 1 = true := by decide +kernel
theorem at47665p2 : part 47665 2 = true := by decide +kernel
theorem at47665p3 : part 47665 3 = true := by decide +kernel
theorem tested47665 : Done 47665 47666 := one (join at47665p0 at47665p1 at47665p2 at47665p3)
theorem at47666 : batch kept 47666 2 = true := by decide +kernel
theorem tested47666 : Done 47666 47668 := lane at47666
theorem at47668 : job kept 47668 = true := by decide +kernel
theorem tested47668 : Done 47668 47669 := one at47668
theorem at47669 : job kept 47669 = true := by decide +kernel
theorem tested47669 : Done 47669 47670 := one at47669
theorem at47670 : job kept 47670 = true := by decide +kernel
theorem tested47670 : Done 47670 47671 := one at47670
theorem at47671 : job kept 47671 = true := by decide +kernel
theorem tested47671 : Done 47671 47672 := one at47671
theorem at47672 : job kept 47672 = true := by decide +kernel
theorem tested47672 : Done 47672 47673 := one at47672
theorem at47673 : job kept 47673 = true := by decide +kernel
theorem tested47673 : Done 47673 47674 := one at47673
theorem at47674 : job kept 47674 = true := by decide +kernel
theorem tested47674 : Done 47674 47675 := one at47674
theorem at47675 : job kept 47675 = true := by decide +kernel
theorem tested47675 : Done 47675 47676 := one at47675
theorem at47676p0 : part 47676 0 = true := by decide +kernel
theorem at47676p1 : part 47676 1 = true := by decide +kernel
theorem at47676p2 : part 47676 2 = true := by decide +kernel
theorem at47676p3 : part 47676 3 = true := by decide +kernel
theorem tested47676 : Done 47676 47677 := one (join at47676p0 at47676p1 at47676p2 at47676p3)
theorem at47677 : batch kept 47677 2 = true := by decide +kernel
theorem tested47677 : Done 47677 47679 := lane at47677
theorem at47679 : job kept 47679 = true := by decide +kernel
theorem tested47679 : Done 47679 47680 := one at47679
theorem at47680p0 : part 47680 0 = true := by decide +kernel
theorem at47680p1 : part 47680 1 = true := by decide +kernel
theorem at47680p2 : part 47680 2 = true := by decide +kernel
theorem at47680p3 : part 47680 3 = true := by decide +kernel
theorem tested47680 : Done 47680 47681 := one (join at47680p0 at47680p1 at47680p2 at47680p3)
theorem at47681 : job kept 47681 = true := by decide +kernel
theorem tested47681 : Done 47681 47682 := one at47681
theorem at47682 : job kept 47682 = true := by decide +kernel
theorem tested47682 : Done 47682 47683 := one at47682
theorem at47683 : job kept 47683 = true := by decide +kernel
theorem tested47683 : Done 47683 47684 := one at47683
theorem at47684 : job kept 47684 = true := by decide +kernel
theorem tested47684 : Done 47684 47685 := one at47684
theorem at47685 : job kept 47685 = true := by decide +kernel
theorem tested47685 : Done 47685 47686 := one at47685
theorem at47686p0 : part 47686 0 = true := by decide +kernel
theorem at47686p1 : part 47686 1 = true := by decide +kernel
theorem at47686p2 : part 47686 2 = true := by decide +kernel
theorem at47686p3 : part 47686 3 = true := by decide +kernel
theorem tested47686 : Done 47686 47687 := one (join at47686p0 at47686p1 at47686p2 at47686p3)
theorem at47687 : job kept 47687 = true := by decide +kernel
theorem tested47687 : Done 47687 47688 := one at47687
theorem at47688 : job kept 47688 = true := by decide +kernel
theorem tested47688 : Done 47688 47689 := one at47688
theorem at47689p0 : part 47689 0 = true := by decide +kernel
theorem at47689p1 : part 47689 1 = true := by decide +kernel
theorem at47689p2 : part 47689 2 = true := by decide +kernel
theorem at47689p3 : part 47689 3 = true := by decide +kernel
theorem tested47689 : Done 47689 47690 := one (join at47689p0 at47689p1 at47689p2 at47689p3)
theorem at47690 : batch kept 47690 2 = true := by decide +kernel
theorem tested47690 : Done 47690 47692 := lane at47690
theorem at47692p0 : part 47692 0 = true := by decide +kernel
theorem at47692p1 : part 47692 1 = true := by decide +kernel
theorem at47692p2 : part 47692 2 = true := by decide +kernel
theorem at47692p3 : part 47692 3 = true := by decide +kernel
theorem tested47692 : Done 47692 47693 := one (join at47692p0 at47692p1 at47692p2 at47692p3)
theorem at47693 : job kept 47693 = true := by decide +kernel
theorem tested47693 : Done 47693 47694 := one at47693
theorem at47694 : job kept 47694 = true := by decide +kernel
theorem tested47694 : Done 47694 47695 := one at47694
theorem at47695 : job kept 47695 = true := by decide +kernel
theorem tested47695 : Done 47695 47696 := one at47695
theorem at47696 : job kept 47696 = true := by decide +kernel
theorem tested47696 : Done 47696 47697 := one at47696
theorem at47697p0 : part 47697 0 = true := by decide +kernel
theorem at47697p1 : part 47697 1 = true := by decide +kernel
theorem at47697p2 : part 47697 2 = true := by decide +kernel
theorem at47697p3 : part 47697 3 = true := by decide +kernel
theorem tested47697 : Done 47697 47698 := one (join at47697p0 at47697p1 at47697p2 at47697p3)
theorem at47698 : job kept 47698 = true := by decide +kernel
theorem tested47698 : Done 47698 47699 := one at47698
theorem at47699 : job kept 47699 = true := by decide +kernel
theorem tested47699 : Done 47699 47700 := one at47699
theorem at47700p0 : part 47700 0 = true := by decide +kernel
theorem at47700p1 : part 47700 1 = true := by decide +kernel
theorem at47700p2 : part 47700 2 = true := by decide +kernel
theorem at47700p3 : part 47700 3 = true := by decide +kernel
theorem tested47700 : Done 47700 47701 := one (join at47700p0 at47700p1 at47700p2 at47700p3)
theorem at47701 : job kept 47701 = true := by decide +kernel
theorem tested47701 : Done 47701 47702 := one at47701
theorem at47702 : batch kept 47702 2 = true := by decide +kernel
theorem tested47702 : Done 47702 47704 := lane at47702
theorem at47704p0 : part 47704 0 = true := by decide +kernel
theorem at47704p1 : part 47704 1 = true := by decide +kernel
theorem at47704p2 : part 47704 2 = true := by decide +kernel
theorem at47704p3 : part 47704 3 = true := by decide +kernel
theorem tested47704 : Done 47704 47705 := one (join at47704p0 at47704p1 at47704p2 at47704p3)
theorem at47705 : job kept 47705 = true := by decide +kernel
theorem tested47705 : Done 47705 47706 := one at47705
theorem at47706p0 : part 47706 0 = true := by decide +kernel
theorem at47706p1 : part 47706 1 = true := by decide +kernel
theorem at47706p2 : part 47706 2 = true := by decide +kernel
theorem at47706p3 : part 47706 3 = true := by decide +kernel
theorem tested47706 : Done 47706 47707 := one (join at47706p0 at47706p1 at47706p2 at47706p3)
theorem at47707 : job kept 47707 = true := by decide +kernel
theorem tested47707 : Done 47707 47708 := one at47707
theorem at47708 : batch kept 47708 2 = true := by decide +kernel
theorem tested47708 : Done 47708 47710 := lane at47708
theorem at47710 : job kept 47710 = true := by decide +kernel
theorem tested47710 : Done 47710 47711 := one at47710
theorem at47711 : batch kept 47711 2 = true := by decide +kernel
theorem tested47711 : Done 47711 47713 := lane at47711
theorem at47713p0 : part 47713 0 = true := by decide +kernel
theorem at47713p1 : part 47713 1 = true := by decide +kernel
theorem at47713p2 : part 47713 2 = true := by decide +kernel
theorem at47713p3 : part 47713 3 = true := by decide +kernel
theorem tested47713 : Done 47713 47714 := one (join at47713p0 at47713p1 at47713p2 at47713p3)
theorem at47714 : job kept 47714 = true := by decide +kernel
theorem tested47714 : Done 47714 47715 := one at47714
theorem at47715 : job kept 47715 = true := by decide +kernel
theorem tested47715 : Done 47715 47716 := one at47715
theorem at47716p0 : part 47716 0 = true := by decide +kernel
theorem at47716p1 : part 47716 1 = true := by decide +kernel
theorem at47716p2 : part 47716 2 = true := by decide +kernel
theorem at47716p3 : part 47716 3 = true := by decide +kernel
theorem tested47716 : Done 47716 47717 := one (join at47716p0 at47716p1 at47716p2 at47716p3)
theorem at47717 : batch kept 47717 2 = true := by decide +kernel
theorem tested47717 : Done 47717 47719 := lane at47717
theorem at47719 : job kept 47719 = true := by decide +kernel
theorem tested47719 : Done 47719 47720 := one at47719
theorem at47720 : job kept 47720 = true := by decide +kernel
theorem tested47720 : Done 47720 47721 := one at47720
theorem at47721p0 : part 47721 0 = true := by decide +kernel
theorem at47721p1 : part 47721 1 = true := by decide +kernel
theorem at47721p2 : part 47721 2 = true := by decide +kernel
theorem at47721p3 : part 47721 3 = true := by decide +kernel
theorem tested47721 : Done 47721 47722 := one (join at47721p0 at47721p1 at47721p2 at47721p3)
theorem at47722 : job kept 47722 = true := by decide +kernel
theorem tested47722 : Done 47722 47723 := one at47722
theorem at47723 : job kept 47723 = true := by decide +kernel
theorem tested47723 : Done 47723 47724 := one at47723
theorem at47724 : job kept 47724 = true := by decide +kernel
theorem tested47724 : Done 47724 47725 := one at47724
theorem at47725 : job kept 47725 = true := by decide +kernel
theorem tested47725 : Done 47725 47726 := one at47725
theorem at47726 : batch kept 47726 2 = true := by decide +kernel
theorem tested47726 : Done 47726 47728 := lane at47726
theorem at47728p0 : part 47728 0 = true := by decide +kernel
theorem at47728p1 : part 47728 1 = true := by decide +kernel
theorem at47728p2 : part 47728 2 = true := by decide +kernel
theorem at47728p3 : part 47728 3 = true := by decide +kernel
theorem tested47728 : Done 47728 47729 := one (join at47728p0 at47728p1 at47728p2 at47728p3)
theorem at47729 : job kept 47729 = true := by decide +kernel
theorem tested47729 : Done 47729 47730 := one at47729
theorem at47730 : job kept 47730 = true := by decide +kernel
theorem tested47730 : Done 47730 47731 := one at47730
theorem at47731 : job kept 47731 = true := by decide +kernel
theorem tested47731 : Done 47731 47732 := one at47731
theorem at47732 : batch kept 47732 2 = true := by decide +kernel
theorem tested47732 : Done 47732 47734 := lane at47732
theorem at47734p0 : part 47734 0 = true := by decide +kernel
theorem at47734p1 : part 47734 1 = true := by decide +kernel
theorem at47734p2 : part 47734 2 = true := by decide +kernel
theorem at47734p3 : part 47734 3 = true := by decide +kernel
theorem tested47734 : Done 47734 47735 := one (join at47734p0 at47734p1 at47734p2 at47734p3)
theorem at47735 : job kept 47735 = true := by decide +kernel
theorem tested47735 : Done 47735 47736 := one at47735
theorem at47736 : job kept 47736 = true := by decide +kernel
theorem tested47736 : Done 47736 47737 := one at47736
theorem at47737 : job kept 47737 = true := by decide +kernel
theorem tested47737 : Done 47737 47738 := one at47737
theorem at47738 : batch kept 47738 2 = true := by decide +kernel
theorem tested47738 : Done 47738 47740 := lane at47738
theorem at47740p0 : part 47740 0 = true := by decide +kernel
theorem at47740p1 : part 47740 1 = true := by decide +kernel
theorem at47740p2 : part 47740 2 = true := by decide +kernel
theorem at47740p3 : part 47740 3 = true := by decide +kernel
theorem tested47740 : Done 47740 47741 := one (join at47740p0 at47740p1 at47740p2 at47740p3)
theorem at47741 : job kept 47741 = true := by decide +kernel
theorem tested47741 : Done 47741 47742 := one at47741
theorem at47742 : job kept 47742 = true := by decide +kernel
theorem tested47742 : Done 47742 47743 := one at47742
theorem at47743 : batch kept 47743 2 = true := by decide +kernel
theorem tested47743 : Done 47743 47745 := lane at47743
theorem at47745 : job kept 47745 = true := by decide +kernel
theorem tested47745 : Done 47745 47746 := one at47745
theorem at47746p0 : part 47746 0 = true := by decide +kernel
theorem at47746p1 : part 47746 1 = true := by decide +kernel
theorem at47746p2 : part 47746 2 = true := by decide +kernel
theorem at47746p3 : part 47746 3 = true := by decide +kernel
theorem tested47746 : Done 47746 47747 := one (join at47746p0 at47746p1 at47746p2 at47746p3)
theorem at47747 : job kept 47747 = true := by decide +kernel
theorem tested47747 : Done 47747 47748 := one at47747
theorem at47748 : job kept 47748 = true := by decide +kernel
theorem tested47748 : Done 47748 47749 := one at47748
theorem at47749 : job kept 47749 = true := by decide +kernel
theorem tested47749 : Done 47749 47750 := one at47749
theorem at47750 : batch kept 47750 2 = true := by decide +kernel
theorem tested47750 : Done 47750 47752 := lane at47750
theorem at47752 : job kept 47752 = true := by decide +kernel
theorem tested47752 : Done 47752 47753 := one at47752
theorem at47753 : job kept 47753 = true := by decide +kernel
theorem tested47753 : Done 47753 47754 := one at47753
theorem at47754 : job kept 47754 = true := by decide +kernel
theorem tested47754 : Done 47754 47755 := one at47754
theorem at47755 : job kept 47755 = true := by decide +kernel
theorem tested47755 : Done 47755 47756 := one at47755
theorem at47756 : job kept 47756 = true := by decide +kernel
theorem tested47756 : Done 47756 47757 := one at47756
theorem at47757 : job kept 47757 = true := by decide +kernel
theorem tested47757 : Done 47757 47758 := one at47757
theorem at47758 : job kept 47758 = true := by decide +kernel
theorem tested47758 : Done 47758 47759 := one at47758
theorem at47759 : job kept 47759 = true := by decide +kernel
theorem tested47759 : Done 47759 47760 := one at47759
theorem at47760p0 : part 47760 0 = true := by decide +kernel
theorem at47760p1 : part 47760 1 = true := by decide +kernel
theorem at47760p2 : part 47760 2 = true := by decide +kernel
theorem at47760p3 : part 47760 3 = true := by decide +kernel
theorem tested47760 : Done 47760 47761 := one (join at47760p0 at47760p1 at47760p2 at47760p3)
theorem at47761p0 : part 47761 0 = true := by decide +kernel
theorem at47761p1 : part 47761 1 = true := by decide +kernel
theorem at47761p2 : part 47761 2 = true := by decide +kernel
theorem at47761p3 : part 47761 3 = true := by decide +kernel
theorem tested47761 : Done 47761 47762 := one (join at47761p0 at47761p1 at47761p2 at47761p3)
theorem at47762 : batch kept 47762 2 = true := by decide +kernel
theorem tested47762 : Done 47762 47764 := lane at47762
theorem at47764p0 : part 47764 0 = true := by decide +kernel
theorem at47764p1 : part 47764 1 = true := by decide +kernel
theorem at47764p2 : part 47764 2 = true := by decide +kernel
theorem at47764p3 : part 47764 3 = true := by decide +kernel
theorem tested47764 : Done 47764 47765 := one (join at47764p0 at47764p1 at47764p2 at47764p3)
theorem at47765 : job kept 47765 = true := by decide +kernel
theorem tested47765 : Done 47765 47766 := one at47765
theorem at47766 : job kept 47766 = true := by decide +kernel
theorem tested47766 : Done 47766 47767 := one at47766
theorem at47767 : job kept 47767 = true := by decide +kernel
theorem tested47767 : Done 47767 47768 := one at47767
theorem at47768 : job kept 47768 = true := by decide +kernel
theorem tested47768 : Done 47768 47769 := one at47768
theorem at47769p0 : part 47769 0 = true := by decide +kernel
theorem at47769p1 : part 47769 1 = true := by decide +kernel
theorem at47769p2 : part 47769 2 = true := by decide +kernel
theorem at47769p3 : part 47769 3 = true := by decide +kernel
theorem tested47769 : Done 47769 47770 := one (join at47769p0 at47769p1 at47769p2 at47769p3)
theorem at47770p0 : part 47770 0 = true := by decide +kernel
theorem at47770p1 : part 47770 1 = true := by decide +kernel
theorem at47770p2 : part 47770 2 = true := by decide +kernel
theorem at47770p3 : part 47770 3 = true := by decide +kernel
theorem tested47770 : Done 47770 47771 := one (join at47770p0 at47770p1 at47770p2 at47770p3)
theorem at47771 : batch kept 47771 2 = true := by decide +kernel
theorem tested47771 : Done 47771 47773 := lane at47771
theorem at47773 : job kept 47773 = true := by decide +kernel
theorem tested47773 : Done 47773 47774 := one at47773
theorem at47774 : batch kept 47774 2 = true := by decide +kernel
theorem tested47774 : Done 47774 47776 := lane at47774
theorem at47776p0 : part 47776 0 = true := by decide +kernel
theorem at47776p1 : part 47776 1 = true := by decide +kernel
theorem at47776p2 : part 47776 2 = true := by decide +kernel
theorem at47776p3 : part 47776 3 = true := by decide +kernel
theorem tested47776 : Done 47776 47777 := one (join at47776p0 at47776p1 at47776p2 at47776p3)
theorem at47777 : job kept 47777 = true := by decide +kernel
theorem tested47777 : Done 47777 47778 := one at47777
theorem at47778 : job kept 47778 = true := by decide +kernel
theorem tested47778 : Done 47778 47779 := one at47778
theorem at47779 : job kept 47779 = true := by decide +kernel
theorem tested47779 : Done 47779 47780 := one at47779
theorem at47780 : job kept 47780 = true := by decide +kernel
theorem tested47780 : Done 47780 47781 := one at47780
theorem at47781 : job kept 47781 = true := by decide +kernel
theorem tested47781 : Done 47781 47782 := one at47781
theorem at47782 : job kept 47782 = true := by decide +kernel
theorem tested47782 : Done 47782 47783 := one at47782
theorem at47783 : job kept 47783 = true := by decide +kernel
theorem tested47783 : Done 47783 47784 := one at47783
theorem at47784p0 : part 47784 0 = true := by decide +kernel
theorem at47784p1 : part 47784 1 = true := by decide +kernel
theorem at47784p2 : part 47784 2 = true := by decide +kernel
theorem at47784p3 : part 47784 3 = true := by decide +kernel
theorem tested47784 : Done 47784 47785 := one (join at47784p0 at47784p1 at47784p2 at47784p3)
theorem at47785p0 : part 47785 0 = true := by decide +kernel
theorem at47785p1 : part 47785 1 = true := by decide +kernel
theorem at47785p2 : part 47785 2 = true := by decide +kernel
theorem at47785p3 : part 47785 3 = true := by decide +kernel
theorem tested47785 : Done 47785 47786 := one (join at47785p0 at47785p1 at47785p2 at47785p3)
theorem at47786 : batch kept 47786 2 = true := by decide +kernel
theorem tested47786 : Done 47786 47788 := lane at47786
theorem at47788p0 : part 47788 0 = true := by decide +kernel
theorem at47788p1 : part 47788 1 = true := by decide +kernel
theorem at47788p2 : part 47788 2 = true := by decide +kernel
theorem at47788p3 : part 47788 3 = true := by decide +kernel
theorem tested47788 : Done 47788 47789 := one (join at47788p0 at47788p1 at47788p2 at47788p3)
theorem at47789 : job kept 47789 = true := by decide +kernel
theorem tested47789 : Done 47789 47790 := one at47789
theorem at47790 : job kept 47790 = true := by decide +kernel
theorem tested47790 : Done 47790 47791 := one at47790
theorem at47791 : job kept 47791 = true := by decide +kernel
theorem tested47791 : Done 47791 47792 := one at47791
theorem at47792 : job kept 47792 = true := by decide +kernel
theorem tested47792 : Done 47792 47793 := one at47792
theorem at47793 : job kept 47793 = true := by decide +kernel
theorem tested47793 : Done 47793 47794 := one at47793
theorem at47794 : job kept 47794 = true := by decide +kernel
theorem tested47794 : Done 47794 47795 := one at47794
theorem at47795 : job kept 47795 = true := by decide +kernel
theorem tested47795 : Done 47795 47796 := one at47795
theorem at47796p0 : part 47796 0 = true := by decide +kernel
theorem at47796p1 : part 47796 1 = true := by decide +kernel
theorem at47796p2 : part 47796 2 = true := by decide +kernel
theorem at47796p3 : part 47796 3 = true := by decide +kernel
theorem tested47796 : Done 47796 47797 := one (join at47796p0 at47796p1 at47796p2 at47796p3)
theorem at47797 : job kept 47797 = true := by decide +kernel
theorem tested47797 : Done 47797 47798 := one at47797
theorem at47798 : batch kept 47798 2 = true := by decide +kernel
theorem tested47798 : Done 47798 47800 := lane at47798
theorem at47800p0 : part 47800 0 = true := by decide +kernel
theorem at47800p1 : part 47800 1 = true := by decide +kernel
theorem at47800p2 : part 47800 2 = true := by decide +kernel
theorem at47800p3 : part 47800 3 = true := by decide +kernel
theorem tested47800 : Done 47800 47801 := one (join at47800p0 at47800p1 at47800p2 at47800p3)
theorem at47801 : job kept 47801 = true := by decide +kernel
theorem tested47801 : Done 47801 47802 := one at47801
theorem at47802 : job kept 47802 = true := by decide +kernel
theorem tested47802 : Done 47802 47803 := one at47802
theorem at47803 : job kept 47803 = true := by decide +kernel
theorem tested47803 : Done 47803 47804 := one at47803
theorem at47804 : job kept 47804 = true := by decide +kernel
theorem tested47804 : Done 47804 47805 := one at47804
theorem at47805 : job kept 47805 = true := by decide +kernel
theorem tested47805 : Done 47805 47806 := one at47805
theorem at47806 : job kept 47806 = true := by decide +kernel
theorem tested47806 : Done 47806 47807 := one at47806
theorem at47807 : batch kept 47807 2 = true := by decide +kernel
theorem tested47807 : Done 47807 47809 := lane at47807
theorem at47809p0 : part 47809 0 = true := by decide +kernel
theorem at47809p1 : part 47809 1 = true := by decide +kernel
theorem at47809p2 : part 47809 2 = true := by decide +kernel
theorem at47809p3 : part 47809 3 = true := by decide +kernel
theorem tested47809 : Done 47809 47810 := one (join at47809p0 at47809p1 at47809p2 at47809p3)
theorem at47810 : job kept 47810 = true := by decide +kernel
theorem tested47810 : Done 47810 47811 := one at47810
theorem at47811 : job kept 47811 = true := by decide +kernel
theorem tested47811 : Done 47811 47812 := one at47811
theorem at47812p0 : part 47812 0 = true := by decide +kernel
theorem at47812p1 : part 47812 1 = true := by decide +kernel
theorem at47812p2 : part 47812 2 = true := by decide +kernel
theorem at47812p3 : part 47812 3 = true := by decide +kernel
theorem tested47812 : Done 47812 47813 := one (join at47812p0 at47812p1 at47812p2 at47812p3)
theorem at47813 : job kept 47813 = true := by decide +kernel
theorem tested47813 : Done 47813 47814 := one at47813
theorem at47814 : job kept 47814 = true := by decide +kernel
theorem tested47814 : Done 47814 47815 := one at47814
theorem at47815 : job kept 47815 = true := by decide +kernel
theorem tested47815 : Done 47815 47816 := one at47815
theorem at47816 : job kept 47816 = true := by decide +kernel
theorem tested47816 : Done 47816 47817 := one at47816
theorem at47817 : job kept 47817 = true := by decide +kernel
theorem tested47817 : Done 47817 47818 := one at47817
theorem at47818 : job kept 47818 = true := by decide +kernel
theorem tested47818 : Done 47818 47819 := one at47818
theorem at47819 : job kept 47819 = true := by decide +kernel
theorem tested47819 : Done 47819 47820 := one at47819
theorem at47820 : job kept 47820 = true := by decide +kernel
theorem tested47820 : Done 47820 47821 := one at47820
theorem at47821 : job kept 47821 = true := by decide +kernel
theorem tested47821 : Done 47821 47822 := one at47821
theorem at47822 : batch kept 47822 2 = true := by decide +kernel
theorem tested47822 : Done 47822 47824 := lane at47822
theorem at47824p0 : part 47824 0 = true := by decide +kernel
theorem at47824p1 : part 47824 1 = true := by decide +kernel
theorem at47824p2 : part 47824 2 = true := by decide +kernel
theorem at47824p3 : part 47824 3 = true := by decide +kernel
theorem tested47824 : Done 47824 47825 := one (join at47824p0 at47824p1 at47824p2 at47824p3)
theorem at47825 : job kept 47825 = true := by decide +kernel
theorem tested47825 : Done 47825 47826 := one at47825
theorem at47826 : job kept 47826 = true := by decide +kernel
theorem tested47826 : Done 47826 47827 := one at47826

theorem page47615 : Done 47615 47827 :=
  (pair (pair (pair (pair (pair (pair (pair tested47615 tested47616) (pair tested47617 (pair tested47618 tested47620))) (pair (pair tested47621 (pair tested47623 tested47624)) (pair tested47625 (pair tested47626 tested47627)))) (pair (pair (pair tested47629 (pair tested47630 tested47632)) (pair tested47633 (pair tested47634 tested47635))) (pair (pair tested47636 (pair tested47637 tested47638)) (pair tested47639 (pair tested47640 tested47641))))) (pair (pair (pair (pair tested47642 tested47644) (pair tested47645 (pair tested47646 tested47647))) (pair (pair tested47649 (pair tested47650 tested47651)) (pair tested47652 (pair tested47653 tested47655)))) (pair (pair (pair tested47656 (pair tested47657 tested47658)) (pair tested47659 (pair tested47660 tested47661))) (pair (pair tested47662 (pair tested47663 tested47664)) (pair tested47665 (pair tested47666 tested47668)))))) (pair (pair (pair (pair (pair tested47669 tested47670) (pair tested47671 (pair tested47672 tested47673))) (pair (pair tested47674 (pair tested47675 tested47676)) (pair tested47677 (pair tested47679 tested47680)))) (pair (pair (pair tested47681 (pair tested47682 tested47683)) (pair tested47684 (pair tested47685 tested47686))) (pair (pair tested47687 (pair tested47688 tested47689)) (pair tested47690 (pair tested47692 tested47693))))) (pair (pair (pair (pair tested47694 (pair tested47695 tested47696)) (pair tested47697 (pair tested47698 tested47699))) (pair (pair tested47700 (pair tested47701 tested47702)) (pair tested47704 (pair tested47705 tested47706)))) (pair (pair (pair tested47707 (pair tested47708 tested47710)) (pair tested47711 (pair tested47713 tested47714))) (pair (pair tested47715 (pair tested47716 tested47717)) (pair tested47719 (pair tested47720 tested47721))))))) (pair (pair (pair (pair (pair (pair tested47722 tested47723) (pair tested47724 (pair tested47725 tested47726))) (pair (pair tested47728 (pair tested47729 tested47730)) (pair tested47731 (pair tested47732 tested47734)))) (pair (pair (pair tested47735 (pair tested47736 tested47737)) (pair tested47738 (pair tested47740 tested47741))) (pair (pair tested47742 (pair tested47743 tested47745)) (pair tested47746 (pair tested47747 tested47748))))) (pair (pair (pair (pair tested47749 tested47750) (pair tested47752 (pair tested47753 tested47754))) (pair (pair tested47755 (pair tested47756 tested47757)) (pair tested47758 (pair tested47759 tested47760)))) (pair (pair (pair tested47761 (pair tested47762 tested47764)) (pair tested47765 (pair tested47766 tested47767))) (pair (pair tested47768 (pair tested47769 tested47770)) (pair tested47771 (pair tested47773 tested47774)))))) (pair (pair (pair (pair (pair tested47776 tested47777) (pair tested47778 (pair tested47779 tested47780))) (pair (pair tested47781 (pair tested47782 tested47783)) (pair tested47784 (pair tested47785 tested47786)))) (pair (pair (pair tested47788 (pair tested47789 tested47790)) (pair tested47791 (pair tested47792 tested47793))) (pair (pair tested47794 (pair tested47795 tested47796)) (pair tested47797 (pair tested47798 tested47800))))) (pair (pair (pair (pair tested47801 (pair tested47802 tested47803)) (pair tested47804 (pair tested47805 tested47806))) (pair (pair tested47807 (pair tested47809 tested47810)) (pair tested47811 (pair tested47812 tested47813)))) (pair (pair (pair tested47814 (pair tested47815 tested47816)) (pair tested47817 (pair tested47818 tested47819))) (pair (pair tested47820 (pair tested47821 tested47822)) (pair tested47824 (pair tested47825 tested47826))))))))

end A366724.Junco
#print axioms A366724.Junco.page47615
