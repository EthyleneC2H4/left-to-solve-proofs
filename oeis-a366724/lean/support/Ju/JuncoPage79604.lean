import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at79604 : batch kept 79604 2 = true := by decide +kernel
theorem tested79604 : Done 79604 79606 := lane at79604
theorem at79606 : job kept 79606 = true := by decide +kernel
theorem tested79606 : Done 79606 79607 := one at79606
theorem at79607 : batch kept 79607 2 = true := by decide +kernel
theorem tested79607 : Done 79607 79609 := lane at79607
theorem at79609p0 : part 79609 0 = true := by decide +kernel
theorem at79609p1 : part 79609 1 = true := by decide +kernel
theorem at79609p2 : part 79609 2 = true := by decide +kernel
theorem at79609p3 : part 79609 3 = true := by decide +kernel
theorem tested79609 : Done 79609 79610 := one (join at79609p0 at79609p1 at79609p2 at79609p3)
theorem at79610 : batch kept 79610 2 = true := by decide +kernel
theorem tested79610 : Done 79610 79612 := lane at79610
theorem at79612 : job kept 79612 = true := by decide +kernel
theorem tested79612 : Done 79612 79613 := one at79612
theorem at79613 : batch kept 79613 3 = true := by decide +kernel
theorem tested79613 : Done 79613 79616 := lane at79613
theorem at79616 : job kept 79616 = true := by decide +kernel
theorem tested79616 : Done 79616 79617 := one at79616
theorem at79617 : job kept 79617 = true := by decide +kernel
theorem tested79617 : Done 79617 79618 := one at79617
theorem at79618 : batch kept 79618 2 = true := by decide +kernel
theorem tested79618 : Done 79618 79620 := lane at79618
theorem at79620 : job kept 79620 = true := by decide +kernel
theorem tested79620 : Done 79620 79621 := one at79620
theorem at79621 : batch kept 79621 3 = true := by decide +kernel
theorem tested79621 : Done 79621 79624 := lane at79621
theorem at79624p0 : part 79624 0 = true := by decide +kernel
theorem at79624p1 : part 79624 1 = true := by decide +kernel
theorem at79624p2 : part 79624 2 = true := by decide +kernel
theorem at79624p3 : part 79624 3 = true := by decide +kernel
theorem tested79624 : Done 79624 79625 := one (join at79624p0 at79624p1 at79624p2 at79624p3)
theorem at79625 : job kept 79625 = true := by decide +kernel
theorem tested79625 : Done 79625 79626 := one at79625
theorem at79626 : job kept 79626 = true := by decide +kernel
theorem tested79626 : Done 79626 79627 := one at79626
theorem at79627 : batch kept 79627 3 = true := by decide +kernel
theorem tested79627 : Done 79627 79630 := lane at79627
theorem at79630 : batch kept 79630 2 = true := by decide +kernel
theorem tested79630 : Done 79630 79632 := lane at79630
theorem at79632 : job kept 79632 = true := by decide +kernel
theorem tested79632 : Done 79632 79633 := one at79632
theorem at79633 : job kept 79633 = true := by decide +kernel
theorem tested79633 : Done 79633 79634 := one at79633
theorem at79634 : batch kept 79634 2 = true := by decide +kernel
theorem tested79634 : Done 79634 79636 := lane at79634
theorem at79636 : job kept 79636 = true := by decide +kernel
theorem tested79636 : Done 79636 79637 := one at79636
theorem at79637 : batch kept 79637 2 = true := by decide +kernel
theorem tested79637 : Done 79637 79639 := lane at79637
theorem at79639 : batch kept 79639 2 = true := by decide +kernel
theorem tested79639 : Done 79639 79641 := lane at79639
theorem at79641 : job kept 79641 = true := by decide +kernel
theorem tested79641 : Done 79641 79642 := one at79641
theorem at79642 : batch kept 79642 2 = true := by decide +kernel
theorem tested79642 : Done 79642 79644 := lane at79642
theorem at79644 : job kept 79644 = true := by decide +kernel
theorem tested79644 : Done 79644 79645 := one at79644
theorem at79645 : batch kept 79645 2 = true := by decide +kernel
theorem tested79645 : Done 79645 79647 := lane at79645
theorem at79647 : job kept 79647 = true := by decide +kernel
theorem tested79647 : Done 79647 79648 := one at79647
theorem at79648 : job kept 79648 = true := by decide +kernel
theorem tested79648 : Done 79648 79649 := one at79648
theorem at79649 : batch kept 79649 2 = true := by decide +kernel
theorem tested79649 : Done 79649 79651 := lane at79649
theorem at79651 : batch kept 79651 3 = true := by decide +kernel
theorem tested79651 : Done 79651 79654 := lane at79651
theorem at79654 : job kept 79654 = true := by decide +kernel
theorem tested79654 : Done 79654 79655 := one at79654
theorem at79655 : job kept 79655 = true := by decide +kernel
theorem tested79655 : Done 79655 79656 := one at79655
theorem at79656 : job kept 79656 = true := by decide +kernel
theorem tested79656 : Done 79656 79657 := one at79656
theorem at79657 : job kept 79657 = true := by decide +kernel
theorem tested79657 : Done 79657 79658 := one at79657
theorem at79658 : batch kept 79658 2 = true := by decide +kernel
theorem tested79658 : Done 79658 79660 := lane at79658
theorem at79660 : job kept 79660 = true := by decide +kernel
theorem tested79660 : Done 79660 79661 := one at79660
theorem at79661 : batch kept 79661 3 = true := by decide +kernel
theorem tested79661 : Done 79661 79664 := lane at79661
theorem at79664 : job kept 79664 = true := by decide +kernel
theorem tested79664 : Done 79664 79665 := one at79664
theorem at79665 : job kept 79665 = true := by decide +kernel
theorem tested79665 : Done 79665 79666 := one at79665
theorem at79666 : job kept 79666 = true := by decide +kernel
theorem tested79666 : Done 79666 79667 := one at79666
theorem at79667 : batch kept 79667 2 = true := by decide +kernel
theorem tested79667 : Done 79667 79669 := lane at79667
theorem at79669 : batch kept 79669 2 = true := by decide +kernel
theorem tested79669 : Done 79669 79671 := lane at79669
theorem at79671 : job kept 79671 = true := by decide +kernel
theorem tested79671 : Done 79671 79672 := one at79671
theorem at79672 : job kept 79672 = true := by decide +kernel
theorem tested79672 : Done 79672 79673 := one at79672
theorem at79673 : batch kept 79673 2 = true := by decide +kernel
theorem tested79673 : Done 79673 79675 := lane at79673
theorem at79675 : job kept 79675 = true := by decide +kernel
theorem tested79675 : Done 79675 79676 := one at79675
theorem at79676 : batch kept 79676 2 = true := by decide +kernel
theorem tested79676 : Done 79676 79678 := lane at79676
theorem at79678 : batch kept 79678 2 = true := by decide +kernel
theorem tested79678 : Done 79678 79680 := lane at79678
theorem at79680 : job kept 79680 = true := by decide +kernel
theorem tested79680 : Done 79680 79681 := one at79680
theorem at79681p0 : part 79681 0 = true := by decide +kernel
theorem at79681p1 : part 79681 1 = true := by decide +kernel
theorem at79681p2 : part 79681 2 = true := by decide +kernel
theorem at79681p3 : part 79681 3 = true := by decide +kernel
theorem tested79681 : Done 79681 79682 := one (join at79681p0 at79681p1 at79681p2 at79681p3)
theorem at79682 : batch kept 79682 2 = true := by decide +kernel
theorem tested79682 : Done 79682 79684 := lane at79682
theorem at79684 : job kept 79684 = true := by decide +kernel
theorem tested79684 : Done 79684 79685 := one at79684
theorem at79685 : batch kept 79685 3 = true := by decide +kernel
theorem tested79685 : Done 79685 79688 := lane at79685
theorem at79688 : job kept 79688 = true := by decide +kernel
theorem tested79688 : Done 79688 79689 := one at79688
theorem at79689 : job kept 79689 = true := by decide +kernel
theorem tested79689 : Done 79689 79690 := one at79689
theorem at79690 : job kept 79690 = true := by decide +kernel
theorem tested79690 : Done 79690 79691 := one at79690
theorem at79691 : batch kept 79691 3 = true := by decide +kernel
theorem tested79691 : Done 79691 79694 := lane at79691
theorem at79694 : batch kept 79694 2 = true := by decide +kernel
theorem tested79694 : Done 79694 79696 := lane at79694
theorem at79696p0 : part 79696 0 = true := by decide +kernel
theorem at79696p1 : part 79696 1 = true := by decide +kernel
theorem at79696p2 : part 79696 2 = true := by decide +kernel
theorem at79696p3 : part 79696 3 = true := by decide +kernel
theorem tested79696 : Done 79696 79697 := one (join at79696p0 at79696p1 at79696p2 at79696p3)
theorem at79697 : batch kept 79697 2 = true := by decide +kernel
theorem tested79697 : Done 79697 79699 := lane at79697
theorem at79699 : batch kept 79699 2 = true := by decide +kernel
theorem tested79699 : Done 79699 79701 := lane at79699
theorem at79701 : job kept 79701 = true := by decide +kernel
theorem tested79701 : Done 79701 79702 := one at79701
theorem at79702 : batch kept 79702 2 = true := by decide +kernel
theorem tested79702 : Done 79702 79704 := lane at79702
theorem at79704 : job kept 79704 = true := by decide +kernel
theorem tested79704 : Done 79704 79705 := one at79704
theorem at79705 : job kept 79705 = true := by decide +kernel
theorem tested79705 : Done 79705 79706 := one at79705
theorem at79706 : batch kept 79706 2 = true := by decide +kernel
theorem tested79706 : Done 79706 79708 := lane at79706
theorem at79708 : job kept 79708 = true := by decide +kernel
theorem tested79708 : Done 79708 79709 := one at79708
theorem at79709 : batch kept 79709 2 = true := by decide +kernel
theorem tested79709 : Done 79709 79711 := lane at79709
theorem at79711 : batch kept 79711 2 = true := by decide +kernel
theorem tested79711 : Done 79711 79713 := lane at79711
theorem at79713 : job kept 79713 = true := by decide +kernel
theorem tested79713 : Done 79713 79714 := one at79713
theorem at79714 : job kept 79714 = true := by decide +kernel
theorem tested79714 : Done 79714 79715 := one at79714
theorem at79715 : batch kept 79715 2 = true := by decide +kernel
theorem tested79715 : Done 79715 79717 := lane at79715
theorem at79717 : batch kept 79717 3 = true := by decide +kernel
theorem tested79717 : Done 79717 79720 := lane at79717
theorem at79720 : job kept 79720 = true := by decide +kernel
theorem tested79720 : Done 79720 79721 := one at79720
theorem at79721 : batch kept 79721 2 = true := by decide +kernel
theorem tested79721 : Done 79721 79723 := lane at79721
theorem at79723 : batch kept 79723 3 = true := by decide +kernel
theorem tested79723 : Done 79723 79726 := lane at79723
theorem at79726 : job kept 79726 = true := by decide +kernel
theorem tested79726 : Done 79726 79727 := one at79726
theorem at79727 : batch kept 79727 2 = true := by decide +kernel
theorem tested79727 : Done 79727 79729 := lane at79727
theorem at79729p0 : part 79729 0 = true := by decide +kernel
theorem at79729p1 : part 79729 1 = true := by decide +kernel
theorem at79729p2 : part 79729 2 = true := by decide +kernel
theorem at79729p3 : part 79729 3 = true := by decide +kernel
theorem tested79729 : Done 79729 79730 := one (join at79729p0 at79729p1 at79729p2 at79729p3)
theorem at79730 : batch kept 79730 2 = true := by decide +kernel
theorem tested79730 : Done 79730 79732 := lane at79730
theorem at79732 : job kept 79732 = true := by decide +kernel
theorem tested79732 : Done 79732 79733 := one at79732
theorem at79733 : batch kept 79733 3 = true := by decide +kernel
theorem tested79733 : Done 79733 79736 := lane at79733
theorem at79736 : job kept 79736 = true := by decide +kernel
theorem tested79736 : Done 79736 79737 := one at79736
theorem at79737 : job kept 79737 = true := by decide +kernel
theorem tested79737 : Done 79737 79738 := one at79737
theorem at79738 : batch kept 79738 2 = true := by decide +kernel
theorem tested79738 : Done 79738 79740 := lane at79738
theorem at79740 : job kept 79740 = true := by decide +kernel
theorem tested79740 : Done 79740 79741 := one at79740
theorem at79741 : batch kept 79741 3 = true := by decide +kernel
theorem tested79741 : Done 79741 79744 := lane at79741
theorem at79744 : job kept 79744 = true := by decide +kernel
theorem tested79744 : Done 79744 79745 := one at79744
theorem at79745 : job kept 79745 = true := by decide +kernel
theorem tested79745 : Done 79745 79746 := one at79745
theorem at79746 : job kept 79746 = true := by decide +kernel
theorem tested79746 : Done 79746 79747 := one at79746
theorem at79747 : batch kept 79747 3 = true := by decide +kernel
theorem tested79747 : Done 79747 79750 := lane at79747
theorem at79750 : job kept 79750 = true := by decide +kernel
theorem tested79750 : Done 79750 79751 := one at79750
theorem at79751 : batch kept 79751 2 = true := by decide +kernel
theorem tested79751 : Done 79751 79753 := lane at79751
theorem at79753 : job kept 79753 = true := by decide +kernel
theorem tested79753 : Done 79753 79754 := one at79753
theorem at79754 : batch kept 79754 2 = true := by decide +kernel
theorem tested79754 : Done 79754 79756 := lane at79754
theorem at79756 : job kept 79756 = true := by decide +kernel
theorem tested79756 : Done 79756 79757 := one at79756
theorem at79757 : batch kept 79757 2 = true := by decide +kernel
theorem tested79757 : Done 79757 79759 := lane at79757
theorem at79759 : job kept 79759 = true := by decide +kernel
theorem tested79759 : Done 79759 79760 := one at79759
theorem at79760 : job kept 79760 = true := by decide +kernel
theorem tested79760 : Done 79760 79761 := one at79760
theorem at79761 : job kept 79761 = true := by decide +kernel
theorem tested79761 : Done 79761 79762 := one at79761
theorem at79762 : batch kept 79762 2 = true := by decide +kernel
theorem tested79762 : Done 79762 79764 := lane at79762
theorem at79764 : job kept 79764 = true := by decide +kernel
theorem tested79764 : Done 79764 79765 := one at79764
theorem at79765 : batch kept 79765 3 = true := by decide +kernel
theorem tested79765 : Done 79765 79768 := lane at79765
theorem at79768 : job kept 79768 = true := by decide +kernel
theorem tested79768 : Done 79768 79769 := one at79768
theorem at79769 : batch kept 79769 2 = true := by decide +kernel
theorem tested79769 : Done 79769 79771 := lane at79769
theorem at79771 : batch kept 79771 2 = true := by decide +kernel
theorem tested79771 : Done 79771 79773 := lane at79771
theorem at79773 : job kept 79773 = true := by decide +kernel
theorem tested79773 : Done 79773 79774 := one at79773
theorem at79774 : job kept 79774 = true := by decide +kernel
theorem tested79774 : Done 79774 79775 := one at79774
theorem at79775 : batch kept 79775 2 = true := by decide +kernel
theorem tested79775 : Done 79775 79777 := lane at79775
theorem at79777 : job kept 79777 = true := by decide +kernel
theorem tested79777 : Done 79777 79778 := one at79777
theorem at79778 : batch kept 79778 2 = true := by decide +kernel
theorem tested79778 : Done 79778 79780 := lane at79778
theorem at79780p0 : part 79780 0 = true := by decide +kernel
theorem at79780p1 : part 79780 1 = true := by decide +kernel
theorem at79780p2 : part 79780 2 = true := by decide +kernel
theorem at79780p3 : part 79780 3 = true := by decide +kernel
theorem tested79780 : Done 79780 79781 := one (join at79780p0 at79780p1 at79780p2 at79780p3)
theorem at79781 : batch kept 79781 4 = true := by decide +kernel
theorem tested79781 : Done 79781 79785 := lane at79781
theorem at79785 : job kept 79785 = true := by decide +kernel
theorem tested79785 : Done 79785 79786 := one at79785
theorem at79786 : job kept 79786 = true := by decide +kernel
theorem tested79786 : Done 79786 79787 := one at79786
theorem at79787 : batch kept 79787 2 = true := by decide +kernel
theorem tested79787 : Done 79787 79789 := lane at79787
theorem at79789 : batch kept 79789 3 = true := by decide +kernel
theorem tested79789 : Done 79789 79792 := lane at79789
theorem at79792 : job kept 79792 = true := by decide +kernel
theorem tested79792 : Done 79792 79793 := one at79792
theorem at79793 : job kept 79793 = true := by decide +kernel
theorem tested79793 : Done 79793 79794 := one at79793
theorem at79794 : job kept 79794 = true := by decide +kernel
theorem tested79794 : Done 79794 79795 := one at79794
theorem at79795 : batch kept 79795 2 = true := by decide +kernel
theorem tested79795 : Done 79795 79797 := lane at79795
theorem at79797 : batch kept 79797 3 = true := by decide +kernel
theorem tested79797 : Done 79797 79800 := lane at79797
theorem at79800 : job kept 79800 = true := by decide +kernel
theorem tested79800 : Done 79800 79801 := one at79800
theorem at79801p0 : part 79801 0 = true := by decide +kernel
theorem at79801p1 : part 79801 1 = true := by decide +kernel
theorem at79801p2 : part 79801 2 = true := by decide +kernel
theorem at79801p3 : part 79801 3 = true := by decide +kernel
theorem tested79801 : Done 79801 79802 := one (join at79801p0 at79801p1 at79801p2 at79801p3)
theorem at79802 : batch kept 79802 2 = true := by decide +kernel
theorem tested79802 : Done 79802 79804 := lane at79802
theorem at79804 : job kept 79804 = true := by decide +kernel
theorem tested79804 : Done 79804 79805 := one at79804
theorem at79805 : batch kept 79805 2 = true := by decide +kernel
theorem tested79805 : Done 79805 79807 := lane at79805
theorem at79807 : batch kept 79807 2 = true := by decide +kernel
theorem tested79807 : Done 79807 79809 := lane at79807
theorem at79809p0 : part 79809 0 = true := by decide +kernel
theorem at79809p1 : part 79809 1 = true := by decide +kernel
theorem at79809p2 : part 79809 2 = true := by decide +kernel
theorem at79809p3 : part 79809 3 = true := by decide +kernel
theorem tested79809 : Done 79809 79810 := one (join at79809p0 at79809p1 at79809p2 at79809p3)
theorem at79810 : batch kept 79810 2 = true := by decide +kernel
theorem tested79810 : Done 79810 79812 := lane at79810
theorem at79812 : batch kept 79812 2 = true := by decide +kernel
theorem tested79812 : Done 79812 79814 := lane at79812
theorem at79814 : batch kept 79814 2 = true := by decide +kernel
theorem tested79814 : Done 79814 79816 := lane at79814
theorem at79816p0 : part 79816 0 = true := by decide +kernel
theorem at79816p1 : part 79816 1 = true := by decide +kernel
theorem at79816p2 : part 79816 2 = true := by decide +kernel
theorem at79816p3 : part 79816 3 = true := by decide +kernel
theorem tested79816 : Done 79816 79817 := one (join at79816p0 at79816p1 at79816p2 at79816p3)
theorem at79817 : batch kept 79817 2 = true := by decide +kernel
theorem tested79817 : Done 79817 79819 := lane at79817
theorem at79819 : batch kept 79819 2 = true := by decide +kernel
theorem tested79819 : Done 79819 79821 := lane at79819
theorem at79821 : job kept 79821 = true := by decide +kernel
theorem tested79821 : Done 79821 79822 := one at79821
theorem at79822 : batch kept 79822 2 = true := by decide +kernel
theorem tested79822 : Done 79822 79824 := lane at79822
theorem at79824 : job kept 79824 = true := by decide +kernel
theorem tested79824 : Done 79824 79825 := one at79824
theorem at79825 : job kept 79825 = true := by decide +kernel
theorem tested79825 : Done 79825 79826 := one at79825
theorem at79826 : batch kept 79826 2 = true := by decide +kernel
theorem tested79826 : Done 79826 79828 := lane at79826
theorem at79828 : job kept 79828 = true := by decide +kernel
theorem tested79828 : Done 79828 79829 := one at79828
theorem at79829 : batch kept 79829 2 = true := by decide +kernel
theorem tested79829 : Done 79829 79831 := lane at79829
theorem at79831 : batch kept 79831 2 = true := by decide +kernel
theorem tested79831 : Done 79831 79833 := lane at79831
theorem at79833 : job kept 79833 = true := by decide +kernel
theorem tested79833 : Done 79833 79834 := one at79833
theorem at79834 : job kept 79834 = true := by decide +kernel
theorem tested79834 : Done 79834 79835 := one at79834
theorem at79835 : job kept 79835 = true := by decide +kernel
theorem tested79835 : Done 79835 79836 := one at79835
theorem at79836 : job kept 79836 = true := by decide +kernel
theorem tested79836 : Done 79836 79837 := one at79836
theorem at79837 : batch kept 79837 3 = true := by decide +kernel
theorem tested79837 : Done 79837 79840 := lane at79837
theorem at79840 : job kept 79840 = true := by decide +kernel
theorem tested79840 : Done 79840 79841 := one at79840
theorem at79841 : batch kept 79841 2 = true := by decide +kernel
theorem tested79841 : Done 79841 79843 := lane at79841
theorem at79843 : batch kept 79843 2 = true := by decide +kernel
theorem tested79843 : Done 79843 79845 := lane at79843
theorem at79845 : job kept 79845 = true := by decide +kernel
theorem tested79845 : Done 79845 79846 := one at79845
theorem at79846 : job kept 79846 = true := by decide +kernel
theorem tested79846 : Done 79846 79847 := one at79846
theorem at79847 : batch kept 79847 2 = true := by decide +kernel
theorem tested79847 : Done 79847 79849 := lane at79847
theorem at79849p0 : part 79849 0 = true := by decide +kernel
theorem at79849p1 : part 79849 1 = true := by decide +kernel
theorem at79849p2 : part 79849 2 = true := by decide +kernel
theorem at79849p3 : part 79849 3 = true := by decide +kernel
theorem tested79849 : Done 79849 79850 := one (join at79849p0 at79849p1 at79849p2 at79849p3)
theorem at79850 : batch kept 79850 2 = true := by decide +kernel
theorem tested79850 : Done 79850 79852 := lane at79850
theorem at79852 : batch kept 79852 2 = true := by decide +kernel
theorem tested79852 : Done 79852 79854 := lane at79852
theorem at79854 : job kept 79854 = true := by decide +kernel
theorem tested79854 : Done 79854 79855 := one at79854
theorem at79855 : batch kept 79855 2 = true := by decide +kernel
theorem tested79855 : Done 79855 79857 := lane at79855
theorem at79857 : job kept 79857 = true := by decide +kernel
theorem tested79857 : Done 79857 79858 := one at79857
theorem at79858 : batch kept 79858 2 = true := by decide +kernel
theorem tested79858 : Done 79858 79860 := lane at79858
theorem at79860 : job kept 79860 = true := by decide +kernel
theorem tested79860 : Done 79860 79861 := one at79860
theorem at79861 : batch kept 79861 3 = true := by decide +kernel
theorem tested79861 : Done 79861 79864 := lane at79861
theorem at79864p0 : part 79864 0 = true := by decide +kernel
theorem at79864p1 : part 79864 1 = true := by decide +kernel
theorem at79864p2 : part 79864 2 = true := by decide +kernel
theorem at79864p3 : part 79864 3 = true := by decide +kernel
theorem tested79864 : Done 79864 79865 := one (join at79864p0 at79864p1 at79864p2 at79864p3)
theorem at79865 : batch kept 79865 2 = true := by decide +kernel
theorem tested79865 : Done 79865 79867 := lane at79865
theorem at79867 : batch kept 79867 3 = true := by decide +kernel
theorem tested79867 : Done 79867 79870 := lane at79867
theorem at79870 : batch kept 79870 2 = true := by decide +kernel
theorem tested79870 : Done 79870 79872 := lane at79870
theorem at79872 : job kept 79872 = true := by decide +kernel
theorem tested79872 : Done 79872 79873 := one at79872
theorem at79873 : job kept 79873 = true := by decide +kernel
theorem tested79873 : Done 79873 79874 := one at79873
theorem at79874 : batch kept 79874 2 = true := by decide +kernel
theorem tested79874 : Done 79874 79876 := lane at79874
theorem at79876p0 : part 79876 0 = true := by decide +kernel
theorem at79876p1 : part 79876 1 = true := by decide +kernel
theorem at79876p2 : part 79876 2 = true := by decide +kernel
theorem at79876p3 : part 79876 3 = true := by decide +kernel
theorem tested79876 : Done 79876 79877 := one (join at79876p0 at79876p1 at79876p2 at79876p3)
theorem at79877 : batch kept 79877 2 = true := by decide +kernel
theorem tested79877 : Done 79877 79879 := lane at79877
theorem at79879 : job kept 79879 = true := by decide +kernel
theorem tested79879 : Done 79879 79880 := one at79879
theorem at79880 : job kept 79880 = true := by decide +kernel
theorem tested79880 : Done 79880 79881 := one at79880
theorem at79881 : job kept 79881 = true := by decide +kernel
theorem tested79881 : Done 79881 79882 := one at79881
theorem at79882 : batch kept 79882 2 = true := by decide +kernel
theorem tested79882 : Done 79882 79884 := lane at79882
theorem at79884 : job kept 79884 = true := by decide +kernel
theorem tested79884 : Done 79884 79885 := one at79884
theorem at79885 : batch kept 79885 2 = true := by decide +kernel
theorem tested79885 : Done 79885 79887 := lane at79885
theorem at79887 : batch kept 79887 2 = true := by decide +kernel
theorem tested79887 : Done 79887 79889 := lane at79887
theorem at79889 : job kept 79889 = true := by decide +kernel
theorem tested79889 : Done 79889 79890 := one at79889
theorem at79890 : job kept 79890 = true := by decide +kernel
theorem tested79890 : Done 79890 79891 := one at79890
theorem at79891 : batch kept 79891 3 = true := by decide +kernel
theorem tested79891 : Done 79891 79894 := lane at79891
theorem at79894 : job kept 79894 = true := by decide +kernel
theorem tested79894 : Done 79894 79895 := one at79894
theorem at79895 : batch kept 79895 2 = true := by decide +kernel
theorem tested79895 : Done 79895 79897 := lane at79895
theorem at79897 : job kept 79897 = true := by decide +kernel
theorem tested79897 : Done 79897 79898 := one at79897
theorem at79898 : batch kept 79898 2 = true := by decide +kernel
theorem tested79898 : Done 79898 79900 := lane at79898
theorem at79900 : job kept 79900 = true := by decide +kernel
theorem tested79900 : Done 79900 79901 := one at79900
theorem at79901 : batch kept 79901 3 = true := by decide +kernel
theorem tested79901 : Done 79901 79904 := lane at79901
theorem at79904 : job kept 79904 = true := by decide +kernel
theorem tested79904 : Done 79904 79905 := one at79904
theorem at79905 : job kept 79905 = true := by decide +kernel
theorem tested79905 : Done 79905 79906 := one at79905
theorem at79906 : job kept 79906 = true := by decide +kernel
theorem tested79906 : Done 79906 79907 := one at79906
theorem at79907 : batch kept 79907 2 = true := by decide +kernel
theorem tested79907 : Done 79907 79909 := lane at79907
theorem at79909 : batch kept 79909 2 = true := by decide +kernel
theorem tested79909 : Done 79909 79911 := lane at79909
theorem at79911 : job kept 79911 = true := by decide +kernel
theorem tested79911 : Done 79911 79912 := one at79911
theorem at79912 : job kept 79912 = true := by decide +kernel
theorem tested79912 : Done 79912 79913 := one at79912
theorem at79913 : job kept 79913 = true := by decide +kernel
theorem tested79913 : Done 79913 79914 := one at79913
theorem at79914 : job kept 79914 = true := by decide +kernel
theorem tested79914 : Done 79914 79915 := one at79914
theorem at79915 : batch kept 79915 3 = true := by decide +kernel
theorem tested79915 : Done 79915 79918 := lane at79915
theorem at79918 : batch kept 79918 2 = true := by decide +kernel
theorem tested79918 : Done 79918 79920 := lane at79918
theorem at79920 : job kept 79920 = true := by decide +kernel
theorem tested79920 : Done 79920 79921 := one at79920
theorem at79921p0 : part 79921 0 = true := by decide +kernel
theorem at79921p1 : part 79921 1 = true := by decide +kernel
theorem at79921p2 : part 79921 2 = true := by decide +kernel
theorem at79921p3 : part 79921 3 = true := by decide +kernel
theorem tested79921 : Done 79921 79922 := one (join at79921p0 at79921p1 at79921p2 at79921p3)
theorem at79922 : batch kept 79922 2 = true := by decide +kernel
theorem tested79922 : Done 79922 79924 := lane at79922
theorem at79924 : job kept 79924 = true := by decide +kernel
theorem tested79924 : Done 79924 79925 := one at79924
theorem at79925 : batch kept 79925 2 = true := by decide +kernel
theorem tested79925 : Done 79925 79927 := lane at79925
theorem at79927 : batch kept 79927 2 = true := by decide +kernel
theorem tested79927 : Done 79927 79929 := lane at79927
theorem at79929 : job kept 79929 = true := by decide +kernel
theorem tested79929 : Done 79929 79930 := one at79929
theorem at79930 : batch kept 79930 2 = true := by decide +kernel
theorem tested79930 : Done 79930 79932 := lane at79930
theorem at79932 : batch kept 79932 2 = true := by decide +kernel
theorem tested79932 : Done 79932 79934 := lane at79932
theorem at79934 : batch kept 79934 2 = true := by decide +kernel
theorem tested79934 : Done 79934 79936 := lane at79934
theorem at79936 : job kept 79936 = true := by decide +kernel
theorem tested79936 : Done 79936 79937 := one at79936
theorem at79937 : batch kept 79937 2 = true := by decide +kernel
theorem tested79937 : Done 79937 79939 := lane at79937
theorem at79939 : job kept 79939 = true := by decide +kernel
theorem tested79939 : Done 79939 79940 := one at79939
theorem at79940 : batch kept 79940 2 = true := by decide +kernel
theorem tested79940 : Done 79940 79942 := lane at79940
theorem at79942 : batch kept 79942 2 = true := by decide +kernel
theorem tested79942 : Done 79942 79944 := lane at79942
theorem at79944 : job kept 79944 = true := by decide +kernel
theorem tested79944 : Done 79944 79945 := one at79944
theorem at79945 : job kept 79945 = true := by decide +kernel
theorem tested79945 : Done 79945 79946 := one at79945
theorem at79946 : batch kept 79946 2 = true := by decide +kernel
theorem tested79946 : Done 79946 79948 := lane at79946
theorem at79948 : job kept 79948 = true := by decide +kernel
theorem tested79948 : Done 79948 79949 := one at79948
theorem at79949 : batch kept 79949 2 = true := by decide +kernel
theorem tested79949 : Done 79949 79951 := lane at79949
theorem at79951 : batch kept 79951 2 = true := by decide +kernel
theorem tested79951 : Done 79951 79953 := lane at79951
theorem at79953 : job kept 79953 = true := by decide +kernel
theorem tested79953 : Done 79953 79954 := one at79953
theorem at79954 : job kept 79954 = true := by decide +kernel
theorem tested79954 : Done 79954 79955 := one at79954
theorem at79955 : job kept 79955 = true := by decide +kernel
theorem tested79955 : Done 79955 79956 := one at79955
theorem at79956 : job kept 79956 = true := by decide +kernel
theorem tested79956 : Done 79956 79957 := one at79956
theorem at79957 : batch kept 79957 3 = true := by decide +kernel
theorem tested79957 : Done 79957 79960 := lane at79957
theorem at79960 : job kept 79960 = true := by decide +kernel
theorem tested79960 : Done 79960 79961 := one at79960
theorem at79961 : batch kept 79961 2 = true := by decide +kernel
theorem tested79961 : Done 79961 79963 := lane at79961
theorem at79963 : batch kept 79963 3 = true := by decide +kernel
theorem tested79963 : Done 79963 79966 := lane at79963
theorem at79966 : job kept 79966 = true := by decide +kernel
theorem tested79966 : Done 79966 79967 := one at79966
theorem at79967 : batch kept 79967 2 = true := by decide +kernel
theorem tested79967 : Done 79967 79969 := lane at79967
theorem at79969p0 : part 79969 0 = true := by decide +kernel
theorem at79969p1 : part 79969 1 = true := by decide +kernel
theorem at79969p2 : part 79969 2 = true := by decide +kernel
theorem at79969p3 : part 79969 3 = true := by decide +kernel
theorem tested79969 : Done 79969 79970 := one (join at79969p0 at79969p1 at79969p2 at79969p3)
theorem at79970 : batch kept 79970 2 = true := by decide +kernel
theorem tested79970 : Done 79970 79972 := lane at79970
theorem at79972 : batch kept 79972 2 = true := by decide +kernel
theorem tested79972 : Done 79972 79974 := lane at79972
theorem at79974 : job kept 79974 = true := by decide +kernel
theorem tested79974 : Done 79974 79975 := one at79974
theorem at79975 : batch kept 79975 2 = true := by decide +kernel
theorem tested79975 : Done 79975 79977 := lane at79975
theorem at79977 : job kept 79977 = true := by decide +kernel
theorem tested79977 : Done 79977 79978 := one at79977
theorem at79978 : batch kept 79978 2 = true := by decide +kernel
theorem tested79978 : Done 79978 79980 := lane at79978
theorem at79980 : job kept 79980 = true := by decide +kernel
theorem tested79980 : Done 79980 79981 := one at79980
theorem at79981 : batch kept 79981 2 = true := by decide +kernel
theorem tested79981 : Done 79981 79983 := lane at79981
theorem at79983 : job kept 79983 = true := by decide +kernel
theorem tested79983 : Done 79983 79984 := one at79983
theorem at79984p0 : part 79984 0 = true := by decide +kernel
theorem at79984p1 : part 79984 1 = true := by decide +kernel
theorem at79984p2 : part 79984 2 = true := by decide +kernel
theorem at79984p3 : part 79984 3 = true := by decide +kernel
theorem tested79984 : Done 79984 79985 := one (join at79984p0 at79984p1 at79984p2 at79984p3)
theorem at79985 : batch kept 79985 2 = true := by decide +kernel
theorem tested79985 : Done 79985 79987 := lane at79985
theorem at79987 : batch kept 79987 3 = true := by decide +kernel
theorem tested79987 : Done 79987 79990 := lane at79987
theorem at79990 : job kept 79990 = true := by decide +kernel
theorem tested79990 : Done 79990 79991 := one at79990
theorem at79991 : batch kept 79991 2 = true := by decide +kernel
theorem tested79991 : Done 79991 79993 := lane at79991
theorem at79993 : job kept 79993 = true := by decide +kernel
theorem tested79993 : Done 79993 79994 := one at79993
theorem at79994 : batch kept 79994 2 = true := by decide +kernel
theorem tested79994 : Done 79994 79996 := lane at79994
theorem at79996 : job kept 79996 = true := by decide +kernel
theorem tested79996 : Done 79996 79997 := one at79996
theorem at79997 : batch kept 79997 2 = true := by decide +kernel
theorem tested79997 : Done 79997 79999 := lane at79997
theorem at79999 : batch kept 79999 2 = true := by decide +kernel
theorem tested79999 : Done 79999 80001 := lane at79999
theorem at80001 : job kept 80001 = true := by decide +kernel
theorem tested80001 : Done 80001 80002 := one at80001
theorem at80002 : batch kept 80002 2 = true := by decide +kernel
theorem tested80002 : Done 80002 80004 := lane at80002
theorem at80004 : job kept 80004 = true := by decide +kernel
theorem tested80004 : Done 80004 80005 := one at80004
theorem at80005 : batch kept 80005 3 = true := by decide +kernel
theorem tested80005 : Done 80005 80008 := lane at80005
theorem at80008 : job kept 80008 = true := by decide +kernel
theorem tested80008 : Done 80008 80009 := one at80008
theorem at80009 : batch kept 80009 2 = true := by decide +kernel
theorem tested80009 : Done 80009 80011 := lane at80009
theorem at80011 : job kept 80011 = true := by decide +kernel
theorem tested80011 : Done 80011 80012 := one at80011
theorem at80012 : batch kept 80012 2 = true := by decide +kernel
theorem tested80012 : Done 80012 80014 := lane at80012
theorem at80014 : job kept 80014 = true := by decide +kernel
theorem tested80014 : Done 80014 80015 := one at80014

