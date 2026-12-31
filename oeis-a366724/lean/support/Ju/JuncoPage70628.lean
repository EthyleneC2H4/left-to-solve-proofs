import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at70628 : batch kept 70628 2 = true := by decide +kernel
theorem tested70628 : Done 70628 70630 := lane at70628
theorem at70630 : job kept 70630 = true := by decide +kernel
theorem tested70630 : Done 70630 70631 := one at70630
theorem at70631 : batch kept 70631 2 = true := by decide +kernel
theorem tested70631 : Done 70631 70633 := lane at70631
theorem at70633 : job kept 70633 = true := by decide +kernel
theorem tested70633 : Done 70633 70634 := one at70633
theorem at70634 : batch kept 70634 2 = true := by decide +kernel
theorem tested70634 : Done 70634 70636 := lane at70634
theorem at70636p0 : part 70636 0 = true := by decide +kernel
theorem at70636p1 : part 70636 1 = true := by decide +kernel
theorem at70636p2 : part 70636 2 = true := by decide +kernel
theorem at70636p3 : part 70636 3 = true := by decide +kernel
theorem tested70636 : Done 70636 70637 := one (join at70636p0 at70636p1 at70636p2 at70636p3)
theorem at70637 : batch kept 70637 2 = true := by decide +kernel
theorem tested70637 : Done 70637 70639 := lane at70637
theorem at70639 : job kept 70639 = true := by decide +kernel
theorem tested70639 : Done 70639 70640 := one at70639
theorem at70640 : job kept 70640 = true := by decide +kernel
theorem tested70640 : Done 70640 70641 := one at70640
theorem at70641 : job kept 70641 = true := by decide +kernel
theorem tested70641 : Done 70641 70642 := one at70641
theorem at70642 : batch kept 70642 2 = true := by decide +kernel
theorem tested70642 : Done 70642 70644 := lane at70642
theorem at70644 : job kept 70644 = true := by decide +kernel
theorem tested70644 : Done 70644 70645 := one at70644
theorem at70645 : job kept 70645 = true := by decide +kernel
theorem tested70645 : Done 70645 70646 := one at70645
theorem at70646 : batch kept 70646 2 = true := by decide +kernel
theorem tested70646 : Done 70646 70648 := lane at70646
theorem at70648 : job kept 70648 = true := by decide +kernel
theorem tested70648 : Done 70648 70649 := one at70648
theorem at70649 : job kept 70649 = true := by decide +kernel
theorem tested70649 : Done 70649 70650 := one at70649
theorem at70650 : job kept 70650 = true := by decide +kernel
theorem tested70650 : Done 70650 70651 := one at70650
theorem at70651 : batch kept 70651 2 = true := by decide +kernel
theorem tested70651 : Done 70651 70653 := lane at70651
theorem at70653 : job kept 70653 = true := by decide +kernel
theorem tested70653 : Done 70653 70654 := one at70653
theorem at70654 : job kept 70654 = true := by decide +kernel
theorem tested70654 : Done 70654 70655 := one at70654
theorem at70655 : job kept 70655 = true := by decide +kernel
theorem tested70655 : Done 70655 70656 := one at70655
theorem at70656 : job kept 70656 = true := by decide +kernel
theorem tested70656 : Done 70656 70657 := one at70656
theorem at70657p0 : part 70657 0 = true := by decide +kernel
theorem at70657p1 : part 70657 1 = true := by decide +kernel
theorem at70657p2 : part 70657 2 = true := by decide +kernel
theorem at70657p3 : part 70657 3 = true := by decide +kernel
theorem tested70657 : Done 70657 70658 := one (join at70657p0 at70657p1 at70657p2 at70657p3)
theorem at70658 : batch kept 70658 2 = true := by decide +kernel
theorem tested70658 : Done 70658 70660 := lane at70658
theorem at70660p0 : part 70660 0 = true := by decide +kernel
theorem at70660p1 : part 70660 1 = true := by decide +kernel
theorem at70660p2 : part 70660 2 = true := by decide +kernel
theorem at70660p3 : part 70660 3 = true := by decide +kernel
theorem tested70660 : Done 70660 70661 := one (join at70660p0 at70660p1 at70660p2 at70660p3)
theorem at70661 : batch kept 70661 3 = true := by decide +kernel
theorem tested70661 : Done 70661 70664 := lane at70661
theorem at70664 : job kept 70664 = true := by decide +kernel
theorem tested70664 : Done 70664 70665 := one at70664
theorem at70665 : job kept 70665 = true := by decide +kernel
theorem tested70665 : Done 70665 70666 := one at70665
theorem at70666p0 : part 70666 0 = true := by decide +kernel
theorem at70666p1 : part 70666 1 = true := by decide +kernel
theorem at70666p2 : part 70666 2 = true := by decide +kernel
theorem at70666p3 : part 70666 3 = true := by decide +kernel
theorem tested70666 : Done 70666 70667 := one (join at70666p0 at70666p1 at70666p2 at70666p3)
theorem at70667 : batch kept 70667 2 = true := by decide +kernel
theorem tested70667 : Done 70667 70669 := lane at70667
theorem at70669 : batch kept 70669 2 = true := by decide +kernel
theorem tested70669 : Done 70669 70671 := lane at70669
theorem at70671 : job kept 70671 = true := by decide +kernel
theorem tested70671 : Done 70671 70672 := one at70671
theorem at70672 : job kept 70672 = true := by decide +kernel
theorem tested70672 : Done 70672 70673 := one at70672
theorem at70673 : job kept 70673 = true := by decide +kernel
theorem tested70673 : Done 70673 70674 := one at70673
theorem at70674 : job kept 70674 = true := by decide +kernel
theorem tested70674 : Done 70674 70675 := one at70674
theorem at70675 : batch kept 70675 2 = true := by decide +kernel
theorem tested70675 : Done 70675 70677 := lane at70675
theorem at70677 : job kept 70677 = true := by decide +kernel
theorem tested70677 : Done 70677 70678 := one at70677
theorem at70678 : job kept 70678 = true := by decide +kernel
theorem tested70678 : Done 70678 70679 := one at70678
theorem at70679 : job kept 70679 = true := by decide +kernel
theorem tested70679 : Done 70679 70680 := one at70679
theorem at70680 : job kept 70680 = true := by decide +kernel
theorem tested70680 : Done 70680 70681 := one at70680
theorem at70681p0 : part 70681 0 = true := by decide +kernel
theorem at70681p1 : part 70681 1 = true := by decide +kernel
theorem at70681p2 : part 70681 2 = true := by decide +kernel
theorem at70681p3 : part 70681 3 = true := by decide +kernel
theorem tested70681 : Done 70681 70682 := one (join at70681p0 at70681p1 at70681p2 at70681p3)
theorem at70682 : batch kept 70682 2 = true := by decide +kernel
theorem tested70682 : Done 70682 70684 := lane at70682
theorem at70684 : job kept 70684 = true := by decide +kernel
theorem tested70684 : Done 70684 70685 := one at70684
theorem at70685 : batch kept 70685 2 = true := by decide +kernel
theorem tested70685 : Done 70685 70687 := lane at70685
theorem at70687 : batch kept 70687 2 = true := by decide +kernel
theorem tested70687 : Done 70687 70689 := lane at70687
theorem at70689 : job kept 70689 = true := by decide +kernel
theorem tested70689 : Done 70689 70690 := one at70689
theorem at70690 : job kept 70690 = true := by decide +kernel
theorem tested70690 : Done 70690 70691 := one at70690
theorem at70691 : job kept 70691 = true := by decide +kernel
theorem tested70691 : Done 70691 70692 := one at70691
theorem at70692 : job kept 70692 = true := by decide +kernel
theorem tested70692 : Done 70692 70693 := one at70692
theorem at70693 : batch kept 70693 2 = true := by decide +kernel
theorem tested70693 : Done 70693 70695 := lane at70693
theorem at70695 : job kept 70695 = true := by decide +kernel
theorem tested70695 : Done 70695 70696 := one at70695
theorem at70696 : job kept 70696 = true := by decide +kernel
theorem tested70696 : Done 70696 70697 := one at70696
theorem at70697 : batch kept 70697 2 = true := by decide +kernel
theorem tested70697 : Done 70697 70699 := lane at70697
theorem at70699 : job kept 70699 = true := by decide +kernel
theorem tested70699 : Done 70699 70700 := one at70699
theorem at70700 : batch kept 70700 2 = true := by decide +kernel
theorem tested70700 : Done 70700 70702 := lane at70700
theorem at70702 : job kept 70702 = true := by decide +kernel
theorem tested70702 : Done 70702 70703 := one at70702
theorem at70703 : job kept 70703 = true := by decide +kernel
theorem tested70703 : Done 70703 70704 := one at70703
theorem at70704 : job kept 70704 = true := by decide +kernel
theorem tested70704 : Done 70704 70705 := one at70704
theorem at70705 : job kept 70705 = true := by decide +kernel
theorem tested70705 : Done 70705 70706 := one at70705
theorem at70706 : batch kept 70706 2 = true := by decide +kernel
theorem tested70706 : Done 70706 70708 := lane at70706
theorem at70708 : job kept 70708 = true := by decide +kernel
theorem tested70708 : Done 70708 70709 := one at70708
theorem at70709 : batch kept 70709 2 = true := by decide +kernel
theorem tested70709 : Done 70709 70711 := lane at70709
theorem at70711 : batch kept 70711 2 = true := by decide +kernel
theorem tested70711 : Done 70711 70713 := lane at70711
theorem at70713 : job kept 70713 = true := by decide +kernel
theorem tested70713 : Done 70713 70714 := one at70713
theorem at70714 : job kept 70714 = true := by decide +kernel
theorem tested70714 : Done 70714 70715 := one at70714
theorem at70715 : job kept 70715 = true := by decide +kernel
theorem tested70715 : Done 70715 70716 := one at70715
theorem at70716 : job kept 70716 = true := by decide +kernel
theorem tested70716 : Done 70716 70717 := one at70716
theorem at70717 : batch kept 70717 3 = true := by decide +kernel
theorem tested70717 : Done 70717 70720 := lane at70717
theorem at70720p0 : part 70720 0 = true := by decide +kernel
theorem at70720p1 : part 70720 1 = true := by decide +kernel
theorem at70720p2 : part 70720 2 = true := by decide +kernel
theorem at70720p3 : part 70720 3 = true := by decide +kernel
theorem tested70720 : Done 70720 70721 := one (join at70720p0 at70720p1 at70720p2 at70720p3)
theorem at70721 : batch kept 70721 2 = true := by decide +kernel
theorem tested70721 : Done 70721 70723 := lane at70721
theorem at70723 : batch kept 70723 2 = true := by decide +kernel
theorem tested70723 : Done 70723 70725 := lane at70723
theorem at70725 : job kept 70725 = true := by decide +kernel
theorem tested70725 : Done 70725 70726 := one at70725
theorem at70726 : job kept 70726 = true := by decide +kernel
theorem tested70726 : Done 70726 70727 := one at70726
theorem at70727 : batch kept 70727 2 = true := by decide +kernel
theorem tested70727 : Done 70727 70729 := lane at70727
theorem at70729p0 : part 70729 0 = true := by decide +kernel
theorem at70729p1 : part 70729 1 = true := by decide +kernel
theorem at70729p2 : part 70729 2 = true := by decide +kernel
theorem at70729p3 : part 70729 3 = true := by decide +kernel
theorem tested70729 : Done 70729 70730 := one (join at70729p0 at70729p1 at70729p2 at70729p3)
theorem at70730 : batch kept 70730 2 = true := by decide +kernel
theorem tested70730 : Done 70730 70732 := lane at70730
theorem at70732 : job kept 70732 = true := by decide +kernel
theorem tested70732 : Done 70732 70733 := one at70732
theorem at70733 : job kept 70733 = true := by decide +kernel
theorem tested70733 : Done 70733 70734 := one at70733
theorem at70734 : job kept 70734 = true := by decide +kernel
theorem tested70734 : Done 70734 70735 := one at70734
theorem at70735 : job kept 70735 = true := by decide +kernel
theorem tested70735 : Done 70735 70736 := one at70735
theorem at70736 : job kept 70736 = true := by decide +kernel
theorem tested70736 : Done 70736 70737 := one at70736
theorem at70737 : job kept 70737 = true := by decide +kernel
theorem tested70737 : Done 70737 70738 := one at70737
theorem at70738 : batch kept 70738 2 = true := by decide +kernel
theorem tested70738 : Done 70738 70740 := lane at70738
theorem at70740 : job kept 70740 = true := by decide +kernel
theorem tested70740 : Done 70740 70741 := one at70740
theorem at70741 : job kept 70741 = true := by decide +kernel
theorem tested70741 : Done 70741 70742 := one at70741
theorem at70742 : batch kept 70742 2 = true := by decide +kernel
theorem tested70742 : Done 70742 70744 := lane at70742
theorem at70744p0 : part 70744 0 = true := by decide +kernel
theorem at70744p1 : part 70744 1 = true := by decide +kernel
theorem at70744p2 : part 70744 2 = true := by decide +kernel
theorem at70744p3 : part 70744 3 = true := by decide +kernel
theorem tested70744 : Done 70744 70745 := one (join at70744p0 at70744p1 at70744p2 at70744p3)
theorem at70745 : job kept 70745 = true := by decide +kernel
theorem tested70745 : Done 70745 70746 := one at70745
theorem at70746 : job kept 70746 = true := by decide +kernel
theorem tested70746 : Done 70746 70747 := one at70746
theorem at70747 : batch kept 70747 3 = true := by decide +kernel
theorem tested70747 : Done 70747 70750 := lane at70747
theorem at70750 : job kept 70750 = true := by decide +kernel
theorem tested70750 : Done 70750 70751 := one at70750
theorem at70751 : batch kept 70751 2 = true := by decide +kernel
theorem tested70751 : Done 70751 70753 := lane at70751
theorem at70753 : job kept 70753 = true := by decide +kernel
theorem tested70753 : Done 70753 70754 := one at70753
theorem at70754 : batch kept 70754 2 = true := by decide +kernel
theorem tested70754 : Done 70754 70756 := lane at70754
theorem at70756p0 : part 70756 0 = true := by decide +kernel
theorem at70756p1 : part 70756 1 = true := by decide +kernel
theorem at70756p2 : part 70756 2 = true := by decide +kernel
theorem at70756p3 : part 70756 3 = true := by decide +kernel
theorem tested70756 : Done 70756 70757 := one (join at70756p0 at70756p1 at70756p2 at70756p3)
theorem at70757 : batch kept 70757 2 = true := by decide +kernel
theorem tested70757 : Done 70757 70759 := lane at70757
theorem at70759 : batch kept 70759 2 = true := by decide +kernel
theorem tested70759 : Done 70759 70761 := lane at70759
theorem at70761 : job kept 70761 = true := by decide +kernel
theorem tested70761 : Done 70761 70762 := one at70761
theorem at70762 : job kept 70762 = true := by decide +kernel
theorem tested70762 : Done 70762 70763 := one at70762
theorem at70763 : job kept 70763 = true := by decide +kernel
theorem tested70763 : Done 70763 70764 := one at70763
theorem at70764p0 : part 70764 0 = true := by decide +kernel
theorem at70764p1 : part 70764 1 = true := by decide +kernel
theorem at70764p2 : part 70764 2 = true := by decide +kernel
theorem at70764p3 : part 70764 3 = true := by decide +kernel
theorem tested70764 : Done 70764 70765 := one (join at70764p0 at70764p1 at70764p2 at70764p3)
theorem at70765 : job kept 70765 = true := by decide +kernel
theorem tested70765 : Done 70765 70766 := one at70765
theorem at70766 : batch kept 70766 2 = true := by decide +kernel
theorem tested70766 : Done 70766 70768 := lane at70766
theorem at70768 : job kept 70768 = true := by decide +kernel
theorem tested70768 : Done 70768 70769 := one at70768
theorem at70769 : job kept 70769 = true := by decide +kernel
theorem tested70769 : Done 70769 70770 := one at70769
theorem at70770 : job kept 70770 = true := by decide +kernel
theorem tested70770 : Done 70770 70771 := one at70770
theorem at70771 : job kept 70771 = true := by decide +kernel
theorem tested70771 : Done 70771 70772 := one at70771
theorem at70772 : batch kept 70772 2 = true := by decide +kernel
theorem tested70772 : Done 70772 70774 := lane at70772
theorem at70774 : job kept 70774 = true := by decide +kernel
theorem tested70774 : Done 70774 70775 := one at70774
theorem at70775 : job kept 70775 = true := by decide +kernel
theorem tested70775 : Done 70775 70776 := one at70775
theorem at70776 : job kept 70776 = true := by decide +kernel
theorem tested70776 : Done 70776 70777 := one at70776
theorem at70777 : job kept 70777 = true := by decide +kernel
theorem tested70777 : Done 70777 70778 := one at70777
theorem at70778 : batch kept 70778 2 = true := by decide +kernel
theorem tested70778 : Done 70778 70780 := lane at70778
theorem at70780 : job kept 70780 = true := by decide +kernel
theorem tested70780 : Done 70780 70781 := one at70780
theorem at70781 : batch kept 70781 2 = true := by decide +kernel
theorem tested70781 : Done 70781 70783 := lane at70781
theorem at70783 : batch kept 70783 2 = true := by decide +kernel
theorem tested70783 : Done 70783 70785 := lane at70783
theorem at70785 : job kept 70785 = true := by decide +kernel
theorem tested70785 : Done 70785 70786 := one at70785
theorem at70786p0 : part 70786 0 = true := by decide +kernel
theorem at70786p1 : part 70786 1 = true := by decide +kernel
theorem at70786p2 : part 70786 2 = true := by decide +kernel
theorem at70786p3 : part 70786 3 = true := by decide +kernel
theorem tested70786 : Done 70786 70787 := one (join at70786p0 at70786p1 at70786p2 at70786p3)
theorem at70787 : batch kept 70787 2 = true := by decide +kernel
theorem tested70787 : Done 70787 70789 := lane at70787
theorem at70789 : batch kept 70789 2 = true := by decide +kernel
theorem tested70789 : Done 70789 70791 := lane at70789
theorem at70791 : job kept 70791 = true := by decide +kernel
theorem tested70791 : Done 70791 70792 := one at70791
theorem at70792 : job kept 70792 = true := by decide +kernel
theorem tested70792 : Done 70792 70793 := one at70792
theorem at70793 : job kept 70793 = true := by decide +kernel
theorem tested70793 : Done 70793 70794 := one at70793
theorem at70794 : job kept 70794 = true := by decide +kernel
theorem tested70794 : Done 70794 70795 := one at70794
theorem at70795 : batch kept 70795 2 = true := by decide +kernel
theorem tested70795 : Done 70795 70797 := lane at70795
theorem at70797 : batch kept 70797 2 = true := by decide +kernel
theorem tested70797 : Done 70797 70799 := lane at70797
theorem at70799 : job kept 70799 = true := by decide +kernel
theorem tested70799 : Done 70799 70800 := one at70799
theorem at70800 : job kept 70800 = true := by decide +kernel
theorem tested70800 : Done 70800 70801 := one at70800
theorem at70801p0 : part 70801 0 = true := by decide +kernel
theorem at70801p1 : part 70801 1 = true := by decide +kernel
theorem at70801p2 : part 70801 2 = true := by decide +kernel
theorem at70801p3 : part 70801 3 = true := by decide +kernel
theorem tested70801 : Done 70801 70802 := one (join at70801p0 at70801p1 at70801p2 at70801p3)
theorem at70802 : batch kept 70802 2 = true := by decide +kernel
theorem tested70802 : Done 70802 70804 := lane at70802
theorem at70804p0 : part 70804 0 = true := by decide +kernel
theorem at70804p1 : part 70804 1 = true := by decide +kernel
theorem at70804p2 : part 70804 2 = true := by decide +kernel
theorem at70804p3 : part 70804 3 = true := by decide +kernel
theorem tested70804 : Done 70804 70805 := one (join at70804p0 at70804p1 at70804p2 at70804p3)
theorem at70805 : job kept 70805 = true := by decide +kernel
theorem tested70805 : Done 70805 70806 := one at70805
theorem at70806 : job kept 70806 = true := by decide +kernel
theorem tested70806 : Done 70806 70807 := one at70806
theorem at70807 : batch kept 70807 2 = true := by decide +kernel
theorem tested70807 : Done 70807 70809 := lane at70807
theorem at70809 : job kept 70809 = true := by decide +kernel
theorem tested70809 : Done 70809 70810 := one at70809
theorem at70810 : job kept 70810 = true := by decide +kernel
theorem tested70810 : Done 70810 70811 := one at70810
theorem at70811 : batch kept 70811 2 = true := by decide +kernel
theorem tested70811 : Done 70811 70813 := lane at70811
theorem at70813 : batch kept 70813 2 = true := by decide +kernel
theorem tested70813 : Done 70813 70815 := lane at70813
theorem at70815 : job kept 70815 = true := by decide +kernel
theorem tested70815 : Done 70815 70816 := one at70815
theorem at70816 : job kept 70816 = true := by decide +kernel
theorem tested70816 : Done 70816 70817 := one at70816
theorem at70817 : batch kept 70817 2 = true := by decide +kernel
theorem tested70817 : Done 70817 70819 := lane at70817
theorem at70819 : job kept 70819 = true := by decide +kernel
theorem tested70819 : Done 70819 70820 := one at70819
theorem at70820 : job kept 70820 = true := by decide +kernel
theorem tested70820 : Done 70820 70821 := one at70820
theorem at70821 : job kept 70821 = true := by decide +kernel
theorem tested70821 : Done 70821 70822 := one at70821
theorem at70822 : batch kept 70822 2 = true := by decide +kernel
theorem tested70822 : Done 70822 70824 := lane at70822
theorem at70824 : job kept 70824 = true := by decide +kernel
theorem tested70824 : Done 70824 70825 := one at70824
theorem at70825p0 : part 70825 0 = true := by decide +kernel
theorem at70825p1 : part 70825 1 = true := by decide +kernel
theorem at70825p2 : part 70825 2 = true := by decide +kernel
theorem at70825p3 : part 70825 3 = true := by decide +kernel
theorem tested70825 : Done 70825 70826 := one (join at70825p0 at70825p1 at70825p2 at70825p3)
theorem at70826 : batch kept 70826 2 = true := by decide +kernel
theorem tested70826 : Done 70826 70828 := lane at70826
theorem at70828 : job kept 70828 = true := by decide +kernel
theorem tested70828 : Done 70828 70829 := one at70828
theorem at70829 : batch kept 70829 2 = true := by decide +kernel
theorem tested70829 : Done 70829 70831 := lane at70829
theorem at70831 : batch kept 70831 2 = true := by decide +kernel
theorem tested70831 : Done 70831 70833 := lane at70831
theorem at70833 : job kept 70833 = true := by decide +kernel
theorem tested70833 : Done 70833 70834 := one at70833
theorem at70834p0 : part 70834 0 = true := by decide +kernel
theorem at70834p1 : part 70834 1 = true := by decide +kernel
theorem at70834p2 : part 70834 2 = true := by decide +kernel
theorem at70834p3 : part 70834 3 = true := by decide +kernel
theorem tested70834 : Done 70834 70835 := one (join at70834p0 at70834p1 at70834p2 at70834p3)
theorem at70835 : job kept 70835 = true := by decide +kernel
theorem tested70835 : Done 70835 70836 := one at70835
theorem at70836 : job kept 70836 = true := by decide +kernel
theorem tested70836 : Done 70836 70837 := one at70836
theorem at70837 : batch kept 70837 3 = true := by decide +kernel
theorem tested70837 : Done 70837 70840 := lane at70837
theorem at70840 : job kept 70840 = true := by decide +kernel
theorem tested70840 : Done 70840 70841 := one at70840
theorem at70841 : job kept 70841 = true := by decide +kernel
theorem tested70841 : Done 70841 70842 := one at70841
theorem at70842 : batch kept 70842 2 = true := by decide +kernel
theorem tested70842 : Done 70842 70844 := lane at70842
theorem at70844 : batch kept 70844 2 = true := by decide +kernel
theorem tested70844 : Done 70844 70846 := lane at70844
theorem at70846p0 : part 70846 0 = true := by decide +kernel
theorem at70846p1 : part 70846 1 = true := by decide +kernel
theorem at70846p2 : part 70846 2 = true := by decide +kernel
theorem at70846p3 : part 70846 3 = true := by decide +kernel
theorem tested70846 : Done 70846 70847 := one (join at70846p0 at70846p1 at70846p2 at70846p3)
theorem at70847 : batch kept 70847 2 = true := by decide +kernel
theorem tested70847 : Done 70847 70849 := lane at70847
theorem at70849p0 : part 70849 0 = true := by decide +kernel
theorem at70849p1 : part 70849 1 = true := by decide +kernel
theorem at70849p2 : part 70849 2 = true := by decide +kernel
theorem at70849p3 : part 70849 3 = true := by decide +kernel
theorem tested70849 : Done 70849 70850 := one (join at70849p0 at70849p1 at70849p2 at70849p3)
theorem at70850 : batch kept 70850 2 = true := by decide +kernel
theorem tested70850 : Done 70850 70852 := lane at70850
theorem at70852 : job kept 70852 = true := by decide +kernel
theorem tested70852 : Done 70852 70853 := one at70852
theorem at70853 : batch kept 70853 2 = true := by decide +kernel
theorem tested70853 : Done 70853 70855 := lane at70853
theorem at70855 : job kept 70855 = true := by decide +kernel
theorem tested70855 : Done 70855 70856 := one at70855
theorem at70856 : job kept 70856 = true := by decide +kernel
theorem tested70856 : Done 70856 70857 := one at70856
theorem at70857 : job kept 70857 = true := by decide +kernel
theorem tested70857 : Done 70857 70858 := one at70857
theorem at70858 : batch kept 70858 2 = true := by decide +kernel
theorem tested70858 : Done 70858 70860 := lane at70858
theorem at70860 : job kept 70860 = true := by decide +kernel
theorem tested70860 : Done 70860 70861 := one at70860
theorem at70861 : batch kept 70861 2 = true := by decide +kernel
theorem tested70861 : Done 70861 70863 := lane at70861
theorem at70863 : job kept 70863 = true := by decide +kernel
theorem tested70863 : Done 70863 70864 := one at70863
theorem at70864 : job kept 70864 = true := by decide +kernel
theorem tested70864 : Done 70864 70865 := one at70864
theorem at70865 : batch kept 70865 2 = true := by decide +kernel
theorem tested70865 : Done 70865 70867 := lane at70865
theorem at70867 : batch kept 70867 2 = true := by decide +kernel
theorem tested70867 : Done 70867 70869 := lane at70867
theorem at70869 : job kept 70869 = true := by decide +kernel
theorem tested70869 : Done 70869 70870 := one at70869
theorem at70870 : job kept 70870 = true := by decide +kernel
theorem tested70870 : Done 70870 70871 := one at70870
theorem at70871 : batch kept 70871 2 = true := by decide +kernel
theorem tested70871 : Done 70871 70873 := lane at70871
theorem at70873 : job kept 70873 = true := by decide +kernel
theorem tested70873 : Done 70873 70874 := one at70873
theorem at70874 : batch kept 70874 2 = true := by decide +kernel
theorem tested70874 : Done 70874 70876 := lane at70874
theorem at70876p0 : part 70876 0 = true := by decide +kernel
theorem at70876p1 : part 70876 1 = true := by decide +kernel
theorem at70876p2 : part 70876 2 = true := by decide +kernel
theorem at70876p3 : part 70876 3 = true := by decide +kernel
theorem tested70876 : Done 70876 70877 := one (join at70876p0 at70876p1 at70876p2 at70876p3)
theorem at70877 : batch kept 70877 2 = true := by decide +kernel
theorem tested70877 : Done 70877 70879 := lane at70877
theorem at70879 : batch kept 70879 2 = true := by decide +kernel
theorem tested70879 : Done 70879 70881 := lane at70879
theorem at70881p0 : part 70881 0 = true := by decide +kernel
theorem at70881p1 : part 70881 1 = true := by decide +kernel
theorem at70881p2 : part 70881 2 = true := by decide +kernel
theorem at70881p3 : part 70881 3 = true := by decide +kernel
theorem tested70881 : Done 70881 70882 := one (join at70881p0 at70881p1 at70881p2 at70881p3)
theorem at70882 : batch kept 70882 2 = true := by decide +kernel
theorem tested70882 : Done 70882 70884 := lane at70882
theorem at70884 : job kept 70884 = true := by decide +kernel
theorem tested70884 : Done 70884 70885 := one at70884
theorem at70885 : batch kept 70885 3 = true := by decide +kernel
theorem tested70885 : Done 70885 70888 := lane at70885
theorem at70888 : job kept 70888 = true := by decide +kernel
theorem tested70888 : Done 70888 70889 := one at70888
theorem at70889 : job kept 70889 = true := by decide +kernel
theorem tested70889 : Done 70889 70890 := one at70889
theorem at70890 : job kept 70890 = true := by decide +kernel
theorem tested70890 : Done 70890 70891 := one at70890
theorem at70891 : job kept 70891 = true := by decide +kernel
theorem tested70891 : Done 70891 70892 := one at70891
theorem at70892 : batch kept 70892 2 = true := by decide +kernel
theorem tested70892 : Done 70892 70894 := lane at70892
theorem at70894 : job kept 70894 = true := by decide +kernel
theorem tested70894 : Done 70894 70895 := one at70894
theorem at70895 : job kept 70895 = true := by decide +kernel
theorem tested70895 : Done 70895 70896 := one at70895
theorem at70896 : job kept 70896 = true := by decide +kernel
theorem tested70896 : Done 70896 70897 := one at70896
theorem at70897p0 : part 70897 0 = true := by decide +kernel
theorem at70897p1 : part 70897 1 = true := by decide +kernel
theorem at70897p2 : part 70897 2 = true := by decide +kernel
theorem at70897p3 : part 70897 3 = true := by decide +kernel
theorem tested70897 : Done 70897 70898 := one (join at70897p0 at70897p1 at70897p2 at70897p3)
theorem at70898 : batch kept 70898 2 = true := by decide +kernel
theorem tested70898 : Done 70898 70900 := lane at70898
theorem at70900 : job kept 70900 = true := by decide +kernel
theorem tested70900 : Done 70900 70901 := one at70900
theorem at70901 : batch kept 70901 3 = true := by decide +kernel
theorem tested70901 : Done 70901 70904 := lane at70901
theorem at70904 : job kept 70904 = true := by decide +kernel
theorem tested70904 : Done 70904 70905 := one at70904
theorem at70905 : job kept 70905 = true := by decide +kernel
theorem tested70905 : Done 70905 70906 := one at70905
theorem at70906 : job kept 70906 = true := by decide +kernel
theorem tested70906 : Done 70906 70907 := one at70906
theorem at70907 : batch kept 70907 2 = true := by decide +kernel
theorem tested70907 : Done 70907 70909 := lane at70907
theorem at70909 : job kept 70909 = true := by decide +kernel
theorem tested70909 : Done 70909 70910 := one at70909
theorem at70910 : batch kept 70910 2 = true := by decide +kernel
theorem tested70910 : Done 70910 70912 := lane at70910
theorem at70912 : job kept 70912 = true := by decide +kernel
theorem tested70912 : Done 70912 70913 := one at70912
theorem at70913 : batch kept 70913 2 = true := by decide +kernel
theorem tested70913 : Done 70913 70915 := lane at70913
theorem at70915 : job kept 70915 = true := by decide +kernel
theorem tested70915 : Done 70915 70916 := one at70915
theorem at70916 : batch kept 70916 2 = true := by decide +kernel
theorem tested70916 : Done 70916 70918 := lane at70916
theorem at70918 : job kept 70918 = true := by decide +kernel
theorem tested70918 : Done 70918 70919 := one at70918
theorem at70919 : batch kept 70919 2 = true := by decide +kernel
theorem tested70919 : Done 70919 70921 := lane at70919
theorem at70921p0 : part 70921 0 = true := by decide +kernel
theorem at70921p1 : part 70921 1 = true := by decide +kernel
theorem at70921p2 : part 70921 2 = true := by decide +kernel
theorem at70921p3 : part 70921 3 = true := by decide +kernel
theorem tested70921 : Done 70921 70922 := one (join at70921p0 at70921p1 at70921p2 at70921p3)
theorem at70922 : batch kept 70922 2 = true := by decide +kernel
theorem tested70922 : Done 70922 70924 := lane at70922
theorem at70924 : job kept 70924 = true := by decide +kernel
theorem tested70924 : Done 70924 70925 := one at70924
theorem at70925 : job kept 70925 = true := by decide +kernel
theorem tested70925 : Done 70925 70926 := one at70925
theorem at70926 : job kept 70926 = true := by decide +kernel
theorem tested70926 : Done 70926 70927 := one at70926
theorem at70927 : batch kept 70927 2 = true := by decide +kernel
theorem tested70927 : Done 70927 70929 := lane at70927
theorem at70929 : job kept 70929 = true := by decide +kernel
theorem tested70929 : Done 70929 70930 := one at70929
theorem at70930 : job kept 70930 = true := by decide +kernel
theorem tested70930 : Done 70930 70931 := one at70930
theorem at70931 : job kept 70931 = true := by decide +kernel
theorem tested70931 : Done 70931 70932 := one at70931
theorem at70932 : job kept 70932 = true := by decide +kernel
theorem tested70932 : Done 70932 70933 := one at70932
theorem at70933 : batch kept 70933 2 = true := by decide +kernel
theorem tested70933 : Done 70933 70935 := lane at70933
theorem at70935 : job kept 70935 = true := by decide +kernel
theorem tested70935 : Done 70935 70936 := one at70935
theorem at70936 : job kept 70936 = true := by decide +kernel
theorem tested70936 : Done 70936 70937 := one at70936
theorem at70937 : batch kept 70937 2 = true := by decide +kernel
theorem tested70937 : Done 70937 70939 := lane at70937
theorem at70939 : job kept 70939 = true := by decide +kernel
theorem tested70939 : Done 70939 70940 := one at70939
theorem at70940 : batch kept 70940 2 = true := by decide +kernel
theorem tested70940 : Done 70940 70942 := lane at70940
theorem at70942 : batch kept 70942 2 = true := by decide +kernel
theorem tested70942 : Done 70942 70944 := lane at70942
theorem at70944p0 : part 70944 0 = true := by decide +kernel
theorem at70944p1 : part 70944 1 = true := by decide +kernel
theorem at70944p2 : part 70944 2 = true := by decide +kernel
theorem at70944p3 : part 70944 3 = true := by decide +kernel
theorem tested70944 : Done 70944 70945 := one (join at70944p0 at70944p1 at70944p2 at70944p3)
theorem at70945 : job kept 70945 = true := by decide +kernel
theorem tested70945 : Done 70945 70946 := one at70945
theorem at70946 : batch kept 70946 2 = true := by decide +kernel
theorem tested70946 : Done 70946 70948 := lane at70946
theorem at70948 : job kept 70948 = true := by decide +kernel
theorem tested70948 : Done 70948 70949 := one at70948

