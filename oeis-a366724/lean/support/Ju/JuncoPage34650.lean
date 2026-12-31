import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at34650 : job kept 34650 = true := by decide +kernel
theorem tested34650 : Done 34650 34651 := one at34650
theorem at34651 : job kept 34651 = true := by decide +kernel
theorem tested34651 : Done 34651 34652 := one at34651
theorem at34652 : batch kept 34652 2 = true := by decide +kernel
theorem tested34652 : Done 34652 34654 := lane at34652
theorem at34654p0 : part 34654 0 = true := by decide +kernel
theorem at34654p1 : part 34654 1 = true := by decide +kernel
theorem at34654p2 : part 34654 2 = true := by decide +kernel
theorem at34654p3 : part 34654 3 = true := by decide +kernel
theorem tested34654 : Done 34654 34655 := one (join at34654p0 at34654p1 at34654p2 at34654p3)
theorem at34655 : job kept 34655 = true := by decide +kernel
theorem tested34655 : Done 34655 34656 := one at34655
theorem at34656p0 : part 34656 0 = true := by decide +kernel
theorem at34656p1 : part 34656 1 = true := by decide +kernel
theorem at34656p2 : part 34656 2 = true := by decide +kernel
theorem at34656p3 : part 34656 3 = true := by decide +kernel
theorem tested34656 : Done 34656 34657 := one (join at34656p0 at34656p1 at34656p2 at34656p3)
theorem at34657p0 : part 34657 0 = true := by decide +kernel
theorem at34657p1 : part 34657 1 = true := by decide +kernel
theorem at34657p2 : part 34657 2 = true := by decide +kernel
theorem at34657p3 : part 34657 3 = true := by decide +kernel
theorem tested34657 : Done 34657 34658 := one (join at34657p0 at34657p1 at34657p2 at34657p3)
theorem at34658 : job kept 34658 = true := by decide +kernel
theorem tested34658 : Done 34658 34659 := one at34658
theorem at34659 : job kept 34659 = true := by decide +kernel
theorem tested34659 : Done 34659 34660 := one at34659
theorem at34660p0 : part 34660 0 = true := by decide +kernel
theorem at34660p1 : part 34660 1 = true := by decide +kernel
theorem at34660p2 : part 34660 2 = true := by decide +kernel
theorem at34660p3 : part 34660 3 = true := by decide +kernel
theorem tested34660 : Done 34660 34661 := one (join at34660p0 at34660p1 at34660p2 at34660p3)
theorem at34661 : batch kept 34661 2 = true := by decide +kernel
theorem tested34661 : Done 34661 34663 := lane at34661
theorem at34663 : job kept 34663 = true := by decide +kernel
theorem tested34663 : Done 34663 34664 := one at34663
theorem at34664 : job kept 34664 = true := by decide +kernel
theorem tested34664 : Done 34664 34665 := one at34664
theorem at34665p0 : part 34665 0 = true := by decide +kernel
theorem at34665p1 : part 34665 1 = true := by decide +kernel
theorem at34665p2 : part 34665 2 = true := by decide +kernel
theorem at34665p3 : part 34665 3 = true := by decide +kernel
theorem tested34665 : Done 34665 34666 := one (join at34665p0 at34665p1 at34665p2 at34665p3)
theorem at34666p0 : part 34666 0 = true := by decide +kernel
theorem at34666p1 : part 34666 1 = true := by decide +kernel
theorem at34666p2 : part 34666 2 = true := by decide +kernel
theorem at34666p3 : part 34666 3 = true := by decide +kernel
theorem tested34666 : Done 34666 34667 := one (join at34666p0 at34666p1 at34666p2 at34666p3)
theorem at34667 : batch kept 34667 2 = true := by decide +kernel
theorem tested34667 : Done 34667 34669 := lane at34667
theorem at34669 : job kept 34669 = true := by decide +kernel
theorem tested34669 : Done 34669 34670 := one at34669
theorem at34670 : job kept 34670 = true := by decide +kernel
theorem tested34670 : Done 34670 34671 := one at34670
theorem at34671 : job kept 34671 = true := by decide +kernel
theorem tested34671 : Done 34671 34672 := one at34671
theorem at34672p0 : part 34672 0 = true := by decide +kernel
theorem at34672p1 : part 34672 1 = true := by decide +kernel
theorem at34672p2 : part 34672 2 = true := by decide +kernel
theorem at34672p3 : part 34672 3 = true := by decide +kernel
theorem tested34672 : Done 34672 34673 := one (join at34672p0 at34672p1 at34672p2 at34672p3)
theorem at34673 : job kept 34673 = true := by decide +kernel
theorem tested34673 : Done 34673 34674 := one at34673
theorem at34674 : job kept 34674 = true := by decide +kernel
theorem tested34674 : Done 34674 34675 := one at34674
theorem at34675 : job kept 34675 = true := by decide +kernel
theorem tested34675 : Done 34675 34676 := one at34675
theorem at34676 : job kept 34676 = true := by decide +kernel
theorem tested34676 : Done 34676 34677 := one at34676
theorem at34677 : job kept 34677 = true := by decide +kernel
theorem tested34677 : Done 34677 34678 := one at34677
theorem at34678 : job kept 34678 = true := by decide +kernel
theorem tested34678 : Done 34678 34679 := one at34678
theorem at34679 : job kept 34679 = true := by decide +kernel
theorem tested34679 : Done 34679 34680 := one at34679
theorem at34680p0 : part 34680 0 = true := by decide +kernel
theorem at34680p1 : part 34680 1 = true := by decide +kernel
theorem at34680p2 : part 34680 2 = true := by decide +kernel
theorem at34680p3 : part 34680 3 = true := by decide +kernel
theorem tested34680 : Done 34680 34681 := one (join at34680p0 at34680p1 at34680p2 at34680p3)
theorem at34681p0 : part 34681 0 = true := by decide +kernel
theorem at34681p1 : part 34681 1 = true := by decide +kernel
theorem at34681p2 : part 34681 2 = true := by decide +kernel
theorem at34681p3 : part 34681 3 = true := by decide +kernel
theorem tested34681 : Done 34681 34682 := one (join at34681p0 at34681p1 at34681p2 at34681p3)
theorem at34682 : batch kept 34682 2 = true := by decide +kernel
theorem tested34682 : Done 34682 34684 := lane at34682
theorem at34684p0 : part 34684 0 = true := by decide +kernel
theorem at34684p1 : part 34684 1 = true := by decide +kernel
theorem at34684p2 : part 34684 2 = true := by decide +kernel
theorem at34684p3 : part 34684 3 = true := by decide +kernel
theorem tested34684 : Done 34684 34685 := one (join at34684p0 at34684p1 at34684p2 at34684p3)
theorem at34685 : job kept 34685 = true := by decide +kernel
theorem tested34685 : Done 34685 34686 := one at34685
theorem at34686 : job kept 34686 = true := by decide +kernel
theorem tested34686 : Done 34686 34687 := one at34686
theorem at34687 : job kept 34687 = true := by decide +kernel
theorem tested34687 : Done 34687 34688 := one at34687
theorem at34688 : job kept 34688 = true := by decide +kernel
theorem tested34688 : Done 34688 34689 := one at34688
theorem at34689p0 : part 34689 0 = true := by decide +kernel
theorem at34689p1 : part 34689 1 = true := by decide +kernel
theorem at34689p2 : part 34689 2 = true := by decide +kernel
theorem at34689p3 : part 34689 3 = true := by decide +kernel
theorem tested34689 : Done 34689 34690 := one (join at34689p0 at34689p1 at34689p2 at34689p3)
theorem at34690 : job kept 34690 = true := by decide +kernel
theorem tested34690 : Done 34690 34691 := one at34690
theorem at34691 : job kept 34691 = true := by decide +kernel
theorem tested34691 : Done 34691 34692 := one at34691
theorem at34692 : job kept 34692 = true := by decide +kernel
theorem tested34692 : Done 34692 34693 := one at34692
theorem at34693 : job kept 34693 = true := by decide +kernel
theorem tested34693 : Done 34693 34694 := one at34693
theorem at34694 : job kept 34694 = true := by decide +kernel
theorem tested34694 : Done 34694 34695 := one at34694
theorem at34695 : job kept 34695 = true := by decide +kernel
theorem tested34695 : Done 34695 34696 := one at34695
theorem at34696p0 : part 34696 0 = true := by decide +kernel
theorem at34696p1 : part 34696 1 = true := by decide +kernel
theorem at34696p2 : part 34696 2 = true := by decide +kernel
theorem at34696p3 : part 34696 3 = true := by decide +kernel
theorem tested34696 : Done 34696 34697 := one (join at34696p0 at34696p1 at34696p2 at34696p3)
theorem at34697 : job kept 34697 = true := by decide +kernel
theorem tested34697 : Done 34697 34698 := one at34697
theorem at34698 : job kept 34698 = true := by decide +kernel
theorem tested34698 : Done 34698 34699 := one at34698
theorem at34699 : job kept 34699 = true := by decide +kernel
theorem tested34699 : Done 34699 34700 := one at34699
theorem at34700 : job kept 34700 = true := by decide +kernel
theorem tested34700 : Done 34700 34701 := one at34700
theorem at34701 : job kept 34701 = true := by decide +kernel
theorem tested34701 : Done 34701 34702 := one at34701
theorem at34702 : job kept 34702 = true := by decide +kernel
theorem tested34702 : Done 34702 34703 := one at34702
theorem at34703 : job kept 34703 = true := by decide +kernel
theorem tested34703 : Done 34703 34704 := one at34703
theorem at34704 : job kept 34704 = true := by decide +kernel
theorem tested34704 : Done 34704 34705 := one at34704
theorem at34705p0 : part 34705 0 = true := by decide +kernel
theorem at34705p1 : part 34705 1 = true := by decide +kernel
theorem at34705p2 : part 34705 2 = true := by decide +kernel
theorem at34705p3 : part 34705 3 = true := by decide +kernel
theorem tested34705 : Done 34705 34706 := one (join at34705p0 at34705p1 at34705p2 at34705p3)
theorem at34706 : batch kept 34706 2 = true := by decide +kernel
theorem tested34706 : Done 34706 34708 := lane at34706
theorem at34708p0 : part 34708 0 = true := by decide +kernel
theorem at34708p1 : part 34708 1 = true := by decide +kernel
theorem at34708p2 : part 34708 2 = true := by decide +kernel
theorem at34708p3 : part 34708 3 = true := by decide +kernel
theorem tested34708 : Done 34708 34709 := one (join at34708p0 at34708p1 at34708p2 at34708p3)
theorem at34709 : job kept 34709 = true := by decide +kernel
theorem tested34709 : Done 34709 34710 := one at34709
theorem at34710 : job kept 34710 = true := by decide +kernel
theorem tested34710 : Done 34710 34711 := one at34710
theorem at34711 : job kept 34711 = true := by decide +kernel
theorem tested34711 : Done 34711 34712 := one at34711
theorem at34712 : job kept 34712 = true := by decide +kernel
theorem tested34712 : Done 34712 34713 := one at34712
theorem at34713 : job kept 34713 = true := by decide +kernel
theorem tested34713 : Done 34713 34714 := one at34713
theorem at34714p0 : part 34714 0 = true := by decide +kernel
theorem at34714p1 : part 34714 1 = true := by decide +kernel
theorem at34714p2 : part 34714 2 = true := by decide +kernel
theorem at34714p3 : part 34714 3 = true := by decide +kernel
theorem tested34714 : Done 34714 34715 := one (join at34714p0 at34714p1 at34714p2 at34714p3)
theorem at34715 : job kept 34715 = true := by decide +kernel
theorem tested34715 : Done 34715 34716 := one at34715
theorem at34716 : job kept 34716 = true := by decide +kernel
theorem tested34716 : Done 34716 34717 := one at34716
theorem at34717 : batch kept 34717 2 = true := by decide +kernel
theorem tested34717 : Done 34717 34719 := lane at34717
theorem at34719 : job kept 34719 = true := by decide +kernel
theorem tested34719 : Done 34719 34720 := one at34719
theorem at34720p0 : part 34720 0 = true := by decide +kernel
theorem at34720p1 : part 34720 1 = true := by decide +kernel
theorem at34720p2 : part 34720 2 = true := by decide +kernel
theorem at34720p3 : part 34720 3 = true := by decide +kernel
theorem tested34720 : Done 34720 34721 := one (join at34720p0 at34720p1 at34720p2 at34720p3)
theorem at34721 : job kept 34721 = true := by decide +kernel
theorem tested34721 : Done 34721 34722 := one at34721
theorem at34722 : job kept 34722 = true := by decide +kernel
theorem tested34722 : Done 34722 34723 := one at34722
theorem at34723 : job kept 34723 = true := by decide +kernel
theorem tested34723 : Done 34723 34724 := one at34723
theorem at34724 : job kept 34724 = true := by decide +kernel
theorem tested34724 : Done 34724 34725 := one at34724
theorem at34725 : job kept 34725 = true := by decide +kernel
theorem tested34725 : Done 34725 34726 := one at34725
theorem at34726p0 : part 34726 0 = true := by decide +kernel
theorem at34726p1 : part 34726 1 = true := by decide +kernel
theorem at34726p2 : part 34726 2 = true := by decide +kernel
theorem at34726p3 : part 34726 3 = true := by decide +kernel
theorem tested34726 : Done 34726 34727 := one (join at34726p0 at34726p1 at34726p2 at34726p3)
theorem at34727 : job kept 34727 = true := by decide +kernel
theorem tested34727 : Done 34727 34728 := one at34727
theorem at34728 : job kept 34728 = true := by decide +kernel
theorem tested34728 : Done 34728 34729 := one at34728
theorem at34729p0 : part 34729 0 = true := by decide +kernel
theorem at34729p1 : part 34729 1 = true := by decide +kernel
theorem at34729p2 : part 34729 2 = true := by decide +kernel
theorem at34729p3 : part 34729 3 = true := by decide +kernel
theorem tested34729 : Done 34729 34730 := one (join at34729p0 at34729p1 at34729p2 at34729p3)
theorem at34730 : batch kept 34730 2 = true := by decide +kernel
theorem tested34730 : Done 34730 34732 := lane at34730
theorem at34732 : job kept 34732 = true := by decide +kernel
theorem tested34732 : Done 34732 34733 := one at34732
theorem at34733 : job kept 34733 = true := by decide +kernel
theorem tested34733 : Done 34733 34734 := one at34733
theorem at34734 : job kept 34734 = true := by decide +kernel
theorem tested34734 : Done 34734 34735 := one at34734
theorem at34735 : job kept 34735 = true := by decide +kernel
theorem tested34735 : Done 34735 34736 := one at34735
theorem at34736 : job kept 34736 = true := by decide +kernel
theorem tested34736 : Done 34736 34737 := one at34736
theorem at34737 : job kept 34737 = true := by decide +kernel
theorem tested34737 : Done 34737 34738 := one at34737
theorem at34738 : job kept 34738 = true := by decide +kernel
theorem tested34738 : Done 34738 34739 := one at34738
theorem at34739 : job kept 34739 = true := by decide +kernel
theorem tested34739 : Done 34739 34740 := one at34739
theorem at34740p0 : part 34740 0 = true := by decide +kernel
theorem at34740p1 : part 34740 1 = true := by decide +kernel
theorem at34740p2 : part 34740 2 = true := by decide +kernel
theorem at34740p3 : part 34740 3 = true := by decide +kernel
theorem tested34740 : Done 34740 34741 := one (join at34740p0 at34740p1 at34740p2 at34740p3)
theorem at34741 : job kept 34741 = true := by decide +kernel
theorem tested34741 : Done 34741 34742 := one at34741
theorem at34742 : batch kept 34742 2 = true := by decide +kernel
theorem tested34742 : Done 34742 34744 := lane at34742
theorem at34744p0 : part 34744 0 = true := by decide +kernel
theorem at34744p1 : part 34744 1 = true := by decide +kernel
theorem at34744p2 : part 34744 2 = true := by decide +kernel
theorem at34744p3 : part 34744 3 = true := by decide +kernel
theorem tested34744 : Done 34744 34745 := one (join at34744p0 at34744p1 at34744p2 at34744p3)
theorem at34745 : job kept 34745 = true := by decide +kernel
theorem tested34745 : Done 34745 34746 := one at34745
theorem at34746 : job kept 34746 = true := by decide +kernel
theorem tested34746 : Done 34746 34747 := one at34746
theorem at34747 : job kept 34747 = true := by decide +kernel
theorem tested34747 : Done 34747 34748 := one at34747
theorem at34748 : job kept 34748 = true := by decide +kernel
theorem tested34748 : Done 34748 34749 := one at34748
theorem at34749 : job kept 34749 = true := by decide +kernel
theorem tested34749 : Done 34749 34750 := one at34749
theorem at34750p0 : part 34750 0 = true := by decide +kernel
theorem at34750p1 : part 34750 1 = true := by decide +kernel
theorem at34750p2 : part 34750 2 = true := by decide +kernel
theorem at34750p3 : part 34750 3 = true := by decide +kernel
theorem tested34750 : Done 34750 34751 := one (join at34750p0 at34750p1 at34750p2 at34750p3)
theorem at34751 : job kept 34751 = true := by decide +kernel
theorem tested34751 : Done 34751 34752 := one at34751
theorem at34752 : job kept 34752 = true := by decide +kernel
theorem tested34752 : Done 34752 34753 := one at34752
theorem at34753p0 : part 34753 0 = true := by decide +kernel
theorem at34753p1 : part 34753 1 = true := by decide +kernel
theorem at34753p2 : part 34753 2 = true := by decide +kernel
theorem at34753p3 : part 34753 3 = true := by decide +kernel
theorem tested34753 : Done 34753 34754 := one (join at34753p0 at34753p1 at34753p2 at34753p3)
theorem at34754 : job kept 34754 = true := by decide +kernel
theorem tested34754 : Done 34754 34755 := one at34754
theorem at34755 : job kept 34755 = true := by decide +kernel
theorem tested34755 : Done 34755 34756 := one at34755
theorem at34756p0 : part 34756 0 = true := by decide +kernel
theorem at34756p1 : part 34756 1 = true := by decide +kernel
theorem at34756p2 : part 34756 2 = true := by decide +kernel
theorem at34756p3 : part 34756 3 = true := by decide +kernel
theorem tested34756 : Done 34756 34757 := one (join at34756p0 at34756p1 at34756p2 at34756p3)
theorem at34757 : batch kept 34757 2 = true := by decide +kernel
theorem tested34757 : Done 34757 34759 := lane at34757
theorem at34759 : job kept 34759 = true := by decide +kernel
theorem tested34759 : Done 34759 34760 := one at34759
theorem at34760 : job kept 34760 = true := by decide +kernel
theorem tested34760 : Done 34760 34761 := one at34760
theorem at34761p0 : part 34761 0 = true := by decide +kernel
theorem at34761p1 : part 34761 1 = true := by decide +kernel
theorem at34761p2 : part 34761 2 = true := by decide +kernel
theorem at34761p3 : part 34761 3 = true := by decide +kernel
theorem tested34761 : Done 34761 34762 := one (join at34761p0 at34761p1 at34761p2 at34761p3)
theorem at34762 : job kept 34762 = true := by decide +kernel
theorem tested34762 : Done 34762 34763 := one at34762
theorem at34763 : job kept 34763 = true := by decide +kernel
theorem tested34763 : Done 34763 34764 := one at34763
theorem at34764p0 : part 34764 0 = true := by decide +kernel
theorem at34764p1 : part 34764 1 = true := by decide +kernel
theorem at34764p2 : part 34764 2 = true := by decide +kernel
theorem at34764p3 : part 34764 3 = true := by decide +kernel
theorem tested34764 : Done 34764 34765 := one (join at34764p0 at34764p1 at34764p2 at34764p3)
theorem at34765 : job kept 34765 = true := by decide +kernel
theorem tested34765 : Done 34765 34766 := one at34765
theorem at34766 : batch kept 34766 2 = true := by decide +kernel
theorem tested34766 : Done 34766 34768 := lane at34766
theorem at34768p0 : part 34768 0 = true := by decide +kernel
theorem at34768p1 : part 34768 1 = true := by decide +kernel
theorem at34768p2 : part 34768 2 = true := by decide +kernel
theorem at34768p3 : part 34768 3 = true := by decide +kernel
theorem tested34768 : Done 34768 34769 := one (join at34768p0 at34768p1 at34768p2 at34768p3)
theorem at34769 : job kept 34769 = true := by decide +kernel
theorem tested34769 : Done 34769 34770 := one at34769
theorem at34770 : job kept 34770 = true := by decide +kernel
theorem tested34770 : Done 34770 34771 := one at34770
theorem at34771 : job kept 34771 = true := by decide +kernel
theorem tested34771 : Done 34771 34772 := one at34771
theorem at34772 : batch kept 34772 2 = true := by decide +kernel
theorem tested34772 : Done 34772 34774 := lane at34772
theorem at34774p0 : part 34774 0 = true := by decide +kernel
theorem at34774p1 : part 34774 1 = true := by decide +kernel
theorem at34774p2 : part 34774 2 = true := by decide +kernel
theorem at34774p3 : part 34774 3 = true := by decide +kernel
theorem tested34774 : Done 34774 34775 := one (join at34774p0 at34774p1 at34774p2 at34774p3)
theorem at34775 : job kept 34775 = true := by decide +kernel
theorem tested34775 : Done 34775 34776 := one at34775
theorem at34776 : job kept 34776 = true := by decide +kernel
theorem tested34776 : Done 34776 34777 := one at34776
theorem at34777p0 : part 34777 0 = true := by decide +kernel
theorem at34777p1 : part 34777 1 = true := by decide +kernel
theorem at34777p2 : part 34777 2 = true := by decide +kernel
theorem at34777p3 : part 34777 3 = true := by decide +kernel
theorem tested34777 : Done 34777 34778 := one (join at34777p0 at34777p1 at34777p2 at34777p3)
theorem at34778 : batch kept 34778 2 = true := by decide +kernel
theorem tested34778 : Done 34778 34780 := lane at34778
theorem at34780p0 : part 34780 0 = true := by decide +kernel
theorem at34780p1 : part 34780 1 = true := by decide +kernel
theorem at34780p2 : part 34780 2 = true := by decide +kernel
theorem at34780p3 : part 34780 3 = true := by decide +kernel
theorem tested34780 : Done 34780 34781 := one (join at34780p0 at34780p1 at34780p2 at34780p3)
theorem at34781 : job kept 34781 = true := by decide +kernel
theorem tested34781 : Done 34781 34782 := one at34781
theorem at34782 : job kept 34782 = true := by decide +kernel
theorem tested34782 : Done 34782 34783 := one at34782
theorem at34783 : job kept 34783 = true := by decide +kernel
theorem tested34783 : Done 34783 34784 := one at34783
theorem at34784 : job kept 34784 = true := by decide +kernel
theorem tested34784 : Done 34784 34785 := one at34784
theorem at34785p0 : part 34785 0 = true := by decide +kernel
theorem at34785p1 : part 34785 1 = true := by decide +kernel
theorem at34785p2 : part 34785 2 = true := by decide +kernel
theorem at34785p3 : part 34785 3 = true := by decide +kernel
theorem tested34785 : Done 34785 34786 := one (join at34785p0 at34785p1 at34785p2 at34785p3)
theorem at34786p0 : part 34786 0 = true := by decide +kernel
theorem at34786p1 : part 34786 1 = true := by decide +kernel
theorem at34786p2 : part 34786 2 = true := by decide +kernel
theorem at34786p3 : part 34786 3 = true := by decide +kernel
theorem tested34786 : Done 34786 34787 := one (join at34786p0 at34786p1 at34786p2 at34786p3)
theorem at34787 : job kept 34787 = true := by decide +kernel
theorem tested34787 : Done 34787 34788 := one at34787
theorem at34788 : job kept 34788 = true := by decide +kernel
theorem tested34788 : Done 34788 34789 := one at34788
theorem at34789 : job kept 34789 = true := by decide +kernel
theorem tested34789 : Done 34789 34790 := one at34789
theorem at34790 : job kept 34790 = true := by decide +kernel
theorem tested34790 : Done 34790 34791 := one at34790
theorem at34791 : job kept 34791 = true := by decide +kernel
theorem tested34791 : Done 34791 34792 := one at34791
theorem at34792p0 : part 34792 0 = true := by decide +kernel
theorem at34792p1 : part 34792 1 = true := by decide +kernel
theorem at34792p2 : part 34792 2 = true := by decide +kernel
theorem at34792p3 : part 34792 3 = true := by decide +kernel
theorem tested34792 : Done 34792 34793 := one (join at34792p0 at34792p1 at34792p2 at34792p3)
theorem at34793 : job kept 34793 = true := by decide +kernel
theorem tested34793 : Done 34793 34794 := one at34793
theorem at34794 : job kept 34794 = true := by decide +kernel
theorem tested34794 : Done 34794 34795 := one at34794
theorem at34795 : job kept 34795 = true := by decide +kernel
theorem tested34795 : Done 34795 34796 := one at34795
theorem at34796 : job kept 34796 = true := by decide +kernel
theorem tested34796 : Done 34796 34797 := one at34796
theorem at34797 : job kept 34797 = true := by decide +kernel
theorem tested34797 : Done 34797 34798 := one at34797
theorem at34798 : job kept 34798 = true := by decide +kernel
theorem tested34798 : Done 34798 34799 := one at34798
theorem at34799 : job kept 34799 = true := by decide +kernel
theorem tested34799 : Done 34799 34800 := one at34799
theorem at34800 : job kept 34800 = true := by decide +kernel
theorem tested34800 : Done 34800 34801 := one at34800
theorem at34801p0 : part 34801 0 = true := by decide +kernel
theorem at34801p1 : part 34801 1 = true := by decide +kernel
theorem at34801p2 : part 34801 2 = true := by decide +kernel
theorem at34801p3 : part 34801 3 = true := by decide +kernel
theorem tested34801 : Done 34801 34802 := one (join at34801p0 at34801p1 at34801p2 at34801p3)
theorem at34802 : batch kept 34802 2 = true := by decide +kernel
theorem tested34802 : Done 34802 34804 := lane at34802
theorem at34804p0 : part 34804 0 = true := by decide +kernel
theorem at34804p1 : part 34804 1 = true := by decide +kernel
theorem at34804p2 : part 34804 2 = true := by decide +kernel
theorem at34804p3 : part 34804 3 = true := by decide +kernel
theorem tested34804 : Done 34804 34805 := one (join at34804p0 at34804p1 at34804p2 at34804p3)
theorem at34805 : job kept 34805 = true := by decide +kernel
theorem tested34805 : Done 34805 34806 := one at34805
theorem at34806 : job kept 34806 = true := by decide +kernel
theorem tested34806 : Done 34806 34807 := one at34806
theorem at34807 : batch kept 34807 2 = true := by decide +kernel
theorem tested34807 : Done 34807 34809 := lane at34807
theorem at34809p0 : part 34809 0 = true := by decide +kernel
theorem at34809p1 : part 34809 1 = true := by decide +kernel
theorem at34809p2 : part 34809 2 = true := by decide +kernel
theorem at34809p3 : part 34809 3 = true := by decide +kernel
theorem tested34809 : Done 34809 34810 := one (join at34809p0 at34809p1 at34809p2 at34809p3)
theorem at34810p0 : part 34810 0 = true := by decide +kernel
theorem at34810p1 : part 34810 1 = true := by decide +kernel
theorem at34810p2 : part 34810 2 = true := by decide +kernel
theorem at34810p3 : part 34810 3 = true := by decide +kernel
theorem tested34810 : Done 34810 34811 := one (join at34810p0 at34810p1 at34810p2 at34810p3)
theorem at34811 : job kept 34811 = true := by decide +kernel
theorem tested34811 : Done 34811 34812 := one at34811
theorem at34812 : job kept 34812 = true := by decide +kernel
theorem tested34812 : Done 34812 34813 := one at34812
theorem at34813 : job kept 34813 = true := by decide +kernel
theorem tested34813 : Done 34813 34814 := one at34813
theorem at34814 : batch kept 34814 2 = true := by decide +kernel
theorem tested34814 : Done 34814 34816 := lane at34814
theorem at34816p0 : part 34816 0 = true := by decide +kernel
theorem at34816p1 : part 34816 1 = true := by decide +kernel
theorem at34816p2 : part 34816 2 = true := by decide +kernel
theorem at34816p3 : part 34816 3 = true := by decide +kernel
theorem tested34816 : Done 34816 34817 := one (join at34816p0 at34816p1 at34816p2 at34816p3)
theorem at34817 : job kept 34817 = true := by decide +kernel
theorem tested34817 : Done 34817 34818 := one at34817
theorem at34818 : job kept 34818 = true := by decide +kernel
theorem tested34818 : Done 34818 34819 := one at34818
theorem at34819 : job kept 34819 = true := by decide +kernel
theorem tested34819 : Done 34819 34820 := one at34819
theorem at34820 : job kept 34820 = true := by decide +kernel
theorem tested34820 : Done 34820 34821 := one at34820
theorem at34821 : job kept 34821 = true := by decide +kernel
theorem tested34821 : Done 34821 34822 := one at34821
theorem at34822 : job kept 34822 = true := by decide +kernel
theorem tested34822 : Done 34822 34823 := one at34822
theorem at34823 : job kept 34823 = true := by decide +kernel
theorem tested34823 : Done 34823 34824 := one at34823
theorem at34824p0 : part 34824 0 = true := by decide +kernel
theorem at34824p1 : part 34824 1 = true := by decide +kernel
theorem at34824p2 : part 34824 2 = true := by decide +kernel
theorem at34824p3 : part 34824 3 = true := by decide +kernel
theorem tested34824 : Done 34824 34825 := one (join at34824p0 at34824p1 at34824p2 at34824p3)
theorem at34825p0 : part 34825 0 = true := by decide +kernel
theorem at34825p1 : part 34825 1 = true := by decide +kernel
theorem at34825p2 : part 34825 2 = true := by decide +kernel
theorem at34825p3 : part 34825 3 = true := by decide +kernel
theorem tested34825 : Done 34825 34826 := one (join at34825p0 at34825p1 at34825p2 at34825p3)
theorem at34826 : job kept 34826 = true := by decide +kernel
theorem tested34826 : Done 34826 34827 := one at34826
theorem at34827 : job kept 34827 = true := by decide +kernel
theorem tested34827 : Done 34827 34828 := one at34827
theorem at34828 : job kept 34828 = true := by decide +kernel
theorem tested34828 : Done 34828 34829 := one at34828
theorem at34829 : job kept 34829 = true := by decide +kernel
theorem tested34829 : Done 34829 34830 := one at34829
theorem at34830 : job kept 34830 = true := by decide +kernel
theorem tested34830 : Done 34830 34831 := one at34830
theorem at34831 : job kept 34831 = true := by decide +kernel
theorem tested34831 : Done 34831 34832 := one at34831
theorem at34832 : job kept 34832 = true := by decide +kernel
theorem tested34832 : Done 34832 34833 := one at34832
theorem at34833 : job kept 34833 = true := by decide +kernel
theorem tested34833 : Done 34833 34834 := one at34833
theorem at34834p0 : part 34834 0 = true := by decide +kernel
theorem at34834p1 : part 34834 1 = true := by decide +kernel
theorem at34834p2 : part 34834 2 = true := by decide +kernel
theorem at34834p3 : part 34834 3 = true := by decide +kernel
theorem tested34834 : Done 34834 34835 := one (join at34834p0 at34834p1 at34834p2 at34834p3)

