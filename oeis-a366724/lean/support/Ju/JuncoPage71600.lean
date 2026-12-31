import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at71600 : job kept 71600 = true := by decide +kernel
theorem tested71600 : Done 71600 71601 := one at71600
theorem at71601 : job kept 71601 = true := by decide +kernel
theorem tested71601 : Done 71601 71602 := one at71601
theorem at71602 : job kept 71602 = true := by decide +kernel
theorem tested71602 : Done 71602 71603 := one at71602
theorem at71603 : job kept 71603 = true := by decide +kernel
theorem tested71603 : Done 71603 71604 := one at71603
theorem at71604 : job kept 71604 = true := by decide +kernel
theorem tested71604 : Done 71604 71605 := one at71604
theorem at71605 : batch kept 71605 2 = true := by decide +kernel
theorem tested71605 : Done 71605 71607 := lane at71605
theorem at71607 : job kept 71607 = true := by decide +kernel
theorem tested71607 : Done 71607 71608 := one at71607
theorem at71608 : job kept 71608 = true := by decide +kernel
theorem tested71608 : Done 71608 71609 := one at71608
theorem at71609 : job kept 71609 = true := by decide +kernel
theorem tested71609 : Done 71609 71610 := one at71609
theorem at71610 : job kept 71610 = true := by decide +kernel
theorem tested71610 : Done 71610 71611 := one at71610
theorem at71611 : job kept 71611 = true := by decide +kernel
theorem tested71611 : Done 71611 71612 := one at71611
theorem at71612 : batch kept 71612 2 = true := by decide +kernel
theorem tested71612 : Done 71612 71614 := lane at71612
theorem at71614 : job kept 71614 = true := by decide +kernel
theorem tested71614 : Done 71614 71615 := one at71614
theorem at71615 : job kept 71615 = true := by decide +kernel
theorem tested71615 : Done 71615 71616 := one at71615
theorem at71616 : job kept 71616 = true := by decide +kernel
theorem tested71616 : Done 71616 71617 := one at71616
theorem at71617 : job kept 71617 = true := by decide +kernel
theorem tested71617 : Done 71617 71618 := one at71617
theorem at71618 : batch kept 71618 2 = true := by decide +kernel
theorem tested71618 : Done 71618 71620 := lane at71618
theorem at71620 : job kept 71620 = true := by decide +kernel
theorem tested71620 : Done 71620 71621 := one at71620
theorem at71621 : batch kept 71621 3 = true := by decide +kernel
theorem tested71621 : Done 71621 71624 := lane at71621
theorem at71624 : job kept 71624 = true := by decide +kernel
theorem tested71624 : Done 71624 71625 := one at71624
theorem at71625 : job kept 71625 = true := by decide +kernel
theorem tested71625 : Done 71625 71626 := one at71625
theorem at71626p0 : part 71626 0 = true := by decide +kernel
theorem at71626p1 : part 71626 1 = true := by decide +kernel
theorem at71626p2 : part 71626 2 = true := by decide +kernel
theorem at71626p3 : part 71626 3 = true := by decide +kernel
theorem tested71626 : Done 71626 71627 := one (join at71626p0 at71626p1 at71626p2 at71626p3)
theorem at71627 : batch kept 71627 2 = true := by decide +kernel
theorem tested71627 : Done 71627 71629 := lane at71627
theorem at71629 : batch kept 71629 2 = true := by decide +kernel
theorem tested71629 : Done 71629 71631 := lane at71629
theorem at71631 : job kept 71631 = true := by decide +kernel
theorem tested71631 : Done 71631 71632 := one at71631
theorem at71632 : job kept 71632 = true := by decide +kernel
theorem tested71632 : Done 71632 71633 := one at71632
theorem at71633 : job kept 71633 = true := by decide +kernel
theorem tested71633 : Done 71633 71634 := one at71633
theorem at71634 : job kept 71634 = true := by decide +kernel
theorem tested71634 : Done 71634 71635 := one at71634
theorem at71635 : batch kept 71635 2 = true := by decide +kernel
theorem tested71635 : Done 71635 71637 := lane at71635
theorem at71637 : batch kept 71637 2 = true := by decide +kernel
theorem tested71637 : Done 71637 71639 := lane at71637
theorem at71639 : job kept 71639 = true := by decide +kernel
theorem tested71639 : Done 71639 71640 := one at71639
theorem at71640 : job kept 71640 = true := by decide +kernel
theorem tested71640 : Done 71640 71641 := one at71640
theorem at71641p0 : part 71641 0 = true := by decide +kernel
theorem at71641p1 : part 71641 1 = true := by decide +kernel
theorem at71641p2 : part 71641 2 = true := by decide +kernel
theorem at71641p3 : part 71641 3 = true := by decide +kernel
theorem tested71641 : Done 71641 71642 := one (join at71641p0 at71641p1 at71641p2 at71641p3)
theorem at71642 : batch kept 71642 2 = true := by decide +kernel
theorem tested71642 : Done 71642 71644 := lane at71642
theorem at71644p0 : part 71644 0 = true := by decide +kernel
theorem at71644p1 : part 71644 1 = true := by decide +kernel
theorem at71644p2 : part 71644 2 = true := by decide +kernel
theorem at71644p3 : part 71644 3 = true := by decide +kernel
theorem tested71644 : Done 71644 71645 := one (join at71644p0 at71644p1 at71644p2 at71644p3)
theorem at71645 : job kept 71645 = true := by decide +kernel
theorem tested71645 : Done 71645 71646 := one at71645
theorem at71646 : job kept 71646 = true := by decide +kernel
theorem tested71646 : Done 71646 71647 := one at71646
theorem at71647 : batch kept 71647 2 = true := by decide +kernel
theorem tested71647 : Done 71647 71649 := lane at71647
theorem at71649 : job kept 71649 = true := by decide +kernel
theorem tested71649 : Done 71649 71650 := one at71649
theorem at71650 : job kept 71650 = true := by decide +kernel
theorem tested71650 : Done 71650 71651 := one at71650
theorem at71651 : batch kept 71651 2 = true := by decide +kernel
theorem tested71651 : Done 71651 71653 := lane at71651
theorem at71653 : batch kept 71653 2 = true := by decide +kernel
theorem tested71653 : Done 71653 71655 := lane at71653
theorem at71655 : job kept 71655 = true := by decide +kernel
theorem tested71655 : Done 71655 71656 := one at71655
theorem at71656 : job kept 71656 = true := by decide +kernel
theorem tested71656 : Done 71656 71657 := one at71656
theorem at71657 : batch kept 71657 2 = true := by decide +kernel
theorem tested71657 : Done 71657 71659 := lane at71657
theorem at71659 : job kept 71659 = true := by decide +kernel
theorem tested71659 : Done 71659 71660 := one at71659
theorem at71660 : batch kept 71660 2 = true := by decide +kernel
theorem tested71660 : Done 71660 71662 := lane at71660
theorem at71662 : batch kept 71662 2 = true := by decide +kernel
theorem tested71662 : Done 71662 71664 := lane at71662
theorem at71664 : job kept 71664 = true := by decide +kernel
theorem tested71664 : Done 71664 71665 := one at71664
theorem at71665p0 : part 71665 0 = true := by decide +kernel
theorem at71665p1 : part 71665 1 = true := by decide +kernel
theorem at71665p2 : part 71665 2 = true := by decide +kernel
theorem at71665p3 : part 71665 3 = true := by decide +kernel
theorem tested71665 : Done 71665 71666 := one (join at71665p0 at71665p1 at71665p2 at71665p3)
theorem at71666 : batch kept 71666 2 = true := by decide +kernel
theorem tested71666 : Done 71666 71668 := lane at71666
theorem at71668 : job kept 71668 = true := by decide +kernel
theorem tested71668 : Done 71668 71669 := one at71668
theorem at71669 : batch kept 71669 2 = true := by decide +kernel
theorem tested71669 : Done 71669 71671 := lane at71669
theorem at71671 : batch kept 71671 2 = true := by decide +kernel
theorem tested71671 : Done 71671 71673 := lane at71671
theorem at71673 : job kept 71673 = true := by decide +kernel
theorem tested71673 : Done 71673 71674 := one at71673
theorem at71674p0 : part 71674 0 = true := by decide +kernel
theorem at71674p1 : part 71674 1 = true := by decide +kernel
theorem at71674p2 : part 71674 2 = true := by decide +kernel
theorem at71674p3 : part 71674 3 = true := by decide +kernel
theorem tested71674 : Done 71674 71675 := one (join at71674p0 at71674p1 at71674p2 at71674p3)
theorem at71675 : job kept 71675 = true := by decide +kernel
theorem tested71675 : Done 71675 71676 := one at71675
theorem at71676 : job kept 71676 = true := by decide +kernel
theorem tested71676 : Done 71676 71677 := one at71676
theorem at71677 : batch kept 71677 3 = true := by decide +kernel
theorem tested71677 : Done 71677 71680 := lane at71677
theorem at71680 : job kept 71680 = true := by decide +kernel
theorem tested71680 : Done 71680 71681 := one at71680
theorem at71681 : job kept 71681 = true := by decide +kernel
theorem tested71681 : Done 71681 71682 := one at71681
theorem at71682 : job kept 71682 = true := by decide +kernel
theorem tested71682 : Done 71682 71683 := one at71682
theorem at71683 : batch kept 71683 3 = true := by decide +kernel
theorem tested71683 : Done 71683 71686 := lane at71683
theorem at71686p0 : part 71686 0 = true := by decide +kernel
theorem at71686p1 : part 71686 1 = true := by decide +kernel
theorem at71686p2 : part 71686 2 = true := by decide +kernel
theorem at71686p3 : part 71686 3 = true := by decide +kernel
theorem tested71686 : Done 71686 71687 := one (join at71686p0 at71686p1 at71686p2 at71686p3)
theorem at71687 : batch kept 71687 2 = true := by decide +kernel
theorem tested71687 : Done 71687 71689 := lane at71687
theorem at71689p0 : part 71689 0 = true := by decide +kernel
theorem at71689p1 : part 71689 1 = true := by decide +kernel
theorem at71689p2 : part 71689 2 = true := by decide +kernel
theorem at71689p3 : part 71689 3 = true := by decide +kernel
theorem tested71689 : Done 71689 71690 := one (join at71689p0 at71689p1 at71689p2 at71689p3)
theorem at71690 : batch kept 71690 2 = true := by decide +kernel
theorem tested71690 : Done 71690 71692 := lane at71690
theorem at71692 : job kept 71692 = true := by decide +kernel
theorem tested71692 : Done 71692 71693 := one at71692
theorem at71693 : batch kept 71693 2 = true := by decide +kernel
theorem tested71693 : Done 71693 71695 := lane at71693
theorem at71695 : job kept 71695 = true := by decide +kernel
theorem tested71695 : Done 71695 71696 := one at71695
theorem at71696 : job kept 71696 = true := by decide +kernel
theorem tested71696 : Done 71696 71697 := one at71696
theorem at71697 : job kept 71697 = true := by decide +kernel
theorem tested71697 : Done 71697 71698 := one at71697
theorem at71698 : batch kept 71698 2 = true := by decide +kernel
theorem tested71698 : Done 71698 71700 := lane at71698
theorem at71700 : job kept 71700 = true := by decide +kernel
theorem tested71700 : Done 71700 71701 := one at71700
theorem at71701 : batch kept 71701 2 = true := by decide +kernel
theorem tested71701 : Done 71701 71703 := lane at71701
theorem at71703 : job kept 71703 = true := by decide +kernel
theorem tested71703 : Done 71703 71704 := one at71703
theorem at71704 : job kept 71704 = true := by decide +kernel
theorem tested71704 : Done 71704 71705 := one at71704
theorem at71705 : batch kept 71705 2 = true := by decide +kernel
theorem tested71705 : Done 71705 71707 := lane at71705
theorem at71707 : batch kept 71707 2 = true := by decide +kernel
theorem tested71707 : Done 71707 71709 := lane at71707
theorem at71709 : job kept 71709 = true := by decide +kernel
theorem tested71709 : Done 71709 71710 := one at71709
theorem at71710 : job kept 71710 = true := by decide +kernel
theorem tested71710 : Done 71710 71711 := one at71710
theorem at71711 : batch kept 71711 2 = true := by decide +kernel
theorem tested71711 : Done 71711 71713 := lane at71711
theorem at71713 : job kept 71713 = true := by decide +kernel
theorem tested71713 : Done 71713 71714 := one at71713
theorem at71714 : batch kept 71714 2 = true := by decide +kernel
theorem tested71714 : Done 71714 71716 := lane at71714
theorem at71716p0 : part 71716 0 = true := by decide +kernel
theorem at71716p1 : part 71716 1 = true := by decide +kernel
theorem at71716p2 : part 71716 2 = true := by decide +kernel
theorem at71716p3 : part 71716 3 = true := by decide +kernel
theorem tested71716 : Done 71716 71717 := one (join at71716p0 at71716p1 at71716p2 at71716p3)
theorem at71717 : batch kept 71717 2 = true := by decide +kernel
theorem tested71717 : Done 71717 71719 := lane at71717
theorem at71719 : batch kept 71719 2 = true := by decide +kernel
theorem tested71719 : Done 71719 71721 := lane at71719
theorem at71721p0 : part 71721 0 = true := by decide +kernel
theorem at71721p1 : part 71721 1 = true := by decide +kernel
theorem at71721p2 : part 71721 2 = true := by decide +kernel
theorem at71721p3 : part 71721 3 = true := by decide +kernel
theorem tested71721 : Done 71721 71722 := one (join at71721p0 at71721p1 at71721p2 at71721p3)
theorem at71722 : batch kept 71722 2 = true := by decide +kernel
theorem tested71722 : Done 71722 71724 := lane at71722
theorem at71724 : job kept 71724 = true := by decide +kernel
theorem tested71724 : Done 71724 71725 := one at71724
theorem at71725 : batch kept 71725 3 = true := by decide +kernel
theorem tested71725 : Done 71725 71728 := lane at71725
theorem at71728 : job kept 71728 = true := by decide +kernel
theorem tested71728 : Done 71728 71729 := one at71728
theorem at71729 : job kept 71729 = true := by decide +kernel
theorem tested71729 : Done 71729 71730 := one at71729
theorem at71730 : job kept 71730 = true := by decide +kernel
theorem tested71730 : Done 71730 71731 := one at71730
theorem at71731 : job kept 71731 = true := by decide +kernel
theorem tested71731 : Done 71731 71732 := one at71731
theorem at71732 : batch kept 71732 2 = true := by decide +kernel
theorem tested71732 : Done 71732 71734 := lane at71732
theorem at71734 : job kept 71734 = true := by decide +kernel
theorem tested71734 : Done 71734 71735 := one at71734
theorem at71735 : job kept 71735 = true := by decide +kernel
theorem tested71735 : Done 71735 71736 := one at71735
theorem at71736 : job kept 71736 = true := by decide +kernel
theorem tested71736 : Done 71736 71737 := one at71736
theorem at71737p0 : part 71737 0 = true := by decide +kernel
theorem at71737p1 : part 71737 1 = true := by decide +kernel
theorem at71737p2 : part 71737 2 = true := by decide +kernel
theorem at71737p3 : part 71737 3 = true := by decide +kernel
theorem tested71737 : Done 71737 71738 := one (join at71737p0 at71737p1 at71737p2 at71737p3)
theorem at71738 : batch kept 71738 2 = true := by decide +kernel
theorem tested71738 : Done 71738 71740 := lane at71738
theorem at71740 : job kept 71740 = true := by decide +kernel
theorem tested71740 : Done 71740 71741 := one at71740
theorem at71741 : batch kept 71741 3 = true := by decide +kernel
theorem tested71741 : Done 71741 71744 := lane at71741
theorem at71744 : job kept 71744 = true := by decide +kernel
theorem tested71744 : Done 71744 71745 := one at71744
theorem at71745p0 : part 71745 0 = true := by decide +kernel
theorem at71745p1 : part 71745 1 = true := by decide +kernel
theorem at71745p2 : part 71745 2 = true := by decide +kernel
theorem at71745p3 : part 71745 3 = true := by decide +kernel
theorem tested71745 : Done 71745 71746 := one (join at71745p0 at71745p1 at71745p2 at71745p3)
theorem at71746 : job kept 71746 = true := by decide +kernel
theorem tested71746 : Done 71746 71747 := one at71746
theorem at71747 : batch kept 71747 2 = true := by decide +kernel
theorem tested71747 : Done 71747 71749 := lane at71747
theorem at71749 : job kept 71749 = true := by decide +kernel
theorem tested71749 : Done 71749 71750 := one at71749
theorem at71750 : batch kept 71750 2 = true := by decide +kernel
theorem tested71750 : Done 71750 71752 := lane at71750
theorem at71752 : job kept 71752 = true := by decide +kernel
theorem tested71752 : Done 71752 71753 := one at71752
theorem at71753 : job kept 71753 = true := by decide +kernel
theorem tested71753 : Done 71753 71754 := one at71753
theorem at71754 : job kept 71754 = true := by decide +kernel
theorem tested71754 : Done 71754 71755 := one at71754
theorem at71755 : batch kept 71755 2 = true := by decide +kernel
theorem tested71755 : Done 71755 71757 := lane at71755
theorem at71757 : job kept 71757 = true := by decide +kernel
theorem tested71757 : Done 71757 71758 := one at71757
theorem at71758 : job kept 71758 = true := by decide +kernel
theorem tested71758 : Done 71758 71759 := one at71758
theorem at71759 : batch kept 71759 2 = true := by decide +kernel
theorem tested71759 : Done 71759 71761 := lane at71759
theorem at71761p0 : part 71761 0 = true := by decide +kernel
theorem at71761p1 : part 71761 1 = true := by decide +kernel
theorem at71761p2 : part 71761 2 = true := by decide +kernel
theorem at71761p3 : part 71761 3 = true := by decide +kernel
theorem tested71761 : Done 71761 71762 := one (join at71761p0 at71761p1 at71761p2 at71761p3)
theorem at71762 : batch kept 71762 2 = true := by decide +kernel
theorem tested71762 : Done 71762 71764 := lane at71762
theorem at71764p0 : part 71764 0 = true := by decide +kernel
theorem at71764p1 : part 71764 1 = true := by decide +kernel
theorem at71764p2 : part 71764 2 = true := by decide +kernel
theorem at71764p3 : part 71764 3 = true := by decide +kernel
theorem tested71764 : Done 71764 71765 := one (join at71764p0 at71764p1 at71764p2 at71764p3)
theorem at71765 : job kept 71765 = true := by decide +kernel
theorem tested71765 : Done 71765 71766 := one at71765
theorem at71766 : job kept 71766 = true := by decide +kernel
theorem tested71766 : Done 71766 71767 := one at71766
theorem at71767 : batch kept 71767 2 = true := by decide +kernel
theorem tested71767 : Done 71767 71769 := lane at71767
theorem at71769 : job kept 71769 = true := by decide +kernel
theorem tested71769 : Done 71769 71770 := one at71769
theorem at71770 : job kept 71770 = true := by decide +kernel
theorem tested71770 : Done 71770 71771 := one at71770
theorem at71771 : job kept 71771 = true := by decide +kernel
theorem tested71771 : Done 71771 71772 := one at71771
theorem at71772 : job kept 71772 = true := by decide +kernel
theorem tested71772 : Done 71772 71773 := one at71772
theorem at71773 : batch kept 71773 3 = true := by decide +kernel
theorem tested71773 : Done 71773 71776 := lane at71773
theorem at71776 : job kept 71776 = true := by decide +kernel
theorem tested71776 : Done 71776 71777 := one at71776
theorem at71777 : batch kept 71777 2 = true := by decide +kernel
theorem tested71777 : Done 71777 71779 := lane at71777
theorem at71779 : job kept 71779 = true := by decide +kernel
theorem tested71779 : Done 71779 71780 := one at71779
theorem at71780 : batch kept 71780 2 = true := by decide +kernel
theorem tested71780 : Done 71780 71782 := lane at71780
theorem at71782 : batch kept 71782 2 = true := by decide +kernel
theorem tested71782 : Done 71782 71784 := lane at71782
theorem at71784 : job kept 71784 = true := by decide +kernel
theorem tested71784 : Done 71784 71785 := one at71784
theorem at71785 : job kept 71785 = true := by decide +kernel
theorem tested71785 : Done 71785 71786 := one at71785
theorem at71786 : batch kept 71786 2 = true := by decide +kernel
theorem tested71786 : Done 71786 71788 := lane at71786
theorem at71788 : job kept 71788 = true := by decide +kernel
theorem tested71788 : Done 71788 71789 := one at71788
theorem at71789 : batch kept 71789 2 = true := by decide +kernel
theorem tested71789 : Done 71789 71791 := lane at71789
theorem at71791 : job kept 71791 = true := by decide +kernel
theorem tested71791 : Done 71791 71792 := one at71791
theorem at71792 : job kept 71792 = true := by decide +kernel
theorem tested71792 : Done 71792 71793 := one at71792
theorem at71793 : job kept 71793 = true := by decide +kernel
theorem tested71793 : Done 71793 71794 := one at71793
theorem at71794p0 : part 71794 0 = true := by decide +kernel
theorem at71794p1 : part 71794 1 = true := by decide +kernel
theorem at71794p2 : part 71794 2 = true := by decide +kernel
theorem at71794p3 : part 71794 3 = true := by decide +kernel
theorem tested71794 : Done 71794 71795 := one (join at71794p0 at71794p1 at71794p2 at71794p3)
theorem at71795 : job kept 71795 = true := by decide +kernel
theorem tested71795 : Done 71795 71796 := one at71795
theorem at71796 : job kept 71796 = true := by decide +kernel
theorem tested71796 : Done 71796 71797 := one at71796
theorem at71797 : batch kept 71797 3 = true := by decide +kernel
theorem tested71797 : Done 71797 71800 := lane at71797
theorem at71800p0 : part 71800 0 = true := by decide +kernel
theorem at71800p1 : part 71800 1 = true := by decide +kernel
theorem at71800p2 : part 71800 2 = true := by decide +kernel
theorem at71800p3 : part 71800 3 = true := by decide +kernel
theorem tested71800 : Done 71800 71801 := one (join at71800p0 at71800p1 at71800p2 at71800p3)
theorem at71801 : job kept 71801 = true := by decide +kernel
theorem tested71801 : Done 71801 71802 := one at71801
theorem at71802 : batch kept 71802 3 = true := by decide +kernel
theorem tested71802 : Done 71802 71805 := lane at71802
theorem at71805 : job kept 71805 = true := by decide +kernel
theorem tested71805 : Done 71805 71806 := one at71805
theorem at71806 : job kept 71806 = true := by decide +kernel
theorem tested71806 : Done 71806 71807 := one at71806
theorem at71807 : job kept 71807 = true := by decide +kernel
theorem tested71807 : Done 71807 71808 := one at71807
theorem at71808 : job kept 71808 = true := by decide +kernel
theorem tested71808 : Done 71808 71809 := one at71808
theorem at71809p0 : part 71809 0 = true := by decide +kernel
theorem at71809p1 : part 71809 1 = true := by decide +kernel
theorem at71809p2 : part 71809 2 = true := by decide +kernel
theorem at71809p3 : part 71809 3 = true := by decide +kernel
theorem tested71809 : Done 71809 71810 := one (join at71809p0 at71809p1 at71809p2 at71809p3)
theorem at71810 : batch kept 71810 2 = true := by decide +kernel
theorem tested71810 : Done 71810 71812 := lane at71810
theorem at71812 : job kept 71812 = true := by decide +kernel
theorem tested71812 : Done 71812 71813 := one at71812
theorem at71813 : job kept 71813 = true := by decide +kernel
theorem tested71813 : Done 71813 71814 := one at71813
theorem at71814 : job kept 71814 = true := by decide +kernel
theorem tested71814 : Done 71814 71815 := one at71814
theorem at71815 : job kept 71815 = true := by decide +kernel
theorem tested71815 : Done 71815 71816 := one at71815
theorem at71816 : job kept 71816 = true := by decide +kernel
theorem tested71816 : Done 71816 71817 := one at71816
theorem at71817 : job kept 71817 = true := by decide +kernel
theorem tested71817 : Done 71817 71818 := one at71817
theorem at71818 : batch kept 71818 2 = true := by decide +kernel
theorem tested71818 : Done 71818 71820 := lane at71818
theorem at71820 : job kept 71820 = true := by decide +kernel
theorem tested71820 : Done 71820 71821 := one at71820
theorem at71821 : job kept 71821 = true := by decide +kernel
theorem tested71821 : Done 71821 71822 := one at71821
theorem at71822 : batch kept 71822 2 = true := by decide +kernel
theorem tested71822 : Done 71822 71824 := lane at71822
theorem at71824 : job kept 71824 = true := by decide +kernel
theorem tested71824 : Done 71824 71825 := one at71824
theorem at71825 : job kept 71825 = true := by decide +kernel
theorem tested71825 : Done 71825 71826 := one at71825
theorem at71826 : job kept 71826 = true := by decide +kernel
theorem tested71826 : Done 71826 71827 := one at71826
theorem at71827 : batch kept 71827 2 = true := by decide +kernel
theorem tested71827 : Done 71827 71829 := lane at71827
theorem at71829 : job kept 71829 = true := by decide +kernel
theorem tested71829 : Done 71829 71830 := one at71829
theorem at71830 : job kept 71830 = true := by decide +kernel
theorem tested71830 : Done 71830 71831 := one at71830
theorem at71831 : batch kept 71831 2 = true := by decide +kernel
theorem tested71831 : Done 71831 71833 := lane at71831
theorem at71833p0 : part 71833 0 = true := by decide +kernel
theorem at71833p1 : part 71833 1 = true := by decide +kernel
theorem at71833p2 : part 71833 2 = true := by decide +kernel
theorem at71833p3 : part 71833 3 = true := by decide +kernel
theorem tested71833 : Done 71833 71834 := one (join at71833p0 at71833p1 at71833p2 at71833p3)
theorem at71834 : batch kept 71834 2 = true := by decide +kernel
theorem tested71834 : Done 71834 71836 := lane at71834
theorem at71836p0 : part 71836 0 = true := by decide +kernel
theorem at71836p1 : part 71836 1 = true := by decide +kernel
theorem at71836p2 : part 71836 2 = true := by decide +kernel
theorem at71836p3 : part 71836 3 = true := by decide +kernel
theorem tested71836 : Done 71836 71837 := one (join at71836p0 at71836p1 at71836p2 at71836p3)
theorem at71837 : batch kept 71837 3 = true := by decide +kernel
theorem tested71837 : Done 71837 71840 := lane at71837
theorem at71840 : job kept 71840 = true := by decide +kernel
theorem tested71840 : Done 71840 71841 := one at71840
theorem at71841 : job kept 71841 = true := by decide +kernel
theorem tested71841 : Done 71841 71842 := one at71841
theorem at71842 : job kept 71842 = true := by decide +kernel
theorem tested71842 : Done 71842 71843 := one at71842
theorem at71843 : job kept 71843 = true := by decide +kernel
theorem tested71843 : Done 71843 71844 := one at71843
theorem at71844 : job kept 71844 = true := by decide +kernel
theorem tested71844 : Done 71844 71845 := one at71844
theorem at71845 : batch kept 71845 3 = true := by decide +kernel
theorem tested71845 : Done 71845 71848 := lane at71845
theorem at71848 : job kept 71848 = true := by decide +kernel
theorem tested71848 : Done 71848 71849 := one at71848
theorem at71849 : job kept 71849 = true := by decide +kernel
theorem tested71849 : Done 71849 71850 := one at71849
theorem at71850 : job kept 71850 = true := by decide +kernel
theorem tested71850 : Done 71850 71851 := one at71850
theorem at71851 : batch kept 71851 3 = true := by decide +kernel
theorem tested71851 : Done 71851 71854 := lane at71851
theorem at71854p0 : part 71854 0 = true := by decide +kernel
theorem at71854p1 : part 71854 1 = true := by decide +kernel
theorem at71854p2 : part 71854 2 = true := by decide +kernel
theorem at71854p3 : part 71854 3 = true := by decide +kernel
theorem tested71854 : Done 71854 71855 := one (join at71854p0 at71854p1 at71854p2 at71854p3)
theorem at71855 : job kept 71855 = true := by decide +kernel
theorem tested71855 : Done 71855 71856 := one at71855
theorem at71856 : job kept 71856 = true := by decide +kernel
theorem tested71856 : Done 71856 71857 := one at71856
theorem at71857p0 : part 71857 0 = true := by decide +kernel
theorem at71857p1 : part 71857 1 = true := by decide +kernel
theorem at71857p2 : part 71857 2 = true := by decide +kernel
theorem at71857p3 : part 71857 3 = true := by decide +kernel
theorem tested71857 : Done 71857 71858 := one (join at71857p0 at71857p1 at71857p2 at71857p3)
theorem at71858 : batch kept 71858 2 = true := by decide +kernel
theorem tested71858 : Done 71858 71860 := lane at71858
theorem at71860 : job kept 71860 = true := by decide +kernel
theorem tested71860 : Done 71860 71861 := one at71860
theorem at71861 : batch kept 71861 2 = true := by decide +kernel
theorem tested71861 : Done 71861 71863 := lane at71861
theorem at71863 : job kept 71863 = true := by decide +kernel
theorem tested71863 : Done 71863 71864 := one at71863
theorem at71864 : job kept 71864 = true := by decide +kernel
theorem tested71864 : Done 71864 71865 := one at71864
theorem at71865 : job kept 71865 = true := by decide +kernel
theorem tested71865 : Done 71865 71866 := one at71865
theorem at71866 : job kept 71866 = true := by decide +kernel
theorem tested71866 : Done 71866 71867 := one at71866
theorem at71867 : batch kept 71867 2 = true := by decide +kernel
theorem tested71867 : Done 71867 71869 := lane at71867
theorem at71869 : batch kept 71869 2 = true := by decide +kernel
theorem tested71869 : Done 71869 71871 := lane at71869
theorem at71871 : job kept 71871 = true := by decide +kernel
theorem tested71871 : Done 71871 71872 := one at71871
theorem at71872 : job kept 71872 = true := by decide +kernel
theorem tested71872 : Done 71872 71873 := one at71872
theorem at71873 : batch kept 71873 2 = true := by decide +kernel
theorem tested71873 : Done 71873 71875 := lane at71873
theorem at71875 : job kept 71875 = true := by decide +kernel
theorem tested71875 : Done 71875 71876 := one at71875
theorem at71876 : batch kept 71876 2 = true := by decide +kernel
theorem tested71876 : Done 71876 71878 := lane at71876
theorem at71878 : job kept 71878 = true := by decide +kernel
theorem tested71878 : Done 71878 71879 := one at71878
theorem at71879 : job kept 71879 = true := by decide +kernel
theorem tested71879 : Done 71879 71880 := one at71879
theorem at71880 : job kept 71880 = true := by decide +kernel
theorem tested71880 : Done 71880 71881 := one at71880
theorem at71881p0 : part 71881 0 = true := by decide +kernel
theorem at71881p1 : part 71881 1 = true := by decide +kernel
theorem at71881p2 : part 71881 2 = true := by decide +kernel
theorem at71881p3 : part 71881 3 = true := by decide +kernel
theorem tested71881 : Done 71881 71882 := one (join at71881p0 at71881p1 at71881p2 at71881p3)
theorem at71882 : batch kept 71882 2 = true := by decide +kernel
theorem tested71882 : Done 71882 71884 := lane at71882
theorem at71884p0 : part 71884 0 = true := by decide +kernel
theorem at71884p1 : part 71884 1 = true := by decide +kernel
theorem at71884p2 : part 71884 2 = true := by decide +kernel
theorem at71884p3 : part 71884 3 = true := by decide +kernel
theorem tested71884 : Done 71884 71885 := one (join at71884p0 at71884p1 at71884p2 at71884p3)
theorem at71885 : batch kept 71885 2 = true := by decide +kernel
theorem tested71885 : Done 71885 71887 := lane at71885
theorem at71887 : batch kept 71887 2 = true := by decide +kernel
theorem tested71887 : Done 71887 71889 := lane at71887
theorem at71889p0 : part 71889 0 = true := by decide +kernel
theorem at71889p1 : part 71889 1 = true := by decide +kernel
theorem at71889p2 : part 71889 2 = true := by decide +kernel
theorem at71889p3 : part 71889 3 = true := by decide +kernel
theorem tested71889 : Done 71889 71890 := one (join at71889p0 at71889p1 at71889p2 at71889p3)
theorem at71890 : job kept 71890 = true := by decide +kernel
theorem tested71890 : Done 71890 71891 := one at71890
theorem at71891 : job kept 71891 = true := by decide +kernel
theorem tested71891 : Done 71891 71892 := one at71891
theorem at71892 : job kept 71892 = true := by decide +kernel
theorem tested71892 : Done 71892 71893 := one at71892
theorem at71893 : batch kept 71893 3 = true := by decide +kernel
theorem tested71893 : Done 71893 71896 := lane at71893
theorem at71896p0 : part 71896 0 = true := by decide +kernel
theorem at71896p1 : part 71896 1 = true := by decide +kernel
theorem at71896p2 : part 71896 2 = true := by decide +kernel
theorem at71896p3 : part 71896 3 = true := by decide +kernel
theorem tested71896 : Done 71896 71897 := one (join at71896p0 at71896p1 at71896p2 at71896p3)
theorem at71897 : batch kept 71897 2 = true := by decide +kernel
theorem tested71897 : Done 71897 71899 := lane at71897
theorem at71899 : job kept 71899 = true := by decide +kernel
theorem tested71899 : Done 71899 71900 := one at71899
theorem at71900 : batch kept 71900 2 = true := by decide +kernel
theorem tested71900 : Done 71900 71902 := lane at71900
theorem at71902 : batch kept 71902 2 = true := by decide +kernel
theorem tested71902 : Done 71902 71904 := lane at71902
theorem at71904 : job kept 71904 = true := by decide +kernel
theorem tested71904 : Done 71904 71905 := one at71904
theorem at71905p0 : part 71905 0 = true := by decide +kernel
theorem at71905p1 : part 71905 1 = true := by decide +kernel
theorem at71905p2 : part 71905 2 = true := by decide +kernel
theorem at71905p3 : part 71905 3 = true := by decide +kernel
theorem tested71905 : Done 71905 71906 := one (join at71905p0 at71905p1 at71905p2 at71905p3)
theorem at71906 : batch kept 71906 2 = true := by decide +kernel
theorem tested71906 : Done 71906 71908 := lane at71906
theorem at71908 : job kept 71908 = true := by decide +kernel
theorem tested71908 : Done 71908 71909 := one at71908
theorem at71909 : batch kept 71909 2 = true := by decide +kernel
theorem tested71909 : Done 71909 71911 := lane at71909
theorem at71911 : batch kept 71911 2 = true := by decide +kernel
theorem tested71911 : Done 71911 71913 := lane at71911
theorem at71913 : job kept 71913 = true := by decide +kernel
theorem tested71913 : Done 71913 71914 := one at71913
theorem at71914 : job kept 71914 = true := by decide +kernel
theorem tested71914 : Done 71914 71915 := one at71914
theorem at71915 : job kept 71915 = true := by decide +kernel
theorem tested71915 : Done 71915 71916 := one at71915
theorem at71916 : job kept 71916 = true := by decide +kernel
theorem tested71916 : Done 71916 71917 := one at71916
theorem at71917 : batch kept 71917 2 = true := by decide +kernel
theorem tested71917 : Done 71917 71919 := lane at71917
theorem at71919 : job kept 71919 = true := by decide +kernel
theorem tested71919 : Done 71919 71920 := one at71919
theorem at71920p0 : part 71920 0 = true := by decide +kernel
theorem at71920p1 : part 71920 1 = true := by decide +kernel
theorem at71920p2 : part 71920 2 = true := by decide +kernel
theorem at71920p3 : part 71920 3 = true := by decide +kernel
theorem tested71920 : Done 71920 71921 := one (join at71920p0 at71920p1 at71920p2 at71920p3)
theorem at71921 : batch kept 71921 2 = true := by decide +kernel
theorem tested71921 : Done 71921 71923 := lane at71921
theorem at71923 : batch kept 71923 2 = true := by decide +kernel
theorem tested71923 : Done 71923 71925 := lane at71923
theorem at71925 : job kept 71925 = true := by decide +kernel
theorem tested71925 : Done 71925 71926 := one at71925
theorem at71926p0 : part 71926 0 = true := by decide +kernel
theorem at71926p1 : part 71926 1 = true := by decide +kernel
theorem at71926p2 : part 71926 2 = true := by decide +kernel
theorem at71926p3 : part 71926 3 = true := by decide +kernel
theorem tested71926 : Done 71926 71927 := one (join at71926p0 at71926p1 at71926p2 at71926p3)
theorem at71927 : batch kept 71927 2 = true := by decide +kernel
theorem tested71927 : Done 71927 71929 := lane at71927
theorem at71929p0 : part 71929 0 = true := by decide +kernel
theorem at71929p1 : part 71929 1 = true := by decide +kernel
theorem at71929p2 : part 71929 2 = true := by decide +kernel
theorem at71929p3 : part 71929 3 = true := by decide +kernel
theorem tested71929 : Done 71929 71930 := one (join at71929p0 at71929p1 at71929p2 at71929p3)

