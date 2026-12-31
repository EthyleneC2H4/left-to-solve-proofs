import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at25657p0 : part 25657 0 = true := by decide +kernel
theorem at25657p1 : part 25657 1 = true := by decide +kernel
theorem at25657p2 : part 25657 2 = true := by decide +kernel
theorem at25657p3 : part 25657 3 = true := by decide +kernel
theorem tested25657 : Done 25657 25658 := one (join at25657p0 at25657p1 at25657p2 at25657p3)
theorem at25658 : batch kept 25658 2 = true := by decide +kernel
theorem tested25658 : Done 25658 25660 := lane at25658
theorem at25660p0 : part 25660 0 = true := by decide +kernel
theorem at25660p1 : part 25660 1 = true := by decide +kernel
theorem at25660p2 : part 25660 2 = true := by decide +kernel
theorem at25660p3 : part 25660 3 = true := by decide +kernel
theorem tested25660 : Done 25660 25661 := one (join at25660p0 at25660p1 at25660p2 at25660p3)
theorem at25661 : batch kept 25661 2 = true := by decide +kernel
theorem tested25661 : Done 25661 25663 := lane at25661
theorem at25663 : job kept 25663 = true := by decide +kernel
theorem tested25663 : Done 25663 25664 := one at25663
theorem at25664 : job kept 25664 = true := by decide +kernel
theorem tested25664 : Done 25664 25665 := one at25664
theorem at25665p0 : part 25665 0 = true := by decide +kernel
theorem at25665p1 : part 25665 1 = true := by decide +kernel
theorem at25665p2 : part 25665 2 = true := by decide +kernel
theorem at25665p3 : part 25665 3 = true := by decide +kernel
theorem tested25665 : Done 25665 25666 := one (join at25665p0 at25665p1 at25665p2 at25665p3)
theorem at25666p0 : part 25666 0 = true := by decide +kernel
theorem at25666p1 : part 25666 1 = true := by decide +kernel
theorem at25666p2 : part 25666 2 = true := by decide +kernel
theorem at25666p3 : part 25666 3 = true := by decide +kernel
theorem tested25666 : Done 25666 25667 := one (join at25666p0 at25666p1 at25666p2 at25666p3)
theorem at25667 : job kept 25667 = true := by decide +kernel
theorem tested25667 : Done 25667 25668 := one at25667
theorem at25668 : job kept 25668 = true := by decide +kernel
theorem tested25668 : Done 25668 25669 := one at25668
theorem at25669 : job kept 25669 = true := by decide +kernel
theorem tested25669 : Done 25669 25670 := one at25669
theorem at25670 : job kept 25670 = true := by decide +kernel
theorem tested25670 : Done 25670 25671 := one at25670
theorem at25671 : job kept 25671 = true := by decide +kernel
theorem tested25671 : Done 25671 25672 := one at25671
theorem at25672 : job kept 25672 = true := by decide +kernel
theorem tested25672 : Done 25672 25673 := one at25672
theorem at25673 : job kept 25673 = true := by decide +kernel
theorem tested25673 : Done 25673 25674 := one at25673
theorem at25674 : job kept 25674 = true := by decide +kernel
theorem tested25674 : Done 25674 25675 := one at25674
theorem at25675 : job kept 25675 = true := by decide +kernel
theorem tested25675 : Done 25675 25676 := one at25675
theorem at25676 : job kept 25676 = true := by decide +kernel
theorem tested25676 : Done 25676 25677 := one at25676
theorem at25677 : job kept 25677 = true := by decide +kernel
theorem tested25677 : Done 25677 25678 := one at25677
theorem at25678 : job kept 25678 = true := by decide +kernel
theorem tested25678 : Done 25678 25679 := one at25678
theorem at25679 : job kept 25679 = true := by decide +kernel
theorem tested25679 : Done 25679 25680 := one at25679
theorem at25680 : job kept 25680 = true := by decide +kernel
theorem tested25680 : Done 25680 25681 := one at25680
theorem at25681p0 : part 25681 0 = true := by decide +kernel
theorem at25681p1 : part 25681 1 = true := by decide +kernel
theorem at25681p2 : part 25681 2 = true := by decide +kernel
theorem at25681p3 : part 25681 3 = true := by decide +kernel
theorem tested25681 : Done 25681 25682 := one (join at25681p0 at25681p1 at25681p2 at25681p3)
theorem at25682 : batch kept 25682 2 = true := by decide +kernel
theorem tested25682 : Done 25682 25684 := lane at25682
theorem at25684p0 : part 25684 0 = true := by decide +kernel
theorem at25684p1 : part 25684 1 = true := by decide +kernel
theorem at25684p2 : part 25684 2 = true := by decide +kernel
theorem at25684p3 : part 25684 3 = true := by decide +kernel
theorem tested25684 : Done 25684 25685 := one (join at25684p0 at25684p1 at25684p2 at25684p3)
theorem at25685 : job kept 25685 = true := by decide +kernel
theorem tested25685 : Done 25685 25686 := one at25685
theorem at25686 : job kept 25686 = true := by decide +kernel
theorem tested25686 : Done 25686 25687 := one at25686
theorem at25687 : batch kept 25687 2 = true := by decide +kernel
theorem tested25687 : Done 25687 25689 := lane at25687
theorem at25689p0 : part 25689 0 = true := by decide +kernel
theorem at25689p1 : part 25689 1 = true := by decide +kernel
theorem at25689p2 : part 25689 2 = true := by decide +kernel
theorem at25689p3 : part 25689 3 = true := by decide +kernel
theorem tested25689 : Done 25689 25690 := one (join at25689p0 at25689p1 at25689p2 at25689p3)
theorem at25690 : job kept 25690 = true := by decide +kernel
theorem tested25690 : Done 25690 25691 := one at25690
theorem at25691 : job kept 25691 = true := by decide +kernel
theorem tested25691 : Done 25691 25692 := one at25691
theorem at25692 : job kept 25692 = true := by decide +kernel
theorem tested25692 : Done 25692 25693 := one at25692
theorem at25693 : batch kept 25693 2 = true := by decide +kernel
theorem tested25693 : Done 25693 25695 := lane at25693
theorem at25695 : job kept 25695 = true := by decide +kernel
theorem tested25695 : Done 25695 25696 := one at25695
theorem at25696p0 : part 25696 0 = true := by decide +kernel
theorem at25696p1 : part 25696 1 = true := by decide +kernel
theorem at25696p2 : part 25696 2 = true := by decide +kernel
theorem at25696p3 : part 25696 3 = true := by decide +kernel
theorem tested25696 : Done 25696 25697 := one (join at25696p0 at25696p1 at25696p2 at25696p3)
theorem at25697 : job kept 25697 = true := by decide +kernel
theorem tested25697 : Done 25697 25698 := one at25697
theorem at25698 : job kept 25698 = true := by decide +kernel
theorem tested25698 : Done 25698 25699 := one at25698
theorem at25699 : job kept 25699 = true := by decide +kernel
theorem tested25699 : Done 25699 25700 := one at25699
theorem at25700 : job kept 25700 = true := by decide +kernel
theorem tested25700 : Done 25700 25701 := one at25700
theorem at25701 : job kept 25701 = true := by decide +kernel
theorem tested25701 : Done 25701 25702 := one at25701
theorem at25702 : job kept 25702 = true := by decide +kernel
theorem tested25702 : Done 25702 25703 := one at25702
theorem at25703 : job kept 25703 = true := by decide +kernel
theorem tested25703 : Done 25703 25704 := one at25703
theorem at25704 : job kept 25704 = true := by decide +kernel
theorem tested25704 : Done 25704 25705 := one at25704
theorem at25705p0 : part 25705 0 = true := by decide +kernel
theorem at25705p1 : part 25705 1 = true := by decide +kernel
theorem at25705p2 : part 25705 2 = true := by decide +kernel
theorem at25705p3 : part 25705 3 = true := by decide +kernel
theorem tested25705 : Done 25705 25706 := one (join at25705p0 at25705p1 at25705p2 at25705p3)
theorem at25706 : batch kept 25706 2 = true := by decide +kernel
theorem tested25706 : Done 25706 25708 := lane at25706
theorem at25708 : job kept 25708 = true := by decide +kernel
theorem tested25708 : Done 25708 25709 := one at25708
theorem at25709 : job kept 25709 = true := by decide +kernel
theorem tested25709 : Done 25709 25710 := one at25709
theorem at25710 : job kept 25710 = true := by decide +kernel
theorem tested25710 : Done 25710 25711 := one at25710
theorem at25711 : job kept 25711 = true := by decide +kernel
theorem tested25711 : Done 25711 25712 := one at25711
theorem at25712 : job kept 25712 = true := by decide +kernel
theorem tested25712 : Done 25712 25713 := one at25712
theorem at25713p0 : part 25713 0 = true := by decide +kernel
theorem at25713p1 : part 25713 1 = true := by decide +kernel
theorem at25713p2 : part 25713 2 = true := by decide +kernel
theorem at25713p3 : part 25713 3 = true := by decide +kernel
theorem tested25713 : Done 25713 25714 := one (join at25713p0 at25713p1 at25713p2 at25713p3)
theorem at25714p0 : part 25714 0 = true := by decide +kernel
theorem at25714p1 : part 25714 1 = true := by decide +kernel
theorem at25714p2 : part 25714 2 = true := by decide +kernel
theorem at25714p3 : part 25714 3 = true := by decide +kernel
theorem tested25714 : Done 25714 25715 := one (join at25714p0 at25714p1 at25714p2 at25714p3)
theorem at25715 : job kept 25715 = true := by decide +kernel
theorem tested25715 : Done 25715 25716 := one at25715
theorem at25716p0 : part 25716 0 = true := by decide +kernel
theorem at25716p1 : part 25716 1 = true := by decide +kernel
theorem at25716p2 : part 25716 2 = true := by decide +kernel
theorem at25716p3 : part 25716 3 = true := by decide +kernel
theorem tested25716 : Done 25716 25717 := one (join at25716p0 at25716p1 at25716p2 at25716p3)
theorem at25717 : job kept 25717 = true := by decide +kernel
theorem tested25717 : Done 25717 25718 := one at25717
theorem at25718 : job kept 25718 = true := by decide +kernel
theorem tested25718 : Done 25718 25719 := one at25718
theorem at25719 : job kept 25719 = true := by decide +kernel
theorem tested25719 : Done 25719 25720 := one at25719
theorem at25720p0 : part 25720 0 = true := by decide +kernel
theorem at25720p1 : part 25720 1 = true := by decide +kernel
theorem at25720p2 : part 25720 2 = true := by decide +kernel
theorem at25720p3 : part 25720 3 = true := by decide +kernel
theorem tested25720 : Done 25720 25721 := one (join at25720p0 at25720p1 at25720p2 at25720p3)
theorem at25721 : job kept 25721 = true := by decide +kernel
theorem tested25721 : Done 25721 25722 := one at25721
theorem at25722 : job kept 25722 = true := by decide +kernel
theorem tested25722 : Done 25722 25723 := one at25722
theorem at25723 : job kept 25723 = true := by decide +kernel
theorem tested25723 : Done 25723 25724 := one at25723
theorem at25724 : job kept 25724 = true := by decide +kernel
theorem tested25724 : Done 25724 25725 := one at25724
theorem at25725 : job kept 25725 = true := by decide +kernel
theorem tested25725 : Done 25725 25726 := one at25725
theorem at25726p0 : part 25726 0 = true := by decide +kernel
theorem at25726p1 : part 25726 1 = true := by decide +kernel
theorem at25726p2 : part 25726 2 = true := by decide +kernel
theorem at25726p3 : part 25726 3 = true := by decide +kernel
theorem tested25726 : Done 25726 25727 := one (join at25726p0 at25726p1 at25726p2 at25726p3)
theorem at25727 : job kept 25727 = true := by decide +kernel
theorem tested25727 : Done 25727 25728 := one at25727
theorem at25728 : job kept 25728 = true := by decide +kernel
theorem tested25728 : Done 25728 25729 := one at25728
theorem at25729p0 : part 25729 0 = true := by decide +kernel
theorem at25729p1 : part 25729 1 = true := by decide +kernel
theorem at25729p2 : part 25729 2 = true := by decide +kernel
theorem at25729p3 : part 25729 3 = true := by decide +kernel
theorem tested25729 : Done 25729 25730 := one (join at25729p0 at25729p1 at25729p2 at25729p3)
theorem at25730 : job kept 25730 = true := by decide +kernel
theorem tested25730 : Done 25730 25731 := one at25730
theorem at25731 : job kept 25731 = true := by decide +kernel
theorem tested25731 : Done 25731 25732 := one at25731
theorem at25732p0 : part 25732 0 = true := by decide +kernel
theorem at25732p1 : part 25732 1 = true := by decide +kernel
theorem at25732p2 : part 25732 2 = true := by decide +kernel
theorem at25732p3 : part 25732 3 = true := by decide +kernel
theorem tested25732 : Done 25732 25733 := one (join at25732p0 at25732p1 at25732p2 at25732p3)
theorem at25733 : job kept 25733 = true := by decide +kernel
theorem tested25733 : Done 25733 25734 := one at25733
theorem at25734 : job kept 25734 = true := by decide +kernel
theorem tested25734 : Done 25734 25735 := one at25734
theorem at25735 : job kept 25735 = true := by decide +kernel
theorem tested25735 : Done 25735 25736 := one at25735
theorem at25736 : job kept 25736 = true := by decide +kernel
theorem tested25736 : Done 25736 25737 := one at25736
theorem at25737 : job kept 25737 = true := by decide +kernel
theorem tested25737 : Done 25737 25738 := one at25737
theorem at25738 : job kept 25738 = true := by decide +kernel
theorem tested25738 : Done 25738 25739 := one at25738
theorem at25739 : job kept 25739 = true := by decide +kernel
theorem tested25739 : Done 25739 25740 := one at25739
theorem at25740p0 : part 25740 0 = true := by decide +kernel
theorem at25740p1 : part 25740 1 = true := by decide +kernel
theorem at25740p2 : part 25740 2 = true := by decide +kernel
theorem at25740p3 : part 25740 3 = true := by decide +kernel
theorem tested25740 : Done 25740 25741 := one (join at25740p0 at25740p1 at25740p2 at25740p3)
theorem at25741 : job kept 25741 = true := by decide +kernel
theorem tested25741 : Done 25741 25742 := one at25741
theorem at25742 : batch kept 25742 2 = true := by decide +kernel
theorem tested25742 : Done 25742 25744 := lane at25742
theorem at25744p0 : part 25744 0 = true := by decide +kernel
theorem at25744p1 : part 25744 1 = true := by decide +kernel
theorem at25744p2 : part 25744 2 = true := by decide +kernel
theorem at25744p3 : part 25744 3 = true := by decide +kernel
theorem tested25744 : Done 25744 25745 := one (join at25744p0 at25744p1 at25744p2 at25744p3)
theorem at25745 : job kept 25745 = true := by decide +kernel
theorem tested25745 : Done 25745 25746 := one at25745
theorem at25746 : job kept 25746 = true := by decide +kernel
theorem tested25746 : Done 25746 25747 := one at25746
theorem at25747 : job kept 25747 = true := by decide +kernel
theorem tested25747 : Done 25747 25748 := one at25747
theorem at25748 : job kept 25748 = true := by decide +kernel
theorem tested25748 : Done 25748 25749 := one at25748
theorem at25749 : job kept 25749 = true := by decide +kernel
theorem tested25749 : Done 25749 25750 := one at25749
theorem at25750 : job kept 25750 = true := by decide +kernel
theorem tested25750 : Done 25750 25751 := one at25750
theorem at25751 : job kept 25751 = true := by decide +kernel
theorem tested25751 : Done 25751 25752 := one at25751
theorem at25752 : job kept 25752 = true := by decide +kernel
theorem tested25752 : Done 25752 25753 := one at25752
theorem at25753p0 : part 25753 0 = true := by decide +kernel
theorem at25753p1 : part 25753 1 = true := by decide +kernel
theorem at25753p2 : part 25753 2 = true := by decide +kernel
theorem at25753p3 : part 25753 3 = true := by decide +kernel
theorem tested25753 : Done 25753 25754 := one (join at25753p0 at25753p1 at25753p2 at25753p3)
theorem at25754 : job kept 25754 = true := by decide +kernel
theorem tested25754 : Done 25754 25755 := one at25754
theorem at25755 : job kept 25755 = true := by decide +kernel
theorem tested25755 : Done 25755 25756 := one at25755
theorem at25756p0 : part 25756 0 = true := by decide +kernel
theorem at25756p1 : part 25756 1 = true := by decide +kernel
theorem at25756p2 : part 25756 2 = true := by decide +kernel
theorem at25756p3 : part 25756 3 = true := by decide +kernel
theorem tested25756 : Done 25756 25757 := one (join at25756p0 at25756p1 at25756p2 at25756p3)
theorem at25757 : batch kept 25757 2 = true := by decide +kernel
theorem tested25757 : Done 25757 25759 := lane at25757
theorem at25759 : job kept 25759 = true := by decide +kernel
theorem tested25759 : Done 25759 25760 := one at25759
theorem at25760 : job kept 25760 = true := by decide +kernel
theorem tested25760 : Done 25760 25761 := one at25760
theorem at25761p0 : part 25761 0 = true := by decide +kernel
theorem at25761p1 : part 25761 1 = true := by decide +kernel
theorem at25761p2 : part 25761 2 = true := by decide +kernel
theorem at25761p3 : part 25761 3 = true := by decide +kernel
theorem tested25761 : Done 25761 25762 := one (join at25761p0 at25761p1 at25761p2 at25761p3)
theorem at25762 : job kept 25762 = true := by decide +kernel
theorem tested25762 : Done 25762 25763 := one at25762
theorem at25763 : job kept 25763 = true := by decide +kernel
theorem tested25763 : Done 25763 25764 := one at25763
theorem at25764p0 : part 25764 0 = true := by decide +kernel
theorem at25764p1 : part 25764 1 = true := by decide +kernel
theorem at25764p2 : part 25764 2 = true := by decide +kernel
theorem at25764p3 : part 25764 3 = true := by decide +kernel
theorem tested25764 : Done 25764 25765 := one (join at25764p0 at25764p1 at25764p2 at25764p3)
theorem at25765 : job kept 25765 = true := by decide +kernel
theorem tested25765 : Done 25765 25766 := one at25765
theorem at25766 : batch kept 25766 2 = true := by decide +kernel
theorem tested25766 : Done 25766 25768 := lane at25766
theorem at25768p0 : part 25768 0 = true := by decide +kernel
theorem at25768p1 : part 25768 1 = true := by decide +kernel
theorem at25768p2 : part 25768 2 = true := by decide +kernel
theorem at25768p3 : part 25768 3 = true := by decide +kernel
theorem tested25768 : Done 25768 25769 := one (join at25768p0 at25768p1 at25768p2 at25768p3)
theorem at25769 : job kept 25769 = true := by decide +kernel
theorem tested25769 : Done 25769 25770 := one at25769
theorem at25770 : job kept 25770 = true := by decide +kernel
theorem tested25770 : Done 25770 25771 := one at25770
theorem at25771 : job kept 25771 = true := by decide +kernel
theorem tested25771 : Done 25771 25772 := one at25771
theorem at25772 : batch kept 25772 2 = true := by decide +kernel
theorem tested25772 : Done 25772 25774 := lane at25772
theorem at25774p0 : part 25774 0 = true := by decide +kernel
theorem at25774p1 : part 25774 1 = true := by decide +kernel
theorem at25774p2 : part 25774 2 = true := by decide +kernel
theorem at25774p3 : part 25774 3 = true := by decide +kernel
theorem tested25774 : Done 25774 25775 := one (join at25774p0 at25774p1 at25774p2 at25774p3)
theorem at25775 : job kept 25775 = true := by decide +kernel
theorem tested25775 : Done 25775 25776 := one at25775
theorem at25776p0 : part 25776 0 = true := by decide +kernel
theorem at25776p1 : part 25776 1 = true := by decide +kernel
theorem at25776p2 : part 25776 2 = true := by decide +kernel
theorem at25776p3 : part 25776 3 = true := by decide +kernel
theorem tested25776 : Done 25776 25777 := one (join at25776p0 at25776p1 at25776p2 at25776p3)
theorem at25777p0 : part 25777 0 = true := by decide +kernel
theorem at25777p1 : part 25777 1 = true := by decide +kernel
theorem at25777p2 : part 25777 2 = true := by decide +kernel
theorem at25777p3 : part 25777 3 = true := by decide +kernel
theorem tested25777 : Done 25777 25778 := one (join at25777p0 at25777p1 at25777p2 at25777p3)
theorem at25778 : batch kept 25778 2 = true := by decide +kernel
theorem tested25778 : Done 25778 25780 := lane at25778
theorem at25780p0 : part 25780 0 = true := by decide +kernel
theorem at25780p1 : part 25780 1 = true := by decide +kernel
theorem at25780p2 : part 25780 2 = true := by decide +kernel
theorem at25780p3 : part 25780 3 = true := by decide +kernel
theorem tested25780 : Done 25780 25781 := one (join at25780p0 at25780p1 at25780p2 at25780p3)
theorem at25781 : job kept 25781 = true := by decide +kernel
theorem tested25781 : Done 25781 25782 := one at25781
theorem at25782 : job kept 25782 = true := by decide +kernel
theorem tested25782 : Done 25782 25783 := one at25782
theorem at25783 : job kept 25783 = true := by decide +kernel
theorem tested25783 : Done 25783 25784 := one at25783
theorem at25784 : job kept 25784 = true := by decide +kernel
theorem tested25784 : Done 25784 25785 := one at25784
theorem at25785 : job kept 25785 = true := by decide +kernel
theorem tested25785 : Done 25785 25786 := one at25785
theorem at25786p0 : part 25786 0 = true := by decide +kernel
theorem at25786p1 : part 25786 1 = true := by decide +kernel
theorem at25786p2 : part 25786 2 = true := by decide +kernel
theorem at25786p3 : part 25786 3 = true := by decide +kernel
theorem tested25786 : Done 25786 25787 := one (join at25786p0 at25786p1 at25786p2 at25786p3)
theorem at25787 : job kept 25787 = true := by decide +kernel
theorem tested25787 : Done 25787 25788 := one at25787
theorem at25788 : job kept 25788 = true := by decide +kernel
theorem tested25788 : Done 25788 25789 := one at25788
theorem at25789 : job kept 25789 = true := by decide +kernel
theorem tested25789 : Done 25789 25790 := one at25789
theorem at25790 : job kept 25790 = true := by decide +kernel
theorem tested25790 : Done 25790 25791 := one at25790
theorem at25791 : job kept 25791 = true := by decide +kernel
theorem tested25791 : Done 25791 25792 := one at25791
theorem at25792 : job kept 25792 = true := by decide +kernel
theorem tested25792 : Done 25792 25793 := one at25792
theorem at25793 : job kept 25793 = true := by decide +kernel
theorem tested25793 : Done 25793 25794 := one at25793
theorem at25794 : job kept 25794 = true := by decide +kernel
theorem tested25794 : Done 25794 25795 := one at25794
theorem at25795 : job kept 25795 = true := by decide +kernel
theorem tested25795 : Done 25795 25796 := one at25795
theorem at25796 : job kept 25796 = true := by decide +kernel
theorem tested25796 : Done 25796 25797 := one at25796
theorem at25797 : job kept 25797 = true := by decide +kernel
theorem tested25797 : Done 25797 25798 := one at25797
theorem at25798 : job kept 25798 = true := by decide +kernel
theorem tested25798 : Done 25798 25799 := one at25798
theorem at25799 : job kept 25799 = true := by decide +kernel
theorem tested25799 : Done 25799 25800 := one at25799
theorem at25800 : job kept 25800 = true := by decide +kernel
theorem tested25800 : Done 25800 25801 := one at25800
theorem at25801p0 : part 25801 0 = true := by decide +kernel
theorem at25801p1 : part 25801 1 = true := by decide +kernel
theorem at25801p2 : part 25801 2 = true := by decide +kernel
theorem at25801p3 : part 25801 3 = true := by decide +kernel
theorem tested25801 : Done 25801 25802 := one (join at25801p0 at25801p1 at25801p2 at25801p3)
theorem at25802 : batch kept 25802 2 = true := by decide +kernel
theorem tested25802 : Done 25802 25804 := lane at25802
theorem at25804p0 : part 25804 0 = true := by decide +kernel
theorem at25804p1 : part 25804 1 = true := by decide +kernel
theorem at25804p2 : part 25804 2 = true := by decide +kernel
theorem at25804p3 : part 25804 3 = true := by decide +kernel
theorem tested25804 : Done 25804 25805 := one (join at25804p0 at25804p1 at25804p2 at25804p3)
theorem at25805 : job kept 25805 = true := by decide +kernel
theorem tested25805 : Done 25805 25806 := one at25805
theorem at25806 : job kept 25806 = true := by decide +kernel
theorem tested25806 : Done 25806 25807 := one at25806
theorem at25807 : job kept 25807 = true := by decide +kernel
theorem tested25807 : Done 25807 25808 := one at25807
theorem at25808 : job kept 25808 = true := by decide +kernel
theorem tested25808 : Done 25808 25809 := one at25808
theorem at25809p0 : part 25809 0 = true := by decide +kernel
theorem at25809p1 : part 25809 1 = true := by decide +kernel
theorem at25809p2 : part 25809 2 = true := by decide +kernel
theorem at25809p3 : part 25809 3 = true := by decide +kernel
theorem tested25809 : Done 25809 25810 := one (join at25809p0 at25809p1 at25809p2 at25809p3)
theorem at25810p0 : part 25810 0 = true := by decide +kernel
theorem at25810p1 : part 25810 1 = true := by decide +kernel
theorem at25810p2 : part 25810 2 = true := by decide +kernel
theorem at25810p3 : part 25810 3 = true := by decide +kernel
theorem tested25810 : Done 25810 25811 := one (join at25810p0 at25810p1 at25810p2 at25810p3)
theorem at25811 : job kept 25811 = true := by decide +kernel
theorem tested25811 : Done 25811 25812 := one at25811
theorem at25812 : job kept 25812 = true := by decide +kernel
theorem tested25812 : Done 25812 25813 := one at25812
theorem at25813 : batch kept 25813 2 = true := by decide +kernel
theorem tested25813 : Done 25813 25815 := lane at25813
theorem at25815 : job kept 25815 = true := by decide +kernel
theorem tested25815 : Done 25815 25816 := one at25815
theorem at25816p0 : part 25816 0 = true := by decide +kernel
theorem at25816p1 : part 25816 1 = true := by decide +kernel
theorem at25816p2 : part 25816 2 = true := by decide +kernel
theorem at25816p3 : part 25816 3 = true := by decide +kernel
theorem tested25816 : Done 25816 25817 := one (join at25816p0 at25816p1 at25816p2 at25816p3)
theorem at25817 : job kept 25817 = true := by decide +kernel
theorem tested25817 : Done 25817 25818 := one at25817
theorem at25818 : job kept 25818 = true := by decide +kernel
theorem tested25818 : Done 25818 25819 := one at25818
theorem at25819 : job kept 25819 = true := by decide +kernel
theorem tested25819 : Done 25819 25820 := one at25819
theorem at25820 : job kept 25820 = true := by decide +kernel
theorem tested25820 : Done 25820 25821 := one at25820
theorem at25821 : job kept 25821 = true := by decide +kernel
theorem tested25821 : Done 25821 25822 := one at25821
theorem at25822 : job kept 25822 = true := by decide +kernel
theorem tested25822 : Done 25822 25823 := one at25822
theorem at25823 : job kept 25823 = true := by decide +kernel
theorem tested25823 : Done 25823 25824 := one at25823
theorem at25824p0 : part 25824 0 = true := by decide +kernel
theorem at25824p1 : part 25824 1 = true := by decide +kernel
theorem at25824p2 : part 25824 2 = true := by decide +kernel
theorem at25824p3 : part 25824 3 = true := by decide +kernel
theorem tested25824 : Done 25824 25825 := one (join at25824p0 at25824p1 at25824p2 at25824p3)
theorem at25825p0 : part 25825 0 = true := by decide +kernel
theorem at25825p1 : part 25825 1 = true := by decide +kernel
theorem at25825p2 : part 25825 2 = true := by decide +kernel
theorem at25825p3 : part 25825 3 = true := by decide +kernel
theorem tested25825 : Done 25825 25826 := one (join at25825p0 at25825p1 at25825p2 at25825p3)
theorem at25826 : batch kept 25826 2 = true := by decide +kernel
theorem tested25826 : Done 25826 25828 := lane at25826
theorem at25828p0 : part 25828 0 = true := by decide +kernel
theorem at25828p1 : part 25828 1 = true := by decide +kernel
theorem at25828p2 : part 25828 2 = true := by decide +kernel
theorem at25828p3 : part 25828 3 = true := by decide +kernel
theorem tested25828 : Done 25828 25829 := one (join at25828p0 at25828p1 at25828p2 at25828p3)

