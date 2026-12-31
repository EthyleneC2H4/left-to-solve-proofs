import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at21698 : job kept 21698 = true := by decide +kernel
theorem tested21698 : Done 21698 21699 := one at21698
theorem at21699 : job kept 21699 = true := by decide +kernel
theorem tested21699 : Done 21699 21700 := one at21699
theorem at21700p0 : part 21700 0 = true := by decide +kernel
theorem at21700p1 : part 21700 1 = true := by decide +kernel
theorem at21700p2 : part 21700 2 = true := by decide +kernel
theorem at21700p3 : part 21700 3 = true := by decide +kernel
theorem tested21700 : Done 21700 21701 := one (join at21700p0 at21700p1 at21700p2 at21700p3)
theorem at21701 : job kept 21701 = true := by decide +kernel
theorem tested21701 : Done 21701 21702 := one at21701
theorem at21702 : job kept 21702 = true := by decide +kernel
theorem tested21702 : Done 21702 21703 := one at21702
theorem at21703 : job kept 21703 = true := by decide +kernel
theorem tested21703 : Done 21703 21704 := one at21703
theorem at21704 : job kept 21704 = true := by decide +kernel
theorem tested21704 : Done 21704 21705 := one at21704
theorem at21705p0 : part 21705 0 = true := by decide +kernel
theorem at21705p1 : part 21705 1 = true := by decide +kernel
theorem at21705p2 : part 21705 2 = true := by decide +kernel
theorem at21705p3 : part 21705 3 = true := by decide +kernel
theorem tested21705 : Done 21705 21706 := one (join at21705p0 at21705p1 at21705p2 at21705p3)
theorem at21706p0 : part 21706 0 = true := by decide +kernel
theorem at21706p1 : part 21706 1 = true := by decide +kernel
theorem at21706p2 : part 21706 2 = true := by decide +kernel
theorem at21706p3 : part 21706 3 = true := by decide +kernel
theorem tested21706 : Done 21706 21707 := one (join at21706p0 at21706p1 at21706p2 at21706p3)
theorem at21707 : job kept 21707 = true := by decide +kernel
theorem tested21707 : Done 21707 21708 := one at21707
theorem at21708 : job kept 21708 = true := by decide +kernel
theorem tested21708 : Done 21708 21709 := one at21708
theorem at21709 : job kept 21709 = true := by decide +kernel
theorem tested21709 : Done 21709 21710 := one at21709
theorem at21710 : batch kept 21710 2 = true := by decide +kernel
theorem tested21710 : Done 21710 21712 := lane at21710
theorem at21712 : job kept 21712 = true := by decide +kernel
theorem tested21712 : Done 21712 21713 := one at21712
theorem at21713 : job kept 21713 = true := by decide +kernel
theorem tested21713 : Done 21713 21714 := one at21713
theorem at21714 : job kept 21714 = true := by decide +kernel
theorem tested21714 : Done 21714 21715 := one at21714
theorem at21715 : job kept 21715 = true := by decide +kernel
theorem tested21715 : Done 21715 21716 := one at21715
theorem at21716 : job kept 21716 = true := by decide +kernel
theorem tested21716 : Done 21716 21717 := one at21716
theorem at21717 : job kept 21717 = true := by decide +kernel
theorem tested21717 : Done 21717 21718 := one at21717
theorem at21718 : job kept 21718 = true := by decide +kernel
theorem tested21718 : Done 21718 21719 := one at21718
theorem at21719 : job kept 21719 = true := by decide +kernel
theorem tested21719 : Done 21719 21720 := one at21719
theorem at21720p0 : part 21720 0 = true := by decide +kernel
theorem at21720p1 : part 21720 1 = true := by decide +kernel
theorem at21720p2 : part 21720 2 = true := by decide +kernel
theorem at21720p3 : part 21720 3 = true := by decide +kernel
theorem tested21720 : Done 21720 21721 := one (join at21720p0 at21720p1 at21720p2 at21720p3)
theorem at21721p0 : part 21721 0 = true := by decide +kernel
theorem at21721p1 : part 21721 1 = true := by decide +kernel
theorem at21721p2 : part 21721 2 = true := by decide +kernel
theorem at21721p3 : part 21721 3 = true := by decide +kernel
theorem tested21721 : Done 21721 21722 := one (join at21721p0 at21721p1 at21721p2 at21721p3)
theorem at21722 : job kept 21722 = true := by decide +kernel
theorem tested21722 : Done 21722 21723 := one at21722
theorem at21723 : job kept 21723 = true := by decide +kernel
theorem tested21723 : Done 21723 21724 := one at21723
theorem at21724p0 : part 21724 0 = true := by decide +kernel
theorem at21724p1 : part 21724 1 = true := by decide +kernel
theorem at21724p2 : part 21724 2 = true := by decide +kernel
theorem at21724p3 : part 21724 3 = true := by decide +kernel
theorem tested21724 : Done 21724 21725 := one (join at21724p0 at21724p1 at21724p2 at21724p3)
theorem at21725 : job kept 21725 = true := by decide +kernel
theorem tested21725 : Done 21725 21726 := one at21725
theorem at21726 : job kept 21726 = true := by decide +kernel
theorem tested21726 : Done 21726 21727 := one at21726
theorem at21727 : job kept 21727 = true := by decide +kernel
theorem tested21727 : Done 21727 21728 := one at21727
theorem at21728 : job kept 21728 = true := by decide +kernel
theorem tested21728 : Done 21728 21729 := one at21728
theorem at21729p0 : part 21729 0 = true := by decide +kernel
theorem at21729p1 : part 21729 1 = true := by decide +kernel
theorem at21729p2 : part 21729 2 = true := by decide +kernel
theorem at21729p3 : part 21729 3 = true := by decide +kernel
theorem tested21729 : Done 21729 21730 := one (join at21729p0 at21729p1 at21729p2 at21729p3)
theorem at21730p0 : part 21730 0 = true := by decide +kernel
theorem at21730p1 : part 21730 1 = true := by decide +kernel
theorem at21730p2 : part 21730 2 = true := by decide +kernel
theorem at21730p3 : part 21730 3 = true := by decide +kernel
theorem tested21730 : Done 21730 21731 := one (join at21730p0 at21730p1 at21730p2 at21730p3)
theorem at21731 : job kept 21731 = true := by decide +kernel
theorem tested21731 : Done 21731 21732 := one at21731
theorem at21732 : job kept 21732 = true := by decide +kernel
theorem tested21732 : Done 21732 21733 := one at21732
theorem at21733 : job kept 21733 = true := by decide +kernel
theorem tested21733 : Done 21733 21734 := one at21733
theorem at21734 : job kept 21734 = true := by decide +kernel
theorem tested21734 : Done 21734 21735 := one at21734
theorem at21735 : job kept 21735 = true := by decide +kernel
theorem tested21735 : Done 21735 21736 := one at21735
theorem at21736p0 : part 21736 0 = true := by decide +kernel
theorem at21736p1 : part 21736 1 = true := by decide +kernel
theorem at21736p2 : part 21736 2 = true := by decide +kernel
theorem at21736p3 : part 21736 3 = true := by decide +kernel
theorem tested21736 : Done 21736 21737 := one (join at21736p0 at21736p1 at21736p2 at21736p3)
theorem at21737 : job kept 21737 = true := by decide +kernel
theorem tested21737 : Done 21737 21738 := one at21737
theorem at21738 : job kept 21738 = true := by decide +kernel
theorem tested21738 : Done 21738 21739 := one at21738
theorem at21739 : job kept 21739 = true := by decide +kernel
theorem tested21739 : Done 21739 21740 := one at21739
theorem at21740 : job kept 21740 = true := by decide +kernel
theorem tested21740 : Done 21740 21741 := one at21740
theorem at21741 : job kept 21741 = true := by decide +kernel
theorem tested21741 : Done 21741 21742 := one at21741
theorem at21742 : job kept 21742 = true := by decide +kernel
theorem tested21742 : Done 21742 21743 := one at21742
theorem at21743 : job kept 21743 = true := by decide +kernel
theorem tested21743 : Done 21743 21744 := one at21743
theorem at21744p0 : part 21744 0 = true := by decide +kernel
theorem at21744p1 : part 21744 1 = true := by decide +kernel
theorem at21744p2 : part 21744 2 = true := by decide +kernel
theorem at21744p3 : part 21744 3 = true := by decide +kernel
theorem tested21744 : Done 21744 21745 := one (join at21744p0 at21744p1 at21744p2 at21744p3)
theorem at21745p0 : part 21745 0 = true := by decide +kernel
theorem at21745p1 : part 21745 1 = true := by decide +kernel
theorem at21745p2 : part 21745 2 = true := by decide +kernel
theorem at21745p3 : part 21745 3 = true := by decide +kernel
theorem tested21745 : Done 21745 21746 := one (join at21745p0 at21745p1 at21745p2 at21745p3)
theorem at21746 : batch kept 21746 2 = true := by decide +kernel
theorem tested21746 : Done 21746 21748 := lane at21746
theorem at21748p0 : part 21748 0 = true := by decide +kernel
theorem at21748p1 : part 21748 1 = true := by decide +kernel
theorem at21748p2 : part 21748 2 = true := by decide +kernel
theorem at21748p3 : part 21748 3 = true := by decide +kernel
theorem tested21748 : Done 21748 21749 := one (join at21748p0 at21748p1 at21748p2 at21748p3)
theorem at21749 : job kept 21749 = true := by decide +kernel
theorem tested21749 : Done 21749 21750 := one at21749
theorem at21750 : job kept 21750 = true := by decide +kernel
theorem tested21750 : Done 21750 21751 := one at21750
theorem at21751 : job kept 21751 = true := by decide +kernel
theorem tested21751 : Done 21751 21752 := one at21751
theorem at21752 : job kept 21752 = true := by decide +kernel
theorem tested21752 : Done 21752 21753 := one at21752
theorem at21753 : job kept 21753 = true := by decide +kernel
theorem tested21753 : Done 21753 21754 := one at21753
theorem at21754p0 : part 21754 0 = true := by decide +kernel
theorem at21754p1 : part 21754 1 = true := by decide +kernel
theorem at21754p2 : part 21754 2 = true := by decide +kernel
theorem at21754p3 : part 21754 3 = true := by decide +kernel
theorem tested21754 : Done 21754 21755 := one (join at21754p0 at21754p1 at21754p2 at21754p3)
theorem at21755 : job kept 21755 = true := by decide +kernel
theorem tested21755 : Done 21755 21756 := one at21755
theorem at21756 : job kept 21756 = true := by decide +kernel
theorem tested21756 : Done 21756 21757 := one at21756
theorem at21757 : job kept 21757 = true := by decide +kernel
theorem tested21757 : Done 21757 21758 := one at21757
theorem at21758 : job kept 21758 = true := by decide +kernel
theorem tested21758 : Done 21758 21759 := one at21758
theorem at21759 : job kept 21759 = true := by decide +kernel
theorem tested21759 : Done 21759 21760 := one at21759
theorem at21760p0 : part 21760 0 = true := by decide +kernel
theorem at21760p1 : part 21760 1 = true := by decide +kernel
theorem at21760p2 : part 21760 2 = true := by decide +kernel
theorem at21760p3 : part 21760 3 = true := by decide +kernel
theorem tested21760 : Done 21760 21761 := one (join at21760p0 at21760p1 at21760p2 at21760p3)
theorem at21761 : job kept 21761 = true := by decide +kernel
theorem tested21761 : Done 21761 21762 := one at21761
theorem at21762 : job kept 21762 = true := by decide +kernel
theorem tested21762 : Done 21762 21763 := one at21762
theorem at21763 : job kept 21763 = true := by decide +kernel
theorem tested21763 : Done 21763 21764 := one at21763
theorem at21764 : job kept 21764 = true := by decide +kernel
theorem tested21764 : Done 21764 21765 := one at21764
theorem at21765 : job kept 21765 = true := by decide +kernel
theorem tested21765 : Done 21765 21766 := one at21765
theorem at21766p0 : part 21766 0 = true := by decide +kernel
theorem at21766p1 : part 21766 1 = true := by decide +kernel
theorem at21766p2 : part 21766 2 = true := by decide +kernel
theorem at21766p3 : part 21766 3 = true := by decide +kernel
theorem tested21766 : Done 21766 21767 := one (join at21766p0 at21766p1 at21766p2 at21766p3)
theorem at21767 : job kept 21767 = true := by decide +kernel
theorem tested21767 : Done 21767 21768 := one at21767
theorem at21768 : job kept 21768 = true := by decide +kernel
theorem tested21768 : Done 21768 21769 := one at21768
theorem at21769p0 : part 21769 0 = true := by decide +kernel
theorem at21769p1 : part 21769 1 = true := by decide +kernel
theorem at21769p2 : part 21769 2 = true := by decide +kernel
theorem at21769p3 : part 21769 3 = true := by decide +kernel
theorem tested21769 : Done 21769 21770 := one (join at21769p0 at21769p1 at21769p2 at21769p3)
theorem at21770 : job kept 21770 = true := by decide +kernel
theorem tested21770 : Done 21770 21771 := one at21770
theorem at21771 : job kept 21771 = true := by decide +kernel
theorem tested21771 : Done 21771 21772 := one at21771
theorem at21772p0 : part 21772 0 = true := by decide +kernel
theorem at21772p1 : part 21772 1 = true := by decide +kernel
theorem at21772p2 : part 21772 2 = true := by decide +kernel
theorem at21772p3 : part 21772 3 = true := by decide +kernel
theorem tested21772 : Done 21772 21773 := one (join at21772p0 at21772p1 at21772p2 at21772p3)
theorem at21773 : job kept 21773 = true := by decide +kernel
theorem tested21773 : Done 21773 21774 := one at21773
theorem at21774 : job kept 21774 = true := by decide +kernel
theorem tested21774 : Done 21774 21775 := one at21774
theorem at21775 : job kept 21775 = true := by decide +kernel
theorem tested21775 : Done 21775 21776 := one at21775
theorem at21776 : job kept 21776 = true := by decide +kernel
theorem tested21776 : Done 21776 21777 := one at21776
theorem at21777 : job kept 21777 = true := by decide +kernel
theorem tested21777 : Done 21777 21778 := one at21777
theorem at21778 : job kept 21778 = true := by decide +kernel
theorem tested21778 : Done 21778 21779 := one at21778
theorem at21779 : job kept 21779 = true := by decide +kernel
theorem tested21779 : Done 21779 21780 := one at21779
theorem at21780 : job kept 21780 = true := by decide +kernel
theorem tested21780 : Done 21780 21781 := one at21780
theorem at21781 : job kept 21781 = true := by decide +kernel
theorem tested21781 : Done 21781 21782 := one at21781
theorem at21782 : batch kept 21782 2 = true := by decide +kernel
theorem tested21782 : Done 21782 21784 := lane at21782
theorem at21784p0 : part 21784 0 = true := by decide +kernel
theorem at21784p1 : part 21784 1 = true := by decide +kernel
theorem at21784p2 : part 21784 2 = true := by decide +kernel
theorem at21784p3 : part 21784 3 = true := by decide +kernel
theorem tested21784 : Done 21784 21785 := one (join at21784p0 at21784p1 at21784p2 at21784p3)
theorem at21785 : job kept 21785 = true := by decide +kernel
theorem tested21785 : Done 21785 21786 := one at21785
theorem at21786p0 : part 21786 0 = true := by decide +kernel
theorem at21786p1 : part 21786 1 = true := by decide +kernel
theorem at21786p2 : part 21786 2 = true := by decide +kernel
theorem at21786p3 : part 21786 3 = true := by decide +kernel
theorem tested21786 : Done 21786 21787 := one (join at21786p0 at21786p1 at21786p2 at21786p3)
theorem at21787 : batch kept 21787 2 = true := by decide +kernel
theorem tested21787 : Done 21787 21789 := lane at21787
theorem at21789 : job kept 21789 = true := by decide +kernel
theorem tested21789 : Done 21789 21790 := one at21789
theorem at21790p0 : part 21790 0 = true := by decide +kernel
theorem at21790p1 : part 21790 1 = true := by decide +kernel
theorem at21790p2 : part 21790 2 = true := by decide +kernel
theorem at21790p3 : part 21790 3 = true := by decide +kernel
theorem tested21790 : Done 21790 21791 := one (join at21790p0 at21790p1 at21790p2 at21790p3)
theorem at21791 : job kept 21791 = true := by decide +kernel
theorem tested21791 : Done 21791 21792 := one at21791
theorem at21792 : job kept 21792 = true := by decide +kernel
theorem tested21792 : Done 21792 21793 := one at21792
theorem at21793p0 : part 21793 0 = true := by decide +kernel
theorem at21793p1 : part 21793 1 = true := by decide +kernel
theorem at21793p2 : part 21793 2 = true := by decide +kernel
theorem at21793p3 : part 21793 3 = true := by decide +kernel
theorem tested21793 : Done 21793 21794 := one (join at21793p0 at21793p1 at21793p2 at21793p3)
theorem at21794 : job kept 21794 = true := by decide +kernel
theorem tested21794 : Done 21794 21795 := one at21794
theorem at21795 : job kept 21795 = true := by decide +kernel
theorem tested21795 : Done 21795 21796 := one at21795
theorem at21796p0 : part 21796 0 = true := by decide +kernel
theorem at21796p1 : part 21796 1 = true := by decide +kernel
theorem at21796p2 : part 21796 2 = true := by decide +kernel
theorem at21796p3 : part 21796 3 = true := by decide +kernel
theorem tested21796 : Done 21796 21797 := one (join at21796p0 at21796p1 at21796p2 at21796p3)
theorem at21797 : batch kept 21797 2 = true := by decide +kernel
theorem tested21797 : Done 21797 21799 := lane at21797
theorem at21799 : job kept 21799 = true := by decide +kernel
theorem tested21799 : Done 21799 21800 := one at21799
theorem at21800 : job kept 21800 = true := by decide +kernel
theorem tested21800 : Done 21800 21801 := one at21800
theorem at21801p0 : part 21801 0 = true := by decide +kernel
theorem at21801p1 : part 21801 1 = true := by decide +kernel
theorem at21801p2 : part 21801 2 = true := by decide +kernel
theorem at21801p3 : part 21801 3 = true := by decide +kernel
theorem tested21801 : Done 21801 21802 := one (join at21801p0 at21801p1 at21801p2 at21801p3)
theorem at21802 : job kept 21802 = true := by decide +kernel
theorem tested21802 : Done 21802 21803 := one at21802
theorem at21803 : job kept 21803 = true := by decide +kernel
theorem tested21803 : Done 21803 21804 := one at21803
theorem at21804p0 : part 21804 0 = true := by decide +kernel
theorem at21804p1 : part 21804 1 = true := by decide +kernel
theorem at21804p2 : part 21804 2 = true := by decide +kernel
theorem at21804p3 : part 21804 3 = true := by decide +kernel
theorem tested21804 : Done 21804 21805 := one (join at21804p0 at21804p1 at21804p2 at21804p3)
theorem at21805 : job kept 21805 = true := by decide +kernel
theorem tested21805 : Done 21805 21806 := one at21805
theorem at21806 : job kept 21806 = true := by decide +kernel
theorem tested21806 : Done 21806 21807 := one at21806
theorem at21807 : job kept 21807 = true := by decide +kernel
theorem tested21807 : Done 21807 21808 := one at21807
theorem at21808 : job kept 21808 = true := by decide +kernel
theorem tested21808 : Done 21808 21809 := one at21808
theorem at21809 : job kept 21809 = true := by decide +kernel
theorem tested21809 : Done 21809 21810 := one at21809
theorem at21810 : job kept 21810 = true := by decide +kernel
theorem tested21810 : Done 21810 21811 := one at21810
theorem at21811 : job kept 21811 = true := by decide +kernel
theorem tested21811 : Done 21811 21812 := one at21811
theorem at21812 : job kept 21812 = true := by decide +kernel
theorem tested21812 : Done 21812 21813 := one at21812
theorem at21813 : job kept 21813 = true := by decide +kernel
theorem tested21813 : Done 21813 21814 := one at21813
theorem at21814p0 : part 21814 0 = true := by decide +kernel
theorem at21814p1 : part 21814 1 = true := by decide +kernel
theorem at21814p2 : part 21814 2 = true := by decide +kernel
theorem at21814p3 : part 21814 3 = true := by decide +kernel
theorem tested21814 : Done 21814 21815 := one (join at21814p0 at21814p1 at21814p2 at21814p3)
theorem at21815 : job kept 21815 = true := by decide +kernel
theorem tested21815 : Done 21815 21816 := one at21815
theorem at21816 : job kept 21816 = true := by decide +kernel
theorem tested21816 : Done 21816 21817 := one at21816
theorem at21817p0 : part 21817 0 = true := by decide +kernel
theorem at21817p1 : part 21817 1 = true := by decide +kernel
theorem at21817p2 : part 21817 2 = true := by decide +kernel
theorem at21817p3 : part 21817 3 = true := by decide +kernel
theorem tested21817 : Done 21817 21818 := one (join at21817p0 at21817p1 at21817p2 at21817p3)
theorem at21818 : batch kept 21818 2 = true := by decide +kernel
theorem tested21818 : Done 21818 21820 := lane at21818
theorem at21820p0 : part 21820 0 = true := by decide +kernel
theorem at21820p1 : part 21820 1 = true := by decide +kernel
theorem at21820p2 : part 21820 2 = true := by decide +kernel
theorem at21820p3 : part 21820 3 = true := by decide +kernel
theorem tested21820 : Done 21820 21821 := one (join at21820p0 at21820p1 at21820p2 at21820p3)
theorem at21821 : job kept 21821 = true := by decide +kernel
theorem tested21821 : Done 21821 21822 := one at21821
theorem at21822 : job kept 21822 = true := by decide +kernel
theorem tested21822 : Done 21822 21823 := one at21822
theorem at21823 : job kept 21823 = true := by decide +kernel
theorem tested21823 : Done 21823 21824 := one at21823
theorem at21824 : job kept 21824 = true := by decide +kernel
theorem tested21824 : Done 21824 21825 := one at21824
theorem at21825p0 : part 21825 0 = true := by decide +kernel
theorem at21825p1 : part 21825 1 = true := by decide +kernel
theorem at21825p2 : part 21825 2 = true := by decide +kernel
theorem at21825p3 : part 21825 3 = true := by decide +kernel
theorem tested21825 : Done 21825 21826 := one (join at21825p0 at21825p1 at21825p2 at21825p3)
theorem at21826p0 : part 21826 0 = true := by decide +kernel
theorem at21826p1 : part 21826 1 = true := by decide +kernel
theorem at21826p2 : part 21826 2 = true := by decide +kernel
theorem at21826p3 : part 21826 3 = true := by decide +kernel
theorem tested21826 : Done 21826 21827 := one (join at21826p0 at21826p1 at21826p2 at21826p3)
theorem at21827 : job kept 21827 = true := by decide +kernel
theorem tested21827 : Done 21827 21828 := one at21827
theorem at21828 : job kept 21828 = true := by decide +kernel
theorem tested21828 : Done 21828 21829 := one at21828
theorem at21829 : job kept 21829 = true := by decide +kernel
theorem tested21829 : Done 21829 21830 := one at21829
theorem at21830 : job kept 21830 = true := by decide +kernel
theorem tested21830 : Done 21830 21831 := one at21830
theorem at21831 : job kept 21831 = true := by decide +kernel
theorem tested21831 : Done 21831 21832 := one at21831
theorem at21832p0 : part 21832 0 = true := by decide +kernel
theorem at21832p1 : part 21832 1 = true := by decide +kernel
theorem at21832p2 : part 21832 2 = true := by decide +kernel
theorem at21832p3 : part 21832 3 = true := by decide +kernel
theorem tested21832 : Done 21832 21833 := one (join at21832p0 at21832p1 at21832p2 at21832p3)
theorem at21833 : job kept 21833 = true := by decide +kernel
theorem tested21833 : Done 21833 21834 := one at21833
theorem at21834 : job kept 21834 = true := by decide +kernel
theorem tested21834 : Done 21834 21835 := one at21834
theorem at21835 : job kept 21835 = true := by decide +kernel
theorem tested21835 : Done 21835 21836 := one at21835
theorem at21836 : batch kept 21836 2 = true := by decide +kernel
theorem tested21836 : Done 21836 21838 := lane at21836
theorem at21838 : job kept 21838 = true := by decide +kernel
theorem tested21838 : Done 21838 21839 := one at21838
theorem at21839 : job kept 21839 = true := by decide +kernel
theorem tested21839 : Done 21839 21840 := one at21839
theorem at21840 : job kept 21840 = true := by decide +kernel
theorem tested21840 : Done 21840 21841 := one at21840
theorem at21841p0 : part 21841 0 = true := by decide +kernel
theorem at21841p1 : part 21841 1 = true := by decide +kernel
theorem at21841p2 : part 21841 2 = true := by decide +kernel
theorem at21841p3 : part 21841 3 = true := by decide +kernel
theorem tested21841 : Done 21841 21842 := one (join at21841p0 at21841p1 at21841p2 at21841p3)
theorem at21842 : batch kept 21842 2 = true := by decide +kernel
theorem tested21842 : Done 21842 21844 := lane at21842
theorem at21844p0 : part 21844 0 = true := by decide +kernel
theorem at21844p1 : part 21844 1 = true := by decide +kernel
theorem at21844p2 : part 21844 2 = true := by decide +kernel
theorem at21844p3 : part 21844 3 = true := by decide +kernel
theorem tested21844 : Done 21844 21845 := one (join at21844p0 at21844p1 at21844p2 at21844p3)
theorem at21845 : job kept 21845 = true := by decide +kernel
theorem tested21845 : Done 21845 21846 := one at21845
theorem at21846 : job kept 21846 = true := by decide +kernel
theorem tested21846 : Done 21846 21847 := one at21846
theorem at21847 : job kept 21847 = true := by decide +kernel
theorem tested21847 : Done 21847 21848 := one at21847
theorem at21848 : job kept 21848 = true := by decide +kernel
theorem tested21848 : Done 21848 21849 := one at21848
theorem at21849p0 : part 21849 0 = true := by decide +kernel
theorem at21849p1 : part 21849 1 = true := by decide +kernel
theorem at21849p2 : part 21849 2 = true := by decide +kernel
theorem at21849p3 : part 21849 3 = true := by decide +kernel
theorem tested21849 : Done 21849 21850 := one (join at21849p0 at21849p1 at21849p2 at21849p3)
theorem at21850 : job kept 21850 = true := by decide +kernel
theorem tested21850 : Done 21850 21851 := one at21850
theorem at21851 : job kept 21851 = true := by decide +kernel
theorem tested21851 : Done 21851 21852 := one at21851
theorem at21852 : job kept 21852 = true := by decide +kernel
theorem tested21852 : Done 21852 21853 := one at21852
theorem at21853 : job kept 21853 = true := by decide +kernel
theorem tested21853 : Done 21853 21854 := one at21853
theorem at21854 : job kept 21854 = true := by decide +kernel
theorem tested21854 : Done 21854 21855 := one at21854
theorem at21855 : job kept 21855 = true := by decide +kernel
theorem tested21855 : Done 21855 21856 := one at21855
theorem at21856p0 : part 21856 0 = true := by decide +kernel
theorem at21856p1 : part 21856 1 = true := by decide +kernel
theorem at21856p2 : part 21856 2 = true := by decide +kernel
theorem at21856p3 : part 21856 3 = true := by decide +kernel
theorem tested21856 : Done 21856 21857 := one (join at21856p0 at21856p1 at21856p2 at21856p3)
theorem at21857 : job kept 21857 = true := by decide +kernel
theorem tested21857 : Done 21857 21858 := one at21857
theorem at21858 : job kept 21858 = true := by decide +kernel
theorem tested21858 : Done 21858 21859 := one at21858
theorem at21859 : job kept 21859 = true := by decide +kernel
theorem tested21859 : Done 21859 21860 := one at21859
theorem at21860 : job kept 21860 = true := by decide +kernel
theorem tested21860 : Done 21860 21861 := one at21860
theorem at21861 : job kept 21861 = true := by decide +kernel
theorem tested21861 : Done 21861 21862 := one at21861
theorem at21862 : job kept 21862 = true := by decide +kernel
theorem tested21862 : Done 21862 21863 := one at21862
theorem at21863 : job kept 21863 = true := by decide +kernel
theorem tested21863 : Done 21863 21864 := one at21863
theorem at21864 : job kept 21864 = true := by decide +kernel
theorem tested21864 : Done 21864 21865 := one at21864
theorem at21865p0 : part 21865 0 = true := by decide +kernel
theorem at21865p1 : part 21865 1 = true := by decide +kernel
theorem at21865p2 : part 21865 2 = true := by decide +kernel
theorem at21865p3 : part 21865 3 = true := by decide +kernel
theorem tested21865 : Done 21865 21866 := one (join at21865p0 at21865p1 at21865p2 at21865p3)
theorem at21866 : job kept 21866 = true := by decide +kernel
theorem tested21866 : Done 21866 21867 := one at21866

