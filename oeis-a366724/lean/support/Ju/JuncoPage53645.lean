import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at53645 : job kept 53645 = true := by decide +kernel
theorem tested53645 : Done 53645 53646 := one at53645
theorem at53646 : job kept 53646 = true := by decide +kernel
theorem tested53646 : Done 53646 53647 := one at53646
theorem at53647 : batch kept 53647 2 = true := by decide +kernel
theorem tested53647 : Done 53647 53649 := lane at53647
theorem at53649p0 : part 53649 0 = true := by decide +kernel
theorem at53649p1 : part 53649 1 = true := by decide +kernel
theorem at53649p2 : part 53649 2 = true := by decide +kernel
theorem at53649p3 : part 53649 3 = true := by decide +kernel
theorem tested53649 : Done 53649 53650 := one (join at53649p0 at53649p1 at53649p2 at53649p3)
theorem at53650p0 : part 53650 0 = true := by decide +kernel
theorem at53650p1 : part 53650 1 = true := by decide +kernel
theorem at53650p2 : part 53650 2 = true := by decide +kernel
theorem at53650p3 : part 53650 3 = true := by decide +kernel
theorem tested53650 : Done 53650 53651 := one (join at53650p0 at53650p1 at53650p2 at53650p3)
theorem at53651 : batch kept 53651 2 = true := by decide +kernel
theorem tested53651 : Done 53651 53653 := lane at53651
theorem at53653 : batch kept 53653 2 = true := by decide +kernel
theorem tested53653 : Done 53653 53655 := lane at53653
theorem at53655 : job kept 53655 = true := by decide +kernel
theorem tested53655 : Done 53655 53656 := one at53655
theorem at53656p0 : part 53656 0 = true := by decide +kernel
theorem at53656p1 : part 53656 1 = true := by decide +kernel
theorem at53656p2 : part 53656 2 = true := by decide +kernel
theorem at53656p3 : part 53656 3 = true := by decide +kernel
theorem tested53656 : Done 53656 53657 := one (join at53656p0 at53656p1 at53656p2 at53656p3)
theorem at53657 : batch kept 53657 2 = true := by decide +kernel
theorem tested53657 : Done 53657 53659 := lane at53657
theorem at53659 : job kept 53659 = true := by decide +kernel
theorem tested53659 : Done 53659 53660 := one at53659
theorem at53660 : job kept 53660 = true := by decide +kernel
theorem tested53660 : Done 53660 53661 := one at53660
theorem at53661 : job kept 53661 = true := by decide +kernel
theorem tested53661 : Done 53661 53662 := one at53661
theorem at53662 : job kept 53662 = true := by decide +kernel
theorem tested53662 : Done 53662 53663 := one at53662
theorem at53663 : job kept 53663 = true := by decide +kernel
theorem tested53663 : Done 53663 53664 := one at53663
theorem at53664p0 : part 53664 0 = true := by decide +kernel
theorem at53664p1 : part 53664 1 = true := by decide +kernel
theorem at53664p2 : part 53664 2 = true := by decide +kernel
theorem at53664p3 : part 53664 3 = true := by decide +kernel
theorem tested53664 : Done 53664 53665 := one (join at53664p0 at53664p1 at53664p2 at53664p3)
theorem at53665p0 : part 53665 0 = true := by decide +kernel
theorem at53665p1 : part 53665 1 = true := by decide +kernel
theorem at53665p2 : part 53665 2 = true := by decide +kernel
theorem at53665p3 : part 53665 3 = true := by decide +kernel
theorem tested53665 : Done 53665 53666 := one (join at53665p0 at53665p1 at53665p2 at53665p3)
theorem at53666 : batch kept 53666 2 = true := by decide +kernel
theorem tested53666 : Done 53666 53668 := lane at53666
theorem at53668p0 : part 53668 0 = true := by decide +kernel
theorem at53668p1 : part 53668 1 = true := by decide +kernel
theorem at53668p2 : part 53668 2 = true := by decide +kernel
theorem at53668p3 : part 53668 3 = true := by decide +kernel
theorem tested53668 : Done 53668 53669 := one (join at53668p0 at53668p1 at53668p2 at53668p3)
theorem at53669 : job kept 53669 = true := by decide +kernel
theorem tested53669 : Done 53669 53670 := one at53669
theorem at53670 : job kept 53670 = true := by decide +kernel
theorem tested53670 : Done 53670 53671 := one at53670
theorem at53671 : job kept 53671 = true := by decide +kernel
theorem tested53671 : Done 53671 53672 := one at53671
theorem at53672 : job kept 53672 = true := by decide +kernel
theorem tested53672 : Done 53672 53673 := one at53672
theorem at53673 : job kept 53673 = true := by decide +kernel
theorem tested53673 : Done 53673 53674 := one at53673
theorem at53674 : job kept 53674 = true := by decide +kernel
theorem tested53674 : Done 53674 53675 := one at53674
theorem at53675 : job kept 53675 = true := by decide +kernel
theorem tested53675 : Done 53675 53676 := one at53675
theorem at53676 : job kept 53676 = true := by decide +kernel
theorem tested53676 : Done 53676 53677 := one at53676
theorem at53677 : batch kept 53677 2 = true := by decide +kernel
theorem tested53677 : Done 53677 53679 := lane at53677
theorem at53679 : job kept 53679 = true := by decide +kernel
theorem tested53679 : Done 53679 53680 := one at53679
theorem at53680 : job kept 53680 = true := by decide +kernel
theorem tested53680 : Done 53680 53681 := one at53680
theorem at53681 : job kept 53681 = true := by decide +kernel
theorem tested53681 : Done 53681 53682 := one at53681
theorem at53682 : job kept 53682 = true := by decide +kernel
theorem tested53682 : Done 53682 53683 := one at53682
theorem at53683 : job kept 53683 = true := by decide +kernel
theorem tested53683 : Done 53683 53684 := one at53683
theorem at53684 : job kept 53684 = true := by decide +kernel
theorem tested53684 : Done 53684 53685 := one at53684
theorem at53685 : job kept 53685 = true := by decide +kernel
theorem tested53685 : Done 53685 53686 := one at53685
theorem at53686 : job kept 53686 = true := by decide +kernel
theorem tested53686 : Done 53686 53687 := one at53686
theorem at53687 : batch kept 53687 2 = true := by decide +kernel
theorem tested53687 : Done 53687 53689 := lane at53687
theorem at53689p0 : part 53689 0 = true := by decide +kernel
theorem at53689p1 : part 53689 1 = true := by decide +kernel
theorem at53689p2 : part 53689 2 = true := by decide +kernel
theorem at53689p3 : part 53689 3 = true := by decide +kernel
theorem tested53689 : Done 53689 53690 := one (join at53689p0 at53689p1 at53689p2 at53689p3)
theorem at53690 : job kept 53690 = true := by decide +kernel
theorem tested53690 : Done 53690 53691 := one at53690
theorem at53691 : job kept 53691 = true := by decide +kernel
theorem tested53691 : Done 53691 53692 := one at53691
theorem at53692p0 : part 53692 0 = true := by decide +kernel
theorem at53692p1 : part 53692 1 = true := by decide +kernel
theorem at53692p2 : part 53692 2 = true := by decide +kernel
theorem at53692p3 : part 53692 3 = true := by decide +kernel
theorem tested53692 : Done 53692 53693 := one (join at53692p0 at53692p1 at53692p2 at53692p3)
theorem at53693 : batch kept 53693 2 = true := by decide +kernel
theorem tested53693 : Done 53693 53695 := lane at53693
theorem at53695 : job kept 53695 = true := by decide +kernel
theorem tested53695 : Done 53695 53696 := one at53695
theorem at53696 : job kept 53696 = true := by decide +kernel
theorem tested53696 : Done 53696 53697 := one at53696
theorem at53697 : job kept 53697 = true := by decide +kernel
theorem tested53697 : Done 53697 53698 := one at53697
theorem at53698 : job kept 53698 = true := by decide +kernel
theorem tested53698 : Done 53698 53699 := one at53698
theorem at53699 : job kept 53699 = true := by decide +kernel
theorem tested53699 : Done 53699 53700 := one at53699
theorem at53700 : job kept 53700 = true := by decide +kernel
theorem tested53700 : Done 53700 53701 := one at53700
theorem at53701 : job kept 53701 = true := by decide +kernel
theorem tested53701 : Done 53701 53702 := one at53701
theorem at53702 : batch kept 53702 2 = true := by decide +kernel
theorem tested53702 : Done 53702 53704 := lane at53702
theorem at53704p0 : part 53704 0 = true := by decide +kernel
theorem at53704p1 : part 53704 1 = true := by decide +kernel
theorem at53704p2 : part 53704 2 = true := by decide +kernel
theorem at53704p3 : part 53704 3 = true := by decide +kernel
theorem tested53704 : Done 53704 53705 := one (join at53704p0 at53704p1 at53704p2 at53704p3)
theorem at53705 : job kept 53705 = true := by decide +kernel
theorem tested53705 : Done 53705 53706 := one at53705
theorem at53706 : job kept 53706 = true := by decide +kernel
theorem tested53706 : Done 53706 53707 := one at53706
theorem at53707 : batch kept 53707 2 = true := by decide +kernel
theorem tested53707 : Done 53707 53709 := lane at53707
theorem at53709 : job kept 53709 = true := by decide +kernel
theorem tested53709 : Done 53709 53710 := one at53709
theorem at53710p0 : part 53710 0 = true := by decide +kernel
theorem at53710p1 : part 53710 1 = true := by decide +kernel
theorem at53710p2 : part 53710 2 = true := by decide +kernel
theorem at53710p3 : part 53710 3 = true := by decide +kernel
theorem tested53710 : Done 53710 53711 := one (join at53710p0 at53710p1 at53710p2 at53710p3)
theorem at53711 : job kept 53711 = true := by decide +kernel
theorem tested53711 : Done 53711 53712 := one at53711
theorem at53712 : job kept 53712 = true := by decide +kernel
theorem tested53712 : Done 53712 53713 := one at53712
theorem at53713p0 : part 53713 0 = true := by decide +kernel
theorem at53713p1 : part 53713 1 = true := by decide +kernel
theorem at53713p2 : part 53713 2 = true := by decide +kernel
theorem at53713p3 : part 53713 3 = true := by decide +kernel
theorem tested53713 : Done 53713 53714 := one (join at53713p0 at53713p1 at53713p2 at53713p3)
theorem at53714 : batch kept 53714 2 = true := by decide +kernel
theorem tested53714 : Done 53714 53716 := lane at53714
theorem at53716p0 : part 53716 0 = true := by decide +kernel
theorem at53716p1 : part 53716 1 = true := by decide +kernel
theorem at53716p2 : part 53716 2 = true := by decide +kernel
theorem at53716p3 : part 53716 3 = true := by decide +kernel
theorem tested53716 : Done 53716 53717 := one (join at53716p0 at53716p1 at53716p2 at53716p3)
theorem at53717 : batch kept 53717 2 = true := by decide +kernel
theorem tested53717 : Done 53717 53719 := lane at53717
theorem at53719 : job kept 53719 = true := by decide +kernel
theorem tested53719 : Done 53719 53720 := one at53719
theorem at53720 : job kept 53720 = true := by decide +kernel
theorem tested53720 : Done 53720 53721 := one at53720
theorem at53721 : job kept 53721 = true := by decide +kernel
theorem tested53721 : Done 53721 53722 := one at53721
theorem at53722 : batch kept 53722 2 = true := by decide +kernel
theorem tested53722 : Done 53722 53724 := lane at53722
theorem at53724p0 : part 53724 0 = true := by decide +kernel
theorem at53724p1 : part 53724 1 = true := by decide +kernel
theorem at53724p2 : part 53724 2 = true := by decide +kernel
theorem at53724p3 : part 53724 3 = true := by decide +kernel
theorem tested53724 : Done 53724 53725 := one (join at53724p0 at53724p1 at53724p2 at53724p3)
theorem at53725 : job kept 53725 = true := by decide +kernel
theorem tested53725 : Done 53725 53726 := one at53725
theorem at53726 : batch kept 53726 2 = true := by decide +kernel
theorem tested53726 : Done 53726 53728 := lane at53726
theorem at53728 : job kept 53728 = true := by decide +kernel
theorem tested53728 : Done 53728 53729 := one at53728
theorem at53729 : job kept 53729 = true := by decide +kernel
theorem tested53729 : Done 53729 53730 := one at53729
theorem at53730 : job kept 53730 = true := by decide +kernel
theorem tested53730 : Done 53730 53731 := one at53730
theorem at53731 : job kept 53731 = true := by decide +kernel
theorem tested53731 : Done 53731 53732 := one at53731
theorem at53732 : batch kept 53732 2 = true := by decide +kernel
theorem tested53732 : Done 53732 53734 := lane at53732
theorem at53734p0 : part 53734 0 = true := by decide +kernel
theorem at53734p1 : part 53734 1 = true := by decide +kernel
theorem at53734p2 : part 53734 2 = true := by decide +kernel
theorem at53734p3 : part 53734 3 = true := by decide +kernel
theorem tested53734 : Done 53734 53735 := one (join at53734p0 at53734p1 at53734p2 at53734p3)
theorem at53735 : job kept 53735 = true := by decide +kernel
theorem tested53735 : Done 53735 53736 := one at53735
theorem at53736 : job kept 53736 = true := by decide +kernel
theorem tested53736 : Done 53736 53737 := one at53736
theorem at53737 : job kept 53737 = true := by decide +kernel
theorem tested53737 : Done 53737 53738 := one at53737
theorem at53738 : batch kept 53738 2 = true := by decide +kernel
theorem tested53738 : Done 53738 53740 := lane at53738
theorem at53740p0 : part 53740 0 = true := by decide +kernel
theorem at53740p1 : part 53740 1 = true := by decide +kernel
theorem at53740p2 : part 53740 2 = true := by decide +kernel
theorem at53740p3 : part 53740 3 = true := by decide +kernel
theorem tested53740 : Done 53740 53741 := one (join at53740p0 at53740p1 at53740p2 at53740p3)
theorem at53741 : batch kept 53741 2 = true := by decide +kernel
theorem tested53741 : Done 53741 53743 := lane at53741
theorem at53743 : batch kept 53743 2 = true := by decide +kernel
theorem tested53743 : Done 53743 53745 := lane at53743
theorem at53745p0 : part 53745 0 = true := by decide +kernel
theorem at53745p1 : part 53745 1 = true := by decide +kernel
theorem at53745p2 : part 53745 2 = true := by decide +kernel
theorem at53745p3 : part 53745 3 = true := by decide +kernel
theorem tested53745 : Done 53745 53746 := one (join at53745p0 at53745p1 at53745p2 at53745p3)
theorem at53746 : job kept 53746 = true := by decide +kernel
theorem tested53746 : Done 53746 53747 := one at53746
theorem at53747 : job kept 53747 = true := by decide +kernel
theorem tested53747 : Done 53747 53748 := one at53747
theorem at53748 : job kept 53748 = true := by decide +kernel
theorem tested53748 : Done 53748 53749 := one at53748
theorem at53749 : job kept 53749 = true := by decide +kernel
theorem tested53749 : Done 53749 53750 := one at53749
theorem at53750 : batch kept 53750 2 = true := by decide +kernel
theorem tested53750 : Done 53750 53752 := lane at53750
theorem at53752p0 : part 53752 0 = true := by decide +kernel
theorem at53752p1 : part 53752 1 = true := by decide +kernel
theorem at53752p2 : part 53752 2 = true := by decide +kernel
theorem at53752p3 : part 53752 3 = true := by decide +kernel
theorem tested53752 : Done 53752 53753 := one (join at53752p0 at53752p1 at53752p2 at53752p3)
theorem at53753 : job kept 53753 = true := by decide +kernel
theorem tested53753 : Done 53753 53754 := one at53753
theorem at53754 : job kept 53754 = true := by decide +kernel
theorem tested53754 : Done 53754 53755 := one at53754
theorem at53755 : job kept 53755 = true := by decide +kernel
theorem tested53755 : Done 53755 53756 := one at53755
theorem at53756 : batch kept 53756 2 = true := by decide +kernel
theorem tested53756 : Done 53756 53758 := lane at53756
theorem at53758 : job kept 53758 = true := by decide +kernel
theorem tested53758 : Done 53758 53759 := one at53758
theorem at53759 : job kept 53759 = true := by decide +kernel
theorem tested53759 : Done 53759 53760 := one at53759
theorem at53760 : job kept 53760 = true := by decide +kernel
theorem tested53760 : Done 53760 53761 := one at53760
theorem at53761p0 : part 53761 0 = true := by decide +kernel
theorem at53761p1 : part 53761 1 = true := by decide +kernel
theorem at53761p2 : part 53761 2 = true := by decide +kernel
theorem at53761p3 : part 53761 3 = true := by decide +kernel
theorem tested53761 : Done 53761 53762 := one (join at53761p0 at53761p1 at53761p2 at53761p3)
theorem at53762 : batch kept 53762 2 = true := by decide +kernel
theorem tested53762 : Done 53762 53764 := lane at53762
theorem at53764p0 : part 53764 0 = true := by decide +kernel
theorem at53764p1 : part 53764 1 = true := by decide +kernel
theorem at53764p2 : part 53764 2 = true := by decide +kernel
theorem at53764p3 : part 53764 3 = true := by decide +kernel
theorem tested53764 : Done 53764 53765 := one (join at53764p0 at53764p1 at53764p2 at53764p3)
theorem at53765 : job kept 53765 = true := by decide +kernel
theorem tested53765 : Done 53765 53766 := one at53765
theorem at53766 : job kept 53766 = true := by decide +kernel
theorem tested53766 : Done 53766 53767 := one at53766
theorem at53767 : batch kept 53767 2 = true := by decide +kernel
theorem tested53767 : Done 53767 53769 := lane at53767
theorem at53769p0 : part 53769 0 = true := by decide +kernel
theorem at53769p1 : part 53769 1 = true := by decide +kernel
theorem at53769p2 : part 53769 2 = true := by decide +kernel
theorem at53769p3 : part 53769 3 = true := by decide +kernel
theorem tested53769 : Done 53769 53770 := one (join at53769p0 at53769p1 at53769p2 at53769p3)
theorem at53770 : job kept 53770 = true := by decide +kernel
theorem tested53770 : Done 53770 53771 := one at53770
theorem at53771 : job kept 53771 = true := by decide +kernel
theorem tested53771 : Done 53771 53772 := one at53771
theorem at53772 : job kept 53772 = true := by decide +kernel
theorem tested53772 : Done 53772 53773 := one at53772
theorem at53773 : job kept 53773 = true := by decide +kernel
theorem tested53773 : Done 53773 53774 := one at53773
theorem at53774 : batch kept 53774 2 = true := by decide +kernel
theorem tested53774 : Done 53774 53776 := lane at53774
theorem at53776p0 : part 53776 0 = true := by decide +kernel
theorem at53776p1 : part 53776 1 = true := by decide +kernel
theorem at53776p2 : part 53776 2 = true := by decide +kernel
theorem at53776p3 : part 53776 3 = true := by decide +kernel
theorem tested53776 : Done 53776 53777 := one (join at53776p0 at53776p1 at53776p2 at53776p3)
theorem at53777 : batch kept 53777 2 = true := by decide +kernel
theorem tested53777 : Done 53777 53779 := lane at53777
theorem at53779 : job kept 53779 = true := by decide +kernel
theorem tested53779 : Done 53779 53780 := one at53779
theorem at53780 : job kept 53780 = true := by decide +kernel
theorem tested53780 : Done 53780 53781 := one at53780
theorem at53781 : job kept 53781 = true := by decide +kernel
theorem tested53781 : Done 53781 53782 := one at53781
theorem at53782 : job kept 53782 = true := by decide +kernel
theorem tested53782 : Done 53782 53783 := one at53782
theorem at53783 : job kept 53783 = true := by decide +kernel
theorem tested53783 : Done 53783 53784 := one at53783
theorem at53784 : job kept 53784 = true := by decide +kernel
theorem tested53784 : Done 53784 53785 := one at53784
theorem at53785p0 : part 53785 0 = true := by decide +kernel
theorem at53785p1 : part 53785 1 = true := by decide +kernel
theorem at53785p2 : part 53785 2 = true := by decide +kernel
theorem at53785p3 : part 53785 3 = true := by decide +kernel
theorem tested53785 : Done 53785 53786 := one (join at53785p0 at53785p1 at53785p2 at53785p3)
theorem at53786 : batch kept 53786 2 = true := by decide +kernel
theorem tested53786 : Done 53786 53788 := lane at53786
theorem at53788 : job kept 53788 = true := by decide +kernel
theorem tested53788 : Done 53788 53789 := one at53788
theorem at53789 : job kept 53789 = true := by decide +kernel
theorem tested53789 : Done 53789 53790 := one at53789
theorem at53790 : job kept 53790 = true := by decide +kernel
theorem tested53790 : Done 53790 53791 := one at53790
theorem at53791 : job kept 53791 = true := by decide +kernel
theorem tested53791 : Done 53791 53792 := one at53791
theorem at53792 : job kept 53792 = true := by decide +kernel
theorem tested53792 : Done 53792 53793 := one at53792
theorem at53793 : job kept 53793 = true := by decide +kernel
theorem tested53793 : Done 53793 53794 := one at53793
theorem at53794p0 : part 53794 0 = true := by decide +kernel
theorem at53794p1 : part 53794 1 = true := by decide +kernel
theorem at53794p2 : part 53794 2 = true := by decide +kernel
theorem at53794p3 : part 53794 3 = true := by decide +kernel
theorem tested53794 : Done 53794 53795 := one (join at53794p0 at53794p1 at53794p2 at53794p3)
theorem at53795 : job kept 53795 = true := by decide +kernel
theorem tested53795 : Done 53795 53796 := one at53795
theorem at53796p0 : part 53796 0 = true := by decide +kernel
theorem at53796p1 : part 53796 1 = true := by decide +kernel
theorem at53796p2 : part 53796 2 = true := by decide +kernel
theorem at53796p3 : part 53796 3 = true := by decide +kernel
theorem tested53796 : Done 53796 53797 := one (join at53796p0 at53796p1 at53796p2 at53796p3)
theorem at53797 : batch kept 53797 2 = true := by decide +kernel
theorem tested53797 : Done 53797 53799 := lane at53797
theorem at53799 : job kept 53799 = true := by decide +kernel
theorem tested53799 : Done 53799 53800 := one at53799
theorem at53800 : job kept 53800 = true := by decide +kernel
theorem tested53800 : Done 53800 53801 := one at53800
theorem at53801 : job kept 53801 = true := by decide +kernel
theorem tested53801 : Done 53801 53802 := one at53801
theorem at53802 : job kept 53802 = true := by decide +kernel
theorem tested53802 : Done 53802 53803 := one at53802
theorem at53803 : job kept 53803 = true := by decide +kernel
theorem tested53803 : Done 53803 53804 := one at53803
theorem at53804 : job kept 53804 = true := by decide +kernel
theorem tested53804 : Done 53804 53805 := one at53804
theorem at53805 : job kept 53805 = true := by decide +kernel
theorem tested53805 : Done 53805 53806 := one at53805
theorem at53806 : job kept 53806 = true := by decide +kernel
theorem tested53806 : Done 53806 53807 := one at53806
theorem at53807 : job kept 53807 = true := by decide +kernel
theorem tested53807 : Done 53807 53808 := one at53807
theorem at53808 : job kept 53808 = true := by decide +kernel
theorem tested53808 : Done 53808 53809 := one at53808
theorem at53809p0 : part 53809 0 = true := by decide +kernel
theorem at53809p1 : part 53809 1 = true := by decide +kernel
theorem at53809p2 : part 53809 2 = true := by decide +kernel
theorem at53809p3 : part 53809 3 = true := by decide +kernel
theorem tested53809 : Done 53809 53810 := one (join at53809p0 at53809p1 at53809p2 at53809p3)
theorem at53810 : job kept 53810 = true := by decide +kernel
theorem tested53810 : Done 53810 53811 := one at53810
theorem at53811 : job kept 53811 = true := by decide +kernel
theorem tested53811 : Done 53811 53812 := one at53811
theorem at53812 : job kept 53812 = true := by decide +kernel
theorem tested53812 : Done 53812 53813 := one at53812
theorem at53813 : batch kept 53813 2 = true := by decide +kernel
theorem tested53813 : Done 53813 53815 := lane at53813
theorem at53815 : job kept 53815 = true := by decide +kernel
theorem tested53815 : Done 53815 53816 := one at53815
theorem at53816 : job kept 53816 = true := by decide +kernel
theorem tested53816 : Done 53816 53817 := one at53816
theorem at53817p0 : part 53817 0 = true := by decide +kernel
theorem at53817p1 : part 53817 1 = true := by decide +kernel
theorem at53817p2 : part 53817 2 = true := by decide +kernel
theorem at53817p3 : part 53817 3 = true := by decide +kernel
theorem tested53817 : Done 53817 53818 := one (join at53817p0 at53817p1 at53817p2 at53817p3)
theorem at53818 : job kept 53818 = true := by decide +kernel
theorem tested53818 : Done 53818 53819 := one at53818
theorem at53819 : job kept 53819 = true := by decide +kernel
theorem tested53819 : Done 53819 53820 := one at53819
theorem at53820 : job kept 53820 = true := by decide +kernel
theorem tested53820 : Done 53820 53821 := one at53820
theorem at53821 : job kept 53821 = true := by decide +kernel
theorem tested53821 : Done 53821 53822 := one at53821
theorem at53822 : batch kept 53822 2 = true := by decide +kernel
theorem tested53822 : Done 53822 53824 := lane at53822
theorem at53824p0 : part 53824 0 = true := by decide +kernel
theorem at53824p1 : part 53824 1 = true := by decide +kernel
theorem at53824p2 : part 53824 2 = true := by decide +kernel
theorem at53824p3 : part 53824 3 = true := by decide +kernel
theorem tested53824 : Done 53824 53825 := one (join at53824p0 at53824p1 at53824p2 at53824p3)
theorem at53825 : job kept 53825 = true := by decide +kernel
theorem tested53825 : Done 53825 53826 := one at53825
theorem at53826 : job kept 53826 = true := by decide +kernel
theorem tested53826 : Done 53826 53827 := one at53826
theorem at53827 : batch kept 53827 2 = true := by decide +kernel
theorem tested53827 : Done 53827 53829 := lane at53827
theorem at53829 : job kept 53829 = true := by decide +kernel
theorem tested53829 : Done 53829 53830 := one at53829
theorem at53830 : job kept 53830 = true := by decide +kernel
theorem tested53830 : Done 53830 53831 := one at53830
theorem at53831 : job kept 53831 = true := by decide +kernel
theorem tested53831 : Done 53831 53832 := one at53831
theorem at53832 : job kept 53832 = true := by decide +kernel
theorem tested53832 : Done 53832 53833 := one at53832
theorem at53833 : job kept 53833 = true := by decide +kernel
theorem tested53833 : Done 53833 53834 := one at53833
theorem at53834 : batch kept 53834 2 = true := by decide +kernel
theorem tested53834 : Done 53834 53836 := lane at53834
theorem at53836p0 : part 53836 0 = true := by decide +kernel
theorem at53836p1 : part 53836 1 = true := by decide +kernel
theorem at53836p2 : part 53836 2 = true := by decide +kernel
theorem at53836p3 : part 53836 3 = true := by decide +kernel
theorem tested53836 : Done 53836 53837 := one (join at53836p0 at53836p1 at53836p2 at53836p3)
theorem at53837 : batch kept 53837 2 = true := by decide +kernel
theorem tested53837 : Done 53837 53839 := lane at53837
theorem at53839 : job kept 53839 = true := by decide +kernel
theorem tested53839 : Done 53839 53840 := one at53839
theorem at53840 : job kept 53840 = true := by decide +kernel
theorem tested53840 : Done 53840 53841 := one at53840
theorem at53841 : job kept 53841 = true := by decide +kernel
theorem tested53841 : Done 53841 53842 := one at53841
theorem at53842 : job kept 53842 = true := by decide +kernel
theorem tested53842 : Done 53842 53843 := one at53842
theorem at53843 : job kept 53843 = true := by decide +kernel
theorem tested53843 : Done 53843 53844 := one at53843
theorem at53844 : job kept 53844 = true := by decide +kernel
theorem tested53844 : Done 53844 53845 := one at53844
theorem at53845 : job kept 53845 = true := by decide +kernel
theorem tested53845 : Done 53845 53846 := one at53845
theorem at53846 : batch kept 53846 2 = true := by decide +kernel
theorem tested53846 : Done 53846 53848 := lane at53846
theorem at53848 : job kept 53848 = true := by decide +kernel
theorem tested53848 : Done 53848 53849 := one at53848
theorem at53849 : job kept 53849 = true := by decide +kernel
theorem tested53849 : Done 53849 53850 := one at53849
theorem at53850 : job kept 53850 = true := by decide +kernel
theorem tested53850 : Done 53850 53851 := one at53850
theorem at53851 : job kept 53851 = true := by decide +kernel
theorem tested53851 : Done 53851 53852 := one at53851
theorem at53852 : batch kept 53852 2 = true := by decide +kernel
theorem tested53852 : Done 53852 53854 := lane at53852
theorem at53854 : job kept 53854 = true := by decide +kernel
theorem tested53854 : Done 53854 53855 := one at53854
theorem at53855 : job kept 53855 = true := by decide +kernel
theorem tested53855 : Done 53855 53856 := one at53855
theorem at53856 : job kept 53856 = true := by decide +kernel
theorem tested53856 : Done 53856 53857 := one at53856
theorem at53857p0 : part 53857 0 = true := by decide +kernel
theorem at53857p1 : part 53857 1 = true := by decide +kernel
theorem at53857p2 : part 53857 2 = true := by decide +kernel
theorem at53857p3 : part 53857 3 = true := by decide +kernel
theorem tested53857 : Done 53857 53858 := one (join at53857p0 at53857p1 at53857p2 at53857p3)
theorem at53858 : batch kept 53858 2 = true := by decide +kernel
theorem tested53858 : Done 53858 53860 := lane at53858
theorem at53860p0 : part 53860 0 = true := by decide +kernel
theorem at53860p1 : part 53860 1 = true := by decide +kernel
theorem at53860p2 : part 53860 2 = true := by decide +kernel
theorem at53860p3 : part 53860 3 = true := by decide +kernel
theorem tested53860 : Done 53860 53861 := one (join at53860p0 at53860p1 at53860p2 at53860p3)
theorem at53861 : batch kept 53861 2 = true := by decide +kernel
theorem tested53861 : Done 53861 53863 := lane at53861
theorem at53863 : job kept 53863 = true := by decide +kernel
theorem tested53863 : Done 53863 53864 := one at53863
theorem at53864 : job kept 53864 = true := by decide +kernel
theorem tested53864 : Done 53864 53865 := one at53864
theorem at53865 : job kept 53865 = true := by decide +kernel
theorem tested53865 : Done 53865 53866 := one at53865
theorem at53866p0 : part 53866 0 = true := by decide +kernel
theorem at53866p1 : part 53866 1 = true := by decide +kernel
theorem at53866p2 : part 53866 2 = true := by decide +kernel
theorem at53866p3 : part 53866 3 = true := by decide +kernel
theorem tested53866 : Done 53866 53867 := one (join at53866p0 at53866p1 at53866p2 at53866p3)
theorem at53867 : batch kept 53867 2 = true := by decide +kernel
theorem tested53867 : Done 53867 53869 := lane at53867
theorem at53869 : job kept 53869 = true := by decide +kernel
theorem tested53869 : Done 53869 53870 := one at53869
theorem at53870 : job kept 53870 = true := by decide +kernel
theorem tested53870 : Done 53870 53871 := one at53870
theorem at53871 : job kept 53871 = true := by decide +kernel
theorem tested53871 : Done 53871 53872 := one at53871
theorem at53872 : job kept 53872 = true := by decide +kernel
theorem tested53872 : Done 53872 53873 := one at53872
theorem at53873 : job kept 53873 = true := by decide +kernel
theorem tested53873 : Done 53873 53874 := one at53873
theorem at53874 : job kept 53874 = true := by decide +kernel
theorem tested53874 : Done 53874 53875 := one at53874
theorem at53875 : job kept 53875 = true := by decide +kernel
theorem tested53875 : Done 53875 53876 := one at53875
theorem at53876 : batch kept 53876 2 = true := by decide +kernel
theorem tested53876 : Done 53876 53878 := lane at53876
theorem at53878 : job kept 53878 = true := by decide +kernel
theorem tested53878 : Done 53878 53879 := one at53878
theorem at53879 : job kept 53879 = true := by decide +kernel
theorem tested53879 : Done 53879 53880 := one at53879
theorem at53880p0 : part 53880 0 = true := by decide +kernel
theorem at53880p1 : part 53880 1 = true := by decide +kernel
theorem at53880p2 : part 53880 2 = true := by decide +kernel
theorem at53880p3 : part 53880 3 = true := by decide +kernel
theorem tested53880 : Done 53880 53881 := one (join at53880p0 at53880p1 at53880p2 at53880p3)

