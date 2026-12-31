import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at61607 : job kept 61607 = true := by decide +kernel
theorem tested61607 : Done 61607 61608 := one at61607
theorem at61608 : job kept 61608 = true := by decide +kernel
theorem tested61608 : Done 61608 61609 := one at61608
theorem at61609p0 : part 61609 0 = true := by decide +kernel
theorem at61609p1 : part 61609 1 = true := by decide +kernel
theorem at61609p2 : part 61609 2 = true := by decide +kernel
theorem at61609p3 : part 61609 3 = true := by decide +kernel
theorem tested61609 : Done 61609 61610 := one (join at61609p0 at61609p1 at61609p2 at61609p3)
theorem at61610 : batch kept 61610 2 = true := by decide +kernel
theorem tested61610 : Done 61610 61612 := lane at61610
theorem at61612 : job kept 61612 = true := by decide +kernel
theorem tested61612 : Done 61612 61613 := one at61612
theorem at61613 : batch kept 61613 2 = true := by decide +kernel
theorem tested61613 : Done 61613 61615 := lane at61613
theorem at61615 : job kept 61615 = true := by decide +kernel
theorem tested61615 : Done 61615 61616 := one at61615
theorem at61616 : job kept 61616 = true := by decide +kernel
theorem tested61616 : Done 61616 61617 := one at61616
theorem at61617 : job kept 61617 = true := by decide +kernel
theorem tested61617 : Done 61617 61618 := one at61617
theorem at61618 : batch kept 61618 2 = true := by decide +kernel
theorem tested61618 : Done 61618 61620 := lane at61618
theorem at61620p0 : part 61620 0 = true := by decide +kernel
theorem at61620p1 : part 61620 1 = true := by decide +kernel
theorem at61620p2 : part 61620 2 = true := by decide +kernel
theorem at61620p3 : part 61620 3 = true := by decide +kernel
theorem tested61620 : Done 61620 61621 := one (join at61620p0 at61620p1 at61620p2 at61620p3)
theorem at61621 : batch kept 61621 2 = true := by decide +kernel
theorem tested61621 : Done 61621 61623 := lane at61621
theorem at61623 : job kept 61623 = true := by decide +kernel
theorem tested61623 : Done 61623 61624 := one at61623
theorem at61624p0 : part 61624 0 = true := by decide +kernel
theorem at61624p1 : part 61624 1 = true := by decide +kernel
theorem at61624p2 : part 61624 2 = true := by decide +kernel
theorem at61624p3 : part 61624 3 = true := by decide +kernel
theorem tested61624 : Done 61624 61625 := one (join at61624p0 at61624p1 at61624p2 at61624p3)
theorem at61625 : job kept 61625 = true := by decide +kernel
theorem tested61625 : Done 61625 61626 := one at61625
theorem at61626 : job kept 61626 = true := by decide +kernel
theorem tested61626 : Done 61626 61627 := one at61626
theorem at61627 : batch kept 61627 2 = true := by decide +kernel
theorem tested61627 : Done 61627 61629 := lane at61627
theorem at61629 : job kept 61629 = true := by decide +kernel
theorem tested61629 : Done 61629 61630 := one at61629
theorem at61630 : job kept 61630 = true := by decide +kernel
theorem tested61630 : Done 61630 61631 := one at61630
theorem at61631 : batch kept 61631 2 = true := by decide +kernel
theorem tested61631 : Done 61631 61633 := lane at61631
theorem at61633 : job kept 61633 = true := by decide +kernel
theorem tested61633 : Done 61633 61634 := one at61633
theorem at61634 : batch kept 61634 2 = true := by decide +kernel
theorem tested61634 : Done 61634 61636 := lane at61634
theorem at61636p0 : part 61636 0 = true := by decide +kernel
theorem at61636p1 : part 61636 1 = true := by decide +kernel
theorem at61636p2 : part 61636 2 = true := by decide +kernel
theorem at61636p3 : part 61636 3 = true := by decide +kernel
theorem tested61636 : Done 61636 61637 := one (join at61636p0 at61636p1 at61636p2 at61636p3)
theorem at61637 : batch kept 61637 2 = true := by decide +kernel
theorem tested61637 : Done 61637 61639 := lane at61637
theorem at61639 : job kept 61639 = true := by decide +kernel
theorem tested61639 : Done 61639 61640 := one at61639
theorem at61640 : job kept 61640 = true := by decide +kernel
theorem tested61640 : Done 61640 61641 := one at61640
theorem at61641p0 : part 61641 0 = true := by decide +kernel
theorem at61641p1 : part 61641 1 = true := by decide +kernel
theorem at61641p2 : part 61641 2 = true := by decide +kernel
theorem at61641p3 : part 61641 3 = true := by decide +kernel
theorem tested61641 : Done 61641 61642 := one (join at61641p0 at61641p1 at61641p2 at61641p3)
theorem at61642 : batch kept 61642 2 = true := by decide +kernel
theorem tested61642 : Done 61642 61644 := lane at61642
theorem at61644 : job kept 61644 = true := by decide +kernel
theorem tested61644 : Done 61644 61645 := one at61644
theorem at61645 : batch kept 61645 2 = true := by decide +kernel
theorem tested61645 : Done 61645 61647 := lane at61645
theorem at61647 : job kept 61647 = true := by decide +kernel
theorem tested61647 : Done 61647 61648 := one at61647
theorem at61648 : job kept 61648 = true := by decide +kernel
theorem tested61648 : Done 61648 61649 := one at61648
theorem at61649 : job kept 61649 = true := by decide +kernel
theorem tested61649 : Done 61649 61650 := one at61649
theorem at61650 : job kept 61650 = true := by decide +kernel
theorem tested61650 : Done 61650 61651 := one at61650
theorem at61651 : job kept 61651 = true := by decide +kernel
theorem tested61651 : Done 61651 61652 := one at61651
theorem at61652 : batch kept 61652 2 = true := by decide +kernel
theorem tested61652 : Done 61652 61654 := lane at61652
theorem at61654 : job kept 61654 = true := by decide +kernel
theorem tested61654 : Done 61654 61655 := one at61654
theorem at61655 : job kept 61655 = true := by decide +kernel
theorem tested61655 : Done 61655 61656 := one at61655
theorem at61656 : job kept 61656 = true := by decide +kernel
theorem tested61656 : Done 61656 61657 := one at61656
theorem at61657p0 : part 61657 0 = true := by decide +kernel
theorem at61657p1 : part 61657 1 = true := by decide +kernel
theorem at61657p2 : part 61657 2 = true := by decide +kernel
theorem at61657p3 : part 61657 3 = true := by decide +kernel
theorem tested61657 : Done 61657 61658 := one (join at61657p0 at61657p1 at61657p2 at61657p3)
theorem at61658 : batch kept 61658 2 = true := by decide +kernel
theorem tested61658 : Done 61658 61660 := lane at61658
theorem at61660 : job kept 61660 = true := by decide +kernel
theorem tested61660 : Done 61660 61661 := one at61660
theorem at61661 : batch kept 61661 2 = true := by decide +kernel
theorem tested61661 : Done 61661 61663 := lane at61661
theorem at61663 : job kept 61663 = true := by decide +kernel
theorem tested61663 : Done 61663 61664 := one at61663
theorem at61664 : job kept 61664 = true := by decide +kernel
theorem tested61664 : Done 61664 61665 := one at61664
theorem at61665p0 : part 61665 0 = true := by decide +kernel
theorem at61665p1 : part 61665 1 = true := by decide +kernel
theorem at61665p2 : part 61665 2 = true := by decide +kernel
theorem at61665p3 : part 61665 3 = true := by decide +kernel
theorem tested61665 : Done 61665 61666 := one (join at61665p0 at61665p1 at61665p2 at61665p3)
theorem at61666 : job kept 61666 = true := by decide +kernel
theorem tested61666 : Done 61666 61667 := one at61666
theorem at61667 : batch kept 61667 2 = true := by decide +kernel
theorem tested61667 : Done 61667 61669 := lane at61667
theorem at61669 : job kept 61669 = true := by decide +kernel
theorem tested61669 : Done 61669 61670 := one at61669
theorem at61670 : batch kept 61670 2 = true := by decide +kernel
theorem tested61670 : Done 61670 61672 := lane at61670
theorem at61672 : job kept 61672 = true := by decide +kernel
theorem tested61672 : Done 61672 61673 := one at61672
theorem at61673 : job kept 61673 = true := by decide +kernel
theorem tested61673 : Done 61673 61674 := one at61673
theorem at61674 : job kept 61674 = true := by decide +kernel
theorem tested61674 : Done 61674 61675 := one at61674
theorem at61675 : job kept 61675 = true := by decide +kernel
theorem tested61675 : Done 61675 61676 := one at61675
theorem at61676 : batch kept 61676 2 = true := by decide +kernel
theorem tested61676 : Done 61676 61678 := lane at61676
theorem at61678 : job kept 61678 = true := by decide +kernel
theorem tested61678 : Done 61678 61679 := one at61678
theorem at61679 : job kept 61679 = true := by decide +kernel
theorem tested61679 : Done 61679 61680 := one at61679
theorem at61680 : job kept 61680 = true := by decide +kernel
theorem tested61680 : Done 61680 61681 := one at61680
theorem at61681p0 : part 61681 0 = true := by decide +kernel
theorem at61681p1 : part 61681 1 = true := by decide +kernel
theorem at61681p2 : part 61681 2 = true := by decide +kernel
theorem at61681p3 : part 61681 3 = true := by decide +kernel
theorem tested61681 : Done 61681 61682 := one (join at61681p0 at61681p1 at61681p2 at61681p3)
theorem at61682 : batch kept 61682 2 = true := by decide +kernel
theorem tested61682 : Done 61682 61684 := lane at61682
theorem at61684p0 : part 61684 0 = true := by decide +kernel
theorem at61684p1 : part 61684 1 = true := by decide +kernel
theorem at61684p2 : part 61684 2 = true := by decide +kernel
theorem at61684p3 : part 61684 3 = true := by decide +kernel
theorem tested61684 : Done 61684 61685 := one (join at61684p0 at61684p1 at61684p2 at61684p3)
theorem at61685 : job kept 61685 = true := by decide +kernel
theorem tested61685 : Done 61685 61686 := one at61685
theorem at61686 : job kept 61686 = true := by decide +kernel
theorem tested61686 : Done 61686 61687 := one at61686
theorem at61687 : batch kept 61687 2 = true := by decide +kernel
theorem tested61687 : Done 61687 61689 := lane at61687
theorem at61689 : job kept 61689 = true := by decide +kernel
theorem tested61689 : Done 61689 61690 := one at61689
theorem at61690 : job kept 61690 = true := by decide +kernel
theorem tested61690 : Done 61690 61691 := one at61690
theorem at61691 : job kept 61691 = true := by decide +kernel
theorem tested61691 : Done 61691 61692 := one at61691
theorem at61692 : job kept 61692 = true := by decide +kernel
theorem tested61692 : Done 61692 61693 := one at61692
theorem at61693 : batch kept 61693 2 = true := by decide +kernel
theorem tested61693 : Done 61693 61695 := lane at61693
theorem at61695 : job kept 61695 = true := by decide +kernel
theorem tested61695 : Done 61695 61696 := one at61695
theorem at61696p0 : part 61696 0 = true := by decide +kernel
theorem at61696p1 : part 61696 1 = true := by decide +kernel
theorem at61696p2 : part 61696 2 = true := by decide +kernel
theorem at61696p3 : part 61696 3 = true := by decide +kernel
theorem tested61696 : Done 61696 61697 := one (join at61696p0 at61696p1 at61696p2 at61696p3)
theorem at61697 : batch kept 61697 2 = true := by decide +kernel
theorem tested61697 : Done 61697 61699 := lane at61697
theorem at61699 : job kept 61699 = true := by decide +kernel
theorem tested61699 : Done 61699 61700 := one at61699
theorem at61700 : job kept 61700 = true := by decide +kernel
theorem tested61700 : Done 61700 61701 := one at61700
theorem at61701 : job kept 61701 = true := by decide +kernel
theorem tested61701 : Done 61701 61702 := one at61701
theorem at61702 : batch kept 61702 2 = true := by decide +kernel
theorem tested61702 : Done 61702 61704 := lane at61702
theorem at61704 : job kept 61704 = true := by decide +kernel
theorem tested61704 : Done 61704 61705 := one at61704
theorem at61705p0 : part 61705 0 = true := by decide +kernel
theorem at61705p1 : part 61705 1 = true := by decide +kernel
theorem at61705p2 : part 61705 2 = true := by decide +kernel
theorem at61705p3 : part 61705 3 = true := by decide +kernel
theorem tested61705 : Done 61705 61706 := one (join at61705p0 at61705p1 at61705p2 at61705p3)
theorem at61706 : batch kept 61706 2 = true := by decide +kernel
theorem tested61706 : Done 61706 61708 := lane at61706
theorem at61708 : job kept 61708 = true := by decide +kernel
theorem tested61708 : Done 61708 61709 := one at61708
theorem at61709 : batch kept 61709 2 = true := by decide +kernel
theorem tested61709 : Done 61709 61711 := lane at61709
theorem at61711 : job kept 61711 = true := by decide +kernel
theorem tested61711 : Done 61711 61712 := one at61711
theorem at61712 : job kept 61712 = true := by decide +kernel
theorem tested61712 : Done 61712 61713 := one at61712
theorem at61713 : job kept 61713 = true := by decide +kernel
theorem tested61713 : Done 61713 61714 := one at61713
theorem at61714p0 : part 61714 0 = true := by decide +kernel
theorem at61714p1 : part 61714 1 = true := by decide +kernel
theorem at61714p2 : part 61714 2 = true := by decide +kernel
theorem at61714p3 : part 61714 3 = true := by decide +kernel
theorem tested61714 : Done 61714 61715 := one (join at61714p0 at61714p1 at61714p2 at61714p3)
theorem at61715 : job kept 61715 = true := by decide +kernel
theorem tested61715 : Done 61715 61716 := one at61715
theorem at61716 : job kept 61716 = true := by decide +kernel
theorem tested61716 : Done 61716 61717 := one at61716
theorem at61717 : batch kept 61717 2 = true := by decide +kernel
theorem tested61717 : Done 61717 61719 := lane at61717
theorem at61719 : job kept 61719 = true := by decide +kernel
theorem tested61719 : Done 61719 61720 := one at61719
theorem at61720p0 : part 61720 0 = true := by decide +kernel
theorem at61720p1 : part 61720 1 = true := by decide +kernel
theorem at61720p2 : part 61720 2 = true := by decide +kernel
theorem at61720p3 : part 61720 3 = true := by decide +kernel
theorem tested61720 : Done 61720 61721 := one (join at61720p0 at61720p1 at61720p2 at61720p3)
theorem at61721 : job kept 61721 = true := by decide +kernel
theorem tested61721 : Done 61721 61722 := one at61721
theorem at61722 : batch kept 61722 2 = true := by decide +kernel
theorem tested61722 : Done 61722 61724 := lane at61722
theorem at61724 : batch kept 61724 2 = true := by decide +kernel
theorem tested61724 : Done 61724 61726 := lane at61724
theorem at61726 : job kept 61726 = true := by decide +kernel
theorem tested61726 : Done 61726 61727 := one at61726
theorem at61727 : job kept 61727 = true := by decide +kernel
theorem tested61727 : Done 61727 61728 := one at61727
theorem at61728 : job kept 61728 = true := by decide +kernel
theorem tested61728 : Done 61728 61729 := one at61728
theorem at61729p0 : part 61729 0 = true := by decide +kernel
theorem at61729p1 : part 61729 1 = true := by decide +kernel
theorem at61729p2 : part 61729 2 = true := by decide +kernel
theorem at61729p3 : part 61729 3 = true := by decide +kernel
theorem tested61729 : Done 61729 61730 := one (join at61729p0 at61729p1 at61729p2 at61729p3)
theorem at61730 : batch kept 61730 2 = true := by decide +kernel
theorem tested61730 : Done 61730 61732 := lane at61730
theorem at61732p0 : part 61732 0 = true := by decide +kernel
theorem at61732p1 : part 61732 1 = true := by decide +kernel
theorem at61732p2 : part 61732 2 = true := by decide +kernel
theorem at61732p3 : part 61732 3 = true := by decide +kernel
theorem tested61732 : Done 61732 61733 := one (join at61732p0 at61732p1 at61732p2 at61732p3)
theorem at61733 : job kept 61733 = true := by decide +kernel
theorem tested61733 : Done 61733 61734 := one at61733
theorem at61734 : job kept 61734 = true := by decide +kernel
theorem tested61734 : Done 61734 61735 := one at61734
theorem at61735 : job kept 61735 = true := by decide +kernel
theorem tested61735 : Done 61735 61736 := one at61735
theorem at61736 : job kept 61736 = true := by decide +kernel
theorem tested61736 : Done 61736 61737 := one at61736
theorem at61737 : job kept 61737 = true := by decide +kernel
theorem tested61737 : Done 61737 61738 := one at61737
theorem at61738 : batch kept 61738 2 = true := by decide +kernel
theorem tested61738 : Done 61738 61740 := lane at61738
theorem at61740 : job kept 61740 = true := by decide +kernel
theorem tested61740 : Done 61740 61741 := one at61740
theorem at61741 : job kept 61741 = true := by decide +kernel
theorem tested61741 : Done 61741 61742 := one at61741
theorem at61742 : batch kept 61742 2 = true := by decide +kernel
theorem tested61742 : Done 61742 61744 := lane at61742
theorem at61744p0 : part 61744 0 = true := by decide +kernel
theorem at61744p1 : part 61744 1 = true := by decide +kernel
theorem at61744p2 : part 61744 2 = true := by decide +kernel
theorem at61744p3 : part 61744 3 = true := by decide +kernel
theorem tested61744 : Done 61744 61745 := one (join at61744p0 at61744p1 at61744p2 at61744p3)
theorem at61745 : job kept 61745 = true := by decide +kernel
theorem tested61745 : Done 61745 61746 := one at61745
theorem at61746 : job kept 61746 = true := by decide +kernel
theorem tested61746 : Done 61746 61747 := one at61746
theorem at61747 : batch kept 61747 2 = true := by decide +kernel
theorem tested61747 : Done 61747 61749 := lane at61747
theorem at61749 : job kept 61749 = true := by decide +kernel
theorem tested61749 : Done 61749 61750 := one at61749
theorem at61750 : job kept 61750 = true := by decide +kernel
theorem tested61750 : Done 61750 61751 := one at61750
theorem at61751 : batch kept 61751 2 = true := by decide +kernel
theorem tested61751 : Done 61751 61753 := lane at61751
theorem at61753p0 : part 61753 0 = true := by decide +kernel
theorem at61753p1 : part 61753 1 = true := by decide +kernel
theorem at61753p2 : part 61753 2 = true := by decide +kernel
theorem at61753p3 : part 61753 3 = true := by decide +kernel
theorem tested61753 : Done 61753 61754 := one (join at61753p0 at61753p1 at61753p2 at61753p3)
theorem at61754 : batch kept 61754 2 = true := by decide +kernel
theorem tested61754 : Done 61754 61756 := lane at61754
theorem at61756p0 : part 61756 0 = true := by decide +kernel
theorem at61756p1 : part 61756 1 = true := by decide +kernel
theorem at61756p2 : part 61756 2 = true := by decide +kernel
theorem at61756p3 : part 61756 3 = true := by decide +kernel
theorem tested61756 : Done 61756 61757 := one (join at61756p0 at61756p1 at61756p2 at61756p3)
theorem at61757 : batch kept 61757 2 = true := by decide +kernel
theorem tested61757 : Done 61757 61759 := lane at61757
theorem at61759 : job kept 61759 = true := by decide +kernel
theorem tested61759 : Done 61759 61760 := one at61759
theorem at61760 : job kept 61760 = true := by decide +kernel
theorem tested61760 : Done 61760 61761 := one at61760
theorem at61761 : job kept 61761 = true := by decide +kernel
theorem tested61761 : Done 61761 61762 := one at61761
theorem at61762 : job kept 61762 = true := by decide +kernel
theorem tested61762 : Done 61762 61763 := one at61762
theorem at61763 : job kept 61763 = true := by decide +kernel
theorem tested61763 : Done 61763 61764 := one at61763
theorem at61764 : job kept 61764 = true := by decide +kernel
theorem tested61764 : Done 61764 61765 := one at61764
theorem at61765 : batch kept 61765 2 = true := by decide +kernel
theorem tested61765 : Done 61765 61767 := lane at61765
theorem at61767 : job kept 61767 = true := by decide +kernel
theorem tested61767 : Done 61767 61768 := one at61767
theorem at61768 : job kept 61768 = true := by decide +kernel
theorem tested61768 : Done 61768 61769 := one at61768
theorem at61769 : job kept 61769 = true := by decide +kernel
theorem tested61769 : Done 61769 61770 := one at61769
theorem at61770 : job kept 61770 = true := by decide +kernel
theorem tested61770 : Done 61770 61771 := one at61770
theorem at61771 : batch kept 61771 2 = true := by decide +kernel
theorem tested61771 : Done 61771 61773 := lane at61771
theorem at61773 : job kept 61773 = true := by decide +kernel
theorem tested61773 : Done 61773 61774 := one at61773
theorem at61774p0 : part 61774 0 = true := by decide +kernel
theorem at61774p1 : part 61774 1 = true := by decide +kernel
theorem at61774p2 : part 61774 2 = true := by decide +kernel
theorem at61774p3 : part 61774 3 = true := by decide +kernel
theorem tested61774 : Done 61774 61775 := one (join at61774p0 at61774p1 at61774p2 at61774p3)
theorem at61775 : job kept 61775 = true := by decide +kernel
theorem tested61775 : Done 61775 61776 := one at61775
theorem at61776 : job kept 61776 = true := by decide +kernel
theorem tested61776 : Done 61776 61777 := one at61776
theorem at61777p0 : part 61777 0 = true := by decide +kernel
theorem at61777p1 : part 61777 1 = true := by decide +kernel
theorem at61777p2 : part 61777 2 = true := by decide +kernel
theorem at61777p3 : part 61777 3 = true := by decide +kernel
theorem tested61777 : Done 61777 61778 := one (join at61777p0 at61777p1 at61777p2 at61777p3)
theorem at61778 : batch kept 61778 2 = true := by decide +kernel
theorem tested61778 : Done 61778 61780 := lane at61778
theorem at61780 : job kept 61780 = true := by decide +kernel
theorem tested61780 : Done 61780 61781 := one at61780
theorem at61781 : batch kept 61781 2 = true := by decide +kernel
theorem tested61781 : Done 61781 61783 := lane at61781
theorem at61783 : job kept 61783 = true := by decide +kernel
theorem tested61783 : Done 61783 61784 := one at61783
theorem at61784 : job kept 61784 = true := by decide +kernel
theorem tested61784 : Done 61784 61785 := one at61784
theorem at61785 : job kept 61785 = true := by decide +kernel
theorem tested61785 : Done 61785 61786 := one at61785
theorem at61786 : job kept 61786 = true := by decide +kernel
theorem tested61786 : Done 61786 61787 := one at61786
theorem at61787 : job kept 61787 = true := by decide +kernel
theorem tested61787 : Done 61787 61788 := one at61787
theorem at61788 : job kept 61788 = true := by decide +kernel
theorem tested61788 : Done 61788 61789 := one at61788
theorem at61789 : job kept 61789 = true := by decide +kernel
theorem tested61789 : Done 61789 61790 := one at61789
theorem at61790 : job kept 61790 = true := by decide +kernel
theorem tested61790 : Done 61790 61791 := one at61790
theorem at61791 : job kept 61791 = true := by decide +kernel
theorem tested61791 : Done 61791 61792 := one at61791
theorem at61792 : job kept 61792 = true := by decide +kernel
theorem tested61792 : Done 61792 61793 := one at61792
theorem at61793 : job kept 61793 = true := by decide +kernel
theorem tested61793 : Done 61793 61794 := one at61793
theorem at61794 : job kept 61794 = true := by decide +kernel
theorem tested61794 : Done 61794 61795 := one at61794
theorem at61795 : job kept 61795 = true := by decide +kernel
theorem tested61795 : Done 61795 61796 := one at61795
theorem at61796 : batch kept 61796 2 = true := by decide +kernel
theorem tested61796 : Done 61796 61798 := lane at61796
theorem at61798 : job kept 61798 = true := by decide +kernel
theorem tested61798 : Done 61798 61799 := one at61798
theorem at61799 : job kept 61799 = true := by decide +kernel
theorem tested61799 : Done 61799 61800 := one at61799
theorem at61800 : job kept 61800 = true := by decide +kernel
theorem tested61800 : Done 61800 61801 := one at61800
theorem at61801p0 : part 61801 0 = true := by decide +kernel
theorem at61801p1 : part 61801 1 = true := by decide +kernel
theorem at61801p2 : part 61801 2 = true := by decide +kernel
theorem at61801p3 : part 61801 3 = true := by decide +kernel
theorem tested61801 : Done 61801 61802 := one (join at61801p0 at61801p1 at61801p2 at61801p3)
theorem at61802 : batch kept 61802 2 = true := by decide +kernel
theorem tested61802 : Done 61802 61804 := lane at61802
theorem at61804p0 : part 61804 0 = true := by decide +kernel
theorem at61804p1 : part 61804 1 = true := by decide +kernel
theorem at61804p2 : part 61804 2 = true := by decide +kernel
theorem at61804p3 : part 61804 3 = true := by decide +kernel
theorem tested61804 : Done 61804 61805 := one (join at61804p0 at61804p1 at61804p2 at61804p3)
theorem at61805 : batch kept 61805 2 = true := by decide +kernel
theorem tested61805 : Done 61805 61807 := lane at61805
theorem at61807 : batch kept 61807 2 = true := by decide +kernel
theorem tested61807 : Done 61807 61809 := lane at61807
theorem at61809p0 : part 61809 0 = true := by decide +kernel
theorem at61809p1 : part 61809 1 = true := by decide +kernel
theorem at61809p2 : part 61809 2 = true := by decide +kernel
theorem at61809p3 : part 61809 3 = true := by decide +kernel
theorem tested61809 : Done 61809 61810 := one (join at61809p0 at61809p1 at61809p2 at61809p3)
theorem at61810 : job kept 61810 = true := by decide +kernel
theorem tested61810 : Done 61810 61811 := one at61810
theorem at61811 : job kept 61811 = true := by decide +kernel
theorem tested61811 : Done 61811 61812 := one at61811
theorem at61812 : job kept 61812 = true := by decide +kernel
theorem tested61812 : Done 61812 61813 := one at61812
theorem at61813 : batch kept 61813 3 = true := by decide +kernel
theorem tested61813 : Done 61813 61816 := lane at61813
theorem at61816p0 : part 61816 0 = true := by decide +kernel
theorem at61816p1 : part 61816 1 = true := by decide +kernel
theorem at61816p2 : part 61816 2 = true := by decide +kernel
theorem at61816p3 : part 61816 3 = true := by decide +kernel
theorem tested61816 : Done 61816 61817 := one (join at61816p0 at61816p1 at61816p2 at61816p3)
theorem at61817 : job kept 61817 = true := by decide +kernel
theorem tested61817 : Done 61817 61818 := one at61817
theorem at61818 : job kept 61818 = true := by decide +kernel
theorem tested61818 : Done 61818 61819 := one at61818
theorem at61819 : job kept 61819 = true := by decide +kernel
theorem tested61819 : Done 61819 61820 := one at61819
theorem at61820 : batch kept 61820 2 = true := by decide +kernel
theorem tested61820 : Done 61820 61822 := lane at61820
theorem at61822 : batch kept 61822 2 = true := by decide +kernel
theorem tested61822 : Done 61822 61824 := lane at61822
theorem at61824 : job kept 61824 = true := by decide +kernel
theorem tested61824 : Done 61824 61825 := one at61824
theorem at61825p0 : part 61825 0 = true := by decide +kernel
theorem at61825p1 : part 61825 1 = true := by decide +kernel
theorem at61825p2 : part 61825 2 = true := by decide +kernel
theorem at61825p3 : part 61825 3 = true := by decide +kernel
theorem tested61825 : Done 61825 61826 := one (join at61825p0 at61825p1 at61825p2 at61825p3)
theorem at61826 : batch kept 61826 2 = true := by decide +kernel
theorem tested61826 : Done 61826 61828 := lane at61826
theorem at61828 : job kept 61828 = true := by decide +kernel
theorem tested61828 : Done 61828 61829 := one at61828
theorem at61829 : job kept 61829 = true := by decide +kernel
theorem tested61829 : Done 61829 61830 := one at61829
theorem at61830 : job kept 61830 = true := by decide +kernel
theorem tested61830 : Done 61830 61831 := one at61830
theorem at61831 : job kept 61831 = true := by decide +kernel
theorem tested61831 : Done 61831 61832 := one at61831
theorem at61832 : job kept 61832 = true := by decide +kernel
theorem tested61832 : Done 61832 61833 := one at61832
theorem at61833 : job kept 61833 = true := by decide +kernel
theorem tested61833 : Done 61833 61834 := one at61833
theorem at61834 : job kept 61834 = true := by decide +kernel
theorem tested61834 : Done 61834 61835 := one at61834
theorem at61835 : job kept 61835 = true := by decide +kernel
theorem tested61835 : Done 61835 61836 := one at61835
theorem at61836 : job kept 61836 = true := by decide +kernel
theorem tested61836 : Done 61836 61837 := one at61836
theorem at61837 : batch kept 61837 2 = true := by decide +kernel
theorem tested61837 : Done 61837 61839 := lane at61837
theorem at61839 : job kept 61839 = true := by decide +kernel
theorem tested61839 : Done 61839 61840 := one at61839
theorem at61840p0 : part 61840 0 = true := by decide +kernel
theorem at61840p1 : part 61840 1 = true := by decide +kernel
theorem at61840p2 : part 61840 2 = true := by decide +kernel
theorem at61840p3 : part 61840 3 = true := by decide +kernel
theorem tested61840 : Done 61840 61841 := one (join at61840p0 at61840p1 at61840p2 at61840p3)
theorem at61841 : batch kept 61841 2 = true := by decide +kernel
theorem tested61841 : Done 61841 61843 := lane at61841
theorem at61843 : job kept 61843 = true := by decide +kernel
theorem tested61843 : Done 61843 61844 := one at61843
theorem at61844 : job kept 61844 = true := by decide +kernel
theorem tested61844 : Done 61844 61845 := one at61844
theorem at61845 : job kept 61845 = true := by decide +kernel
theorem tested61845 : Done 61845 61846 := one at61845
theorem at61846p0 : part 61846 0 = true := by decide +kernel
theorem at61846p1 : part 61846 1 = true := by decide +kernel
theorem at61846p2 : part 61846 2 = true := by decide +kernel
theorem at61846p3 : part 61846 3 = true := by decide +kernel
theorem tested61846 : Done 61846 61847 := one (join at61846p0 at61846p1 at61846p2 at61846p3)
theorem at61847 : batch kept 61847 2 = true := by decide +kernel
theorem tested61847 : Done 61847 61849 := lane at61847
theorem at61849p0 : part 61849 0 = true := by decide +kernel
theorem at61849p1 : part 61849 1 = true := by decide +kernel
theorem at61849p2 : part 61849 2 = true := by decide +kernel
theorem at61849p3 : part 61849 3 = true := by decide +kernel
theorem tested61849 : Done 61849 61850 := one (join at61849p0 at61849p1 at61849p2 at61849p3)
theorem at61850 : batch kept 61850 2 = true := by decide +kernel
theorem tested61850 : Done 61850 61852 := lane at61850
theorem at61852 : job kept 61852 = true := by decide +kernel
theorem tested61852 : Done 61852 61853 := one at61852
theorem at61853 : job kept 61853 = true := by decide +kernel
theorem tested61853 : Done 61853 61854 := one at61853
theorem at61854 : job kept 61854 = true := by decide +kernel
theorem tested61854 : Done 61854 61855 := one at61854
theorem at61855 : batch kept 61855 2 = true := by decide +kernel
theorem tested61855 : Done 61855 61857 := lane at61855
theorem at61857 : job kept 61857 = true := by decide +kernel
theorem tested61857 : Done 61857 61858 := one at61857
theorem at61858 : job kept 61858 = true := by decide +kernel
theorem tested61858 : Done 61858 61859 := one at61858
theorem at61859 : job kept 61859 = true := by decide +kernel
theorem tested61859 : Done 61859 61860 := one at61859
theorem at61860 : job kept 61860 = true := by decide +kernel
theorem tested61860 : Done 61860 61861 := one at61860
theorem at61861 : job kept 61861 = true := by decide +kernel
theorem tested61861 : Done 61861 61862 := one at61861
theorem at61862 : batch kept 61862 2 = true := by decide +kernel
theorem tested61862 : Done 61862 61864 := lane at61862
theorem at61864p0 : part 61864 0 = true := by decide +kernel
theorem at61864p1 : part 61864 1 = true := by decide +kernel
theorem at61864p2 : part 61864 2 = true := by decide +kernel
theorem at61864p3 : part 61864 3 = true := by decide +kernel
theorem tested61864 : Done 61864 61865 := one (join at61864p0 at61864p1 at61864p2 at61864p3)
theorem at61865 : job kept 61865 = true := by decide +kernel
theorem tested61865 : Done 61865 61866 := one at61865
theorem at61866 : job kept 61866 = true := by decide +kernel
theorem tested61866 : Done 61866 61867 := one at61866
theorem at61867 : batch kept 61867 2 = true := by decide +kernel
theorem tested61867 : Done 61867 61869 := lane at61867
theorem at61869 : job kept 61869 = true := by decide +kernel
theorem tested61869 : Done 61869 61870 := one at61869
theorem at61870 : job kept 61870 = true := by decide +kernel
theorem tested61870 : Done 61870 61871 := one at61870
theorem at61871 : job kept 61871 = true := by decide +kernel
theorem tested61871 : Done 61871 61872 := one at61871
theorem at61872 : job kept 61872 = true := by decide +kernel
theorem tested61872 : Done 61872 61873 := one at61872
theorem at61873 : job kept 61873 = true := by decide +kernel
theorem tested61873 : Done 61873 61874 := one at61873