theorem page25657 : Done 25657 25829 :=
  (pair (pair (pair (pair (pair (pair (pair tested25657 tested25658) (pair tested25660 tested25661)) (pair (pair tested25663 tested25664) (pair tested25665 (pair tested25666 tested25667)))) (pair (pair (pair tested25668 tested25669) (pair tested25670 (pair tested25671 tested25672))) (pair (pair tested25673 tested25674) (pair tested25675 (pair tested25676 tested25677))))) (pair (pair (pair (pair tested25678 tested25679) (pair tested25680 (pair tested25681 tested25682))) (pair (pair tested25684 tested25685) (pair tested25686 (pair tested25687 tested25689)))) (pair (pair (pair tested25690 tested25691) (pair tested25692 (pair tested25693 tested25695))) (pair (pair tested25696 tested25697) (pair tested25698 (pair tested25699 tested25700)))))) (pair (pair (pair (pair (pair tested25701 tested25702) (pair tested25703 (pair tested25704 tested25705))) (pair (pair tested25706 tested25708) (pair tested25709 (pair tested25710 tested25711)))) (pair (pair (pair tested25712 tested25713) (pair tested25714 (pair tested25715 tested25716))) (pair (pair tested25717 tested25718) (pair tested25719 (pair tested25720 tested25721))))) (pair (pair (pair (pair tested25722 tested25723) (pair tested25724 (pair tested25725 tested25726))) (pair (pair tested25727 tested25728) (pair tested25729 (pair tested25730 tested25731)))) (pair (pair (pair tested25732 tested25733) (pair tested25734 (pair tested25735 tested25736))) (pair (pair tested25737 tested25738) (pair tested25739 (pair tested25740 tested25741))))))) (pair (pair (pair (pair (pair (pair tested25742 tested25744) (pair tested25745 tested25746)) (pair (pair tested25747 tested25748) (pair tested25749 (pair tested25750 tested25751)))) (pair (pair (pair tested25752 tested25753) (pair tested25754 (pair tested25755 tested25756))) (pair (pair tested25757 tested25759) (pair tested25760 (pair tested25761 tested25762))))) (pair (pair (pair (pair tested25763 tested25764) (pair tested25765 (pair tested25766 tested25768))) (pair (pair tested25769 tested25770) (pair tested25771 (pair tested25772 tested25774)))) (pair (pair (pair tested25775 tested25776) (pair tested25777 (pair tested25778 tested25780))) (pair (pair tested25781 tested25782) (pair tested25783 (pair tested25784 tested25785)))))) (pair (pair (pair (pair (pair tested25786 tested25787) (pair tested25788 (pair tested25789 tested25790))) (pair (pair tested25791 tested25792) (pair tested25793 (pair tested25794 tested25795)))) (pair (pair (pair tested25796 tested25797) (pair tested25798 (pair tested25799 tested25800))) (pair (pair tested25801 tested25802) (pair tested25804 (pair tested25805 tested25806))))) (pair (pair (pair (pair tested25807 tested25808) (pair tested25809 (pair tested25810 tested25811))) (pair (pair tested25812 tested25813) (pair tested25815 (pair tested25816 tested25817)))) (pair (pair (pair tested25818 tested25819) (pair tested25820 (pair tested25821 tested25822))) (pair (pair tested25823 tested25824) (pair tested25825 (pair tested25826 tested25828))))))))

end A366724.Junco
#print axioms A366724.Junco.page25657
