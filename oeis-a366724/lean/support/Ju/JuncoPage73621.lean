import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at73621 : job kept 73621 = true := by decide +kernel
theorem tested73621 : Done 73621 73622 := one at73621
theorem at73622 : batch kept 73622 2 = true := by decide +kernel
theorem tested73622 : Done 73622 73624 := lane at73622
theorem at73624 : job kept 73624 = true := by decide +kernel
theorem tested73624 : Done 73624 73625 := one at73624
theorem at73625 : job kept 73625 = true := by decide +kernel
theorem tested73625 : Done 73625 73626 := one at73625
theorem at73626 : job kept 73626 = true := by decide +kernel
theorem tested73626 : Done 73626 73627 := one at73626
theorem at73627 : batch kept 73627 2 = true := by decide +kernel
theorem tested73627 : Done 73627 73629 := lane at73627
theorem at73629 : job kept 73629 = true := by decide +kernel
theorem tested73629 : Done 73629 73630 := one at73629
theorem at73630 : batch kept 73630 2 = true := by decide +kernel
theorem tested73630 : Done 73630 73632 := lane at73630
theorem at73632 : job kept 73632 = true := by decide +kernel
theorem tested73632 : Done 73632 73633 := one at73632
theorem at73633 : job kept 73633 = true := by decide +kernel
theorem tested73633 : Done 73633 73634 := one at73633
theorem at73634 : batch kept 73634 2 = true := by decide +kernel
theorem tested73634 : Done 73634 73636 := lane at73634
theorem at73636p0 : part 73636 0 = true := by decide +kernel
theorem at73636p1 : part 73636 1 = true := by decide +kernel
theorem at73636p2 : part 73636 2 = true := by decide +kernel
theorem at73636p3 : part 73636 3 = true := by decide +kernel
theorem tested73636 : Done 73636 73637 := one (join at73636p0 at73636p1 at73636p2 at73636p3)
theorem at73637 : batch kept 73637 2 = true := by decide +kernel
theorem tested73637 : Done 73637 73639 := lane at73637
theorem at73639 : job kept 73639 = true := by decide +kernel
theorem tested73639 : Done 73639 73640 := one at73639
theorem at73640 : job kept 73640 = true := by decide +kernel
theorem tested73640 : Done 73640 73641 := one at73640
theorem at73641p0 : part 73641 0 = true := by decide +kernel
theorem at73641p1 : part 73641 1 = true := by decide +kernel
theorem at73641p2 : part 73641 2 = true := by decide +kernel
theorem at73641p3 : part 73641 3 = true := by decide +kernel
theorem tested73641 : Done 73641 73642 := one (join at73641p0 at73641p1 at73641p2 at73641p3)
theorem at73642 : job kept 73642 = true := by decide +kernel
theorem tested73642 : Done 73642 73643 := one at73642
theorem at73643 : job kept 73643 = true := by decide +kernel
theorem tested73643 : Done 73643 73644 := one at73643
theorem at73644 : job kept 73644 = true := by decide +kernel
theorem tested73644 : Done 73644 73645 := one at73644
theorem at73645 : batch kept 73645 3 = true := by decide +kernel
theorem tested73645 : Done 73645 73648 := lane at73645
theorem at73648 : job kept 73648 = true := by decide +kernel
theorem tested73648 : Done 73648 73649 := one at73648
theorem at73649 : job kept 73649 = true := by decide +kernel
theorem tested73649 : Done 73649 73650 := one at73649
theorem at73650 : job kept 73650 = true := by decide +kernel
theorem tested73650 : Done 73650 73651 := one at73650
theorem at73651 : batch kept 73651 2 = true := by decide +kernel
theorem tested73651 : Done 73651 73653 := lane at73651
theorem at73653 : job kept 73653 = true := by decide +kernel
theorem tested73653 : Done 73653 73654 := one at73653
theorem at73654 : job kept 73654 = true := by decide +kernel
theorem tested73654 : Done 73654 73655 := one at73654
theorem at73655 : job kept 73655 = true := by decide +kernel
theorem tested73655 : Done 73655 73656 := one at73655
theorem at73656 : job kept 73656 = true := by decide +kernel
theorem tested73656 : Done 73656 73657 := one at73656
theorem at73657 : job kept 73657 = true := by decide +kernel
theorem tested73657 : Done 73657 73658 := one at73657
theorem at73658 : batch kept 73658 2 = true := by decide +kernel
theorem tested73658 : Done 73658 73660 := lane at73658
theorem at73660p0 : part 73660 0 = true := by decide +kernel
theorem at73660p1 : part 73660 1 = true := by decide +kernel
theorem at73660p2 : part 73660 2 = true := by decide +kernel
theorem at73660p3 : part 73660 3 = true := by decide +kernel
theorem tested73660 : Done 73660 73661 := one (join at73660p0 at73660p1 at73660p2 at73660p3)
theorem at73661 : batch kept 73661 2 = true := by decide +kernel
theorem tested73661 : Done 73661 73663 := lane at73661
theorem at73663 : batch kept 73663 2 = true := by decide +kernel
theorem tested73663 : Done 73663 73665 := lane at73663
theorem at73665 : job kept 73665 = true := by decide +kernel
theorem tested73665 : Done 73665 73666 := one at73665
theorem at73666 : job kept 73666 = true := by decide +kernel
theorem tested73666 : Done 73666 73667 := one at73666
theorem at73667 : batch kept 73667 2 = true := by decide +kernel
theorem tested73667 : Done 73667 73669 := lane at73667
theorem at73669 : job kept 73669 = true := by decide +kernel
theorem tested73669 : Done 73669 73670 := one at73669
theorem at73670 : batch kept 73670 2 = true := by decide +kernel
theorem tested73670 : Done 73670 73672 := lane at73670
theorem at73672 : job kept 73672 = true := by decide +kernel
theorem tested73672 : Done 73672 73673 := one at73672
theorem at73673 : job kept 73673 = true := by decide +kernel
theorem tested73673 : Done 73673 73674 := one at73673
theorem at73674 : job kept 73674 = true := by decide +kernel
theorem tested73674 : Done 73674 73675 := one at73674
theorem at73675 : batch kept 73675 2 = true := by decide +kernel
theorem tested73675 : Done 73675 73677 := lane at73675
theorem at73677 : batch kept 73677 3 = true := by decide +kernel
theorem tested73677 : Done 73677 73680 := lane at73677
theorem at73680 : job kept 73680 = true := by decide +kernel
theorem tested73680 : Done 73680 73681 := one at73680
theorem at73681p0 : part 73681 0 = true := by decide +kernel
theorem at73681p1 : part 73681 1 = true := by decide +kernel
theorem at73681p2 : part 73681 2 = true := by decide +kernel
theorem at73681p3 : part 73681 3 = true := by decide +kernel
theorem tested73681 : Done 73681 73682 := one (join at73681p0 at73681p1 at73681p2 at73681p3)
theorem at73682 : batch kept 73682 2 = true := by decide +kernel
theorem tested73682 : Done 73682 73684 := lane at73682
theorem at73684p0 : part 73684 0 = true := by decide +kernel
theorem at73684p1 : part 73684 1 = true := by decide +kernel
theorem at73684p2 : part 73684 2 = true := by decide +kernel
theorem at73684p3 : part 73684 3 = true := by decide +kernel
theorem tested73684 : Done 73684 73685 := one (join at73684p0 at73684p1 at73684p2 at73684p3)
theorem at73685 : batch kept 73685 3 = true := by decide +kernel
theorem tested73685 : Done 73685 73688 := lane at73685
theorem at73688 : job kept 73688 = true := by decide +kernel
theorem tested73688 : Done 73688 73689 := one at73688
theorem at73689 : job kept 73689 = true := by decide +kernel
theorem tested73689 : Done 73689 73690 := one at73689
theorem at73690 : job kept 73690 = true := by decide +kernel
theorem tested73690 : Done 73690 73691 := one at73690
theorem at73691 : batch kept 73691 3 = true := by decide +kernel
theorem tested73691 : Done 73691 73694 := lane at73691
theorem at73694 : batch kept 73694 2 = true := by decide +kernel
theorem tested73694 : Done 73694 73696 := lane at73694
theorem at73696 : job kept 73696 = true := by decide +kernel
theorem tested73696 : Done 73696 73697 := one at73696
theorem at73697 : job kept 73697 = true := by decide +kernel
theorem tested73697 : Done 73697 73698 := one at73697
theorem at73698 : job kept 73698 = true := by decide +kernel
theorem tested73698 : Done 73698 73699 := one at73698
theorem at73699 : batch kept 73699 2 = true := by decide +kernel
theorem tested73699 : Done 73699 73701 := lane at73699
theorem at73701 : job kept 73701 = true := by decide +kernel
theorem tested73701 : Done 73701 73702 := one at73701
theorem at73702 : job kept 73702 = true := by decide +kernel
theorem tested73702 : Done 73702 73703 := one at73702
theorem at73703 : job kept 73703 = true := by decide +kernel
theorem tested73703 : Done 73703 73704 := one at73703
theorem at73704 : job kept 73704 = true := by decide +kernel
theorem tested73704 : Done 73704 73705 := one at73704
theorem at73705p0 : part 73705 0 = true := by decide +kernel
theorem at73705p1 : part 73705 1 = true := by decide +kernel
theorem at73705p2 : part 73705 2 = true := by decide +kernel
theorem at73705p3 : part 73705 3 = true := by decide +kernel
theorem tested73705 : Done 73705 73706 := one (join at73705p0 at73705p1 at73705p2 at73705p3)
theorem at73706 : batch kept 73706 2 = true := by decide +kernel
theorem tested73706 : Done 73706 73708 := lane at73706
theorem at73708 : job kept 73708 = true := by decide +kernel
theorem tested73708 : Done 73708 73709 := one at73708
theorem at73709 : batch kept 73709 2 = true := by decide +kernel
theorem tested73709 : Done 73709 73711 := lane at73709
theorem at73711 : job kept 73711 = true := by decide +kernel
theorem tested73711 : Done 73711 73712 := one at73711
theorem at73712 : batch kept 73712 2 = true := by decide +kernel
theorem tested73712 : Done 73712 73714 := lane at73712
theorem at73714 : job kept 73714 = true := by decide +kernel
theorem tested73714 : Done 73714 73715 := one at73714
theorem at73715 : job kept 73715 = true := by decide +kernel
theorem tested73715 : Done 73715 73716 := one at73715
theorem at73716p0 : part 73716 0 = true := by decide +kernel
theorem at73716p1 : part 73716 1 = true := by decide +kernel
theorem at73716p2 : part 73716 2 = true := by decide +kernel
theorem at73716p3 : part 73716 3 = true := by decide +kernel
theorem tested73716 : Done 73716 73717 := one (join at73716p0 at73716p1 at73716p2 at73716p3)
theorem at73717 : batch kept 73717 3 = true := by decide +kernel
theorem tested73717 : Done 73717 73720 := lane at73717
theorem at73720 : job kept 73720 = true := by decide +kernel
theorem tested73720 : Done 73720 73721 := one at73720
theorem at73721 : batch kept 73721 2 = true := by decide +kernel
theorem tested73721 : Done 73721 73723 := lane at73721
theorem at73723 : batch kept 73723 2 = true := by decide +kernel
theorem tested73723 : Done 73723 73725 := lane at73723
theorem at73725 : job kept 73725 = true := by decide +kernel
theorem tested73725 : Done 73725 73726 := one at73725
theorem at73726 : job kept 73726 = true := by decide +kernel
theorem tested73726 : Done 73726 73727 := one at73726
theorem at73727 : batch kept 73727 2 = true := by decide +kernel
theorem tested73727 : Done 73727 73729 := lane at73727
theorem at73729p0 : part 73729 0 = true := by decide +kernel
theorem at73729p1 : part 73729 1 = true := by decide +kernel
theorem at73729p2 : part 73729 2 = true := by decide +kernel
theorem at73729p3 : part 73729 3 = true := by decide +kernel
theorem tested73729 : Done 73729 73730 := one (join at73729p0 at73729p1 at73729p2 at73729p3)
theorem at73730 : batch kept 73730 2 = true := by decide +kernel
theorem tested73730 : Done 73730 73732 := lane at73730
theorem at73732 : job kept 73732 = true := by decide +kernel
theorem tested73732 : Done 73732 73733 := one at73732
theorem at73733 : batch kept 73733 2 = true := by decide +kernel
theorem tested73733 : Done 73733 73735 := lane at73733
theorem at73735 : batch kept 73735 2 = true := by decide +kernel
theorem tested73735 : Done 73735 73737 := lane at73735
theorem at73737 : job kept 73737 = true := by decide +kernel
theorem tested73737 : Done 73737 73738 := one at73737
theorem at73738 : batch kept 73738 2 = true := by decide +kernel
theorem tested73738 : Done 73738 73740 := lane at73738
theorem at73740 : job kept 73740 = true := by decide +kernel
theorem tested73740 : Done 73740 73741 := one at73740
theorem at73741 : batch kept 73741 3 = true := by decide +kernel
theorem tested73741 : Done 73741 73744 := lane at73741
theorem at73744p0 : part 73744 0 = true := by decide +kernel
theorem at73744p1 : part 73744 1 = true := by decide +kernel
theorem at73744p2 : part 73744 2 = true := by decide +kernel
theorem at73744p3 : part 73744 3 = true := by decide +kernel
theorem tested73744 : Done 73744 73745 := one (join at73744p0 at73744p1 at73744p2 at73744p3)
theorem at73745 : job kept 73745 = true := by decide +kernel
theorem tested73745 : Done 73745 73746 := one at73745
theorem at73746 : job kept 73746 = true := by decide +kernel
theorem tested73746 : Done 73746 73747 := one at73746
theorem at73747 : batch kept 73747 3 = true := by decide +kernel
theorem tested73747 : Done 73747 73750 := lane at73747
theorem at73750 : job kept 73750 = true := by decide +kernel
theorem tested73750 : Done 73750 73751 := one at73750
theorem at73751 : batch kept 73751 2 = true := by decide +kernel
theorem tested73751 : Done 73751 73753 := lane at73751
theorem at73753p0 : part 73753 0 = true := by decide +kernel
theorem at73753p1 : part 73753 1 = true := by decide +kernel
theorem at73753p2 : part 73753 2 = true := by decide +kernel
theorem at73753p3 : part 73753 3 = true := by decide +kernel
theorem tested73753 : Done 73753 73754 := one (join at73753p0 at73753p1 at73753p2 at73753p3)
theorem at73754 : batch kept 73754 2 = true := by decide +kernel
theorem tested73754 : Done 73754 73756 := lane at73754
theorem at73756 : job kept 73756 = true := by decide +kernel
theorem tested73756 : Done 73756 73757 := one at73756
theorem at73757 : batch kept 73757 2 = true := by decide +kernel
theorem tested73757 : Done 73757 73759 := lane at73757
theorem at73759 : batch kept 73759 2 = true := by decide +kernel
theorem tested73759 : Done 73759 73761 := lane at73759
theorem at73761p0 : part 73761 0 = true := by decide +kernel
theorem at73761p1 : part 73761 1 = true := by decide +kernel
theorem at73761p2 : part 73761 2 = true := by decide +kernel
theorem at73761p3 : part 73761 3 = true := by decide +kernel
theorem tested73761 : Done 73761 73762 := one (join at73761p0 at73761p1 at73761p2 at73761p3)
theorem at73762 : batch kept 73762 2 = true := by decide +kernel
theorem tested73762 : Done 73762 73764 := lane at73762
theorem at73764 : job kept 73764 = true := by decide +kernel
theorem tested73764 : Done 73764 73765 := one at73764
theorem at73765 : batch kept 73765 2 = true := by decide +kernel
theorem tested73765 : Done 73765 73767 := lane at73765
theorem at73767 : job kept 73767 = true := by decide +kernel
theorem tested73767 : Done 73767 73768 := one at73767
theorem at73768 : job kept 73768 = true := by decide +kernel
theorem tested73768 : Done 73768 73769 := one at73768
theorem at73769 : job kept 73769 = true := by decide +kernel
theorem tested73769 : Done 73769 73770 := one at73769
theorem at73770 : job kept 73770 = true := by decide +kernel
theorem tested73770 : Done 73770 73771 := one at73770
theorem at73771 : batch kept 73771 3 = true := by decide +kernel
theorem tested73771 : Done 73771 73774 := lane at73771
theorem at73774 : job kept 73774 = true := by decide +kernel
theorem tested73774 : Done 73774 73775 := one at73774
theorem at73775 : job kept 73775 = true := by decide +kernel
theorem tested73775 : Done 73775 73776 := one at73775
theorem at73776 : job kept 73776 = true := by decide +kernel
theorem tested73776 : Done 73776 73777 := one at73776
theorem at73777 : job kept 73777 = true := by decide +kernel
theorem tested73777 : Done 73777 73778 := one at73777
theorem at73778 : batch kept 73778 2 = true := by decide +kernel
theorem tested73778 : Done 73778 73780 := lane at73778
theorem at73780 : job kept 73780 = true := by decide +kernel
theorem tested73780 : Done 73780 73781 := one at73780
theorem at73781 : batch kept 73781 3 = true := by decide +kernel
theorem tested73781 : Done 73781 73784 := lane at73781
theorem at73784 : job kept 73784 = true := by decide +kernel
theorem tested73784 : Done 73784 73785 := one at73784
theorem at73785 : job kept 73785 = true := by decide +kernel
theorem tested73785 : Done 73785 73786 := one at73785
theorem at73786 : job kept 73786 = true := by decide +kernel
theorem tested73786 : Done 73786 73787 := one at73786
theorem at73787 : job kept 73787 = true := by decide +kernel
theorem tested73787 : Done 73787 73788 := one at73787
theorem at73788 : job kept 73788 = true := by decide +kernel
theorem tested73788 : Done 73788 73789 := one at73788
theorem at73789 : job kept 73789 = true := by decide +kernel
theorem tested73789 : Done 73789 73790 := one at73789
theorem at73790 : batch kept 73790 2 = true := by decide +kernel
theorem tested73790 : Done 73790 73792 := lane at73790
theorem at73792 : job kept 73792 = true := by decide +kernel
theorem tested73792 : Done 73792 73793 := one at73792
theorem at73793 : batch kept 73793 2 = true := by decide +kernel
theorem tested73793 : Done 73793 73795 := lane at73793
theorem at73795 : job kept 73795 = true := by decide +kernel
theorem tested73795 : Done 73795 73796 := one at73795
theorem at73796 : batch kept 73796 2 = true := by decide +kernel
theorem tested73796 : Done 73796 73798 := lane at73796
theorem at73798 : batch kept 73798 2 = true := by decide +kernel
theorem tested73798 : Done 73798 73800 := lane at73798
theorem at73800 : job kept 73800 = true := by decide +kernel
theorem tested73800 : Done 73800 73801 := one at73800
theorem at73801p0 : part 73801 0 = true := by decide +kernel
theorem at73801p1 : part 73801 1 = true := by decide +kernel
theorem at73801p2 : part 73801 2 = true := by decide +kernel
theorem at73801p3 : part 73801 3 = true := by decide +kernel
theorem tested73801 : Done 73801 73802 := one (join at73801p0 at73801p1 at73801p2 at73801p3)
theorem at73802 : batch kept 73802 2 = true := by decide +kernel
theorem tested73802 : Done 73802 73804 := lane at73802
theorem at73804 : job kept 73804 = true := by decide +kernel
theorem tested73804 : Done 73804 73805 := one at73804
theorem at73805 : batch kept 73805 2 = true := by decide +kernel
theorem tested73805 : Done 73805 73807 := lane at73805
theorem at73807 : batch kept 73807 2 = true := by decide +kernel
theorem tested73807 : Done 73807 73809 := lane at73807
theorem at73809p0 : part 73809 0 = true := by decide +kernel
theorem at73809p1 : part 73809 1 = true := by decide +kernel
theorem at73809p2 : part 73809 2 = true := by decide +kernel
theorem at73809p3 : part 73809 3 = true := by decide +kernel
theorem tested73809 : Done 73809 73810 := one (join at73809p0 at73809p1 at73809p2 at73809p3)
theorem at73810 : job kept 73810 = true := by decide +kernel
theorem tested73810 : Done 73810 73811 := one at73810
theorem at73811 : batch kept 73811 3 = true := by decide +kernel
theorem tested73811 : Done 73811 73814 := lane at73811
theorem at73814 : batch kept 73814 2 = true := by decide +kernel
theorem tested73814 : Done 73814 73816 := lane at73814
theorem at73816p0 : part 73816 0 = true := by decide +kernel
theorem at73816p1 : part 73816 1 = true := by decide +kernel
theorem at73816p2 : part 73816 2 = true := by decide +kernel
theorem at73816p3 : part 73816 3 = true := by decide +kernel
theorem tested73816 : Done 73816 73817 := one (join at73816p0 at73816p1 at73816p2 at73816p3)
theorem at73817 : batch kept 73817 2 = true := by decide +kernel
theorem tested73817 : Done 73817 73819 := lane at73817
theorem at73819 : batch kept 73819 2 = true := by decide +kernel
theorem tested73819 : Done 73819 73821 := lane at73819
theorem at73821 : job kept 73821 = true := by decide +kernel
theorem tested73821 : Done 73821 73822 := one at73821
theorem at73822 : batch kept 73822 2 = true := by decide +kernel
theorem tested73822 : Done 73822 73824 := lane at73822
theorem at73824 : job kept 73824 = true := by decide +kernel
theorem tested73824 : Done 73824 73825 := one at73824
theorem at73825 : job kept 73825 = true := by decide +kernel
theorem tested73825 : Done 73825 73826 := one at73825
theorem at73826 : batch kept 73826 2 = true := by decide +kernel
theorem tested73826 : Done 73826 73828 := lane at73826
theorem at73828 : job kept 73828 = true := by decide +kernel
theorem tested73828 : Done 73828 73829 := one at73828
theorem at73829 : batch kept 73829 2 = true := by decide +kernel
theorem tested73829 : Done 73829 73831 := lane at73829
theorem at73831 : job kept 73831 = true := by decide +kernel
theorem tested73831 : Done 73831 73832 := one at73831
theorem at73832 : batch kept 73832 2 = true := by decide +kernel
theorem tested73832 : Done 73832 73834 := lane at73832
theorem at73834 : job kept 73834 = true := by decide +kernel
theorem tested73834 : Done 73834 73835 := one at73834
theorem at73835 : job kept 73835 = true := by decide +kernel
theorem tested73835 : Done 73835 73836 := one at73835
theorem at73836 : job kept 73836 = true := by decide +kernel
theorem tested73836 : Done 73836 73837 := one at73836
theorem at73837 : batch kept 73837 3 = true := by decide +kernel
theorem tested73837 : Done 73837 73840 := lane at73837
theorem at73840 : job kept 73840 = true := by decide +kernel
theorem tested73840 : Done 73840 73841 := one at73840
theorem at73841 : job kept 73841 = true := by decide +kernel
theorem tested73841 : Done 73841 73842 := one at73841
theorem at73842 : batch kept 73842 2 = true := by decide +kernel
theorem tested73842 : Done 73842 73844 := lane at73842
theorem at73844 : batch kept 73844 2 = true := by decide +kernel
theorem tested73844 : Done 73844 73846 := lane at73844
theorem at73846 : job kept 73846 = true := by decide +kernel
theorem tested73846 : Done 73846 73847 := one at73846
theorem at73847 : batch kept 73847 2 = true := by decide +kernel
theorem tested73847 : Done 73847 73849 := lane at73847
theorem at73849p0 : part 73849 0 = true := by decide +kernel
theorem at73849p1 : part 73849 1 = true := by decide +kernel
theorem at73849p2 : part 73849 2 = true := by decide +kernel
theorem at73849p3 : part 73849 3 = true := by decide +kernel
theorem tested73849 : Done 73849 73850 := one (join at73849p0 at73849p1 at73849p2 at73849p3)
theorem at73850 : batch kept 73850 2 = true := by decide +kernel
theorem tested73850 : Done 73850 73852 := lane at73850
theorem at73852 : job kept 73852 = true := by decide +kernel
theorem tested73852 : Done 73852 73853 := one at73852
theorem at73853 : batch kept 73853 2 = true := by decide +kernel
theorem tested73853 : Done 73853 73855 := lane at73853
theorem at73855 : batch kept 73855 2 = true := by decide +kernel
theorem tested73855 : Done 73855 73857 := lane at73855
theorem at73857 : job kept 73857 = true := by decide +kernel
theorem tested73857 : Done 73857 73858 := one at73857
theorem at73858 : job kept 73858 = true := by decide +kernel
theorem tested73858 : Done 73858 73859 := one at73858
theorem at73859 : job kept 73859 = true := by decide +kernel
theorem tested73859 : Done 73859 73860 := one at73859
theorem at73860 : job kept 73860 = true := by decide +kernel
theorem tested73860 : Done 73860 73861 := one at73860
theorem at73861 : batch kept 73861 3 = true := by decide +kernel
theorem tested73861 : Done 73861 73864 := lane at73861
theorem at73864 : job kept 73864 = true := by decide +kernel
theorem tested73864 : Done 73864 73865 := one at73864
theorem at73865 : job kept 73865 = true := by decide +kernel
theorem tested73865 : Done 73865 73866 := one at73865
theorem at73866 : job kept 73866 = true := by decide +kernel
theorem tested73866 : Done 73866 73867 := one at73866
theorem at73867 : batch kept 73867 3 = true := by decide +kernel
theorem tested73867 : Done 73867 73870 := lane at73867
theorem at73870 : job kept 73870 = true := by decide +kernel
theorem tested73870 : Done 73870 73871 := one at73870
theorem at73871 : batch kept 73871 2 = true := by decide +kernel
theorem tested73871 : Done 73871 73873 := lane at73871
theorem at73873p0 : part 73873 0 = true := by decide +kernel
theorem at73873p1 : part 73873 1 = true := by decide +kernel
theorem at73873p2 : part 73873 2 = true := by decide +kernel
theorem at73873p3 : part 73873 3 = true := by decide +kernel
theorem tested73873 : Done 73873 73874 := one (join at73873p0 at73873p1 at73873p2 at73873p3)
theorem at73874 : batch kept 73874 2 = true := by decide +kernel
theorem tested73874 : Done 73874 73876 := lane at73874
theorem at73876p0 : part 73876 0 = true := by decide +kernel
theorem at73876p1 : part 73876 1 = true := by decide +kernel
theorem at73876p2 : part 73876 2 = true := by decide +kernel
theorem at73876p3 : part 73876 3 = true := by decide +kernel
theorem tested73876 : Done 73876 73877 := one (join at73876p0 at73876p1 at73876p2 at73876p3)
theorem at73877 : batch kept 73877 2 = true := by decide +kernel
theorem tested73877 : Done 73877 73879 := lane at73877
theorem at73879 : job kept 73879 = true := by decide +kernel
theorem tested73879 : Done 73879 73880 := one at73879
theorem at73880 : job kept 73880 = true := by decide +kernel
theorem tested73880 : Done 73880 73881 := one at73880
theorem at73881 : job kept 73881 = true := by decide +kernel
theorem tested73881 : Done 73881 73882 := one at73881
theorem at73882 : batch kept 73882 2 = true := by decide +kernel
theorem tested73882 : Done 73882 73884 := lane at73882
theorem at73884 : job kept 73884 = true := by decide +kernel
theorem tested73884 : Done 73884 73885 := one at73884
theorem at73885 : batch kept 73885 2 = true := by decide +kernel
theorem tested73885 : Done 73885 73887 := lane at73885
theorem at73887 : job kept 73887 = true := by decide +kernel
theorem tested73887 : Done 73887 73888 := one at73887
theorem at73888 : job kept 73888 = true := by decide +kernel
theorem tested73888 : Done 73888 73889 := one at73888
theorem at73889 : batch kept 73889 2 = true := by decide +kernel
theorem tested73889 : Done 73889 73891 := lane at73889
theorem at73891 : job kept 73891 = true := by decide +kernel
theorem tested73891 : Done 73891 73892 := one at73891
theorem at73892 : batch kept 73892 2 = true := by decide +kernel
theorem tested73892 : Done 73892 73894 := lane at73892
theorem at73894 : job kept 73894 = true := by decide +kernel
theorem tested73894 : Done 73894 73895 := one at73894
theorem at73895 : job kept 73895 = true := by decide +kernel
theorem tested73895 : Done 73895 73896 := one at73895
theorem at73896 : job kept 73896 = true := by decide +kernel
theorem tested73896 : Done 73896 73897 := one at73896
theorem at73897 : job kept 73897 = true := by decide +kernel
theorem tested73897 : Done 73897 73898 := one at73897
theorem at73898 : batch kept 73898 2 = true := by decide +kernel
theorem tested73898 : Done 73898 73900 := lane at73898
theorem at73900p0 : part 73900 0 = true := by decide +kernel
theorem at73900p1 : part 73900 1 = true := by decide +kernel
theorem at73900p2 : part 73900 2 = true := by decide +kernel
theorem at73900p3 : part 73900 3 = true := by decide +kernel
theorem tested73900 : Done 73900 73901 := one (join at73900p0 at73900p1 at73900p2 at73900p3)
theorem at73901 : batch kept 73901 3 = true := by decide +kernel
theorem tested73901 : Done 73901 73904 := lane at73901
theorem at73904 : job kept 73904 = true := by decide +kernel
theorem tested73904 : Done 73904 73905 := one at73904
theorem at73905p0 : part 73905 0 = true := by decide +kernel
theorem at73905p1 : part 73905 1 = true := by decide +kernel
theorem at73905p2 : part 73905 2 = true := by decide +kernel
theorem at73905p3 : part 73905 3 = true := by decide +kernel
theorem tested73905 : Done 73905 73906 := one (join at73905p0 at73905p1 at73905p2 at73905p3)
theorem at73906 : job kept 73906 = true := by decide +kernel
theorem tested73906 : Done 73906 73907 := one at73906
theorem at73907 : batch kept 73907 2 = true := by decide +kernel
theorem tested73907 : Done 73907 73909 := lane at73907
theorem at73909 : batch kept 73909 2 = true := by decide +kernel
theorem tested73909 : Done 73909 73911 := lane at73909
theorem at73911 : job kept 73911 = true := by decide +kernel
theorem tested73911 : Done 73911 73912 := one at73911
theorem at73912 : job kept 73912 = true := by decide +kernel
theorem tested73912 : Done 73912 73913 := one at73912
theorem at73913 : job kept 73913 = true := by decide +kernel
theorem tested73913 : Done 73913 73914 := one at73913
theorem at73914 : job kept 73914 = true := by decide +kernel
theorem tested73914 : Done 73914 73915 := one at73914
theorem at73915 : job kept 73915 = true := by decide +kernel
theorem tested73915 : Done 73915 73916 := one at73915
theorem at73916 : batch kept 73916 2 = true := by decide +kernel
theorem tested73916 : Done 73916 73918 := lane at73916
theorem at73918 : batch kept 73918 2 = true := by decide +kernel
theorem tested73918 : Done 73918 73920 := lane at73918
theorem at73920 : job kept 73920 = true := by decide +kernel
theorem tested73920 : Done 73920 73921 := one at73920
theorem at73921p0 : part 73921 0 = true := by decide +kernel
theorem at73921p1 : part 73921 1 = true := by decide +kernel
theorem at73921p2 : part 73921 2 = true := by decide +kernel
theorem at73921p3 : part 73921 3 = true := by decide +kernel
theorem tested73921 : Done 73921 73922 := one (join at73921p0 at73921p1 at73921p2 at73921p3)
theorem at73922 : batch kept 73922 2 = true := by decide +kernel
theorem tested73922 : Done 73922 73924 := lane at73922
theorem at73924 : job kept 73924 = true := by decide +kernel
theorem tested73924 : Done 73924 73925 := one at73924
theorem at73925 : job kept 73925 = true := by decide +kernel
theorem tested73925 : Done 73925 73926 := one at73925
theorem at73926 : job kept 73926 = true := by decide +kernel
theorem tested73926 : Done 73926 73927 := one at73926
theorem at73927 : batch kept 73927 2 = true := by decide +kernel
theorem tested73927 : Done 73927 73929 := lane at73927
theorem at73929p0 : part 73929 0 = true := by decide +kernel
theorem at73929p1 : part 73929 1 = true := by decide +kernel
theorem at73929p2 : part 73929 2 = true := by decide +kernel
theorem at73929p3 : part 73929 3 = true := by decide +kernel
theorem tested73929 : Done 73929 73930 := one (join at73929p0 at73929p1 at73929p2 at73929p3)
theorem at73930 : batch kept 73930 2 = true := by decide +kernel
theorem tested73930 : Done 73930 73932 := lane at73930
theorem at73932 : job kept 73932 = true := by decide +kernel
theorem tested73932 : Done 73932 73933 := one at73932
theorem at73933 : batch kept 73933 2 = true := by decide +kernel
theorem tested73933 : Done 73933 73935 := lane at73933
theorem at73935 : job kept 73935 = true := by decide +kernel
theorem tested73935 : Done 73935 73936 := one at73935
theorem at73936p0 : part 73936 0 = true := by decide +kernel
theorem at73936p1 : part 73936 1 = true := by decide +kernel
theorem at73936p2 : part 73936 2 = true := by decide +kernel
theorem at73936p3 : part 73936 3 = true := by decide +kernel
theorem tested73936 : Done 73936 73937 := one (join at73936p0 at73936p1 at73936p2 at73936p3)
theorem at73937 : batch kept 73937 2 = true := by decide +kernel
theorem tested73937 : Done 73937 73939 := lane at73937
theorem at73939 : job kept 73939 = true := by decide +kernel
theorem tested73939 : Done 73939 73940 := one at73939
theorem at73940 : batch kept 73940 2 = true := by decide +kernel
theorem tested73940 : Done 73940 73942 := lane at73940
theorem at73942 : job kept 73942 = true := by decide +kernel
theorem tested73942 : Done 73942 73943 := one at73942
theorem at73943 : batch kept 73943 2 = true := by decide +kernel
theorem tested73943 : Done 73943 73945 := lane at73943
theorem at73945 : job kept 73945 = true := by decide +kernel
theorem tested73945 : Done 73945 73946 := one at73945
theorem at73946 : batch kept 73946 2 = true := by decide +kernel
theorem tested73946 : Done 73946 73948 := lane at73946
theorem at73948 : job kept 73948 = true := by decide +kernel
theorem tested73948 : Done 73948 73949 := one at73948
theorem at73949 : job kept 73949 = true := by decide +kernel
theorem tested73949 : Done 73949 73950 := one at73949
theorem at73950 : job kept 73950 = true := by decide +kernel
theorem tested73950 : Done 73950 73951 := one at73950
theorem at73951 : batch kept 73951 2 = true := by decide +kernel
theorem tested73951 : Done 73951 73953 := lane at73951
theorem at73953 : job kept 73953 = true := by decide +kernel
theorem tested73953 : Done 73953 73954 := one at73953
theorem at73954 : job kept 73954 = true := by decide +kernel
theorem tested73954 : Done 73954 73955 := one at73954
theorem at73955 : job kept 73955 = true := by decide +kernel
theorem tested73955 : Done 73955 73956 := one at73955
theorem at73956 : job kept 73956 = true := by decide +kernel
theorem tested73956 : Done 73956 73957 := one at73956
theorem at73957 : batch kept 73957 3 = true := by decide +kernel
theorem tested73957 : Done 73957 73960 := lane at73957
theorem at73960 : job kept 73960 = true := by decide +kernel
theorem tested73960 : Done 73960 73961 := one at73960
theorem at73961 : batch kept 73961 2 = true := by decide +kernel
theorem tested73961 : Done 73961 73963 := lane at73961
theorem at73963 : batch kept 73963 2 = true := by decide +kernel
theorem tested73963 : Done 73963 73965 := lane at73963
theorem at73965 : job kept 73965 = true := by decide +kernel
theorem tested73965 : Done 73965 73966 := one at73965
theorem at73966 : job kept 73966 = true := by decide +kernel
theorem tested73966 : Done 73966 73967 := one at73966
theorem at73967 : job kept 73967 = true := by decide +kernel
theorem tested73967 : Done 73967 73968 := one at73967
theorem at73968 : job kept 73968 = true := by decide +kernel
theorem tested73968 : Done 73968 73969 := one at73968