theorem page53645 : Done 53645 53881 :=
  (pair (pair (pair (pair (pair (pair (pair tested53645 (pair tested53646 tested53647)) (pair tested53649 (pair tested53650 tested53651))) (pair (pair tested53653 (pair tested53655 tested53656)) (pair tested53657 (pair tested53659 tested53660)))) (pair (pair (pair tested53661 (pair tested53662 tested53663)) (pair tested53664 (pair tested53665 tested53666))) (pair (pair tested53668 (pair tested53669 tested53670)) (pair tested53671 (pair tested53672 tested53673))))) (pair (pair (pair (pair tested53674 (pair tested53675 tested53676)) (pair tested53677 (pair tested53679 tested53680))) (pair (pair tested53681 (pair tested53682 tested53683)) (pair tested53684 (pair tested53685 tested53686)))) (pair (pair (pair tested53687 (pair tested53689 tested53690)) (pair tested53691 (pair tested53692 tested53693))) (pair (pair tested53695 (pair tested53696 tested53697)) (pair (pair tested53698 tested53699) (pair tested53700 tested53701)))))) (pair (pair (pair (pair (pair tested53702 (pair tested53704 tested53705)) (pair tested53706 (pair tested53707 tested53709))) (pair (pair tested53710 (pair tested53711 tested53712)) (pair tested53713 (pair tested53714 tested53716)))) (pair (pair (pair tested53717 (pair tested53719 tested53720)) (pair tested53721 (pair tested53722 tested53724))) (pair (pair tested53725 (pair tested53726 tested53728)) (pair (pair tested53729 tested53730) (pair tested53731 tested53732))))) (pair (pair (pair (pair tested53734 (pair tested53735 tested53736)) (pair tested53737 (pair tested53738 tested53740))) (pair (pair tested53741 (pair tested53743 tested53745)) (pair tested53746 (pair tested53747 tested53748)))) (pair (pair (pair tested53749 (pair tested53750 tested53752)) (pair tested53753 (pair tested53754 tested53755))) (pair (pair tested53756 (pair tested53758 tested53759)) (pair (pair tested53760 tested53761) (pair tested53762 tested53764))))))) (pair (pair (pair (pair (pair (pair tested53765 (pair tested53766 tested53767)) (pair tested53769 (pair tested53770 tested53771))) (pair (pair tested53772 (pair tested53773 tested53774)) (pair tested53776 (pair tested53777 tested53779)))) (pair (pair (pair tested53780 (pair tested53781 tested53782)) (pair tested53783 (pair tested53784 tested53785))) (pair (pair tested53786 (pair tested53788 tested53789)) (pair (pair tested53790 tested53791) (pair tested53792 tested53793))))) (pair (pair (pair (pair tested53794 (pair tested53795 tested53796)) (pair tested53797 (pair tested53799 tested53800))) (pair (pair tested53801 (pair tested53802 tested53803)) (pair tested53804 (pair tested53805 tested53806)))) (pair (pair (pair tested53807 (pair tested53808 tested53809)) (pair tested53810 (pair tested53811 tested53812))) (pair (pair tested53813 (pair tested53815 tested53816)) (pair (pair tested53817 tested53818) (pair tested53819 tested53820)))))) (pair (pair (pair (pair (pair tested53821 (pair tested53822 tested53824)) (pair tested53825 (pair tested53826 tested53827))) (pair (pair tested53829 (pair tested53830 tested53831)) (pair tested53832 (pair tested53833 tested53834)))) (pair (pair (pair tested53836 (pair tested53837 tested53839)) (pair tested53840 (pair tested53841 tested53842))) (pair (pair tested53843 (pair tested53844 tested53845)) (pair (pair tested53846 tested53848) (pair tested53849 tested53850))))) (pair (pair (pair (pair tested53851 (pair tested53852 tested53854)) (pair tested53855 (pair tested53856 tested53857))) (pair (pair tested53858 (pair tested53860 tested53861)) (pair tested53863 (pair tested53864 tested53865)))) (pair (pair (pair tested53866 (pair tested53867 tested53869)) (pair tested53870 (pair tested53871 tested53872))) (pair (pair tested53873 (pair tested53874 tested53875)) (pair (pair tested53876 tested53878) (pair tested53879 tested53880))))))))

end A366724.Junco
#print axioms A366724.Junco.page53645