theorem page71600 : Done 71600 71930 :=
  (pair (pair (pair (pair (pair (pair (pair tested71600 (pair tested71601 tested71602)) (pair (pair tested71603 tested71604) (pair tested71605 tested71607))) (pair (pair tested71608 (pair tested71609 tested71610)) (pair (pair tested71611 tested71612) (pair tested71614 tested71615)))) (pair (pair (pair tested71616 (pair tested71617 tested71618)) (pair (pair tested71620 tested71621) (pair tested71624 tested71625))) (pair (pair (pair tested71626 tested71627) (pair tested71629 tested71631)) (pair (pair tested71632 tested71633) (pair tested71634 tested71635))))) (pair (pair (pair (pair tested71637 (pair tested71639 tested71640)) (pair (pair tested71641 tested71642) (pair tested71644 tested71645))) (pair (pair (pair tested71646 tested71647) (pair tested71649 tested71650)) (pair (pair tested71651 tested71653) (pair tested71655 tested71656)))) (pair (pair (pair tested71657 (pair tested71659 tested71660)) (pair (pair tested71662 tested71664) (pair tested71665 tested71666))) (pair (pair (pair tested71668 tested71669) (pair tested71671 tested71673)) (pair (pair tested71674 tested71675) (pair tested71676 tested71677)))))) (pair (pair (pair (pair (pair tested71680 (pair tested71681 tested71682)) (pair (pair tested71683 tested71686) (pair tested71687 tested71689))) (pair (pair (pair tested71690 tested71692) (pair tested71693 tested71695)) (pair (pair tested71696 tested71697) (pair tested71698 tested71700)))) (pair (pair (pair tested71701 (pair tested71703 tested71704)) (pair (pair tested71705 tested71707) (pair tested71709 tested71710))) (pair (pair (pair tested71711 tested71713) (pair tested71714 tested71716)) (pair (pair tested71717 tested71719) (pair tested71721 tested71722))))) (pair (pair (pair (pair tested71724 (pair tested71725 tested71728)) (pair (pair tested71729 tested71730) (pair tested71731 tested71732))) (pair (pair (pair tested71734 tested71735) (pair tested71736 tested71737)) (pair (pair tested71738 tested71740) (pair tested71741 tested71744)))) (pair (pair (pair tested71745 (pair tested71746 tested71747)) (pair (pair tested71749 tested71750) (pair tested71752 tested71753))) (pair (pair (pair tested71754 tested71755) (pair tested71757 tested71758)) (pair (pair tested71759 tested71761) (pair tested71762 tested71764))))))) (pair (pair (pair (pair (pair (pair tested71765 (pair tested71766 tested71767)) (pair (pair tested71769 tested71770) (pair tested71771 tested71772))) (pair (pair (pair tested71773 tested71776) (pair tested71777 tested71779)) (pair (pair tested71780 tested71782) (pair tested71784 tested71785)))) (pair (pair (pair tested71786 (pair tested71788 tested71789)) (pair (pair tested71791 tested71792) (pair tested71793 tested71794))) (pair (pair (pair tested71795 tested71796) (pair tested71797 tested71800)) (pair (pair tested71801 tested71802) (pair tested71805 tested71806))))) (pair (pair (pair (pair tested71807 (pair tested71808 tested71809)) (pair (pair tested71810 tested71812) (pair tested71813 tested71814))) (pair (pair (pair tested71815 tested71816) (pair tested71817 tested71818)) (pair (pair tested71820 tested71821) (pair tested71822 tested71824)))) (pair (pair (pair tested71825 (pair tested71826 tested71827)) (pair (pair tested71829 tested71830) (pair tested71831 tested71833))) (pair (pair (pair tested71834 tested71836) (pair tested71837 tested71840)) (pair (pair tested71841 tested71842) (pair tested71843 tested71844)))))) (pair (pair (pair (pair (pair tested71845 (pair tested71848 tested71849)) (pair (pair tested71850 tested71851) (pair tested71854 tested71855))) (pair (pair (pair tested71856 tested71857) (pair tested71858 tested71860)) (pair (pair tested71861 tested71863) (pair tested71864 tested71865)))) (pair (pair (pair tested71866 (pair tested71867 tested71869)) (pair (pair tested71871 tested71872) (pair tested71873 tested71875))) (pair (pair (pair tested71876 tested71878) (pair tested71879 tested71880)) (pair (pair tested71881 tested71882) (pair tested71884 tested71885))))) (pair (pair (pair (pair tested71887 (pair tested71889 tested71890)) (pair (pair tested71891 tested71892) (pair tested71893 tested71896))) (pair (pair (pair tested71897 tested71899) (pair tested71900 tested71902)) (pair (pair tested71904 tested71905) (pair tested71906 tested71908)))) (pair (pair (pair tested71909 (pair tested71911 tested71913)) (pair (pair tested71914 tested71915) (pair tested71916 tested71917))) (pair (pair (pair tested71919 tested71920) (pair tested71921 tested71923)) (pair (pair tested71925 tested71926) (pair tested71927 tested71929))))))))

end A366724.Junco
#print axioms A366724.Junco.page71600
