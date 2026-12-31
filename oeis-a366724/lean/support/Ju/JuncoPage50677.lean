import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at50677 : batch kept 50677 2 = true := by decide +kernel
theorem tested50677 : Done 50677 50679 := lane at50677
theorem at50679 : job kept 50679 = true := by decide +kernel
theorem tested50679 : Done 50679 50680 := one at50679
theorem at50680p0 : part 50680 0 = true := by decide +kernel
theorem at50680p1 : part 50680 1 = true := by decide +kernel
theorem at50680p2 : part 50680 2 = true := by decide +kernel
theorem at50680p3 : part 50680 3 = true := by decide +kernel
theorem tested50680 : Done 50680 50681 := one (join at50680p0 at50680p1 at50680p2 at50680p3)
theorem at50681 : job kept 50681 = true := by decide +kernel
theorem tested50681 : Done 50681 50682 := one at50681
theorem at50682 : job kept 50682 = true := by decide +kernel
theorem tested50682 : Done 50682 50683 := one at50682
theorem at50683 : batch kept 50683 2 = true := by decide +kernel
theorem tested50683 : Done 50683 50685 := lane at50683
theorem at50685 : job kept 50685 = true := by decide +kernel
theorem tested50685 : Done 50685 50686 := one at50685
theorem at50686p0 : part 50686 0 = true := by decide +kernel
theorem at50686p1 : part 50686 1 = true := by decide +kernel
theorem at50686p2 : part 50686 2 = true := by decide +kernel
theorem at50686p3 : part 50686 3 = true := by decide +kernel
theorem tested50686 : Done 50686 50687 := one (join at50686p0 at50686p1 at50686p2 at50686p3)
theorem at50687 : job kept 50687 = true := by decide +kernel
theorem tested50687 : Done 50687 50688 := one at50687
theorem at50688 : job kept 50688 = true := by decide +kernel
theorem tested50688 : Done 50688 50689 := one at50688
theorem at50689p0 : part 50689 0 = true := by decide +kernel
theorem at50689p1 : part 50689 1 = true := by decide +kernel
theorem at50689p2 : part 50689 2 = true := by decide +kernel
theorem at50689p3 : part 50689 3 = true := by decide +kernel
theorem tested50689 : Done 50689 50690 := one (join at50689p0 at50689p1 at50689p2 at50689p3)
theorem at50690 : batch kept 50690 2 = true := by decide +kernel
theorem tested50690 : Done 50690 50692 := lane at50690
theorem at50692 : job kept 50692 = true := by decide +kernel
theorem tested50692 : Done 50692 50693 := one at50692
theorem at50693 : job kept 50693 = true := by decide +kernel
theorem tested50693 : Done 50693 50694 := one at50693
theorem at50694 : job kept 50694 = true := by decide +kernel
theorem tested50694 : Done 50694 50695 := one at50694
theorem at50695 : job kept 50695 = true := by decide +kernel
theorem tested50695 : Done 50695 50696 := one at50695
theorem at50696 : job kept 50696 = true := by decide +kernel
theorem tested50696 : Done 50696 50697 := one at50696
theorem at50697 : job kept 50697 = true := by decide +kernel
theorem tested50697 : Done 50697 50698 := one at50697
theorem at50698 : job kept 50698 = true := by decide +kernel
theorem tested50698 : Done 50698 50699 := one at50698
theorem at50699 : job kept 50699 = true := by decide +kernel
theorem tested50699 : Done 50699 50700 := one at50699
theorem at50700 : job kept 50700 = true := by decide +kernel
theorem tested50700 : Done 50700 50701 := one at50700
theorem at50701 : job kept 50701 = true := by decide +kernel
theorem tested50701 : Done 50701 50702 := one at50701
theorem at50702 : batch kept 50702 2 = true := by decide +kernel
theorem tested50702 : Done 50702 50704 := lane at50702
theorem at50704p0 : part 50704 0 = true := by decide +kernel
theorem at50704p1 : part 50704 1 = true := by decide +kernel
theorem at50704p2 : part 50704 2 = true := by decide +kernel
theorem at50704p3 : part 50704 3 = true := by decide +kernel
theorem tested50704 : Done 50704 50705 := one (join at50704p0 at50704p1 at50704p2 at50704p3)
theorem at50705 : job kept 50705 = true := by decide +kernel
theorem tested50705 : Done 50705 50706 := one at50705
theorem at50706 : job kept 50706 = true := by decide +kernel
theorem tested50706 : Done 50706 50707 := one at50706
theorem at50707 : job kept 50707 = true := by decide +kernel
theorem tested50707 : Done 50707 50708 := one at50707
theorem at50708 : job kept 50708 = true := by decide +kernel
theorem tested50708 : Done 50708 50709 := one at50708
theorem at50709 : job kept 50709 = true := by decide +kernel
theorem tested50709 : Done 50709 50710 := one at50709
theorem at50710p0 : part 50710 0 = true := by decide +kernel
theorem at50710p1 : part 50710 1 = true := by decide +kernel
theorem at50710p2 : part 50710 2 = true := by decide +kernel
theorem at50710p3 : part 50710 3 = true := by decide +kernel
theorem tested50710 : Done 50710 50711 := one (join at50710p0 at50710p1 at50710p2 at50710p3)
theorem at50711 : job kept 50711 = true := by decide +kernel
theorem tested50711 : Done 50711 50712 := one at50711
theorem at50712 : job kept 50712 = true := by decide +kernel
theorem tested50712 : Done 50712 50713 := one at50712
theorem at50713 : job kept 50713 = true := by decide +kernel
theorem tested50713 : Done 50713 50714 := one at50713
theorem at50714 : batch kept 50714 2 = true := by decide +kernel
theorem tested50714 : Done 50714 50716 := lane at50714
theorem at50716p0 : part 50716 0 = true := by decide +kernel
theorem at50716p1 : part 50716 1 = true := by decide +kernel
theorem at50716p2 : part 50716 2 = true := by decide +kernel
theorem at50716p3 : part 50716 3 = true := by decide +kernel
theorem tested50716 : Done 50716 50717 := one (join at50716p0 at50716p1 at50716p2 at50716p3)
theorem at50717 : batch kept 50717 2 = true := by decide +kernel
theorem tested50717 : Done 50717 50719 := lane at50717
theorem at50719 : job kept 50719 = true := by decide +kernel
theorem tested50719 : Done 50719 50720 := one at50719
theorem at50720 : job kept 50720 = true := by decide +kernel
theorem tested50720 : Done 50720 50721 := one at50720
theorem at50721p0 : part 50721 0 = true := by decide +kernel
theorem at50721p1 : part 50721 1 = true := by decide +kernel
theorem at50721p2 : part 50721 2 = true := by decide +kernel
theorem at50721p3 : part 50721 3 = true := by decide +kernel
theorem tested50721 : Done 50721 50722 := one (join at50721p0 at50721p1 at50721p2 at50721p3)
theorem at50722 : job kept 50722 = true := by decide +kernel
theorem tested50722 : Done 50722 50723 := one at50722
theorem at50723 : job kept 50723 = true := by decide +kernel
theorem tested50723 : Done 50723 50724 := one at50723
theorem at50724p0 : part 50724 0 = true := by decide +kernel
theorem at50724p1 : part 50724 1 = true := by decide +kernel
theorem at50724p2 : part 50724 2 = true := by decide +kernel
theorem at50724p3 : part 50724 3 = true := by decide +kernel
theorem tested50724 : Done 50724 50725 := one (join at50724p0 at50724p1 at50724p2 at50724p3)
theorem at50725 : job kept 50725 = true := by decide +kernel
theorem tested50725 : Done 50725 50726 := one at50725
theorem at50726 : batch kept 50726 2 = true := by decide +kernel
theorem tested50726 : Done 50726 50728 := lane at50726
theorem at50728p0 : part 50728 0 = true := by decide +kernel
theorem at50728p1 : part 50728 1 = true := by decide +kernel
theorem at50728p2 : part 50728 2 = true := by decide +kernel
theorem at50728p3 : part 50728 3 = true := by decide +kernel
theorem tested50728 : Done 50728 50729 := one (join at50728p0 at50728p1 at50728p2 at50728p3)
theorem at50729 : job kept 50729 = true := by decide +kernel
theorem tested50729 : Done 50729 50730 := one at50729
theorem at50730 : job kept 50730 = true := by decide +kernel
theorem tested50730 : Done 50730 50731 := one at50730
theorem at50731 : job kept 50731 = true := by decide +kernel
theorem tested50731 : Done 50731 50732 := one at50731
theorem at50732 : batch kept 50732 2 = true := by decide +kernel
theorem tested50732 : Done 50732 50734 := lane at50732
theorem at50734 : job kept 50734 = true := by decide +kernel
theorem tested50734 : Done 50734 50735 := one at50734
theorem at50735 : job kept 50735 = true := by decide +kernel
theorem tested50735 : Done 50735 50736 := one at50735
theorem at50736 : job kept 50736 = true := by decide +kernel
theorem tested50736 : Done 50736 50737 := one at50736
theorem at50737p0 : part 50737 0 = true := by decide +kernel
theorem at50737p1 : part 50737 1 = true := by decide +kernel
theorem at50737p2 : part 50737 2 = true := by decide +kernel
theorem at50737p3 : part 50737 3 = true := by decide +kernel
theorem tested50737 : Done 50737 50738 := one (join at50737p0 at50737p1 at50737p2 at50737p3)
theorem at50738 : batch kept 50738 2 = true := by decide +kernel
theorem tested50738 : Done 50738 50740 := lane at50738
theorem at50740p0 : part 50740 0 = true := by decide +kernel
theorem at50740p1 : part 50740 1 = true := by decide +kernel
theorem at50740p2 : part 50740 2 = true := by decide +kernel
theorem at50740p3 : part 50740 3 = true := by decide +kernel
theorem tested50740 : Done 50740 50741 := one (join at50740p0 at50740p1 at50740p2 at50740p3)
theorem at50741 : batch kept 50741 2 = true := by decide +kernel
theorem tested50741 : Done 50741 50743 := lane at50741
theorem at50743 : job kept 50743 = true := by decide +kernel
theorem tested50743 : Done 50743 50744 := one at50743
theorem at50744 : job kept 50744 = true := by decide +kernel
theorem tested50744 : Done 50744 50745 := one at50744
theorem at50745p0 : part 50745 0 = true := by decide +kernel
theorem at50745p1 : part 50745 1 = true := by decide +kernel
theorem at50745p2 : part 50745 2 = true := by decide +kernel
theorem at50745p3 : part 50745 3 = true := by decide +kernel
theorem tested50745 : Done 50745 50746 := one (join at50745p0 at50745p1 at50745p2 at50745p3)
theorem at50746 : job kept 50746 = true := by decide +kernel
theorem tested50746 : Done 50746 50747 := one at50746
theorem at50747 : job kept 50747 = true := by decide +kernel
theorem tested50747 : Done 50747 50748 := one at50747
theorem at50748 : job kept 50748 = true := by decide +kernel
theorem tested50748 : Done 50748 50749 := one at50748
theorem at50749 : job kept 50749 = true := by decide +kernel
theorem tested50749 : Done 50749 50750 := one at50749
theorem at50750 : job kept 50750 = true := by decide +kernel
theorem tested50750 : Done 50750 50751 := one at50750
theorem at50751 : job kept 50751 = true := by decide +kernel
theorem tested50751 : Done 50751 50752 := one at50751
theorem at50752p0 : part 50752 0 = true := by decide +kernel
theorem at50752p1 : part 50752 1 = true := by decide +kernel
theorem at50752p2 : part 50752 2 = true := by decide +kernel
theorem at50752p3 : part 50752 3 = true := by decide +kernel
theorem tested50752 : Done 50752 50753 := one (join at50752p0 at50752p1 at50752p2 at50752p3)
theorem at50753 : job kept 50753 = true := by decide +kernel
theorem tested50753 : Done 50753 50754 := one at50753
theorem at50754 : job kept 50754 = true := by decide +kernel
theorem tested50754 : Done 50754 50755 := one at50754
theorem at50755 : job kept 50755 = true := by decide +kernel
theorem tested50755 : Done 50755 50756 := one at50755
theorem at50756 : job kept 50756 = true := by decide +kernel
theorem tested50756 : Done 50756 50757 := one at50756
theorem at50757 : job kept 50757 = true := by decide +kernel
theorem tested50757 : Done 50757 50758 := one at50757
theorem at50758 : job kept 50758 = true := by decide +kernel
theorem tested50758 : Done 50758 50759 := one at50758
theorem at50759 : job kept 50759 = true := by decide +kernel
theorem tested50759 : Done 50759 50760 := one at50759
theorem at50760 : job kept 50760 = true := by decide +kernel
theorem tested50760 : Done 50760 50761 := one at50760
theorem at50761p0 : part 50761 0 = true := by decide +kernel
theorem at50761p1 : part 50761 1 = true := by decide +kernel
theorem at50761p2 : part 50761 2 = true := by decide +kernel
theorem at50761p3 : part 50761 3 = true := by decide +kernel
theorem tested50761 : Done 50761 50762 := one (join at50761p0 at50761p1 at50761p2 at50761p3)
theorem at50762 : batch kept 50762 2 = true := by decide +kernel
theorem tested50762 : Done 50762 50764 := lane at50762
theorem at50764p0 : part 50764 0 = true := by decide +kernel
theorem at50764p1 : part 50764 1 = true := by decide +kernel
theorem at50764p2 : part 50764 2 = true := by decide +kernel
theorem at50764p3 : part 50764 3 = true := by decide +kernel
theorem tested50764 : Done 50764 50765 := one (join at50764p0 at50764p1 at50764p2 at50764p3)
theorem at50765 : job kept 50765 = true := by decide +kernel
theorem tested50765 : Done 50765 50766 := one at50765
theorem at50766 : job kept 50766 = true := by decide +kernel
theorem tested50766 : Done 50766 50767 := one at50766
theorem at50767 : batch kept 50767 2 = true := by decide +kernel
theorem tested50767 : Done 50767 50769 := lane at50767
theorem at50769 : job kept 50769 = true := by decide +kernel
theorem tested50769 : Done 50769 50770 := one at50769
theorem at50770p0 : part 50770 0 = true := by decide +kernel
theorem at50770p1 : part 50770 1 = true := by decide +kernel
theorem at50770p2 : part 50770 2 = true := by decide +kernel
theorem at50770p3 : part 50770 3 = true := by decide +kernel
theorem tested50770 : Done 50770 50771 := one (join at50770p0 at50770p1 at50770p2 at50770p3)
theorem at50771 : job kept 50771 = true := by decide +kernel
theorem tested50771 : Done 50771 50772 := one at50771
theorem at50772 : job kept 50772 = true := by decide +kernel
theorem tested50772 : Done 50772 50773 := one at50772
theorem at50773 : job kept 50773 = true := by decide +kernel
theorem tested50773 : Done 50773 50774 := one at50773
theorem at50774 : batch kept 50774 2 = true := by decide +kernel
theorem tested50774 : Done 50774 50776 := lane at50774
theorem at50776p0 : part 50776 0 = true := by decide +kernel
theorem at50776p1 : part 50776 1 = true := by decide +kernel
theorem at50776p2 : part 50776 2 = true := by decide +kernel
theorem at50776p3 : part 50776 3 = true := by decide +kernel
theorem tested50776 : Done 50776 50777 := one (join at50776p0 at50776p1 at50776p2 at50776p3)
theorem at50777 : job kept 50777 = true := by decide +kernel
theorem tested50777 : Done 50777 50778 := one at50777
theorem at50778 : job kept 50778 = true := by decide +kernel
theorem tested50778 : Done 50778 50779 := one at50778
theorem at50779 : job kept 50779 = true := by decide +kernel
theorem tested50779 : Done 50779 50780 := one at50779
theorem at50780 : job kept 50780 = true := by decide +kernel
theorem tested50780 : Done 50780 50781 := one at50780
theorem at50781 : job kept 50781 = true := by decide +kernel
theorem tested50781 : Done 50781 50782 := one at50781
theorem at50782 : job kept 50782 = true := by decide +kernel
theorem tested50782 : Done 50782 50783 := one at50782
theorem at50783 : job kept 50783 = true := by decide +kernel
theorem tested50783 : Done 50783 50784 := one at50783
theorem at50784p0 : part 50784 0 = true := by decide +kernel
theorem at50784p1 : part 50784 1 = true := by decide +kernel
theorem at50784p2 : part 50784 2 = true := by decide +kernel
theorem at50784p3 : part 50784 3 = true := by decide +kernel
theorem tested50784 : Done 50784 50785 := one (join at50784p0 at50784p1 at50784p2 at50784p3)
theorem at50785p0 : part 50785 0 = true := by decide +kernel
theorem at50785p1 : part 50785 1 = true := by decide +kernel
theorem at50785p2 : part 50785 2 = true := by decide +kernel
theorem at50785p3 : part 50785 3 = true := by decide +kernel
theorem tested50785 : Done 50785 50786 := one (join at50785p0 at50785p1 at50785p2 at50785p3)
theorem at50786 : batch kept 50786 2 = true := by decide +kernel
theorem tested50786 : Done 50786 50788 := lane at50786
theorem at50788 : job kept 50788 = true := by decide +kernel
theorem tested50788 : Done 50788 50789 := one at50788
theorem at50789 : batch kept 50789 2 = true := by decide +kernel
theorem tested50789 : Done 50789 50791 := lane at50789
theorem at50791 : job kept 50791 = true := by decide +kernel
theorem tested50791 : Done 50791 50792 := one at50791
theorem at50792 : job kept 50792 = true := by decide +kernel
theorem tested50792 : Done 50792 50793 := one at50792
theorem at50793p0 : part 50793 0 = true := by decide +kernel
theorem at50793p1 : part 50793 1 = true := by decide +kernel
theorem at50793p2 : part 50793 2 = true := by decide +kernel
theorem at50793p3 : part 50793 3 = true := by decide +kernel
theorem tested50793 : Done 50793 50794 := one (join at50793p0 at50793p1 at50793p2 at50793p3)
theorem at50794p0 : part 50794 0 = true := by decide +kernel
theorem at50794p1 : part 50794 1 = true := by decide +kernel
theorem at50794p2 : part 50794 2 = true := by decide +kernel
theorem at50794p3 : part 50794 3 = true := by decide +kernel
theorem tested50794 : Done 50794 50795 := one (join at50794p0 at50794p1 at50794p2 at50794p3)
theorem at50795 : job kept 50795 = true := by decide +kernel
theorem tested50795 : Done 50795 50796 := one at50795
theorem at50796 : job kept 50796 = true := by decide +kernel
theorem tested50796 : Done 50796 50797 := one at50796
theorem at50797 : batch kept 50797 2 = true := by decide +kernel
theorem tested50797 : Done 50797 50799 := lane at50797
theorem at50799 : job kept 50799 = true := by decide +kernel
theorem tested50799 : Done 50799 50800 := one at50799
theorem at50800p0 : part 50800 0 = true := by decide +kernel
theorem at50800p1 : part 50800 1 = true := by decide +kernel
theorem at50800p2 : part 50800 2 = true := by decide +kernel
theorem at50800p3 : part 50800 3 = true := by decide +kernel
theorem tested50800 : Done 50800 50801 := one (join at50800p0 at50800p1 at50800p2 at50800p3)
theorem at50801 : job kept 50801 = true := by decide +kernel
theorem tested50801 : Done 50801 50802 := one at50801
theorem at50802 : job kept 50802 = true := by decide +kernel
theorem tested50802 : Done 50802 50803 := one at50802
theorem at50803 : job kept 50803 = true := by decide +kernel
theorem tested50803 : Done 50803 50804 := one at50803
theorem at50804 : job kept 50804 = true := by decide +kernel
theorem tested50804 : Done 50804 50805 := one at50804
theorem at50805 : job kept 50805 = true := by decide +kernel
theorem tested50805 : Done 50805 50806 := one at50805
theorem at50806 : job kept 50806 = true := by decide +kernel
theorem tested50806 : Done 50806 50807 := one at50806
theorem at50807 : job kept 50807 = true := by decide +kernel
theorem tested50807 : Done 50807 50808 := one at50807
theorem at50808 : job kept 50808 = true := by decide +kernel
theorem tested50808 : Done 50808 50809 := one at50808
theorem at50809p0 : part 50809 0 = true := by decide +kernel
theorem at50809p1 : part 50809 1 = true := by decide +kernel
theorem at50809p2 : part 50809 2 = true := by decide +kernel
theorem at50809p3 : part 50809 3 = true := by decide +kernel
theorem tested50809 : Done 50809 50810 := one (join at50809p0 at50809p1 at50809p2 at50809p3)
theorem at50810 : batch kept 50810 2 = true := by decide +kernel
theorem tested50810 : Done 50810 50812 := lane at50810
theorem at50812p0 : part 50812 0 = true := by decide +kernel
theorem at50812p1 : part 50812 1 = true := by decide +kernel
theorem at50812p2 : part 50812 2 = true := by decide +kernel
theorem at50812p3 : part 50812 3 = true := by decide +kernel
theorem tested50812 : Done 50812 50813 := one (join at50812p0 at50812p1 at50812p2 at50812p3)
theorem at50813 : job kept 50813 = true := by decide +kernel
theorem tested50813 : Done 50813 50814 := one at50813
theorem at50814 : job kept 50814 = true := by decide +kernel
theorem tested50814 : Done 50814 50815 := one at50814
theorem at50815 : job kept 50815 = true := by decide +kernel
theorem tested50815 : Done 50815 50816 := one at50815
theorem at50816 : job kept 50816 = true := by decide +kernel
theorem tested50816 : Done 50816 50817 := one at50816
theorem at50817 : job kept 50817 = true := by decide +kernel
theorem tested50817 : Done 50817 50818 := one at50817
theorem at50818 : job kept 50818 = true := by decide +kernel
theorem tested50818 : Done 50818 50819 := one at50818
theorem at50819 : job kept 50819 = true := by decide +kernel
theorem tested50819 : Done 50819 50820 := one at50819
theorem at50820 : job kept 50820 = true := by decide +kernel
theorem tested50820 : Done 50820 50821 := one at50820
theorem at50821 : job kept 50821 = true := by decide +kernel
theorem tested50821 : Done 50821 50822 := one at50821
theorem at50822 : batch kept 50822 2 = true := by decide +kernel
theorem tested50822 : Done 50822 50824 := lane at50822
theorem at50824p0 : part 50824 0 = true := by decide +kernel
theorem at50824p1 : part 50824 1 = true := by decide +kernel
theorem at50824p2 : part 50824 2 = true := by decide +kernel
theorem at50824p3 : part 50824 3 = true := by decide +kernel
theorem tested50824 : Done 50824 50825 := one (join at50824p0 at50824p1 at50824p2 at50824p3)
theorem at50825 : job kept 50825 = true := by decide +kernel
theorem tested50825 : Done 50825 50826 := one at50825
theorem at50826 : job kept 50826 = true := by decide +kernel
theorem tested50826 : Done 50826 50827 := one at50826
theorem at50827 : batch kept 50827 2 = true := by decide +kernel
theorem tested50827 : Done 50827 50829 := lane at50827
theorem at50829 : job kept 50829 = true := by decide +kernel
theorem tested50829 : Done 50829 50830 := one at50829
theorem at50830 : job kept 50830 = true := by decide +kernel
theorem tested50830 : Done 50830 50831 := one at50830
theorem at50831 : batch kept 50831 2 = true := by decide +kernel
theorem tested50831 : Done 50831 50833 := lane at50831
theorem at50833p0 : part 50833 0 = true := by decide +kernel
theorem at50833p1 : part 50833 1 = true := by decide +kernel
theorem at50833p2 : part 50833 2 = true := by decide +kernel
theorem at50833p3 : part 50833 3 = true := by decide +kernel
theorem tested50833 : Done 50833 50834 := one (join at50833p0 at50833p1 at50833p2 at50833p3)
theorem at50834 : batch kept 50834 2 = true := by decide +kernel
theorem tested50834 : Done 50834 50836 := lane at50834
theorem at50836p0 : part 50836 0 = true := by decide +kernel
theorem at50836p1 : part 50836 1 = true := by decide +kernel
theorem at50836p2 : part 50836 2 = true := by decide +kernel
theorem at50836p3 : part 50836 3 = true := by decide +kernel
theorem tested50836 : Done 50836 50837 := one (join at50836p0 at50836p1 at50836p2 at50836p3)
theorem at50837 : batch kept 50837 2 = true := by decide +kernel
theorem tested50837 : Done 50837 50839 := lane at50837
theorem at50839 : job kept 50839 = true := by decide +kernel
theorem tested50839 : Done 50839 50840 := one at50839
theorem at50840 : job kept 50840 = true := by decide +kernel
theorem tested50840 : Done 50840 50841 := one at50840
theorem at50841 : job kept 50841 = true := by decide +kernel
theorem tested50841 : Done 50841 50842 := one at50841
theorem at50842 : job kept 50842 = true := by decide +kernel
theorem tested50842 : Done 50842 50843 := one at50842
theorem at50843 : job kept 50843 = true := by decide +kernel
theorem tested50843 : Done 50843 50844 := one at50843
theorem at50844 : job kept 50844 = true := by decide +kernel
theorem tested50844 : Done 50844 50845 := one at50844
theorem at50845 : job kept 50845 = true := by decide +kernel
theorem tested50845 : Done 50845 50846 := one at50845
theorem at50846 : batch kept 50846 2 = true := by decide +kernel
theorem tested50846 : Done 50846 50848 := lane at50846
theorem at50848 : job kept 50848 = true := by decide +kernel
theorem tested50848 : Done 50848 50849 := one at50848
theorem at50849 : job kept 50849 = true := by decide +kernel
theorem tested50849 : Done 50849 50850 := one at50849
theorem at50850 : job kept 50850 = true := by decide +kernel
theorem tested50850 : Done 50850 50851 := one at50850
theorem at50851 : job kept 50851 = true := by decide +kernel
theorem tested50851 : Done 50851 50852 := one at50851
theorem at50852 : batch kept 50852 2 = true := by decide +kernel
theorem tested50852 : Done 50852 50854 := lane at50852
theorem at50854p0 : part 50854 0 = true := by decide +kernel
theorem at50854p1 : part 50854 1 = true := by decide +kernel
theorem at50854p2 : part 50854 2 = true := by decide +kernel
theorem at50854p3 : part 50854 3 = true := by decide +kernel
theorem tested50854 : Done 50854 50855 := one (join at50854p0 at50854p1 at50854p2 at50854p3)
theorem at50855 : job kept 50855 = true := by decide +kernel
theorem tested50855 : Done 50855 50856 := one at50855
theorem at50856p0 : part 50856 0 = true := by decide +kernel
theorem at50856p1 : part 50856 1 = true := by decide +kernel
theorem at50856p2 : part 50856 2 = true := by decide +kernel
theorem at50856p3 : part 50856 3 = true := by decide +kernel
theorem tested50856 : Done 50856 50857 := one (join at50856p0 at50856p1 at50856p2 at50856p3)
theorem at50857p0 : part 50857 0 = true := by decide +kernel
theorem at50857p1 : part 50857 1 = true := by decide +kernel
theorem at50857p2 : part 50857 2 = true := by decide +kernel
theorem at50857p3 : part 50857 3 = true := by decide +kernel
theorem tested50857 : Done 50857 50858 := one (join at50857p0 at50857p1 at50857p2 at50857p3)
theorem at50858 : batch kept 50858 2 = true := by decide +kernel
theorem tested50858 : Done 50858 50860 := lane at50858
theorem at50860 : job kept 50860 = true := by decide +kernel
theorem tested50860 : Done 50860 50861 := one at50860
theorem at50861 : batch kept 50861 2 = true := by decide +kernel
theorem tested50861 : Done 50861 50863 := lane at50861
theorem at50863 : job kept 50863 = true := by decide +kernel
theorem tested50863 : Done 50863 50864 := one at50863
theorem at50864 : job kept 50864 = true := by decide +kernel
theorem tested50864 : Done 50864 50865 := one at50864
theorem at50865 : job kept 50865 = true := by decide +kernel
theorem tested50865 : Done 50865 50866 := one at50865
theorem at50866 : job kept 50866 = true := by decide +kernel
theorem tested50866 : Done 50866 50867 := one at50866
theorem at50867 : job kept 50867 = true := by decide +kernel
theorem tested50867 : Done 50867 50868 := one at50867
theorem at50868 : job kept 50868 = true := by decide +kernel
theorem tested50868 : Done 50868 50869 := one at50868
theorem at50869 : job kept 50869 = true := by decide +kernel
theorem tested50869 : Done 50869 50870 := one at50869
theorem at50870 : job kept 50870 = true := by decide +kernel
theorem tested50870 : Done 50870 50871 := one at50870
theorem at50871 : job kept 50871 = true := by decide +kernel
theorem tested50871 : Done 50871 50872 := one at50871
theorem at50872 : job kept 50872 = true := by decide +kernel
theorem tested50872 : Done 50872 50873 := one at50872
theorem at50873 : job kept 50873 = true := by decide +kernel
theorem tested50873 : Done 50873 50874 := one at50873
theorem at50874 : job kept 50874 = true := by decide +kernel
theorem tested50874 : Done 50874 50875 := one at50874
theorem at50875 : job kept 50875 = true := by decide +kernel
theorem tested50875 : Done 50875 50876 := one at50875
theorem at50876 : batch kept 50876 2 = true := by decide +kernel
theorem tested50876 : Done 50876 50878 := lane at50876
theorem at50878 : job kept 50878 = true := by decide +kernel
theorem tested50878 : Done 50878 50879 := one at50878
theorem at50879 : job kept 50879 = true := by decide +kernel
theorem tested50879 : Done 50879 50880 := one at50879
theorem at50880 : job kept 50880 = true := by decide +kernel
theorem tested50880 : Done 50880 50881 := one at50880
theorem at50881p0 : part 50881 0 = true := by decide +kernel
theorem at50881p1 : part 50881 1 = true := by decide +kernel
theorem at50881p2 : part 50881 2 = true := by decide +kernel
theorem at50881p3 : part 50881 3 = true := by decide +kernel
theorem tested50881 : Done 50881 50882 := one (join at50881p0 at50881p1 at50881p2 at50881p3)
theorem at50882 : batch kept 50882 2 = true := by decide +kernel
theorem tested50882 : Done 50882 50884 := lane at50882
theorem at50884p0 : part 50884 0 = true := by decide +kernel
theorem at50884p1 : part 50884 1 = true := by decide +kernel
theorem at50884p2 : part 50884 2 = true := by decide +kernel
theorem at50884p3 : part 50884 3 = true := by decide +kernel
theorem tested50884 : Done 50884 50885 := one (join at50884p0 at50884p1 at50884p2 at50884p3)
theorem at50885 : job kept 50885 = true := by decide +kernel
theorem tested50885 : Done 50885 50886 := one at50885
theorem at50886 : job kept 50886 = true := by decide +kernel
theorem tested50886 : Done 50886 50887 := one at50886
theorem at50887 : batch kept 50887 2 = true := by decide +kernel
theorem tested50887 : Done 50887 50889 := lane at50887
theorem at50889p0 : part 50889 0 = true := by decide +kernel
theorem at50889p1 : part 50889 1 = true := by decide +kernel
theorem at50889p2 : part 50889 2 = true := by decide +kernel
theorem at50889p3 : part 50889 3 = true := by decide +kernel
theorem tested50889 : Done 50889 50890 := one (join at50889p0 at50889p1 at50889p2 at50889p3)
theorem at50890 : job kept 50890 = true := by decide +kernel
theorem tested50890 : Done 50890 50891 := one at50890
theorem at50891 : job kept 50891 = true := by decide +kernel
theorem tested50891 : Done 50891 50892 := one at50891
theorem at50892 : job kept 50892 = true := by decide +kernel
theorem tested50892 : Done 50892 50893 := one at50892
theorem at50893 : batch kept 50893 2 = true := by decide +kernel
theorem tested50893 : Done 50893 50895 := lane at50893
theorem at50895 : job kept 50895 = true := by decide +kernel
theorem tested50895 : Done 50895 50896 := one at50895
theorem at50896p0 : part 50896 0 = true := by decide +kernel
theorem at50896p1 : part 50896 1 = true := by decide +kernel
theorem at50896p2 : part 50896 2 = true := by decide +kernel
theorem at50896p3 : part 50896 3 = true := by decide +kernel
theorem tested50896 : Done 50896 50897 := one (join at50896p0 at50896p1 at50896p2 at50896p3)
theorem at50897 : job kept 50897 = true := by decide +kernel
theorem tested50897 : Done 50897 50898 := one at50897
theorem at50898 : job kept 50898 = true := by decide +kernel
theorem tested50898 : Done 50898 50899 := one at50898
theorem at50899 : job kept 50899 = true := by decide +kernel
theorem tested50899 : Done 50899 50900 := one at50899
theorem at50900 : job kept 50900 = true := by decide +kernel
theorem tested50900 : Done 50900 50901 := one at50900