theorem page61607 : Done 61607 61874 :=
  (pair (pair (pair (pair (pair (pair (pair tested61607 (pair tested61608 tested61609)) (pair tested61610 (pair tested61612 tested61613))) (pair (pair tested61615 (pair tested61616 tested61617)) (pair (pair tested61618 tested61620) (pair tested61621 tested61623)))) (pair (pair (pair tested61624 (pair tested61625 tested61626)) (pair tested61627 (pair tested61629 tested61630))) (pair (pair tested61631 (pair tested61633 tested61634)) (pair (pair tested61636 tested61637) (pair tested61639 tested61640))))) (pair (pair (pair (pair tested61641 (pair tested61642 tested61644)) (pair tested61645 (pair tested61647 tested61648))) (pair (pair tested61649 (pair tested61650 tested61651)) (pair (pair tested61652 tested61654) (pair tested61655 tested61656)))) (pair (pair (pair tested61657 (pair tested61658 tested61660)) (pair (pair tested61661 tested61663) (pair tested61664 tested61665))) (pair (pair tested61666 (pair tested61667 tested61669)) (pair (pair tested61670 tested61672) (pair tested61673 tested61674)))))) (pair (pair (pair (pair (pair tested61675 (pair tested61676 tested61678)) (pair tested61679 (pair tested61680 tested61681))) (pair (pair tested61682 (pair tested61684 tested61685)) (pair (pair tested61686 tested61687) (pair tested61689 tested61690)))) (pair (pair (pair tested61691 (pair tested61692 tested61693)) (pair (pair tested61695 tested61696) (pair tested61697 tested61699))) (pair (pair tested61700 (pair tested61701 tested61702)) (pair (pair tested61704 tested61705) (pair tested61706 tested61708))))) (pair (pair (pair (pair tested61709 (pair tested61711 tested61712)) (pair tested61713 (pair tested61714 tested61715))) (pair (pair tested61716 (pair tested61717 tested61719)) (pair (pair tested61720 tested61721) (pair tested61722 tested61724)))) (pair (pair (pair tested61726 (pair tested61727 tested61728)) (pair (pair tested61729 tested61730) (pair tested61732 tested61733))) (pair (pair tested61734 (pair tested61735 tested61736)) (pair (pair tested61737 tested61738) (pair tested61740 tested61741))))))) (pair (pair (pair (pair (pair (pair tested61742 (pair tested61744 tested61745)) (pair tested61746 (pair tested61747 tested61749))) (pair (pair tested61750 (pair tested61751 tested61753)) (pair (pair tested61754 tested61756) (pair tested61757 tested61759)))) (pair (pair (pair tested61760 (pair tested61761 tested61762)) (pair tested61763 (pair tested61764 tested61765))) (pair (pair tested61767 (pair tested61768 tested61769)) (pair (pair tested61770 tested61771) (pair tested61773 tested61774))))) (pair (pair (pair (pair tested61775 (pair tested61776 tested61777)) (pair tested61778 (pair tested61780 tested61781))) (pair (pair tested61783 (pair tested61784 tested61785)) (pair (pair tested61786 tested61787) (pair tested61788 tested61789)))) (pair (pair (pair tested61790 (pair tested61791 tested61792)) (pair (pair tested61793 tested61794) (pair tested61795 tested61796))) (pair (pair tested61798 (pair tested61799 tested61800)) (pair (pair tested61801 tested61802) (pair tested61804 tested61805)))))) (pair (pair (pair (pair (pair tested61807 (pair tested61809 tested61810)) (pair tested61811 (pair tested61812 tested61813))) (pair (pair tested61816 (pair tested61817 tested61818)) (pair (pair tested61819 tested61820) (pair tested61822 tested61824)))) (pair (pair (pair tested61825 (pair tested61826 tested61828)) (pair (pair tested61829 tested61830) (pair tested61831 tested61832))) (pair (pair tested61833 (pair tested61834 tested61835)) (pair (pair tested61836 tested61837) (pair tested61839 tested61840))))) (pair (pair (pair (pair tested61841 (pair tested61843 tested61844)) (pair tested61845 (pair tested61846 tested61847))) (pair (pair tested61849 (pair tested61850 tested61852)) (pair (pair tested61853 tested61854) (pair tested61855 tested61857)))) (pair (pair (pair tested61858 (pair tested61859 tested61860)) (pair (pair tested61861 tested61862) (pair tested61864 tested61865))) (pair (pair tested61866 (pair tested61867 tested61869)) (pair (pair tested61870 tested61871) (pair tested61872 tested61873))))))))

end A366724.Junco
#print axioms A366724.Junco.page61607
