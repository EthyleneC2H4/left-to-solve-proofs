import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at41602 : job kept 41602 = true := by decide +kernel
theorem tested41602 : Done 41602 41603 := one at41602
theorem at41603 : job kept 41603 = true := by decide +kernel
theorem tested41603 : Done 41603 41604 := one at41603
theorem at41604p0 : part 41604 0 = true := by decide +kernel
theorem at41604p1 : part 41604 1 = true := by decide +kernel
theorem at41604p2 : part 41604 2 = true := by decide +kernel
theorem at41604p3 : part 41604 3 = true := by decide +kernel
theorem tested41604 : Done 41604 41605 := one (join at41604p0 at41604p1 at41604p2 at41604p3)
theorem at41605 : job kept 41605 = true := by decide +kernel
theorem tested41605 : Done 41605 41606 := one at41605
theorem at41606 : batch kept 41606 2 = true := by decide +kernel
theorem tested41606 : Done 41606 41608 := lane at41606
theorem at41608 : job kept 41608 = true := by decide +kernel
theorem tested41608 : Done 41608 41609 := one at41608
theorem at41609 : job kept 41609 = true := by decide +kernel
theorem tested41609 : Done 41609 41610 := one at41609
theorem at41610 : job kept 41610 = true := by decide +kernel
theorem tested41610 : Done 41610 41611 := one at41610
theorem at41611 : job kept 41611 = true := by decide +kernel
theorem tested41611 : Done 41611 41612 := one at41611
theorem at41612 : batch kept 41612 2 = true := by decide +kernel
theorem tested41612 : Done 41612 41614 := lane at41612
theorem at41614p0 : part 41614 0 = true := by decide +kernel
theorem at41614p1 : part 41614 1 = true := by decide +kernel
theorem at41614p2 : part 41614 2 = true := by decide +kernel
theorem at41614p3 : part 41614 3 = true := by decide +kernel
theorem tested41614 : Done 41614 41615 := one (join at41614p0 at41614p1 at41614p2 at41614p3)
theorem at41615 : job kept 41615 = true := by decide +kernel
theorem tested41615 : Done 41615 41616 := one at41615
theorem at41616p0 : part 41616 0 = true := by decide +kernel
theorem at41616p1 : part 41616 1 = true := by decide +kernel
theorem at41616p2 : part 41616 2 = true := by decide +kernel
theorem at41616p3 : part 41616 3 = true := by decide +kernel
theorem tested41616 : Done 41616 41617 := one (join at41616p0 at41616p1 at41616p2 at41616p3)
theorem at41617p0 : part 41617 0 = true := by decide +kernel
theorem at41617p1 : part 41617 1 = true := by decide +kernel
theorem at41617p2 : part 41617 2 = true := by decide +kernel
theorem at41617p3 : part 41617 3 = true := by decide +kernel
theorem tested41617 : Done 41617 41618 := one (join at41617p0 at41617p1 at41617p2 at41617p3)
theorem at41618 : batch kept 41618 2 = true := by decide +kernel
theorem tested41618 : Done 41618 41620 := lane at41618
theorem at41620p0 : part 41620 0 = true := by decide +kernel
theorem at41620p1 : part 41620 1 = true := by decide +kernel
theorem at41620p2 : part 41620 2 = true := by decide +kernel
theorem at41620p3 : part 41620 3 = true := by decide +kernel
theorem tested41620 : Done 41620 41621 := one (join at41620p0 at41620p1 at41620p2 at41620p3)
theorem at41621 : batch kept 41621 2 = true := by decide +kernel
theorem tested41621 : Done 41621 41623 := lane at41621
theorem at41623 : job kept 41623 = true := by decide +kernel
theorem tested41623 : Done 41623 41624 := one at41623
theorem at41624 : job kept 41624 = true := by decide +kernel
theorem tested41624 : Done 41624 41625 := one at41624
theorem at41625 : job kept 41625 = true := by decide +kernel
theorem tested41625 : Done 41625 41626 := one at41625
theorem at41626 : job kept 41626 = true := by decide +kernel
theorem tested41626 : Done 41626 41627 := one at41626
theorem at41627 : job kept 41627 = true := by decide +kernel
theorem tested41627 : Done 41627 41628 := one at41627
theorem at41628 : job kept 41628 = true := by decide +kernel
theorem tested41628 : Done 41628 41629 := one at41628
theorem at41629 : job kept 41629 = true := by decide +kernel
theorem tested41629 : Done 41629 41630 := one at41629
theorem at41630 : job kept 41630 = true := by decide +kernel
theorem tested41630 : Done 41630 41631 := one at41630
theorem at41631 : job kept 41631 = true := by decide +kernel
theorem tested41631 : Done 41631 41632 := one at41631
theorem at41632 : job kept 41632 = true := by decide +kernel
theorem tested41632 : Done 41632 41633 := one at41632
theorem at41633 : job kept 41633 = true := by decide +kernel
theorem tested41633 : Done 41633 41634 := one at41633
theorem at41634 : job kept 41634 = true := by decide +kernel
theorem tested41634 : Done 41634 41635 := one at41634
theorem at41635 : job kept 41635 = true := by decide +kernel
theorem tested41635 : Done 41635 41636 := one at41635
theorem at41636 : job kept 41636 = true := by decide +kernel
theorem tested41636 : Done 41636 41637 := one at41636
theorem at41637 : job kept 41637 = true := by decide +kernel
theorem tested41637 : Done 41637 41638 := one at41637
theorem at41638 : job kept 41638 = true := by decide +kernel
theorem tested41638 : Done 41638 41639 := one at41638
theorem at41639 : job kept 41639 = true := by decide +kernel
theorem tested41639 : Done 41639 41640 := one at41639
theorem at41640 : job kept 41640 = true := by decide +kernel
theorem tested41640 : Done 41640 41641 := one at41640
theorem at41641p0 : part 41641 0 = true := by decide +kernel
theorem at41641p1 : part 41641 1 = true := by decide +kernel
theorem at41641p2 : part 41641 2 = true := by decide +kernel
theorem at41641p3 : part 41641 3 = true := by decide +kernel
theorem tested41641 : Done 41641 41642 := one (join at41641p0 at41641p1 at41641p2 at41641p3)
theorem at41642 : batch kept 41642 2 = true := by decide +kernel
theorem tested41642 : Done 41642 41644 := lane at41642
theorem at41644p0 : part 41644 0 = true := by decide +kernel
theorem at41644p1 : part 41644 1 = true := by decide +kernel
theorem at41644p2 : part 41644 2 = true := by decide +kernel
theorem at41644p3 : part 41644 3 = true := by decide +kernel
theorem tested41644 : Done 41644 41645 := one (join at41644p0 at41644p1 at41644p2 at41644p3)
theorem at41645 : job kept 41645 = true := by decide +kernel
theorem tested41645 : Done 41645 41646 := one at41645
theorem at41646 : job kept 41646 = true := by decide +kernel
theorem tested41646 : Done 41646 41647 := one at41646
theorem at41647 : batch kept 41647 2 = true := by decide +kernel
theorem tested41647 : Done 41647 41649 := lane at41647
theorem at41649p0 : part 41649 0 = true := by decide +kernel
theorem at41649p1 : part 41649 1 = true := by decide +kernel
theorem at41649p2 : part 41649 2 = true := by decide +kernel
theorem at41649p3 : part 41649 3 = true := by decide +kernel
theorem tested41649 : Done 41649 41650 := one (join at41649p0 at41649p1 at41649p2 at41649p3)
theorem at41650 : job kept 41650 = true := by decide +kernel
theorem tested41650 : Done 41650 41651 := one at41650
theorem at41651 : job kept 41651 = true := by decide +kernel
theorem tested41651 : Done 41651 41652 := one at41651
theorem at41652 : job kept 41652 = true := by decide +kernel
theorem tested41652 : Done 41652 41653 := one at41652
theorem at41653 : batch kept 41653 2 = true := by decide +kernel
theorem tested41653 : Done 41653 41655 := lane at41653
theorem at41655 : job kept 41655 = true := by decide +kernel
theorem tested41655 : Done 41655 41656 := one at41655
theorem at41656p0 : part 41656 0 = true := by decide +kernel
theorem at41656p1 : part 41656 1 = true := by decide +kernel
theorem at41656p2 : part 41656 2 = true := by decide +kernel
theorem at41656p3 : part 41656 3 = true := by decide +kernel
theorem tested41656 : Done 41656 41657 := one (join at41656p0 at41656p1 at41656p2 at41656p3)
theorem at41657 : job kept 41657 = true := by decide +kernel
theorem tested41657 : Done 41657 41658 := one at41657
theorem at41658 : job kept 41658 = true := by decide +kernel
theorem tested41658 : Done 41658 41659 := one at41658
theorem at41659 : job kept 41659 = true := by decide +kernel
theorem tested41659 : Done 41659 41660 := one at41659
theorem at41660 : batch kept 41660 2 = true := by decide +kernel
theorem tested41660 : Done 41660 41662 := lane at41660
theorem at41662 : job kept 41662 = true := by decide +kernel
theorem tested41662 : Done 41662 41663 := one at41662
theorem at41663 : job kept 41663 = true := by decide +kernel
theorem tested41663 : Done 41663 41664 := one at41663
theorem at41664 : job kept 41664 = true := by decide +kernel
theorem tested41664 : Done 41664 41665 := one at41664
theorem at41665p0 : part 41665 0 = true := by decide +kernel
theorem at41665p1 : part 41665 1 = true := by decide +kernel
theorem at41665p2 : part 41665 2 = true := by decide +kernel
theorem at41665p3 : part 41665 3 = true := by decide +kernel
theorem tested41665 : Done 41665 41666 := one (join at41665p0 at41665p1 at41665p2 at41665p3)
theorem at41666 : batch kept 41666 2 = true := by decide +kernel
theorem tested41666 : Done 41666 41668 := lane at41666
theorem at41668 : job kept 41668 = true := by decide +kernel
theorem tested41668 : Done 41668 41669 := one at41668
theorem at41669 : job kept 41669 = true := by decide +kernel
theorem tested41669 : Done 41669 41670 := one at41669
theorem at41670 : job kept 41670 = true := by decide +kernel
theorem tested41670 : Done 41670 41671 := one at41670
theorem at41671 : job kept 41671 = true := by decide +kernel
theorem tested41671 : Done 41671 41672 := one at41671
theorem at41672 : job kept 41672 = true := by decide +kernel
theorem tested41672 : Done 41672 41673 := one at41672
theorem at41673 : job kept 41673 = true := by decide +kernel
theorem tested41673 : Done 41673 41674 := one at41673
theorem at41674 : job kept 41674 = true := by decide +kernel
theorem tested41674 : Done 41674 41675 := one at41674
theorem at41675 : job kept 41675 = true := by decide +kernel
theorem tested41675 : Done 41675 41676 := one at41675
theorem at41676 : job kept 41676 = true := by decide +kernel
theorem tested41676 : Done 41676 41677 := one at41676
theorem at41677 : job kept 41677 = true := by decide +kernel
theorem tested41677 : Done 41677 41678 := one at41677
theorem at41678 : job kept 41678 = true := by decide +kernel
theorem tested41678 : Done 41678 41679 := one at41678
theorem at41679 : job kept 41679 = true := by decide +kernel
theorem tested41679 : Done 41679 41680 := one at41679
theorem at41680p0 : part 41680 0 = true := by decide +kernel
theorem at41680p1 : part 41680 1 = true := by decide +kernel
theorem at41680p2 : part 41680 2 = true := by decide +kernel
theorem at41680p3 : part 41680 3 = true := by decide +kernel
theorem tested41680 : Done 41680 41681 := one (join at41680p0 at41680p1 at41680p2 at41680p3)
theorem at41681 : job kept 41681 = true := by decide +kernel
theorem tested41681 : Done 41681 41682 := one at41681
theorem at41682 : job kept 41682 = true := by decide +kernel
theorem tested41682 : Done 41682 41683 := one at41682
theorem at41683 : job kept 41683 = true := by decide +kernel
theorem tested41683 : Done 41683 41684 := one at41683
theorem at41684 : job kept 41684 = true := by decide +kernel
theorem tested41684 : Done 41684 41685 := one at41684
theorem at41685 : job kept 41685 = true := by decide +kernel
theorem tested41685 : Done 41685 41686 := one at41685
theorem at41686p0 : part 41686 0 = true := by decide +kernel
theorem at41686p1 : part 41686 1 = true := by decide +kernel
theorem at41686p2 : part 41686 2 = true := by decide +kernel
theorem at41686p3 : part 41686 3 = true := by decide +kernel
theorem tested41686 : Done 41686 41687 := one (join at41686p0 at41686p1 at41686p2 at41686p3)
theorem at41687 : batch kept 41687 2 = true := by decide +kernel
theorem tested41687 : Done 41687 41689 := lane at41687
theorem at41689p0 : part 41689 0 = true := by decide +kernel
theorem at41689p1 : part 41689 1 = true := by decide +kernel
theorem at41689p2 : part 41689 2 = true := by decide +kernel
theorem at41689p3 : part 41689 3 = true := by decide +kernel
theorem tested41689 : Done 41689 41690 := one (join at41689p0 at41689p1 at41689p2 at41689p3)
theorem at41690 : job kept 41690 = true := by decide +kernel
theorem tested41690 : Done 41690 41691 := one at41690
theorem at41691 : job kept 41691 = true := by decide +kernel
theorem tested41691 : Done 41691 41692 := one at41691
theorem at41692 : job kept 41692 = true := by decide +kernel
theorem tested41692 : Done 41692 41693 := one at41692
theorem at41693 : job kept 41693 = true := by decide +kernel
theorem tested41693 : Done 41693 41694 := one at41693
theorem at41694p0 : part 41694 0 = true := by decide +kernel
theorem at41694p1 : part 41694 1 = true := by decide +kernel
theorem at41694p2 : part 41694 2 = true := by decide +kernel
theorem at41694p3 : part 41694 3 = true := by decide +kernel
theorem tested41694 : Done 41694 41695 := one (join at41694p0 at41694p1 at41694p2 at41694p3)
theorem at41695 : job kept 41695 = true := by decide +kernel
theorem tested41695 : Done 41695 41696 := one at41695
theorem at41696 : job kept 41696 = true := by decide +kernel
theorem tested41696 : Done 41696 41697 := one at41696
theorem at41697 : job kept 41697 = true := by decide +kernel
theorem tested41697 : Done 41697 41698 := one at41697
theorem at41698 : job kept 41698 = true := by decide +kernel
theorem tested41698 : Done 41698 41699 := one at41698
theorem at41699 : job kept 41699 = true := by decide +kernel
theorem tested41699 : Done 41699 41700 := one at41699
theorem at41700p0 : part 41700 0 = true := by decide +kernel
theorem at41700p1 : part 41700 1 = true := by decide +kernel
theorem at41700p2 : part 41700 2 = true := by decide +kernel
theorem at41700p3 : part 41700 3 = true := by decide +kernel
theorem tested41700 : Done 41700 41701 := one (join at41700p0 at41700p1 at41700p2 at41700p3)
theorem at41701 : job kept 41701 = true := by decide +kernel
theorem tested41701 : Done 41701 41702 := one at41701
theorem at41702 : batch kept 41702 2 = true := by decide +kernel
theorem tested41702 : Done 41702 41704 := lane at41702
theorem at41704p0 : part 41704 0 = true := by decide +kernel
theorem at41704p1 : part 41704 1 = true := by decide +kernel
theorem at41704p2 : part 41704 2 = true := by decide +kernel
theorem at41704p3 : part 41704 3 = true := by decide +kernel
theorem tested41704 : Done 41704 41705 := one (join at41704p0 at41704p1 at41704p2 at41704p3)
theorem at41705 : job kept 41705 = true := by decide +kernel
theorem tested41705 : Done 41705 41706 := one at41705
theorem at41706 : job kept 41706 = true := by decide +kernel
theorem tested41706 : Done 41706 41707 := one at41706
theorem at41707 : job kept 41707 = true := by decide +kernel
theorem tested41707 : Done 41707 41708 := one at41707
theorem at41708 : batch kept 41708 2 = true := by decide +kernel
theorem tested41708 : Done 41708 41710 := lane at41708
theorem at41710 : job kept 41710 = true := by decide +kernel
theorem tested41710 : Done 41710 41711 := one at41710
theorem at41711 : job kept 41711 = true := by decide +kernel
theorem tested41711 : Done 41711 41712 := one at41711
theorem at41712 : job kept 41712 = true := by decide +kernel
theorem tested41712 : Done 41712 41713 := one at41712
theorem at41713p0 : part 41713 0 = true := by decide +kernel
theorem at41713p1 : part 41713 1 = true := by decide +kernel
theorem at41713p2 : part 41713 2 = true := by decide +kernel
theorem at41713p3 : part 41713 3 = true := by decide +kernel
theorem tested41713 : Done 41713 41714 := one (join at41713p0 at41713p1 at41713p2 at41713p3)
theorem at41714 : job kept 41714 = true := by decide +kernel
theorem tested41714 : Done 41714 41715 := one at41714
theorem at41715 : job kept 41715 = true := by decide +kernel
theorem tested41715 : Done 41715 41716 := one at41715
theorem at41716p0 : part 41716 0 = true := by decide +kernel
theorem at41716p1 : part 41716 1 = true := by decide +kernel
theorem at41716p2 : part 41716 2 = true := by decide +kernel
theorem at41716p3 : part 41716 3 = true := by decide +kernel
theorem tested41716 : Done 41716 41717 := one (join at41716p0 at41716p1 at41716p2 at41716p3)
theorem at41717 : batch kept 41717 2 = true := by decide +kernel
theorem tested41717 : Done 41717 41719 := lane at41717
theorem at41719 : job kept 41719 = true := by decide +kernel
theorem tested41719 : Done 41719 41720 := one at41719
theorem at41720 : job kept 41720 = true := by decide +kernel
theorem tested41720 : Done 41720 41721 := one at41720
theorem at41721p0 : part 41721 0 = true := by decide +kernel
theorem at41721p1 : part 41721 1 = true := by decide +kernel
theorem at41721p2 : part 41721 2 = true := by decide +kernel
theorem at41721p3 : part 41721 3 = true := by decide +kernel
theorem tested41721 : Done 41721 41722 := one (join at41721p0 at41721p1 at41721p2 at41721p3)
theorem at41722 : job kept 41722 = true := by decide +kernel
theorem tested41722 : Done 41722 41723 := one at41722
theorem at41723 : job kept 41723 = true := by decide +kernel
theorem tested41723 : Done 41723 41724 := one at41723
theorem at41724 : job kept 41724 = true := by decide +kernel
theorem tested41724 : Done 41724 41725 := one at41724
theorem at41725 : job kept 41725 = true := by decide +kernel
theorem tested41725 : Done 41725 41726 := one at41725
theorem at41726 : batch kept 41726 2 = true := by decide +kernel
theorem tested41726 : Done 41726 41728 := lane at41726
theorem at41728p0 : part 41728 0 = true := by decide +kernel
theorem at41728p1 : part 41728 1 = true := by decide +kernel
theorem at41728p2 : part 41728 2 = true := by decide +kernel
theorem at41728p3 : part 41728 3 = true := by decide +kernel
theorem tested41728 : Done 41728 41729 := one (join at41728p0 at41728p1 at41728p2 at41728p3)
theorem at41729 : job kept 41729 = true := by decide +kernel
theorem tested41729 : Done 41729 41730 := one at41729
theorem at41730 : job kept 41730 = true := by decide +kernel
theorem tested41730 : Done 41730 41731 := one at41730
theorem at41731 : job kept 41731 = true := by decide +kernel
theorem tested41731 : Done 41731 41732 := one at41731
theorem at41732 : batch kept 41732 2 = true := by decide +kernel
theorem tested41732 : Done 41732 41734 := lane at41732
theorem at41734 : job kept 41734 = true := by decide +kernel
theorem tested41734 : Done 41734 41735 := one at41734
theorem at41735 : job kept 41735 = true := by decide +kernel
theorem tested41735 : Done 41735 41736 := one at41735
theorem at41736p0 : part 41736 0 = true := by decide +kernel
theorem at41736p1 : part 41736 1 = true := by decide +kernel
theorem at41736p2 : part 41736 2 = true := by decide +kernel
theorem at41736p3 : part 41736 3 = true := by decide +kernel
theorem tested41736 : Done 41736 41737 := one (join at41736p0 at41736p1 at41736p2 at41736p3)
theorem at41737p0 : part 41737 0 = true := by decide +kernel
theorem at41737p1 : part 41737 1 = true := by decide +kernel
theorem at41737p2 : part 41737 2 = true := by decide +kernel
theorem at41737p3 : part 41737 3 = true := by decide +kernel
theorem tested41737 : Done 41737 41738 := one (join at41737p0 at41737p1 at41737p2 at41737p3)
theorem at41738 : batch kept 41738 2 = true := by decide +kernel
theorem tested41738 : Done 41738 41740 := lane at41738
theorem at41740p0 : part 41740 0 = true := by decide +kernel
theorem at41740p1 : part 41740 1 = true := by decide +kernel
theorem at41740p2 : part 41740 2 = true := by decide +kernel
theorem at41740p3 : part 41740 3 = true := by decide +kernel
theorem tested41740 : Done 41740 41741 := one (join at41740p0 at41740p1 at41740p2 at41740p3)
theorem at41741 : job kept 41741 = true := by decide +kernel
theorem tested41741 : Done 41741 41742 := one at41741
theorem at41742 : job kept 41742 = true := by decide +kernel
theorem tested41742 : Done 41742 41743 := one at41742
theorem at41743 : job kept 41743 = true := by decide +kernel
theorem tested41743 : Done 41743 41744 := one at41743
theorem at41744 : job kept 41744 = true := by decide +kernel
theorem tested41744 : Done 41744 41745 := one at41744
theorem at41745 : job kept 41745 = true := by decide +kernel
theorem tested41745 : Done 41745 41746 := one at41745
theorem at41746 : job kept 41746 = true := by decide +kernel
theorem tested41746 : Done 41746 41747 := one at41746
theorem at41747 : job kept 41747 = true := by decide +kernel
theorem tested41747 : Done 41747 41748 := one at41747
theorem at41748 : job kept 41748 = true := by decide +kernel
theorem tested41748 : Done 41748 41749 := one at41748
theorem at41749 : job kept 41749 = true := by decide +kernel
theorem tested41749 : Done 41749 41750 := one at41749
theorem at41750 : batch kept 41750 2 = true := by decide +kernel
theorem tested41750 : Done 41750 41752 := lane at41750
theorem at41752 : job kept 41752 = true := by decide +kernel
theorem tested41752 : Done 41752 41753 := one at41752
theorem at41753 : job kept 41753 = true := by decide +kernel
theorem tested41753 : Done 41753 41754 := one at41753
theorem at41754 : job kept 41754 = true := by decide +kernel
theorem tested41754 : Done 41754 41755 := one at41754
theorem at41755 : job kept 41755 = true := by decide +kernel
theorem tested41755 : Done 41755 41756 := one at41755
theorem at41756 : job kept 41756 = true := by decide +kernel
theorem tested41756 : Done 41756 41757 := one at41756
theorem at41757 : job kept 41757 = true := by decide +kernel
theorem tested41757 : Done 41757 41758 := one at41757
theorem at41758 : job kept 41758 = true := by decide +kernel
theorem tested41758 : Done 41758 41759 := one at41758
theorem at41759 : job kept 41759 = true := by decide +kernel
theorem tested41759 : Done 41759 41760 := one at41759
theorem at41760 : job kept 41760 = true := by decide +kernel
theorem tested41760 : Done 41760 41761 := one at41760
theorem at41761p0 : part 41761 0 = true := by decide +kernel
theorem at41761p1 : part 41761 1 = true := by decide +kernel
theorem at41761p2 : part 41761 2 = true := by decide +kernel
theorem at41761p3 : part 41761 3 = true := by decide +kernel
theorem tested41761 : Done 41761 41762 := one (join at41761p0 at41761p1 at41761p2 at41761p3)
theorem at41762 : batch kept 41762 2 = true := by decide +kernel
theorem tested41762 : Done 41762 41764 := lane at41762
theorem at41764p0 : part 41764 0 = true := by decide +kernel
theorem at41764p1 : part 41764 1 = true := by decide +kernel
theorem at41764p2 : part 41764 2 = true := by decide +kernel
theorem at41764p3 : part 41764 3 = true := by decide +kernel
theorem tested41764 : Done 41764 41765 := one (join at41764p0 at41764p1 at41764p2 at41764p3)
theorem at41765 : job kept 41765 = true := by decide +kernel
theorem tested41765 : Done 41765 41766 := one at41765
theorem at41766 : job kept 41766 = true := by decide +kernel
theorem tested41766 : Done 41766 41767 := one at41766
theorem at41767 : batch kept 41767 2 = true := by decide +kernel
theorem tested41767 : Done 41767 41769 := lane at41767
theorem at41769p0 : part 41769 0 = true := by decide +kernel
theorem at41769p1 : part 41769 1 = true := by decide +kernel
theorem at41769p2 : part 41769 2 = true := by decide +kernel
theorem at41769p3 : part 41769 3 = true := by decide +kernel
theorem tested41769 : Done 41769 41770 := one (join at41769p0 at41769p1 at41769p2 at41769p3)
theorem at41770p0 : part 41770 0 = true := by decide +kernel
theorem at41770p1 : part 41770 1 = true := by decide +kernel
theorem at41770p2 : part 41770 2 = true := by decide +kernel
theorem at41770p3 : part 41770 3 = true := by decide +kernel
theorem tested41770 : Done 41770 41771 := one (join at41770p0 at41770p1 at41770p2 at41770p3)
theorem at41771 : job kept 41771 = true := by decide +kernel
theorem tested41771 : Done 41771 41772 := one at41771
theorem at41772 : job kept 41772 = true := by decide +kernel
theorem tested41772 : Done 41772 41773 := one at41772
theorem at41773 : batch kept 41773 2 = true := by decide +kernel
theorem tested41773 : Done 41773 41775 := lane at41773
theorem at41775 : job kept 41775 = true := by decide +kernel
theorem tested41775 : Done 41775 41776 := one at41775
theorem at41776p0 : part 41776 0 = true := by decide +kernel
theorem at41776p1 : part 41776 1 = true := by decide +kernel
theorem at41776p2 : part 41776 2 = true := by decide +kernel
theorem at41776p3 : part 41776 3 = true := by decide +kernel
theorem tested41776 : Done 41776 41777 := one (join at41776p0 at41776p1 at41776p2 at41776p3)
theorem at41777 : job kept 41777 = true := by decide +kernel
theorem tested41777 : Done 41777 41778 := one at41777
theorem at41778 : job kept 41778 = true := by decide +kernel
theorem tested41778 : Done 41778 41779 := one at41778
theorem at41779 : job kept 41779 = true := by decide +kernel
theorem tested41779 : Done 41779 41780 := one at41779
theorem at41780 : batch kept 41780 2 = true := by decide +kernel
theorem tested41780 : Done 41780 41782 := lane at41780
theorem at41782 : job kept 41782 = true := by decide +kernel
theorem tested41782 : Done 41782 41783 := one at41782
theorem at41783 : job kept 41783 = true := by decide +kernel
theorem tested41783 : Done 41783 41784 := one at41783
theorem at41784p0 : part 41784 0 = true := by decide +kernel
theorem at41784p1 : part 41784 1 = true := by decide +kernel
theorem at41784p2 : part 41784 2 = true := by decide +kernel
theorem at41784p3 : part 41784 3 = true := by decide +kernel
theorem tested41784 : Done 41784 41785 := one (join at41784p0 at41784p1 at41784p2 at41784p3)
theorem at41785p0 : part 41785 0 = true := by decide +kernel
theorem at41785p1 : part 41785 1 = true := by decide +kernel
theorem at41785p2 : part 41785 2 = true := by decide +kernel
theorem at41785p3 : part 41785 3 = true := by decide +kernel
theorem tested41785 : Done 41785 41786 := one (join at41785p0 at41785p1 at41785p2 at41785p3)
theorem at41786 : batch kept 41786 2 = true := by decide +kernel
theorem tested41786 : Done 41786 41788 := lane at41786
theorem at41788 : job kept 41788 = true := by decide +kernel
theorem tested41788 : Done 41788 41789 := one at41788
theorem at41789 : job kept 41789 = true := by decide +kernel
theorem tested41789 : Done 41789 41790 := one at41789
theorem at41790 : job kept 41790 = true := by decide +kernel
theorem tested41790 : Done 41790 41791 := one at41790
theorem at41791 : job kept 41791 = true := by decide +kernel
theorem tested41791 : Done 41791 41792 := one at41791
theorem at41792 : job kept 41792 = true := by decide +kernel
theorem tested41792 : Done 41792 41793 := one at41792
theorem at41793 : job kept 41793 = true := by decide +kernel
theorem tested41793 : Done 41793 41794 := one at41793
theorem at41794 : job kept 41794 = true := by decide +kernel
theorem tested41794 : Done 41794 41795 := one at41794
theorem at41795 : job kept 41795 = true := by decide +kernel
theorem tested41795 : Done 41795 41796 := one at41795
theorem at41796p0 : part 41796 0 = true := by decide +kernel
theorem at41796p1 : part 41796 1 = true := by decide +kernel
theorem at41796p2 : part 41796 2 = true := by decide +kernel
theorem at41796p3 : part 41796 3 = true := by decide +kernel
theorem tested41796 : Done 41796 41797 := one (join at41796p0 at41796p1 at41796p2 at41796p3)
theorem at41797 : batch kept 41797 2 = true := by decide +kernel
theorem tested41797 : Done 41797 41799 := lane at41797
theorem at41799 : job kept 41799 = true := by decide +kernel
theorem tested41799 : Done 41799 41800 := one at41799
theorem at41800p0 : part 41800 0 = true := by decide +kernel
theorem at41800p1 : part 41800 1 = true := by decide +kernel
theorem at41800p2 : part 41800 2 = true := by decide +kernel
theorem at41800p3 : part 41800 3 = true := by decide +kernel
theorem tested41800 : Done 41800 41801 := one (join at41800p0 at41800p1 at41800p2 at41800p3)