theorem page34650 : Done 34650 34835 :=
  (pair (pair (pair (pair (pair (pair (pair tested34650 tested34651) (pair tested34652 (pair tested34654 tested34655))) (pair (pair tested34656 tested34657) (pair tested34658 (pair tested34659 tested34660)))) (pair (pair (pair tested34661 tested34663) (pair tested34664 (pair tested34665 tested34666))) (pair (pair tested34667 (pair tested34669 tested34670)) (pair tested34671 (pair tested34672 tested34673))))) (pair (pair (pair (pair tested34674 tested34675) (pair tested34676 (pair tested34677 tested34678))) (pair (pair tested34679 tested34680) (pair tested34681 (pair tested34682 tested34684)))) (pair (pair (pair tested34685 tested34686) (pair tested34687 (pair tested34688 tested34689))) (pair (pair tested34690 (pair tested34691 tested34692)) (pair tested34693 (pair tested34694 tested34695)))))) (pair (pair (pair (pair (pair tested34696 tested34697) (pair tested34698 (pair tested34699 tested34700))) (pair (pair tested34701 tested34702) (pair tested34703 (pair tested34704 tested34705)))) (pair (pair (pair tested34706 tested34708) (pair tested34709 (pair tested34710 tested34711))) (pair (pair tested34712 (pair tested34713 tested34714)) (pair tested34715 (pair tested34716 tested34717))))) (pair (pair (pair (pair tested34719 tested34720) (pair tested34721 (pair tested34722 tested34723))) (pair (pair tested34724 (pair tested34725 tested34726)) (pair tested34727 (pair tested34728 tested34729)))) (pair (pair (pair tested34730 tested34732) (pair tested34733 (pair tested34734 tested34735))) (pair (pair tested34736 (pair tested34737 tested34738)) (pair tested34739 (pair tested34740 tested34741))))))) (pair (pair (pair (pair (pair (pair tested34742 tested34744) (pair tested34745 (pair tested34746 tested34747))) (pair (pair tested34748 tested34749) (pair tested34750 (pair tested34751 tested34752)))) (pair (pair (pair tested34753 tested34754) (pair tested34755 (pair tested34756 tested34757))) (pair (pair tested34759 (pair tested34760 tested34761)) (pair tested34762 (pair tested34763 tested34764))))) (pair (pair (pair (pair tested34765 tested34766) (pair tested34768 (pair tested34769 tested34770))) (pair (pair tested34771 tested34772) (pair tested34774 (pair tested34775 tested34776)))) (pair (pair (pair tested34777 tested34778) (pair tested34780 (pair tested34781 tested34782))) (pair (pair tested34783 (pair tested34784 tested34785)) (pair tested34786 (pair tested34787 tested34788)))))) (pair (pair (pair (pair (pair tested34789 tested34790) (pair tested34791 (pair tested34792 tested34793))) (pair (pair tested34794 tested34795) (pair tested34796 (pair tested34797 tested34798)))) (pair (pair (pair tested34799 tested34800) (pair tested34801 (pair tested34802 tested34804))) (pair (pair tested34805 (pair tested34806 tested34807)) (pair tested34809 (pair tested34810 tested34811))))) (pair (pair (pair (pair tested34812 tested34813) (pair tested34814 (pair tested34816 tested34817))) (pair (pair tested34818 (pair tested34819 tested34820)) (pair tested34821 (pair tested34822 tested34823)))) (pair (pair (pair tested34824 tested34825) (pair tested34826 (pair tested34827 tested34828))) (pair (pair tested34829 (pair tested34830 tested34831)) (pair tested34832 (pair tested34833 tested34834))))))))

end A366724.Junco
#print axioms A366724.Junco.page34650