theorem page21698 : Done 21698 21867 :=
  (pair (pair (pair (pair (pair (pair (pair tested21698 tested21699) (pair tested21700 (pair tested21701 tested21702))) (pair (pair tested21703 tested21704) (pair tested21705 (pair tested21706 tested21707)))) (pair (pair (pair tested21708 tested21709) (pair tested21710 (pair tested21712 tested21713))) (pair (pair tested21714 tested21715) (pair tested21716 (pair tested21717 tested21718))))) (pair (pair (pair (pair tested21719 tested21720) (pair tested21721 (pair tested21722 tested21723))) (pair (pair tested21724 tested21725) (pair tested21726 (pair tested21727 tested21728)))) (pair (pair (pair tested21729 tested21730) (pair tested21731 (pair tested21732 tested21733))) (pair (pair tested21734 tested21735) (pair tested21736 (pair tested21737 tested21738)))))) (pair (pair (pair (pair (pair tested21739 tested21740) (pair tested21741 (pair tested21742 tested21743))) (pair (pair tested21744 tested21745) (pair tested21746 (pair tested21748 tested21749)))) (pair (pair (pair tested21750 tested21751) (pair tested21752 (pair tested21753 tested21754))) (pair (pair tested21755 tested21756) (pair tested21757 (pair tested21758 tested21759))))) (pair (pair (pair (pair tested21760 tested21761) (pair tested21762 (pair tested21763 tested21764))) (pair (pair tested21765 tested21766) (pair tested21767 (pair tested21768 tested21769)))) (pair (pair (pair tested21770 tested21771) (pair tested21772 (pair tested21773 tested21774))) (pair (pair tested21775 tested21776) (pair tested21777 (pair tested21778 tested21779))))))) (pair (pair (pair (pair (pair (pair tested21780 tested21781) (pair tested21782 (pair tested21784 tested21785))) (pair (pair tested21786 tested21787) (pair tested21789 (pair tested21790 tested21791)))) (pair (pair (pair tested21792 tested21793) (pair tested21794 (pair tested21795 tested21796))) (pair (pair tested21797 tested21799) (pair tested21800 (pair tested21801 tested21802))))) (pair (pair (pair (pair tested21803 tested21804) (pair tested21805 (pair tested21806 tested21807))) (pair (pair tested21808 tested21809) (pair tested21810 (pair tested21811 tested21812)))) (pair (pair (pair tested21813 tested21814) (pair tested21815 (pair tested21816 tested21817))) (pair (pair tested21818 tested21820) (pair tested21821 (pair tested21822 tested21823)))))) (pair (pair (pair (pair (pair tested21824 tested21825) (pair tested21826 (pair tested21827 tested21828))) (pair (pair tested21829 tested21830) (pair tested21831 (pair tested21832 tested21833)))) (pair (pair (pair tested21834 tested21835) (pair tested21836 (pair tested21838 tested21839))) (pair (pair tested21840 tested21841) (pair tested21842 (pair tested21844 tested21845))))) (pair (pair (pair (pair tested21846 tested21847) (pair tested21848 (pair tested21849 tested21850))) (pair (pair tested21851 tested21852) (pair tested21853 (pair tested21854 tested21855)))) (pair (pair (pair tested21856 tested21857) (pair tested21858 (pair tested21859 tested21860))) (pair (pair tested21861 (pair tested21862 tested21863)) (pair tested21864 (pair tested21865 tested21866))))))))

end A366724.Junco
#print axioms A366724.Junco.page21698