theorem page70628 : Done 70628 70949 :=
  (pair (pair (pair (pair (pair (pair (pair tested70628 (pair tested70630 tested70631)) (pair (pair tested70633 tested70634) (pair tested70636 tested70637))) (pair (pair tested70639 (pair tested70640 tested70641)) (pair (pair tested70642 tested70644) (pair tested70645 tested70646)))) (pair (pair (pair tested70648 (pair tested70649 tested70650)) (pair (pair tested70651 tested70653) (pair tested70654 tested70655))) (pair (pair (pair tested70656 tested70657) (pair tested70658 tested70660)) (pair (pair tested70661 tested70664) (pair tested70665 tested70666))))) (pair (pair (pair (pair tested70667 (pair tested70669 tested70671)) (pair (pair tested70672 tested70673) (pair tested70674 tested70675))) (pair (pair tested70677 (pair tested70678 tested70679)) (pair (pair tested70680 tested70681) (pair tested70682 tested70684)))) (pair (pair (pair tested70685 (pair tested70687 tested70689)) (pair (pair tested70690 tested70691) (pair tested70692 tested70693))) (pair (pair (pair tested70695 tested70696) (pair tested70697 tested70699)) (pair (pair tested70700 tested70702) (pair tested70703 tested70704)))))) (pair (pair (pair (pair (pair tested70705 (pair tested70706 tested70708)) (pair (pair tested70709 tested70711) (pair tested70713 tested70714))) (pair (pair tested70715 (pair tested70716 tested70717)) (pair (pair tested70720 tested70721) (pair tested70723 tested70725)))) (pair (pair (pair tested70726 (pair tested70727 tested70729)) (pair (pair tested70730 tested70732) (pair tested70733 tested70734))) (pair (pair (pair tested70735 tested70736) (pair tested70737 tested70738)) (pair (pair tested70740 tested70741) (pair tested70742 tested70744))))) (pair (pair (pair (pair tested70745 (pair tested70746 tested70747)) (pair (pair tested70750 tested70751) (pair tested70753 tested70754))) (pair (pair tested70756 (pair tested70757 tested70759)) (pair (pair tested70761 tested70762) (pair tested70763 tested70764)))) (pair (pair (pair tested70765 (pair tested70766 tested70768)) (pair (pair tested70769 tested70770) (pair tested70771 tested70772))) (pair (pair (pair tested70774 tested70775) (pair tested70776 tested70777)) (pair (pair tested70778 tested70780) (pair tested70781 tested70783))))))) (pair (pair (pair (pair (pair (pair tested70785 (pair tested70786 tested70787)) (pair (pair tested70789 tested70791) (pair tested70792 tested70793))) (pair (pair tested70794 (pair tested70795 tested70797)) (pair (pair tested70799 tested70800) (pair tested70801 tested70802)))) (pair (pair (pair tested70804 (pair tested70805 tested70806)) (pair (pair tested70807 tested70809) (pair tested70810 tested70811))) (pair (pair (pair tested70813 tested70815) (pair tested70816 tested70817)) (pair (pair tested70819 tested70820) (pair tested70821 tested70822))))) (pair (pair (pair (pair tested70824 (pair tested70825 tested70826)) (pair (pair tested70828 tested70829) (pair tested70831 tested70833))) (pair (pair tested70834 (pair tested70835 tested70836)) (pair (pair tested70837 tested70840) (pair tested70841 tested70842)))) (pair (pair (pair tested70844 (pair tested70846 tested70847)) (pair (pair tested70849 tested70850) (pair tested70852 tested70853))) (pair (pair (pair tested70855 tested70856) (pair tested70857 tested70858)) (pair (pair tested70860 tested70861) (pair tested70863 tested70864)))))) (pair (pair (pair (pair (pair tested70865 (pair tested70867 tested70869)) (pair (pair tested70870 tested70871) (pair tested70873 tested70874))) (pair (pair tested70876 (pair tested70877 tested70879)) (pair (pair tested70881 tested70882) (pair tested70884 tested70885)))) (pair (pair (pair tested70888 (pair tested70889 tested70890)) (pair (pair tested70891 tested70892) (pair tested70894 tested70895))) (pair (pair (pair tested70896 tested70897) (pair tested70898 tested70900)) (pair (pair tested70901 tested70904) (pair tested70905 tested70906))))) (pair (pair (pair (pair tested70907 (pair tested70909 tested70910)) (pair (pair tested70912 tested70913) (pair tested70915 tested70916))) (pair (pair (pair tested70918 tested70919) (pair tested70921 tested70922)) (pair (pair tested70924 tested70925) (pair tested70926 tested70927)))) (pair (pair (pair tested70929 (pair tested70930 tested70931)) (pair (pair tested70932 tested70933) (pair tested70935 tested70936))) (pair (pair (pair tested70937 tested70939) (pair tested70940 tested70942)) (pair (pair tested70944 tested70945) (pair tested70946 tested70948))))))))

end A366724.Junco
#print axioms A366724.Junco.page70628