theorem page41602 : Done 41602 41801 :=
  (pair (pair (pair (pair (pair (pair (pair tested41602 tested41603) (pair tested41604 (pair tested41605 tested41606))) (pair (pair tested41608 (pair tested41609 tested41610)) (pair tested41611 (pair tested41612 tested41614)))) (pair (pair (pair tested41615 tested41616) (pair tested41617 (pair tested41618 tested41620))) (pair (pair tested41621 (pair tested41623 tested41624)) (pair tested41625 (pair tested41626 tested41627))))) (pair (pair (pair (pair tested41628 tested41629) (pair tested41630 (pair tested41631 tested41632))) (pair (pair tested41633 (pair tested41634 tested41635)) (pair tested41636 (pair tested41637 tested41638)))) (pair (pair (pair tested41639 tested41640) (pair tested41641 (pair tested41642 tested41644))) (pair (pair tested41645 (pair tested41646 tested41647)) (pair tested41649 (pair tested41650 tested41651)))))) (pair (pair (pair (pair (pair tested41652 tested41653) (pair tested41655 (pair tested41656 tested41657))) (pair (pair tested41658 (pair tested41659 tested41660)) (pair tested41662 (pair tested41663 tested41664)))) (pair (pair (pair tested41665 tested41666) (pair tested41668 (pair tested41669 tested41670))) (pair (pair tested41671 (pair tested41672 tested41673)) (pair tested41674 (pair tested41675 tested41676))))) (pair (pair (pair (pair tested41677 tested41678) (pair tested41679 (pair tested41680 tested41681))) (pair (pair tested41682 (pair tested41683 tested41684)) (pair tested41685 (pair tested41686 tested41687)))) (pair (pair (pair tested41689 tested41690) (pair tested41691 (pair tested41692 tested41693))) (pair (pair tested41694 (pair tested41695 tested41696)) (pair tested41697 (pair tested41698 tested41699))))))) (pair (pair (pair (pair (pair (pair tested41700 tested41701) (pair tested41702 (pair tested41704 tested41705))) (pair (pair tested41706 (pair tested41707 tested41708)) (pair tested41710 (pair tested41711 tested41712)))) (pair (pair (pair tested41713 tested41714) (pair tested41715 (pair tested41716 tested41717))) (pair (pair tested41719 (pair tested41720 tested41721)) (pair tested41722 (pair tested41723 tested41724))))) (pair (pair (pair (pair tested41725 tested41726) (pair tested41728 (pair tested41729 tested41730))) (pair (pair tested41731 (pair tested41732 tested41734)) (pair tested41735 (pair tested41736 tested41737)))) (pair (pair (pair tested41738 tested41740) (pair tested41741 (pair tested41742 tested41743))) (pair (pair tested41744 (pair tested41745 tested41746)) (pair tested41747 (pair tested41748 tested41749)))))) (pair (pair (pair (pair (pair tested41750 tested41752) (pair tested41753 (pair tested41754 tested41755))) (pair (pair tested41756 (pair tested41757 tested41758)) (pair tested41759 (pair tested41760 tested41761)))) (pair (pair (pair tested41762 tested41764) (pair tested41765 (pair tested41766 tested41767))) (pair (pair tested41769 (pair tested41770 tested41771)) (pair tested41772 (pair tested41773 tested41775))))) (pair (pair (pair (pair tested41776 tested41777) (pair tested41778 (pair tested41779 tested41780))) (pair (pair tested41782 (pair tested41783 tested41784)) (pair tested41785 (pair tested41786 tested41788)))) (pair (pair (pair tested41789 tested41790) (pair tested41791 (pair tested41792 tested41793))) (pair (pair tested41794 (pair tested41795 tested41796)) (pair tested41797 (pair tested41799 tested41800))))))))

end A366724.Junco
#print axioms A366724.Junco.page41602
