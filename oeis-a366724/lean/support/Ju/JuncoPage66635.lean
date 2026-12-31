import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at66635 : job kept 66635 = true := by decide +kernel
theorem tested66635 : Done 66635 66636 := one at66635
theorem at66636 : job kept 66636 = true := by decide +kernel
theorem tested66636 : Done 66636 66637 := one at66636
theorem at66637 : batch kept 66637 2 = true := by decide +kernel
theorem tested66637 : Done 66637 66639 := lane at66637
theorem at66639 : job kept 66639 = true := by decide +kernel
theorem tested66639 : Done 66639 66640 := one at66639
theorem at66640 : job kept 66640 = true := by decide +kernel
theorem tested66640 : Done 66640 66641 := one at66640
theorem at66641 : job kept 66641 = true := by decide +kernel
theorem tested66641 : Done 66641 66642 := one at66641
theorem at66642 : job kept 66642 = true := by decide +kernel
theorem tested66642 : Done 66642 66643 := one at66642
theorem at66643 : batch kept 66643 2 = true := by decide +kernel
theorem tested66643 : Done 66643 66645 := lane at66643
theorem at66645 : job kept 66645 = true := by decide +kernel
theorem tested66645 : Done 66645 66646 := one at66645
theorem at66646p0 : part 66646 0 = true := by decide +kernel
theorem at66646p1 : part 66646 1 = true := by decide +kernel
theorem at66646p2 : part 66646 2 = true := by decide +kernel
theorem at66646p3 : part 66646 3 = true := by decide +kernel
theorem tested66646 : Done 66646 66647 := one (join at66646p0 at66646p1 at66646p2 at66646p3)
theorem at66647 : batch kept 66647 2 = true := by decide +kernel
theorem tested66647 : Done 66647 66649 := lane at66647
theorem at66649p0 : part 66649 0 = true := by decide +kernel
theorem at66649p1 : part 66649 1 = true := by decide +kernel
theorem at66649p2 : part 66649 2 = true := by decide +kernel
theorem at66649p3 : part 66649 3 = true := by decide +kernel
theorem tested66649 : Done 66649 66650 := one (join at66649p0 at66649p1 at66649p2 at66649p3)
theorem at66650 : batch kept 66650 2 = true := by decide +kernel
theorem tested66650 : Done 66650 66652 := lane at66650
theorem at66652 : job kept 66652 = true := by decide +kernel
theorem tested66652 : Done 66652 66653 := one at66652
theorem at66653 : batch kept 66653 2 = true := by decide +kernel
theorem tested66653 : Done 66653 66655 := lane at66653
theorem at66655 : job kept 66655 = true := by decide +kernel
theorem tested66655 : Done 66655 66656 := one at66655
theorem at66656 : job kept 66656 = true := by decide +kernel
theorem tested66656 : Done 66656 66657 := one at66656
theorem at66657 : job kept 66657 = true := by decide +kernel
theorem tested66657 : Done 66657 66658 := one at66657
theorem at66658 : batch kept 66658 2 = true := by decide +kernel
theorem tested66658 : Done 66658 66660 := lane at66658
theorem at66660 : job kept 66660 = true := by decide +kernel
theorem tested66660 : Done 66660 66661 := one at66660
theorem at66661 : batch kept 66661 2 = true := by decide +kernel
theorem tested66661 : Done 66661 66663 := lane at66661
theorem at66663 : job kept 66663 = true := by decide +kernel
theorem tested66663 : Done 66663 66664 := one at66663
theorem at66664p0 : part 66664 0 = true := by decide +kernel
theorem at66664p1 : part 66664 1 = true := by decide +kernel
theorem at66664p2 : part 66664 2 = true := by decide +kernel
theorem at66664p3 : part 66664 3 = true := by decide +kernel
theorem tested66664 : Done 66664 66665 := one (join at66664p0 at66664p1 at66664p2 at66664p3)
theorem at66665 : job kept 66665 = true := by decide +kernel
theorem tested66665 : Done 66665 66666 := one at66665
theorem at66666 : job kept 66666 = true := by decide +kernel
theorem tested66666 : Done 66666 66667 := one at66666
theorem at66667 : batch kept 66667 2 = true := by decide +kernel
theorem tested66667 : Done 66667 66669 := lane at66667
theorem at66669 : job kept 66669 = true := by decide +kernel
theorem tested66669 : Done 66669 66670 := one at66669
theorem at66670 : job kept 66670 = true := by decide +kernel
theorem tested66670 : Done 66670 66671 := one at66670
theorem at66671 : batch kept 66671 2 = true := by decide +kernel
theorem tested66671 : Done 66671 66673 := lane at66671
theorem at66673 : job kept 66673 = true := by decide +kernel
theorem tested66673 : Done 66673 66674 := one at66673
theorem at66674 : batch kept 66674 2 = true := by decide +kernel
theorem tested66674 : Done 66674 66676 := lane at66674
theorem at66676p0 : part 66676 0 = true := by decide +kernel
theorem at66676p1 : part 66676 1 = true := by decide +kernel
theorem at66676p2 : part 66676 2 = true := by decide +kernel
theorem at66676p3 : part 66676 3 = true := by decide +kernel
theorem tested66676 : Done 66676 66677 := one (join at66676p0 at66676p1 at66676p2 at66676p3)
theorem at66677 : batch kept 66677 2 = true := by decide +kernel
theorem tested66677 : Done 66677 66679 := lane at66677
theorem at66679 : batch kept 66679 2 = true := by decide +kernel
theorem tested66679 : Done 66679 66681 := lane at66679
theorem at66681p0 : part 66681 0 = true := by decide +kernel
theorem at66681p1 : part 66681 1 = true := by decide +kernel
theorem at66681p2 : part 66681 2 = true := by decide +kernel
theorem at66681p3 : part 66681 3 = true := by decide +kernel
theorem tested66681 : Done 66681 66682 := one (join at66681p0 at66681p1 at66681p2 at66681p3)
theorem at66682 : batch kept 66682 2 = true := by decide +kernel
theorem tested66682 : Done 66682 66684 := lane at66682
theorem at66684 : job kept 66684 = true := by decide +kernel
theorem tested66684 : Done 66684 66685 := one at66684
theorem at66685 : batch kept 66685 3 = true := by decide +kernel
theorem tested66685 : Done 66685 66688 := lane at66685
theorem at66688 : job kept 66688 = true := by decide +kernel
theorem tested66688 : Done 66688 66689 := one at66688
theorem at66689 : job kept 66689 = true := by decide +kernel
theorem tested66689 : Done 66689 66690 := one at66689
theorem at66690 : job kept 66690 = true := by decide +kernel
theorem tested66690 : Done 66690 66691 := one at66690
theorem at66691 : job kept 66691 = true := by decide +kernel
theorem tested66691 : Done 66691 66692 := one at66691
theorem at66692 : batch kept 66692 2 = true := by decide +kernel
theorem tested66692 : Done 66692 66694 := lane at66692
theorem at66694 : job kept 66694 = true := by decide +kernel
theorem tested66694 : Done 66694 66695 := one at66694
theorem at66695 : job kept 66695 = true := by decide +kernel
theorem tested66695 : Done 66695 66696 := one at66695
theorem at66696 : job kept 66696 = true := by decide +kernel
theorem tested66696 : Done 66696 66697 := one at66696
theorem at66697p0 : part 66697 0 = true := by decide +kernel
theorem at66697p1 : part 66697 1 = true := by decide +kernel
theorem at66697p2 : part 66697 2 = true := by decide +kernel
theorem at66697p3 : part 66697 3 = true := by decide +kernel
theorem tested66697 : Done 66697 66698 := one (join at66697p0 at66697p1 at66697p2 at66697p3)
theorem at66698 : batch kept 66698 2 = true := by decide +kernel
theorem tested66698 : Done 66698 66700 := lane at66698
theorem at66700 : job kept 66700 = true := by decide +kernel
theorem tested66700 : Done 66700 66701 := one at66700
theorem at66701 : batch kept 66701 2 = true := by decide +kernel
theorem tested66701 : Done 66701 66703 := lane at66701
theorem at66703 : batch kept 66703 2 = true := by decide +kernel
theorem tested66703 : Done 66703 66705 := lane at66703
theorem at66705p0 : part 66705 0 = true := by decide +kernel
theorem at66705p1 : part 66705 1 = true := by decide +kernel
theorem at66705p2 : part 66705 2 = true := by decide +kernel
theorem at66705p3 : part 66705 3 = true := by decide +kernel
theorem tested66705 : Done 66705 66706 := one (join at66705p0 at66705p1 at66705p2 at66705p3)
theorem at66706 : job kept 66706 = true := by decide +kernel
theorem tested66706 : Done 66706 66707 := one at66706
theorem at66707 : batch kept 66707 2 = true := by decide +kernel
theorem tested66707 : Done 66707 66709 := lane at66707
theorem at66709 : job kept 66709 = true := by decide +kernel
theorem tested66709 : Done 66709 66710 := one at66709
theorem at66710 : batch kept 66710 2 = true := by decide +kernel
theorem tested66710 : Done 66710 66712 := lane at66710
theorem at66712 : job kept 66712 = true := by decide +kernel
theorem tested66712 : Done 66712 66713 := one at66712
theorem at66713 : job kept 66713 = true := by decide +kernel
theorem tested66713 : Done 66713 66714 := one at66713
theorem at66714 : job kept 66714 = true := by decide +kernel
theorem tested66714 : Done 66714 66715 := one at66714
theorem at66715 : job kept 66715 = true := by decide +kernel
theorem tested66715 : Done 66715 66716 := one at66715
theorem at66716 : batch kept 66716 2 = true := by decide +kernel
theorem tested66716 : Done 66716 66718 := lane at66716
theorem at66718 : job kept 66718 = true := by decide +kernel
theorem tested66718 : Done 66718 66719 := one at66718
theorem at66719 : batch kept 66719 2 = true := by decide +kernel
theorem tested66719 : Done 66719 66721 := lane at66719
theorem at66721p0 : part 66721 0 = true := by decide +kernel
theorem at66721p1 : part 66721 1 = true := by decide +kernel
theorem at66721p2 : part 66721 2 = true := by decide +kernel
theorem at66721p3 : part 66721 3 = true := by decide +kernel
theorem tested66721 : Done 66721 66722 := one (join at66721p0 at66721p1 at66721p2 at66721p3)
theorem at66722 : batch kept 66722 2 = true := by decide +kernel
theorem tested66722 : Done 66722 66724 := lane at66722
theorem at66724p0 : part 66724 0 = true := by decide +kernel
theorem at66724p1 : part 66724 1 = true := by decide +kernel
theorem at66724p2 : part 66724 2 = true := by decide +kernel
theorem at66724p3 : part 66724 3 = true := by decide +kernel
theorem tested66724 : Done 66724 66725 := one (join at66724p0 at66724p1 at66724p2 at66724p3)
theorem at66725 : job kept 66725 = true := by decide +kernel
theorem tested66725 : Done 66725 66726 := one at66725
theorem at66726 : job kept 66726 = true := by decide +kernel
theorem tested66726 : Done 66726 66727 := one at66726
theorem at66727 : batch kept 66727 2 = true := by decide +kernel
theorem tested66727 : Done 66727 66729 := lane at66727
theorem at66729 : job kept 66729 = true := by decide +kernel
theorem tested66729 : Done 66729 66730 := one at66729
theorem at66730 : job kept 66730 = true := by decide +kernel
theorem tested66730 : Done 66730 66731 := one at66730
theorem at66731 : job kept 66731 = true := by decide +kernel
theorem tested66731 : Done 66731 66732 := one at66731
theorem at66732 : job kept 66732 = true := by decide +kernel
theorem tested66732 : Done 66732 66733 := one at66732
theorem at66733 : batch kept 66733 2 = true := by decide +kernel
theorem tested66733 : Done 66733 66735 := lane at66733
theorem at66735 : job kept 66735 = true := by decide +kernel
theorem tested66735 : Done 66735 66736 := one at66735
theorem at66736p0 : part 66736 0 = true := by decide +kernel
theorem at66736p1 : part 66736 1 = true := by decide +kernel
theorem at66736p2 : part 66736 2 = true := by decide +kernel
theorem at66736p3 : part 66736 3 = true := by decide +kernel
theorem tested66736 : Done 66736 66737 := one (join at66736p0 at66736p1 at66736p2 at66736p3)
theorem at66737 : batch kept 66737 2 = true := by decide +kernel
theorem tested66737 : Done 66737 66739 := lane at66737
theorem at66739 : job kept 66739 = true := by decide +kernel
theorem tested66739 : Done 66739 66740 := one at66739
theorem at66740 : batch kept 66740 2 = true := by decide +kernel
theorem tested66740 : Done 66740 66742 := lane at66740
theorem at66742 : batch kept 66742 2 = true := by decide +kernel
theorem tested66742 : Done 66742 66744 := lane at66742
theorem at66744 : job kept 66744 = true := by decide +kernel
theorem tested66744 : Done 66744 66745 := one at66744
theorem at66745p0 : part 66745 0 = true := by decide +kernel
theorem at66745p1 : part 66745 1 = true := by decide +kernel
theorem at66745p2 : part 66745 2 = true := by decide +kernel
theorem at66745p3 : part 66745 3 = true := by decide +kernel
theorem tested66745 : Done 66745 66746 := one (join at66745p0 at66745p1 at66745p2 at66745p3)
theorem at66746 : batch kept 66746 2 = true := by decide +kernel
theorem tested66746 : Done 66746 66748 := lane at66746
theorem at66748 : job kept 66748 = true := by decide +kernel
theorem tested66748 : Done 66748 66749 := one at66748
theorem at66749 : batch kept 66749 2 = true := by decide +kernel
theorem tested66749 : Done 66749 66751 := lane at66749
theorem at66751 : job kept 66751 = true := by decide +kernel
theorem tested66751 : Done 66751 66752 := one at66751
theorem at66752 : job kept 66752 = true := by decide +kernel
theorem tested66752 : Done 66752 66753 := one at66752
theorem at66753 : job kept 66753 = true := by decide +kernel
theorem tested66753 : Done 66753 66754 := one at66753
theorem at66754p0 : part 66754 0 = true := by decide +kernel
theorem at66754p1 : part 66754 1 = true := by decide +kernel
theorem at66754p2 : part 66754 2 = true := by decide +kernel
theorem at66754p3 : part 66754 3 = true := by decide +kernel
theorem tested66754 : Done 66754 66755 := one (join at66754p0 at66754p1 at66754p2 at66754p3)
theorem at66755 : job kept 66755 = true := by decide +kernel
theorem tested66755 : Done 66755 66756 := one at66755
theorem at66756 : job kept 66756 = true := by decide +kernel
theorem tested66756 : Done 66756 66757 := one at66756
theorem at66757 : batch kept 66757 2 = true := by decide +kernel
theorem tested66757 : Done 66757 66759 := lane at66757
theorem at66759 : job kept 66759 = true := by decide +kernel
theorem tested66759 : Done 66759 66760 := one at66759
theorem at66760p0 : part 66760 0 = true := by decide +kernel
theorem at66760p1 : part 66760 1 = true := by decide +kernel
theorem at66760p2 : part 66760 2 = true := by decide +kernel
theorem at66760p3 : part 66760 3 = true := by decide +kernel
theorem tested66760 : Done 66760 66761 := one (join at66760p0 at66760p1 at66760p2 at66760p3)
theorem at66761 : job kept 66761 = true := by decide +kernel
theorem tested66761 : Done 66761 66762 := one at66761
theorem at66762 : batch kept 66762 2 = true := by decide +kernel
theorem tested66762 : Done 66762 66764 := lane at66762
theorem at66764 : batch kept 66764 2 = true := by decide +kernel
theorem tested66764 : Done 66764 66766 := lane at66764
theorem at66766 : job kept 66766 = true := by decide +kernel
theorem tested66766 : Done 66766 66767 := one at66766
theorem at66767 : job kept 66767 = true := by decide +kernel
theorem tested66767 : Done 66767 66768 := one at66767
theorem at66768 : job kept 66768 = true := by decide +kernel
theorem tested66768 : Done 66768 66769 := one at66768
theorem at66769p0 : part 66769 0 = true := by decide +kernel
theorem at66769p1 : part 66769 1 = true := by decide +kernel
theorem at66769p2 : part 66769 2 = true := by decide +kernel
theorem at66769p3 : part 66769 3 = true := by decide +kernel
theorem tested66769 : Done 66769 66770 := one (join at66769p0 at66769p1 at66769p2 at66769p3)
theorem at66770 : batch kept 66770 2 = true := by decide +kernel
theorem tested66770 : Done 66770 66772 := lane at66770
theorem at66772 : job kept 66772 = true := by decide +kernel
theorem tested66772 : Done 66772 66773 := one at66772
theorem at66773 : job kept 66773 = true := by decide +kernel
theorem tested66773 : Done 66773 66774 := one at66773
theorem at66774 : job kept 66774 = true := by decide +kernel
theorem tested66774 : Done 66774 66775 := one at66774
theorem at66775 : job kept 66775 = true := by decide +kernel
theorem tested66775 : Done 66775 66776 := one at66775
theorem at66776 : job kept 66776 = true := by decide +kernel
theorem tested66776 : Done 66776 66777 := one at66776
theorem at66777 : job kept 66777 = true := by decide +kernel
theorem tested66777 : Done 66777 66778 := one at66777
theorem at66778 : batch kept 66778 2 = true := by decide +kernel
theorem tested66778 : Done 66778 66780 := lane at66778
theorem at66780 : job kept 66780 = true := by decide +kernel
theorem tested66780 : Done 66780 66781 := one at66780
theorem at66781 : job kept 66781 = true := by decide +kernel
theorem tested66781 : Done 66781 66782 := one at66781
theorem at66782 : batch kept 66782 2 = true := by decide +kernel
theorem tested66782 : Done 66782 66784 := lane at66782
theorem at66784p0 : part 66784 0 = true := by decide +kernel
theorem at66784p1 : part 66784 1 = true := by decide +kernel
theorem at66784p2 : part 66784 2 = true := by decide +kernel
theorem at66784p3 : part 66784 3 = true := by decide +kernel
theorem tested66784 : Done 66784 66785 := one (join at66784p0 at66784p1 at66784p2 at66784p3)
theorem at66785 : job kept 66785 = true := by decide +kernel
theorem tested66785 : Done 66785 66786 := one at66785
theorem at66786 : job kept 66786 = true := by decide +kernel
theorem tested66786 : Done 66786 66787 := one at66786
theorem at66787 : batch kept 66787 2 = true := by decide +kernel
theorem tested66787 : Done 66787 66789 := lane at66787
theorem at66789 : job kept 66789 = true := by decide +kernel
theorem tested66789 : Done 66789 66790 := one at66789
theorem at66790 : job kept 66790 = true := by decide +kernel
theorem tested66790 : Done 66790 66791 := one at66790
theorem at66791 : batch kept 66791 2 = true := by decide +kernel
theorem tested66791 : Done 66791 66793 := lane at66791
theorem at66793p0 : part 66793 0 = true := by decide +kernel
theorem at66793p1 : part 66793 1 = true := by decide +kernel
theorem at66793p2 : part 66793 2 = true := by decide +kernel
theorem at66793p3 : part 66793 3 = true := by decide +kernel
theorem tested66793 : Done 66793 66794 := one (join at66793p0 at66793p1 at66793p2 at66793p3)
theorem at66794 : batch kept 66794 2 = true := by decide +kernel
theorem tested66794 : Done 66794 66796 := lane at66794
theorem at66796p0 : part 66796 0 = true := by decide +kernel
theorem at66796p1 : part 66796 1 = true := by decide +kernel
theorem at66796p2 : part 66796 2 = true := by decide +kernel
theorem at66796p3 : part 66796 3 = true := by decide +kernel
theorem tested66796 : Done 66796 66797 := one (join at66796p0 at66796p1 at66796p2 at66796p3)
theorem at66797 : batch kept 66797 2 = true := by decide +kernel
theorem tested66797 : Done 66797 66799 := lane at66797
theorem at66799 : job kept 66799 = true := by decide +kernel
theorem tested66799 : Done 66799 66800 := one at66799
theorem at66800 : job kept 66800 = true := by decide +kernel
theorem tested66800 : Done 66800 66801 := one at66800
theorem at66801 : job kept 66801 = true := by decide +kernel
theorem tested66801 : Done 66801 66802 := one at66801
theorem at66802 : job kept 66802 = true := by decide +kernel
theorem tested66802 : Done 66802 66803 := one at66802
theorem at66803 : job kept 66803 = true := by decide +kernel
theorem tested66803 : Done 66803 66804 := one at66803
theorem at66804 : job kept 66804 = true := by decide +kernel
theorem tested66804 : Done 66804 66805 := one at66804
theorem at66805 : batch kept 66805 2 = true := by decide +kernel
theorem tested66805 : Done 66805 66807 := lane at66805
theorem at66807 : job kept 66807 = true := by decide +kernel
theorem tested66807 : Done 66807 66808 := one at66807
theorem at66808 : job kept 66808 = true := by decide +kernel
theorem tested66808 : Done 66808 66809 := one at66808
theorem at66809 : job kept 66809 = true := by decide +kernel
theorem tested66809 : Done 66809 66810 := one at66809
theorem at66810 : job kept 66810 = true := by decide +kernel
theorem tested66810 : Done 66810 66811 := one at66810
theorem at66811 : batch kept 66811 2 = true := by decide +kernel
theorem tested66811 : Done 66811 66813 := lane at66811
theorem at66813 : job kept 66813 = true := by decide +kernel
theorem tested66813 : Done 66813 66814 := one at66813
theorem at66814p0 : part 66814 0 = true := by decide +kernel
theorem at66814p1 : part 66814 1 = true := by decide +kernel
theorem at66814p2 : part 66814 2 = true := by decide +kernel
theorem at66814p3 : part 66814 3 = true := by decide +kernel
theorem tested66814 : Done 66814 66815 := one (join at66814p0 at66814p1 at66814p2 at66814p3)
theorem at66815 : job kept 66815 = true := by decide +kernel
theorem tested66815 : Done 66815 66816 := one at66815
theorem at66816 : job kept 66816 = true := by decide +kernel
theorem tested66816 : Done 66816 66817 := one at66816
theorem at66817p0 : part 66817 0 = true := by decide +kernel
theorem at66817p1 : part 66817 1 = true := by decide +kernel
theorem at66817p2 : part 66817 2 = true := by decide +kernel
theorem at66817p3 : part 66817 3 = true := by decide +kernel
theorem tested66817 : Done 66817 66818 := one (join at66817p0 at66817p1 at66817p2 at66817p3)
theorem at66818 : batch kept 66818 2 = true := by decide +kernel
theorem tested66818 : Done 66818 66820 := lane at66818
theorem at66820 : job kept 66820 = true := by decide +kernel
theorem tested66820 : Done 66820 66821 := one at66820
theorem at66821 : batch kept 66821 2 = true := by decide +kernel
theorem tested66821 : Done 66821 66823 := lane at66821
theorem at66823 : job kept 66823 = true := by decide +kernel
theorem tested66823 : Done 66823 66824 := one at66823
theorem at66824 : job kept 66824 = true := by decide +kernel
theorem tested66824 : Done 66824 66825 := one at66824
theorem at66825 : job kept 66825 = true := by decide +kernel
theorem tested66825 : Done 66825 66826 := one at66825
theorem at66826 : job kept 66826 = true := by decide +kernel
theorem tested66826 : Done 66826 66827 := one at66826
theorem at66827 : batch kept 66827 2 = true := by decide +kernel
theorem tested66827 : Done 66827 66829 := lane at66827
theorem at66829 : batch kept 66829 2 = true := by decide +kernel
theorem tested66829 : Done 66829 66831 := lane at66829
theorem at66831 : job kept 66831 = true := by decide +kernel
theorem tested66831 : Done 66831 66832 := one at66831
theorem at66832 : job kept 66832 = true := by decide +kernel
theorem tested66832 : Done 66832 66833 := one at66832
theorem at66833 : batch kept 66833 2 = true := by decide +kernel
theorem tested66833 : Done 66833 66835 := lane at66833
theorem at66835 : job kept 66835 = true := by decide +kernel
theorem tested66835 : Done 66835 66836 := one at66835
theorem at66836 : batch kept 66836 2 = true := by decide +kernel
theorem tested66836 : Done 66836 66838 := lane at66836
theorem at66838 : job kept 66838 = true := by decide +kernel
theorem tested66838 : Done 66838 66839 := one at66838
theorem at66839 : job kept 66839 = true := by decide +kernel
theorem tested66839 : Done 66839 66840 := one at66839
theorem at66840 : job kept 66840 = true := by decide +kernel
theorem tested66840 : Done 66840 66841 := one at66840
theorem at66841p0 : part 66841 0 = true := by decide +kernel
theorem at66841p1 : part 66841 1 = true := by decide +kernel
theorem at66841p2 : part 66841 2 = true := by decide +kernel
theorem at66841p3 : part 66841 3 = true := by decide +kernel
theorem tested66841 : Done 66841 66842 := one (join at66841p0 at66841p1 at66841p2 at66841p3)
theorem at66842 : batch kept 66842 2 = true := by decide +kernel
theorem tested66842 : Done 66842 66844 := lane at66842
theorem at66844p0 : part 66844 0 = true := by decide +kernel
theorem at66844p1 : part 66844 1 = true := by decide +kernel
theorem at66844p2 : part 66844 2 = true := by decide +kernel
theorem at66844p3 : part 66844 3 = true := by decide +kernel
theorem tested66844 : Done 66844 66845 := one (join at66844p0 at66844p1 at66844p2 at66844p3)
theorem at66845 : batch kept 66845 2 = true := by decide +kernel
theorem tested66845 : Done 66845 66847 := lane at66845
theorem at66847 : batch kept 66847 2 = true := by decide +kernel
theorem tested66847 : Done 66847 66849 := lane at66847
theorem at66849p0 : part 66849 0 = true := by decide +kernel
theorem at66849p1 : part 66849 1 = true := by decide +kernel
theorem at66849p2 : part 66849 2 = true := by decide +kernel
theorem at66849p3 : part 66849 3 = true := by decide +kernel
theorem tested66849 : Done 66849 66850 := one (join at66849p0 at66849p1 at66849p2 at66849p3)
theorem at66850 : job kept 66850 = true := by decide +kernel
theorem tested66850 : Done 66850 66851 := one at66850
theorem at66851 : job kept 66851 = true := by decide +kernel
theorem tested66851 : Done 66851 66852 := one at66851
theorem at66852 : job kept 66852 = true := by decide +kernel
theorem tested66852 : Done 66852 66853 := one at66852
theorem at66853 : batch kept 66853 3 = true := by decide +kernel
theorem tested66853 : Done 66853 66856 := lane at66853
theorem at66856p0 : part 66856 0 = true := by decide +kernel
theorem at66856p1 : part 66856 1 = true := by decide +kernel
theorem at66856p2 : part 66856 2 = true := by decide +kernel
theorem at66856p3 : part 66856 3 = true := by decide +kernel
theorem tested66856 : Done 66856 66857 := one (join at66856p0 at66856p1 at66856p2 at66856p3)
theorem at66857 : job kept 66857 = true := by decide +kernel
theorem tested66857 : Done 66857 66858 := one at66857
theorem at66858 : job kept 66858 = true := by decide +kernel
theorem tested66858 : Done 66858 66859 := one at66858
theorem at66859 : job kept 66859 = true := by decide +kernel
theorem tested66859 : Done 66859 66860 := one at66859
theorem at66860 : batch kept 66860 2 = true := by decide +kernel
theorem tested66860 : Done 66860 66862 := lane at66860
theorem at66862 : batch kept 66862 2 = true := by decide +kernel
theorem tested66862 : Done 66862 66864 := lane at66862
theorem at66864 : job kept 66864 = true := by decide +kernel
theorem tested66864 : Done 66864 66865 := one at66864
theorem at66865p0 : part 66865 0 = true := by decide +kernel
theorem at66865p1 : part 66865 1 = true := by decide +kernel
theorem at66865p2 : part 66865 2 = true := by decide +kernel
theorem at66865p3 : part 66865 3 = true := by decide +kernel
theorem tested66865 : Done 66865 66866 := one (join at66865p0 at66865p1 at66865p2 at66865p3)
theorem at66866 : batch kept 66866 2 = true := by decide +kernel
theorem tested66866 : Done 66866 66868 := lane at66866
theorem at66868 : job kept 66868 = true := by decide +kernel
theorem tested66868 : Done 66868 66869 := one at66868
theorem at66869 : batch kept 66869 2 = true := by decide +kernel
theorem tested66869 : Done 66869 66871 := lane at66869
theorem at66871 : batch kept 66871 2 = true := by decide +kernel
theorem tested66871 : Done 66871 66873 := lane at66871
theorem at66873 : job kept 66873 = true := by decide +kernel
theorem tested66873 : Done 66873 66874 := one at66873
theorem at66874 : job kept 66874 = true := by decide +kernel
theorem tested66874 : Done 66874 66875 := one at66874
theorem at66875 : job kept 66875 = true := by decide +kernel
theorem tested66875 : Done 66875 66876 := one at66875
theorem at66876 : job kept 66876 = true := by decide +kernel
theorem tested66876 : Done 66876 66877 := one at66876
theorem at66877 : batch kept 66877 2 = true := by decide +kernel
theorem tested66877 : Done 66877 66879 := lane at66877
theorem at66879 : job kept 66879 = true := by decide +kernel
theorem tested66879 : Done 66879 66880 := one at66879
theorem at66880p0 : part 66880 0 = true := by decide +kernel
theorem at66880p1 : part 66880 1 = true := by decide +kernel
theorem at66880p2 : part 66880 2 = true := by decide +kernel
theorem at66880p3 : part 66880 3 = true := by decide +kernel
theorem tested66880 : Done 66880 66881 := one (join at66880p0 at66880p1 at66880p2 at66880p3)
theorem at66881 : batch kept 66881 2 = true := by decide +kernel
theorem tested66881 : Done 66881 66883 := lane at66881
theorem at66883 : job kept 66883 = true := by decide +kernel
theorem tested66883 : Done 66883 66884 := one at66883
theorem at66884 : job kept 66884 = true := by decide +kernel
theorem tested66884 : Done 66884 66885 := one at66884
theorem at66885 : job kept 66885 = true := by decide +kernel
theorem tested66885 : Done 66885 66886 := one at66885
theorem at66886p0 : part 66886 0 = true := by decide +kernel
theorem at66886p1 : part 66886 1 = true := by decide +kernel
theorem at66886p2 : part 66886 2 = true := by decide +kernel
theorem at66886p3 : part 66886 3 = true := by decide +kernel
theorem tested66886 : Done 66886 66887 := one (join at66886p0 at66886p1 at66886p2 at66886p3)
theorem at66887 : batch kept 66887 2 = true := by decide +kernel
theorem tested66887 : Done 66887 66889 := lane at66887
theorem at66889p0 : part 66889 0 = true := by decide +kernel
theorem at66889p1 : part 66889 1 = true := by decide +kernel
theorem at66889p2 : part 66889 2 = true := by decide +kernel
theorem at66889p3 : part 66889 3 = true := by decide +kernel
theorem tested66889 : Done 66889 66890 := one (join at66889p0 at66889p1 at66889p2 at66889p3)
theorem at66890 : batch kept 66890 2 = true := by decide +kernel
theorem tested66890 : Done 66890 66892 := lane at66890
theorem at66892 : job kept 66892 = true := by decide +kernel
theorem tested66892 : Done 66892 66893 := one at66892
theorem at66893 : job kept 66893 = true := by decide +kernel
theorem tested66893 : Done 66893 66894 := one at66893
theorem at66894 : job kept 66894 = true := by decide +kernel
theorem tested66894 : Done 66894 66895 := one at66894
theorem at66895 : batch kept 66895 2 = true := by decide +kernel
theorem tested66895 : Done 66895 66897 := lane at66895
theorem at66897 : job kept 66897 = true := by decide +kernel
theorem tested66897 : Done 66897 66898 := one at66897
theorem at66898 : job kept 66898 = true := by decide +kernel
theorem tested66898 : Done 66898 66899 := one at66898
theorem at66899 : job kept 66899 = true := by decide +kernel
theorem tested66899 : Done 66899 66900 := one at66899
theorem at66900 : job kept 66900 = true := by decide +kernel
theorem tested66900 : Done 66900 66901 := one at66900
theorem at66901 : job kept 66901 = true := by decide +kernel
theorem tested66901 : Done 66901 66902 := one at66901
theorem at66902 : batch kept 66902 2 = true := by decide +kernel
theorem tested66902 : Done 66902 66904 := lane at66902
theorem at66904p0 : part 66904 0 = true := by decide +kernel
theorem at66904p1 : part 66904 1 = true := by decide +kernel
theorem at66904p2 : part 66904 2 = true := by decide +kernel
theorem at66904p3 : part 66904 3 = true := by decide +kernel
theorem tested66904 : Done 66904 66905 := one (join at66904p0 at66904p1 at66904p2 at66904p3)
theorem at66905 : job kept 66905 = true := by decide +kernel
theorem tested66905 : Done 66905 66906 := one at66905
theorem at66906 : job kept 66906 = true := by decide +kernel
theorem tested66906 : Done 66906 66907 := one at66906
theorem at66907 : batch kept 66907 2 = true := by decide +kernel
theorem tested66907 : Done 66907 66909 := lane at66907
theorem at66909 : job kept 66909 = true := by decide +kernel
theorem tested66909 : Done 66909 66910 := one at66909
theorem at66910 : job kept 66910 = true := by decide +kernel
theorem tested66910 : Done 66910 66911 := one at66910
theorem at66911 : job kept 66911 = true := by decide +kernel
theorem tested66911 : Done 66911 66912 := one at66911
theorem at66912 : job kept 66912 = true := by decide +kernel
theorem tested66912 : Done 66912 66913 := one at66912
theorem at66913 : job kept 66913 = true := by decide +kernel
theorem tested66913 : Done 66913 66914 := one at66913
theorem at66914 : batch kept 66914 2 = true := by decide +kernel
theorem tested66914 : Done 66914 66916 := lane at66914
theorem at66916p0 : part 66916 0 = true := by decide +kernel
theorem at66916p1 : part 66916 1 = true := by decide +kernel
theorem at66916p2 : part 66916 2 = true := by decide +kernel
theorem at66916p3 : part 66916 3 = true := by decide +kernel
theorem tested66916 : Done 66916 66917 := one (join at66916p0 at66916p1 at66916p2 at66916p3)
theorem at66917 : batch kept 66917 2 = true := by decide +kernel
theorem tested66917 : Done 66917 66919 := lane at66917
theorem at66919 : job kept 66919 = true := by decide +kernel
theorem tested66919 : Done 66919 66920 := one at66919
theorem at66920 : job kept 66920 = true := by decide +kernel
theorem tested66920 : Done 66920 66921 := one at66920
theorem at66921p0 : part 66921 0 = true := by decide +kernel
theorem at66921p1 : part 66921 1 = true := by decide +kernel
theorem at66921p2 : part 66921 2 = true := by decide +kernel
theorem at66921p3 : part 66921 3 = true := by decide +kernel
theorem tested66921 : Done 66921 66922 := one (join at66921p0 at66921p1 at66921p2 at66921p3)
theorem at66922 : job kept 66922 = true := by decide +kernel
theorem tested66922 : Done 66922 66923 := one at66922
theorem at66923 : job kept 66923 = true := by decide +kernel
theorem tested66923 : Done 66923 66924 := one at66923
theorem at66924 : job kept 66924 = true := by decide +kernel
theorem tested66924 : Done 66924 66925 := one at66924
theorem at66925 : batch kept 66925 2 = true := by decide +kernel
theorem tested66925 : Done 66925 66927 := lane at66925
theorem at66927 : job kept 66927 = true := by decide +kernel
theorem tested66927 : Done 66927 66928 := one at66927
theorem at66928 : job kept 66928 = true := by decide +kernel
theorem tested66928 : Done 66928 66929 := one at66928
theorem at66929 : job kept 66929 = true := by decide +kernel
theorem tested66929 : Done 66929 66930 := one at66929
theorem at66930 : job kept 66930 = true := by decide +kernel
theorem tested66930 : Done 66930 66931 := one at66930