theorem page79604 : Done 79604 80015 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested79604 tested79606) (pair tested79607 tested79609)) (pair (pair tested79610 tested79612) (pair tested79613 tested79616))) (pair (pair (pair tested79617 tested79618) (pair tested79620 tested79621)) (pair (pair tested79624 tested79625) (pair tested79626 tested79627)))) (pair (pair (pair (pair tested79630 tested79632) (pair tested79633 tested79634)) (pair (pair tested79636 tested79637) (pair tested79639 tested79641))) (pair (pair (pair tested79642 tested79644) (pair tested79645 tested79647)) (pair (pair tested79648 tested79649) (pair tested79651 tested79654))))) (pair (pair (pair (pair (pair tested79655 tested79656) (pair tested79657 tested79658)) (pair (pair tested79660 tested79661) (pair tested79664 tested79665))) (pair (pair (pair tested79666 tested79667) (pair tested79669 tested79671)) (pair (pair tested79672 tested79673) (pair tested79675 tested79676)))) (pair (pair (pair (pair tested79678 tested79680) (pair tested79681 tested79682)) (pair (pair tested79684 tested79685) (pair tested79688 tested79689))) (pair (pair (pair tested79690 tested79691) (pair tested79694 tested79696)) (pair (pair tested79697 tested79699) (pair tested79701 (pair tested79702 tested79704))))))) (pair (pair (pair (pair (pair (pair tested79705 tested79706) (pair tested79708 tested79709)) (pair (pair tested79711 tested79713) (pair tested79714 tested79715))) (pair (pair (pair tested79717 tested79720) (pair tested79721 tested79723)) (pair (pair tested79726 tested79727) (pair tested79729 tested79730)))) (pair (pair (pair (pair tested79732 tested79733) (pair tested79736 tested79737)) (pair (pair tested79738 tested79740) (pair tested79741 tested79744))) (pair (pair (pair tested79745 tested79746) (pair tested79747 tested79750)) (pair (pair tested79751 tested79753) (pair tested79754 tested79756))))) (pair (pair (pair (pair (pair tested79757 tested79759) (pair tested79760 tested79761)) (pair (pair tested79762 tested79764) (pair tested79765 tested79768))) (pair (pair (pair tested79769 tested79771) (pair tested79773 tested79774)) (pair (pair tested79775 tested79777) (pair tested79778 tested79780)))) (pair (pair (pair (pair tested79781 tested79785) (pair tested79786 tested79787)) (pair (pair tested79789 tested79792) (pair tested79793 tested79794))) (pair (pair (pair tested79795 tested79797) (pair tested79800 tested79801)) (pair (pair tested79802 tested79804) (pair tested79805 (pair tested79807 tested79809)))))))) (pair (pair (pair (pair (pair (pair (pair tested79810 tested79812) (pair tested79814 tested79816)) (pair (pair tested79817 tested79819) (pair tested79821 tested79822))) (pair (pair (pair tested79824 tested79825) (pair tested79826 tested79828)) (pair (pair tested79829 tested79831) (pair tested79833 tested79834)))) (pair (pair (pair (pair tested79835 tested79836) (pair tested79837 tested79840)) (pair (pair tested79841 tested79843) (pair tested79845 tested79846))) (pair (pair (pair tested79847 tested79849) (pair tested79850 tested79852)) (pair (pair tested79854 tested79855) (pair tested79857 tested79858))))) (pair (pair (pair (pair (pair tested79860 tested79861) (pair tested79864 tested79865)) (pair (pair tested79867 tested79870) (pair tested79872 tested79873))) (pair (pair (pair tested79874 tested79876) (pair tested79877 tested79879)) (pair (pair tested79880 tested79881) (pair tested79882 tested79884)))) (pair (pair (pair (pair tested79885 tested79887) (pair tested79889 tested79890)) (pair (pair tested79891 tested79894) (pair tested79895 tested79897))) (pair (pair (pair tested79898 tested79900) (pair tested79901 tested79904)) (pair (pair tested79905 tested79906) (pair tested79907 (pair tested79909 tested79911))))))) (pair (pair (pair (pair (pair (pair tested79912 tested79913) (pair tested79914 tested79915)) (pair (pair tested79918 tested79920) (pair tested79921 tested79922))) (pair (pair (pair tested79924 tested79925) (pair tested79927 tested79929)) (pair (pair tested79930 tested79932) (pair tested79934 tested79936)))) (pair (pair (pair (pair tested79937 tested79939) (pair tested79940 tested79942)) (pair (pair tested79944 tested79945) (pair tested79946 tested79948))) (pair (pair (pair tested79949 tested79951) (pair tested79953 tested79954)) (pair (pair tested79955 tested79956) (pair tested79957 tested79960))))) (pair (pair (pair (pair (pair tested79961 tested79963) (pair tested79966 tested79967)) (pair (pair tested79969 tested79970) (pair tested79972 tested79974))) (pair (pair (pair tested79975 tested79977) (pair tested79978 tested79980)) (pair (pair tested79981 tested79983) (pair tested79984 tested79985)))) (pair (pair (pair (pair tested79987 tested79990) (pair tested79991 tested79993)) (pair (pair tested79994 tested79996) (pair tested79997 tested79999))) (pair (pair (pair tested80001 tested80002) (pair tested80004 tested80005)) (pair (pair tested80008 tested80009) (pair tested80011 (pair tested80012 tested80014)))))))))

end A366724.Junco
#print axioms A366724.Junco.page79604