theorem page50677 : Done 50677 50901 :=
  (pair (pair (pair (pair (pair (pair (pair tested50677 (pair tested50679 tested50680)) (pair tested50681 (pair tested50682 tested50683))) (pair (pair tested50685 (pair tested50686 tested50687)) (pair tested50688 (pair tested50689 tested50690)))) (pair (pair (pair tested50692 (pair tested50693 tested50694)) (pair tested50695 (pair tested50696 tested50697))) (pair (pair tested50698 (pair tested50699 tested50700)) (pair tested50701 (pair tested50702 tested50704))))) (pair (pair (pair (pair tested50705 (pair tested50706 tested50707)) (pair tested50708 (pair tested50709 tested50710))) (pair (pair tested50711 (pair tested50712 tested50713)) (pair tested50714 (pair tested50716 tested50717)))) (pair (pair (pair tested50719 (pair tested50720 tested50721)) (pair tested50722 (pair tested50723 tested50724))) (pair (pair tested50725 (pair tested50726 tested50728)) (pair tested50729 (pair tested50730 tested50731)))))) (pair (pair (pair (pair (pair tested50732 (pair tested50734 tested50735)) (pair tested50736 (pair tested50737 tested50738))) (pair (pair tested50740 (pair tested50741 tested50743)) (pair tested50744 (pair tested50745 tested50746)))) (pair (pair (pair tested50747 (pair tested50748 tested50749)) (pair tested50750 (pair tested50751 tested50752))) (pair (pair tested50753 (pair tested50754 tested50755)) (pair tested50756 (pair tested50757 tested50758))))) (pair (pair (pair (pair tested50759 (pair tested50760 tested50761)) (pair tested50762 (pair tested50764 tested50765))) (pair (pair tested50766 (pair tested50767 tested50769)) (pair tested50770 (pair tested50771 tested50772)))) (pair (pair (pair tested50773 (pair tested50774 tested50776)) (pair tested50777 (pair tested50778 tested50779))) (pair (pair tested50780 (pair tested50781 tested50782)) (pair (pair tested50783 tested50784) (pair tested50785 tested50786))))))) (pair (pair (pair (pair (pair (pair tested50788 (pair tested50789 tested50791)) (pair tested50792 (pair tested50793 tested50794))) (pair (pair tested50795 (pair tested50796 tested50797)) (pair tested50799 (pair tested50800 tested50801)))) (pair (pair (pair tested50802 (pair tested50803 tested50804)) (pair tested50805 (pair tested50806 tested50807))) (pair (pair tested50808 (pair tested50809 tested50810)) (pair tested50812 (pair tested50813 tested50814))))) (pair (pair (pair (pair tested50815 (pair tested50816 tested50817)) (pair tested50818 (pair tested50819 tested50820))) (pair (pair tested50821 (pair tested50822 tested50824)) (pair tested50825 (pair tested50826 tested50827)))) (pair (pair (pair tested50829 (pair tested50830 tested50831)) (pair tested50833 (pair tested50834 tested50836))) (pair (pair tested50837 (pair tested50839 tested50840)) (pair tested50841 (pair tested50842 tested50843)))))) (pair (pair (pair (pair (pair tested50844 (pair tested50845 tested50846)) (pair tested50848 (pair tested50849 tested50850))) (pair (pair tested50851 (pair tested50852 tested50854)) (pair tested50855 (pair tested50856 tested50857)))) (pair (pair (pair tested50858 (pair tested50860 tested50861)) (pair tested50863 (pair tested50864 tested50865))) (pair (pair tested50866 (pair tested50867 tested50868)) (pair tested50869 (pair tested50870 tested50871))))) (pair (pair (pair (pair tested50872 (pair tested50873 tested50874)) (pair tested50875 (pair tested50876 tested50878))) (pair (pair tested50879 (pair tested50880 tested50881)) (pair tested50882 (pair tested50884 tested50885)))) (pair (pair (pair tested50886 (pair tested50887 tested50889)) (pair tested50890 (pair tested50891 tested50892))) (pair (pair tested50893 (pair tested50895 tested50896)) (pair (pair tested50897 tested50898) (pair tested50899 tested50900))))))))

end A366724.Junco
#print axioms A366724.Junco.page50677