theorem page73621 : Done 73621 73969 :=
  (pair (pair (pair (pair (pair (pair (pair tested73621 (pair tested73622 tested73624)) (pair (pair tested73625 tested73626) (pair tested73627 tested73629))) (pair (pair (pair tested73630 tested73632) (pair tested73633 tested73634)) (pair (pair tested73636 tested73637) (pair tested73639 tested73640)))) (pair (pair (pair tested73641 (pair tested73642 tested73643)) (pair (pair tested73644 tested73645) (pair tested73648 tested73649))) (pair (pair (pair tested73650 tested73651) (pair tested73653 tested73654)) (pair (pair tested73655 tested73656) (pair tested73657 tested73658))))) (pair (pair (pair (pair tested73660 (pair tested73661 tested73663)) (pair (pair tested73665 tested73666) (pair tested73667 tested73669))) (pair (pair (pair tested73670 tested73672) (pair tested73673 tested73674)) (pair (pair tested73675 tested73677) (pair tested73680 tested73681)))) (pair (pair (pair tested73682 (pair tested73684 tested73685)) (pair (pair tested73688 tested73689) (pair tested73690 tested73691))) (pair (pair (pair tested73694 tested73696) (pair tested73697 tested73698)) (pair (pair tested73699 tested73701) (pair tested73702 tested73703)))))) (pair (pair (pair (pair (pair tested73704 (pair tested73705 tested73706)) (pair (pair tested73708 tested73709) (pair tested73711 tested73712))) (pair (pair (pair tested73714 tested73715) (pair tested73716 tested73717)) (pair (pair tested73720 tested73721) (pair tested73723 tested73725)))) (pair (pair (pair tested73726 (pair tested73727 tested73729)) (pair (pair tested73730 tested73732) (pair tested73733 tested73735))) (pair (pair (pair tested73737 tested73738) (pair tested73740 tested73741)) (pair (pair tested73744 tested73745) (pair tested73746 tested73747))))) (pair (pair (pair (pair tested73750 (pair tested73751 tested73753)) (pair (pair tested73754 tested73756) (pair tested73757 tested73759))) (pair (pair (pair tested73761 tested73762) (pair tested73764 tested73765)) (pair (pair tested73767 tested73768) (pair tested73769 tested73770)))) (pair (pair (pair (pair tested73771 tested73774) (pair tested73775 tested73776)) (pair (pair tested73777 tested73778) (pair tested73780 tested73781))) (pair (pair (pair tested73784 tested73785) (pair tested73786 tested73787)) (pair (pair tested73788 tested73789) (pair tested73790 tested73792))))))) (pair (pair (pair (pair (pair (pair tested73793 (pair tested73795 tested73796)) (pair (pair tested73798 tested73800) (pair tested73801 tested73802))) (pair (pair (pair tested73804 tested73805) (pair tested73807 tested73809)) (pair (pair tested73810 tested73811) (pair tested73814 tested73816)))) (pair (pair (pair tested73817 (pair tested73819 tested73821)) (pair (pair tested73822 tested73824) (pair tested73825 tested73826))) (pair (pair (pair tested73828 tested73829) (pair tested73831 tested73832)) (pair (pair tested73834 tested73835) (pair tested73836 tested73837))))) (pair (pair (pair (pair tested73840 (pair tested73841 tested73842)) (pair (pair tested73844 tested73846) (pair tested73847 tested73849))) (pair (pair (pair tested73850 tested73852) (pair tested73853 tested73855)) (pair (pair tested73857 tested73858) (pair tested73859 tested73860)))) (pair (pair (pair (pair tested73861 tested73864) (pair tested73865 tested73866)) (pair (pair tested73867 tested73870) (pair tested73871 tested73873))) (pair (pair (pair tested73874 tested73876) (pair tested73877 tested73879)) (pair (pair tested73880 tested73881) (pair tested73882 tested73884)))))) (pair (pair (pair (pair (pair tested73885 (pair tested73887 tested73888)) (pair (pair tested73889 tested73891) (pair tested73892 tested73894))) (pair (pair (pair tested73895 tested73896) (pair tested73897 tested73898)) (pair (pair tested73900 tested73901) (pair tested73904 tested73905)))) (pair (pair (pair tested73906 (pair tested73907 tested73909)) (pair (pair tested73911 tested73912) (pair tested73913 tested73914))) (pair (pair (pair tested73915 tested73916) (pair tested73918 tested73920)) (pair (pair tested73921 tested73922) (pair tested73924 tested73925))))) (pair (pair (pair (pair tested73926 (pair tested73927 tested73929)) (pair (pair tested73930 tested73932) (pair tested73933 tested73935))) (pair (pair (pair tested73936 tested73937) (pair tested73939 tested73940)) (pair (pair tested73942 tested73943) (pair tested73945 tested73946)))) (pair (pair (pair (pair tested73948 tested73949) (pair tested73950 tested73951)) (pair (pair tested73953 tested73954) (pair tested73955 tested73956))) (pair (pair (pair tested73957 tested73960) (pair tested73961 tested73963)) (pair (pair tested73965 tested73966) (pair tested73967 tested73968))))))))

end A366724.Junco
#print axioms A366724.Junco.page73621