theorem page66635 : Done 66635 66931 :=
  (pair (pair (pair (pair (pair (pair (pair tested66635 (pair tested66636 tested66637)) (pair (pair tested66639 tested66640) (pair tested66641 tested66642))) (pair (pair tested66643 (pair tested66645 tested66646)) (pair (pair tested66647 tested66649) (pair tested66650 tested66652)))) (pair (pair (pair tested66653 (pair tested66655 tested66656)) (pair (pair tested66657 tested66658) (pair tested66660 tested66661))) (pair (pair tested66663 (pair tested66664 tested66665)) (pair (pair tested66666 tested66667) (pair tested66669 tested66670))))) (pair (pair (pair (pair tested66671 (pair tested66673 tested66674)) (pair (pair tested66676 tested66677) (pair tested66679 tested66681))) (pair (pair tested66682 (pair tested66684 tested66685)) (pair (pair tested66688 tested66689) (pair tested66690 tested66691)))) (pair (pair (pair tested66692 (pair tested66694 tested66695)) (pair (pair tested66696 tested66697) (pair tested66698 tested66700))) (pair (pair tested66701 (pair tested66703 tested66705)) (pair (pair tested66706 tested66707) (pair tested66709 tested66710)))))) (pair (pair (pair (pair (pair tested66712 (pair tested66713 tested66714)) (pair (pair tested66715 tested66716) (pair tested66718 tested66719))) (pair (pair tested66721 (pair tested66722 tested66724)) (pair (pair tested66725 tested66726) (pair tested66727 tested66729)))) (pair (pair (pair tested66730 (pair tested66731 tested66732)) (pair (pair tested66733 tested66735) (pair tested66736 tested66737))) (pair (pair tested66739 (pair tested66740 tested66742)) (pair (pair tested66744 tested66745) (pair tested66746 tested66748))))) (pair (pair (pair (pair tested66749 (pair tested66751 tested66752)) (pair (pair tested66753 tested66754) (pair tested66755 tested66756))) (pair (pair tested66757 (pair tested66759 tested66760)) (pair (pair tested66761 tested66762) (pair tested66764 tested66766)))) (pair (pair (pair tested66767 (pair tested66768 tested66769)) (pair (pair tested66770 tested66772) (pair tested66773 tested66774))) (pair (pair (pair tested66775 tested66776) (pair tested66777 tested66778)) (pair (pair tested66780 tested66781) (pair tested66782 tested66784))))))) (pair (pair (pair (pair (pair (pair tested66785 (pair tested66786 tested66787)) (pair (pair tested66789 tested66790) (pair tested66791 tested66793))) (pair (pair tested66794 (pair tested66796 tested66797)) (pair (pair tested66799 tested66800) (pair tested66801 tested66802)))) (pair (pair (pair tested66803 (pair tested66804 tested66805)) (pair (pair tested66807 tested66808) (pair tested66809 tested66810))) (pair (pair tested66811 (pair tested66813 tested66814)) (pair (pair tested66815 tested66816) (pair tested66817 tested66818))))) (pair (pair (pair (pair tested66820 (pair tested66821 tested66823)) (pair (pair tested66824 tested66825) (pair tested66826 tested66827))) (pair (pair tested66829 (pair tested66831 tested66832)) (pair (pair tested66833 tested66835) (pair tested66836 tested66838)))) (pair (pair (pair tested66839 (pair tested66840 tested66841)) (pair (pair tested66842 tested66844) (pair tested66845 tested66847))) (pair (pair (pair tested66849 tested66850) (pair tested66851 tested66852)) (pair (pair tested66853 tested66856) (pair tested66857 tested66858)))))) (pair (pair (pair (pair (pair tested66859 (pair tested66860 tested66862)) (pair (pair tested66864 tested66865) (pair tested66866 tested66868))) (pair (pair tested66869 (pair tested66871 tested66873)) (pair (pair tested66874 tested66875) (pair tested66876 tested66877)))) (pair (pair (pair tested66879 (pair tested66880 tested66881)) (pair (pair tested66883 tested66884) (pair tested66885 tested66886))) (pair (pair tested66887 (pair tested66889 tested66890)) (pair (pair tested66892 tested66893) (pair tested66894 tested66895))))) (pair (pair (pair (pair tested66897 (pair tested66898 tested66899)) (pair (pair tested66900 tested66901) (pair tested66902 tested66904))) (pair (pair tested66905 (pair tested66906 tested66907)) (pair (pair tested66909 tested66910) (pair tested66911 tested66912)))) (pair (pair (pair tested66913 (pair tested66914 tested66916)) (pair (pair tested66917 tested66919) (pair tested66920 tested66921))) (pair (pair (pair tested66922 tested66923) (pair tested66924 tested66925)) (pair (pair tested66927 tested66928) (pair tested66929 tested66930))))))))

end A366724.Junco
#print axioms A366724.Junco.page66635
