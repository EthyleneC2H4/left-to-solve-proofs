import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at19663 : job kept 19663 = true := by decide +kernel
theorem tested19663 : Done 19663 19664 := one at19663
theorem at19664 : job kept 19664 = true := by decide +kernel
theorem tested19664 : Done 19664 19665 := one at19664
theorem at19665p0 : part 19665 0 = true := by decide +kernel
theorem at19665p1 : part 19665 1 = true := by decide +kernel
theorem at19665p2 : part 19665 2 = true := by decide +kernel
theorem at19665p3 : part 19665 3 = true := by decide +kernel
theorem tested19665 : Done 19665 19666 := one (join at19665p0 at19665p1 at19665p2 at19665p3)
theorem at19666p0 : part 19666 0 = true := by decide +kernel
theorem at19666p1 : part 19666 1 = true := by decide +kernel
theorem at19666p2 : part 19666 2 = true := by decide +kernel
theorem at19666p3 : part 19666 3 = true := by decide +kernel
theorem tested19666 : Done 19666 19667 := one (join at19666p0 at19666p1 at19666p2 at19666p3)
theorem at19667 : job kept 19667 = true := by decide +kernel
theorem tested19667 : Done 19667 19668 := one at19667
theorem at19668 : job kept 19668 = true := by decide +kernel
theorem tested19668 : Done 19668 19669 := one at19668
theorem at19669 : job kept 19669 = true := by decide +kernel
theorem tested19669 : Done 19669 19670 := one at19669
theorem at19670 : job kept 19670 = true := by decide +kernel
theorem tested19670 : Done 19670 19671 := one at19670
theorem at19671 : job kept 19671 = true := by decide +kernel
theorem tested19671 : Done 19671 19672 := one at19671
theorem at19672p0 : part 19672 0 = true := by decide +kernel
theorem at19672p1 : part 19672 1 = true := by decide +kernel
theorem at19672p2 : part 19672 2 = true := by decide +kernel
theorem at19672p3 : part 19672 3 = true := by decide +kernel
theorem tested19672 : Done 19672 19673 := one (join at19672p0 at19672p1 at19672p2 at19672p3)
theorem at19673 : job kept 19673 = true := by decide +kernel
theorem tested19673 : Done 19673 19674 := one at19673
theorem at19674 : job kept 19674 = true := by decide +kernel
theorem tested19674 : Done 19674 19675 := one at19674
theorem at19675 : job kept 19675 = true := by decide +kernel
theorem tested19675 : Done 19675 19676 := one at19675
theorem at19676 : job kept 19676 = true := by decide +kernel
theorem tested19676 : Done 19676 19677 := one at19676
theorem at19677 : job kept 19677 = true := by decide +kernel
theorem tested19677 : Done 19677 19678 := one at19677
theorem at19678 : job kept 19678 = true := by decide +kernel
theorem tested19678 : Done 19678 19679 := one at19678
theorem at19679 : job kept 19679 = true := by decide +kernel
theorem tested19679 : Done 19679 19680 := one at19679
theorem at19680 : job kept 19680 = true := by decide +kernel
theorem tested19680 : Done 19680 19681 := one at19680
theorem at19681p0 : part 19681 0 = true := by decide +kernel
theorem at19681p1 : part 19681 1 = true := by decide +kernel
theorem at19681p2 : part 19681 2 = true := by decide +kernel
theorem at19681p3 : part 19681 3 = true := by decide +kernel
theorem tested19681 : Done 19681 19682 := one (join at19681p0 at19681p1 at19681p2 at19681p3)
theorem at19682 : batch kept 19682 2 = true := by decide +kernel
theorem tested19682 : Done 19682 19684 := lane at19682
theorem at19684p0 : part 19684 0 = true := by decide +kernel
theorem at19684p1 : part 19684 1 = true := by decide +kernel
theorem at19684p2 : part 19684 2 = true := by decide +kernel
theorem at19684p3 : part 19684 3 = true := by decide +kernel
theorem tested19684 : Done 19684 19685 := one (join at19684p0 at19684p1 at19684p2 at19684p3)
theorem at19685 : job kept 19685 = true := by decide +kernel
theorem tested19685 : Done 19685 19686 := one at19685
theorem at19686 : job kept 19686 = true := by decide +kernel
theorem tested19686 : Done 19686 19687 := one at19686
theorem at19687 : batch kept 19687 2 = true := by decide +kernel
theorem tested19687 : Done 19687 19689 := lane at19687
theorem at19689p0 : part 19689 0 = true := by decide +kernel
theorem at19689p1 : part 19689 1 = true := by decide +kernel
theorem at19689p2 : part 19689 2 = true := by decide +kernel
theorem at19689p3 : part 19689 3 = true := by decide +kernel
theorem tested19689 : Done 19689 19690 := one (join at19689p0 at19689p1 at19689p2 at19689p3)
theorem at19690p0 : part 19690 0 = true := by decide +kernel
theorem at19690p1 : part 19690 1 = true := by decide +kernel
theorem at19690p2 : part 19690 2 = true := by decide +kernel
theorem at19690p3 : part 19690 3 = true := by decide +kernel
theorem tested19690 : Done 19690 19691 := one (join at19690p0 at19690p1 at19690p2 at19690p3)
theorem at19691 : job kept 19691 = true := by decide +kernel
theorem tested19691 : Done 19691 19692 := one at19691
theorem at19692 : job kept 19692 = true := by decide +kernel
theorem tested19692 : Done 19692 19693 := one at19692
theorem at19693 : job kept 19693 = true := by decide +kernel
theorem tested19693 : Done 19693 19694 := one at19693
theorem at19694 : batch kept 19694 2 = true := by decide +kernel
theorem tested19694 : Done 19694 19696 := lane at19694
theorem at19696p0 : part 19696 0 = true := by decide +kernel
theorem at19696p1 : part 19696 1 = true := by decide +kernel
theorem at19696p2 : part 19696 2 = true := by decide +kernel
theorem at19696p3 : part 19696 3 = true := by decide +kernel
theorem tested19696 : Done 19696 19697 := one (join at19696p0 at19696p1 at19696p2 at19696p3)
theorem at19697 : job kept 19697 = true := by decide +kernel
theorem tested19697 : Done 19697 19698 := one at19697
theorem at19698 : job kept 19698 = true := by decide +kernel
theorem tested19698 : Done 19698 19699 := one at19698
theorem at19699 : job kept 19699 = true := by decide +kernel
theorem tested19699 : Done 19699 19700 := one at19699
theorem at19700 : job kept 19700 = true := by decide +kernel
theorem tested19700 : Done 19700 19701 := one at19700
theorem at19701 : job kept 19701 = true := by decide +kernel
theorem tested19701 : Done 19701 19702 := one at19701
theorem at19702 : job kept 19702 = true := by decide +kernel
theorem tested19702 : Done 19702 19703 := one at19702
theorem at19703 : job kept 19703 = true := by decide +kernel
theorem tested19703 : Done 19703 19704 := one at19703
theorem at19704p0 : part 19704 0 = true := by decide +kernel
theorem at19704p1 : part 19704 1 = true := by decide +kernel
theorem at19704p2 : part 19704 2 = true := by decide +kernel
theorem at19704p3 : part 19704 3 = true := by decide +kernel
theorem tested19704 : Done 19704 19705 := one (join at19704p0 at19704p1 at19704p2 at19704p3)
theorem at19705p0 : part 19705 0 = true := by decide +kernel
theorem at19705p1 : part 19705 1 = true := by decide +kernel
theorem at19705p2 : part 19705 2 = true := by decide +kernel
theorem at19705p3 : part 19705 3 = true := by decide +kernel
theorem tested19705 : Done 19705 19706 := one (join at19705p0 at19705p1 at19705p2 at19705p3)
theorem at19706 : job kept 19706 = true := by decide +kernel
theorem tested19706 : Done 19706 19707 := one at19706
theorem at19707 : job kept 19707 = true := by decide +kernel
theorem tested19707 : Done 19707 19708 := one at19707
theorem at19708 : job kept 19708 = true := by decide +kernel
theorem tested19708 : Done 19708 19709 := one at19708
theorem at19709 : job kept 19709 = true := by decide +kernel
theorem tested19709 : Done 19709 19710 := one at19709
theorem at19710 : job kept 19710 = true := by decide +kernel
theorem tested19710 : Done 19710 19711 := one at19710
theorem at19711 : job kept 19711 = true := by decide +kernel
theorem tested19711 : Done 19711 19712 := one at19711
theorem at19712 : job kept 19712 = true := by decide +kernel
theorem tested19712 : Done 19712 19713 := one at19712
theorem at19713p0 : part 19713 0 = true := by decide +kernel
theorem at19713p1 : part 19713 1 = true := by decide +kernel
theorem at19713p2 : part 19713 2 = true := by decide +kernel
theorem at19713p3 : part 19713 3 = true := by decide +kernel
theorem tested19713 : Done 19713 19714 := one (join at19713p0 at19713p1 at19713p2 at19713p3)
theorem at19714p0 : part 19714 0 = true := by decide +kernel
theorem at19714p1 : part 19714 1 = true := by decide +kernel
theorem at19714p2 : part 19714 2 = true := by decide +kernel
theorem at19714p3 : part 19714 3 = true := by decide +kernel
theorem tested19714 : Done 19714 19715 := one (join at19714p0 at19714p1 at19714p2 at19714p3)
theorem at19715 : job kept 19715 = true := by decide +kernel
theorem tested19715 : Done 19715 19716 := one at19715
theorem at19716p0 : part 19716 0 = true := by decide +kernel
theorem at19716p1 : part 19716 1 = true := by decide +kernel
theorem at19716p2 : part 19716 2 = true := by decide +kernel
theorem at19716p3 : part 19716 3 = true := by decide +kernel
theorem tested19716 : Done 19716 19717 := one (join at19716p0 at19716p1 at19716p2 at19716p3)
theorem at19717 : batch kept 19717 2 = true := by decide +kernel
theorem tested19717 : Done 19717 19719 := lane at19717
theorem at19719 : job kept 19719 = true := by decide +kernel
theorem tested19719 : Done 19719 19720 := one at19719
theorem at19720p0 : part 19720 0 = true := by decide +kernel
theorem at19720p1 : part 19720 1 = true := by decide +kernel
theorem at19720p2 : part 19720 2 = true := by decide +kernel
theorem at19720p3 : part 19720 3 = true := by decide +kernel
theorem tested19720 : Done 19720 19721 := one (join at19720p0 at19720p1 at19720p2 at19720p3)
theorem at19721 : job kept 19721 = true := by decide +kernel
theorem tested19721 : Done 19721 19722 := one at19721
theorem at19722 : job kept 19722 = true := by decide +kernel
theorem tested19722 : Done 19722 19723 := one at19722
theorem at19723 : job kept 19723 = true := by decide +kernel
theorem tested19723 : Done 19723 19724 := one at19723
theorem at19724 : job kept 19724 = true := by decide +kernel
theorem tested19724 : Done 19724 19725 := one at19724
theorem at19725 : job kept 19725 = true := by decide +kernel
theorem tested19725 : Done 19725 19726 := one at19725
theorem at19726p0 : part 19726 0 = true := by decide +kernel
theorem at19726p1 : part 19726 1 = true := by decide +kernel
theorem at19726p2 : part 19726 2 = true := by decide +kernel
theorem at19726p3 : part 19726 3 = true := by decide +kernel
theorem tested19726 : Done 19726 19727 := one (join at19726p0 at19726p1 at19726p2 at19726p3)
theorem at19727 : job kept 19727 = true := by decide +kernel
theorem tested19727 : Done 19727 19728 := one at19727
theorem at19728 : job kept 19728 = true := by decide +kernel
theorem tested19728 : Done 19728 19729 := one at19728
theorem at19729p0 : part 19729 0 = true := by decide +kernel
theorem at19729p1 : part 19729 1 = true := by decide +kernel
theorem at19729p2 : part 19729 2 = true := by decide +kernel
theorem at19729p3 : part 19729 3 = true := by decide +kernel
theorem tested19729 : Done 19729 19730 := one (join at19729p0 at19729p1 at19729p2 at19729p3)
theorem at19730 : batch kept 19730 2 = true := by decide +kernel
theorem tested19730 : Done 19730 19732 := lane at19730
theorem at19732p0 : part 19732 0 = true := by decide +kernel
theorem at19732p1 : part 19732 1 = true := by decide +kernel
theorem at19732p2 : part 19732 2 = true := by decide +kernel
theorem at19732p3 : part 19732 3 = true := by decide +kernel
theorem tested19732 : Done 19732 19733 := one (join at19732p0 at19732p1 at19732p2 at19732p3)
theorem at19733 : job kept 19733 = true := by decide +kernel
theorem tested19733 : Done 19733 19734 := one at19733
theorem at19734p0 : part 19734 0 = true := by decide +kernel
theorem at19734p1 : part 19734 1 = true := by decide +kernel
theorem at19734p2 : part 19734 2 = true := by decide +kernel
theorem at19734p3 : part 19734 3 = true := by decide +kernel
theorem tested19734 : Done 19734 19735 := one (join at19734p0 at19734p1 at19734p2 at19734p3)
theorem at19735 : job kept 19735 = true := by decide +kernel
theorem tested19735 : Done 19735 19736 := one at19735
theorem at19736 : job kept 19736 = true := by decide +kernel
theorem tested19736 : Done 19736 19737 := one at19736
theorem at19737 : job kept 19737 = true := by decide +kernel
theorem tested19737 : Done 19737 19738 := one at19737
theorem at19738 : job kept 19738 = true := by decide +kernel
theorem tested19738 : Done 19738 19739 := one at19738
theorem at19739 : job kept 19739 = true := by decide +kernel
theorem tested19739 : Done 19739 19740 := one at19739
theorem at19740 : job kept 19740 = true := by decide +kernel
theorem tested19740 : Done 19740 19741 := one at19740
theorem at19741 : job kept 19741 = true := by decide +kernel
theorem tested19741 : Done 19741 19742 := one at19741
theorem at19742 : batch kept 19742 2 = true := by decide +kernel
theorem tested19742 : Done 19742 19744 := lane at19742
theorem at19744p0 : part 19744 0 = true := by decide +kernel
theorem at19744p1 : part 19744 1 = true := by decide +kernel
theorem at19744p2 : part 19744 2 = true := by decide +kernel
theorem at19744p3 : part 19744 3 = true := by decide +kernel
theorem tested19744 : Done 19744 19745 := one (join at19744p0 at19744p1 at19744p2 at19744p3)
theorem at19745 : job kept 19745 = true := by decide +kernel
theorem tested19745 : Done 19745 19746 := one at19745
theorem at19746 : job kept 19746 = true := by decide +kernel
theorem tested19746 : Done 19746 19747 := one at19746
theorem at19747 : job kept 19747 = true := by decide +kernel
theorem tested19747 : Done 19747 19748 := one at19747
theorem at19748 : job kept 19748 = true := by decide +kernel
theorem tested19748 : Done 19748 19749 := one at19748
theorem at19749 : job kept 19749 = true := by decide +kernel
theorem tested19749 : Done 19749 19750 := one at19749
theorem at19750 : job kept 19750 = true := by decide +kernel
theorem tested19750 : Done 19750 19751 := one at19750
theorem at19751 : job kept 19751 = true := by decide +kernel
theorem tested19751 : Done 19751 19752 := one at19751
theorem at19752 : job kept 19752 = true := by decide +kernel
theorem tested19752 : Done 19752 19753 := one at19752
theorem at19753p0 : part 19753 0 = true := by decide +kernel
theorem at19753p1 : part 19753 1 = true := by decide +kernel
theorem at19753p2 : part 19753 2 = true := by decide +kernel
theorem at19753p3 : part 19753 3 = true := by decide +kernel
theorem tested19753 : Done 19753 19754 := one (join at19753p0 at19753p1 at19753p2 at19753p3)
theorem at19754 : job kept 19754 = true := by decide +kernel
theorem tested19754 : Done 19754 19755 := one at19754
theorem at19755 : job kept 19755 = true := by decide +kernel
theorem tested19755 : Done 19755 19756 := one at19755
theorem at19756p0 : part 19756 0 = true := by decide +kernel
theorem at19756p1 : part 19756 1 = true := by decide +kernel
theorem at19756p2 : part 19756 2 = true := by decide +kernel
theorem at19756p3 : part 19756 3 = true := by decide +kernel
theorem tested19756 : Done 19756 19757 := one (join at19756p0 at19756p1 at19756p2 at19756p3)
theorem at19757 : batch kept 19757 2 = true := by decide +kernel
theorem tested19757 : Done 19757 19759 := lane at19757
theorem at19759 : job kept 19759 = true := by decide +kernel
theorem tested19759 : Done 19759 19760 := one at19759
theorem at19760 : job kept 19760 = true := by decide +kernel
theorem tested19760 : Done 19760 19761 := one at19760
theorem at19761p0 : part 19761 0 = true := by decide +kernel
theorem at19761p1 : part 19761 1 = true := by decide +kernel
theorem at19761p2 : part 19761 2 = true := by decide +kernel
theorem at19761p3 : part 19761 3 = true := by decide +kernel
theorem tested19761 : Done 19761 19762 := one (join at19761p0 at19761p1 at19761p2 at19761p3)
theorem at19762 : job kept 19762 = true := by decide +kernel
theorem tested19762 : Done 19762 19763 := one at19762
theorem at19763 : job kept 19763 = true := by decide +kernel
theorem tested19763 : Done 19763 19764 := one at19763
theorem at19764p0 : part 19764 0 = true := by decide +kernel
theorem at19764p1 : part 19764 1 = true := by decide +kernel
theorem at19764p2 : part 19764 2 = true := by decide +kernel
theorem at19764p3 : part 19764 3 = true := by decide +kernel
theorem tested19764 : Done 19764 19765 := one (join at19764p0 at19764p1 at19764p2 at19764p3)
theorem at19765 : job kept 19765 = true := by decide +kernel
theorem tested19765 : Done 19765 19766 := one at19765
theorem at19766 : batch kept 19766 2 = true := by decide +kernel
theorem tested19766 : Done 19766 19768 := lane at19766
theorem at19768 : job kept 19768 = true := by decide +kernel
theorem tested19768 : Done 19768 19769 := one at19768
theorem at19769 : job kept 19769 = true := by decide +kernel
theorem tested19769 : Done 19769 19770 := one at19769
theorem at19770 : job kept 19770 = true := by decide +kernel
theorem tested19770 : Done 19770 19771 := one at19770
theorem at19771 : job kept 19771 = true := by decide +kernel
theorem tested19771 : Done 19771 19772 := one at19771
theorem at19772 : batch kept 19772 2 = true := by decide +kernel
theorem tested19772 : Done 19772 19774 := lane at19772
theorem at19774p0 : part 19774 0 = true := by decide +kernel
theorem at19774p1 : part 19774 1 = true := by decide +kernel
theorem at19774p2 : part 19774 2 = true := by decide +kernel
theorem at19774p3 : part 19774 3 = true := by decide +kernel
theorem tested19774 : Done 19774 19775 := one (join at19774p0 at19774p1 at19774p2 at19774p3)
theorem at19775 : job kept 19775 = true := by decide +kernel
theorem tested19775 : Done 19775 19776 := one at19775
theorem at19776p0 : part 19776 0 = true := by decide +kernel
theorem at19776p1 : part 19776 1 = true := by decide +kernel
theorem at19776p2 : part 19776 2 = true := by decide +kernel
theorem at19776p3 : part 19776 3 = true := by decide +kernel
theorem tested19776 : Done 19776 19777 := one (join at19776p0 at19776p1 at19776p2 at19776p3)
theorem at19777p0 : part 19777 0 = true := by decide +kernel
theorem at19777p1 : part 19777 1 = true := by decide +kernel
theorem at19777p2 : part 19777 2 = true := by decide +kernel
theorem at19777p3 : part 19777 3 = true := by decide +kernel
theorem tested19777 : Done 19777 19778 := one (join at19777p0 at19777p1 at19777p2 at19777p3)
theorem at19778 : job kept 19778 = true := by decide +kernel
theorem tested19778 : Done 19778 19779 := one at19778
theorem at19779 : job kept 19779 = true := by decide +kernel
theorem tested19779 : Done 19779 19780 := one at19779
theorem at19780p0 : part 19780 0 = true := by decide +kernel
theorem at19780p1 : part 19780 1 = true := by decide +kernel
theorem at19780p2 : part 19780 2 = true := by decide +kernel
theorem at19780p3 : part 19780 3 = true := by decide +kernel
theorem tested19780 : Done 19780 19781 := one (join at19780p0 at19780p1 at19780p2 at19780p3)
theorem at19781 : batch kept 19781 2 = true := by decide +kernel
theorem tested19781 : Done 19781 19783 := lane at19781
theorem at19783 : job kept 19783 = true := by decide +kernel
theorem tested19783 : Done 19783 19784 := one at19783
theorem at19784 : job kept 19784 = true := by decide +kernel
theorem tested19784 : Done 19784 19785 := one at19784
theorem at19785 : job kept 19785 = true := by decide +kernel
theorem tested19785 : Done 19785 19786 := one at19785
theorem at19786p0 : part 19786 0 = true := by decide +kernel
theorem at19786p1 : part 19786 1 = true := by decide +kernel
theorem at19786p2 : part 19786 2 = true := by decide +kernel
theorem at19786p3 : part 19786 3 = true := by decide +kernel
theorem tested19786 : Done 19786 19787 := one (join at19786p0 at19786p1 at19786p2 at19786p3)
theorem at19787 : job kept 19787 = true := by decide +kernel
theorem tested19787 : Done 19787 19788 := one at19787
theorem at19788 : job kept 19788 = true := by decide +kernel
theorem tested19788 : Done 19788 19789 := one at19788
theorem at19789 : job kept 19789 = true := by decide +kernel
theorem tested19789 : Done 19789 19790 := one at19789
theorem at19790 : job kept 19790 = true := by decide +kernel
theorem tested19790 : Done 19790 19791 := one at19790
theorem at19791 : job kept 19791 = true := by decide +kernel
theorem tested19791 : Done 19791 19792 := one at19791
theorem at19792 : job kept 19792 = true := by decide +kernel
theorem tested19792 : Done 19792 19793 := one at19792
theorem at19793 : job kept 19793 = true := by decide +kernel
theorem tested19793 : Done 19793 19794 := one at19793
theorem at19794 : job kept 19794 = true := by decide +kernel
theorem tested19794 : Done 19794 19795 := one at19794
theorem at19795 : job kept 19795 = true := by decide +kernel
theorem tested19795 : Done 19795 19796 := one at19795
theorem at19796 : job kept 19796 = true := by decide +kernel
theorem tested19796 : Done 19796 19797 := one at19796
theorem at19797 : job kept 19797 = true := by decide +kernel
theorem tested19797 : Done 19797 19798 := one at19797
theorem at19798 : job kept 19798 = true := by decide +kernel
theorem tested19798 : Done 19798 19799 := one at19798
theorem at19799 : job kept 19799 = true := by decide +kernel
theorem tested19799 : Done 19799 19800 := one at19799
theorem at19800 : job kept 19800 = true := by decide +kernel
theorem tested19800 : Done 19800 19801 := one at19800
theorem at19801p0 : part 19801 0 = true := by decide +kernel
theorem at19801p1 : part 19801 1 = true := by decide +kernel
theorem at19801p2 : part 19801 2 = true := by decide +kernel
theorem at19801p3 : part 19801 3 = true := by decide +kernel
theorem tested19801 : Done 19801 19802 := one (join at19801p0 at19801p1 at19801p2 at19801p3)
theorem at19802 : batch kept 19802 2 = true := by decide +kernel
theorem tested19802 : Done 19802 19804 := lane at19802
theorem at19804p0 : part 19804 0 = true := by decide +kernel
theorem at19804p1 : part 19804 1 = true := by decide +kernel
theorem at19804p2 : part 19804 2 = true := by decide +kernel
theorem at19804p3 : part 19804 3 = true := by decide +kernel
theorem tested19804 : Done 19804 19805 := one (join at19804p0 at19804p1 at19804p2 at19804p3)
theorem at19805 : job kept 19805 = true := by decide +kernel
theorem tested19805 : Done 19805 19806 := one at19805
theorem at19806 : job kept 19806 = true := by decide +kernel
theorem tested19806 : Done 19806 19807 := one at19806
theorem at19807 : batch kept 19807 2 = true := by decide +kernel
theorem tested19807 : Done 19807 19809 := lane at19807
theorem at19809p0 : part 19809 0 = true := by decide +kernel
theorem at19809p1 : part 19809 1 = true := by decide +kernel
theorem at19809p2 : part 19809 2 = true := by decide +kernel
theorem at19809p3 : part 19809 3 = true := by decide +kernel
theorem tested19809 : Done 19809 19810 := one (join at19809p0 at19809p1 at19809p2 at19809p3)
theorem at19810 : job kept 19810 = true := by decide +kernel
theorem tested19810 : Done 19810 19811 := one at19810
theorem at19811 : job kept 19811 = true := by decide +kernel
theorem tested19811 : Done 19811 19812 := one at19811
theorem at19812 : job kept 19812 = true := by decide +kernel
theorem tested19812 : Done 19812 19813 := one at19812
theorem at19813 : job kept 19813 = true := by decide +kernel
theorem tested19813 : Done 19813 19814 := one at19813
theorem at19814 : job kept 19814 = true := by decide +kernel
theorem tested19814 : Done 19814 19815 := one at19814
theorem at19815 : job kept 19815 = true := by decide +kernel
theorem tested19815 : Done 19815 19816 := one at19815
theorem at19816p0 : part 19816 0 = true := by decide +kernel
theorem at19816p1 : part 19816 1 = true := by decide +kernel
theorem at19816p2 : part 19816 2 = true := by decide +kernel
theorem at19816p3 : part 19816 3 = true := by decide +kernel
theorem tested19816 : Done 19816 19817 := one (join at19816p0 at19816p1 at19816p2 at19816p3)
theorem at19817 : job kept 19817 = true := by decide +kernel
theorem tested19817 : Done 19817 19818 := one at19817
theorem at19818 : job kept 19818 = true := by decide +kernel
theorem tested19818 : Done 19818 19819 := one at19818
theorem at19819 : job kept 19819 = true := by decide +kernel
theorem tested19819 : Done 19819 19820 := one at19819
theorem at19820 : job kept 19820 = true := by decide +kernel
theorem tested19820 : Done 19820 19821 := one at19820
theorem at19821 : job kept 19821 = true := by decide +kernel
theorem tested19821 : Done 19821 19822 := one at19821
theorem at19822 : job kept 19822 = true := by decide +kernel
theorem tested19822 : Done 19822 19823 := one at19822
theorem at19823 : job kept 19823 = true := by decide +kernel
theorem tested19823 : Done 19823 19824 := one at19823
theorem at19824p0 : part 19824 0 = true := by decide +kernel
theorem at19824p1 : part 19824 1 = true := by decide +kernel
theorem at19824p2 : part 19824 2 = true := by decide +kernel
theorem at19824p3 : part 19824 3 = true := by decide +kernel
theorem tested19824 : Done 19824 19825 := one (join at19824p0 at19824p1 at19824p2 at19824p3)
theorem at19825p0 : part 19825 0 = true := by decide +kernel
theorem at19825p1 : part 19825 1 = true := by decide +kernel
theorem at19825p2 : part 19825 2 = true := by decide +kernel
theorem at19825p3 : part 19825 3 = true := by decide +kernel
theorem tested19825 : Done 19825 19826 := one (join at19825p0 at19825p1 at19825p2 at19825p3)
theorem at19826 : batch kept 19826 2 = true := by decide +kernel
theorem tested19826 : Done 19826 19828 := lane at19826
theorem at19828p0 : part 19828 0 = true := by decide +kernel
theorem at19828p1 : part 19828 1 = true := by decide +kernel
theorem at19828p2 : part 19828 2 = true := by decide +kernel
theorem at19828p3 : part 19828 3 = true := by decide +kernel
theorem tested19828 : Done 19828 19829 := one (join at19828p0 at19828p1 at19828p2 at19828p3)
theorem at19829 : job kept 19829 = true := by decide +kernel
theorem tested19829 : Done 19829 19830 := one at19829
theorem at19830 : job kept 19830 = true := by decide +kernel
theorem tested19830 : Done 19830 19831 := one at19830
theorem at19831 : job kept 19831 = true := by decide +kernel
theorem tested19831 : Done 19831 19832 := one at19831
theorem at19832 : job kept 19832 = true := by decide +kernel
theorem tested19832 : Done 19832 19833 := one at19832

theorem page19663 : Done 19663 19833 :=
  (pair (pair (pair (pair (pair (pair (pair tested19663 tested19664) (pair tested19665 tested19666)) (pair (pair tested19667 tested19668) (pair tested19669 (pair tested19670 tested19671)))) (pair (pair (pair tested19672 tested19673) (pair tested19674 (pair tested19675 tested19676))) (pair (pair tested19677 tested19678) (pair tested19679 (pair tested19680 tested19681))))) (pair (pair (pair (pair tested19682 tested19684) (pair tested19685 (pair tested19686 tested19687))) (pair (pair tested19689 tested19690) (pair tested19691 (pair tested19692 tested19693)))) (pair (pair (pair tested19694 tested19696) (pair tested19697 (pair tested19698 tested19699))) (pair (pair tested19700 tested19701) (pair tested19702 (pair tested19703 tested19704)))))) (pair (pair (pair (pair (pair tested19705 tested19706) (pair tested19707 tested19708)) (pair (pair tested19709 tested19710) (pair tested19711 (pair tested19712 tested19713)))) (pair (pair (pair tested19714 tested19715) (pair tested19716 (pair tested19717 tested19719))) (pair (pair tested19720 tested19721) (pair tested19722 (pair tested19723 tested19724))))) (pair (pair (pair (pair tested19725 tested19726) (pair tested19727 (pair tested19728 tested19729))) (pair (pair tested19730 tested19732) (pair tested19733 (pair tested19734 tested19735)))) (pair (pair (pair tested19736 tested19737) (pair tested19738 (pair tested19739 tested19740))) (pair (pair tested19741 tested19742) (pair tested19744 (pair tested19745 tested19746))))))) (pair (pair (pair (pair (pair (pair tested19747 tested19748) (pair tested19749 tested19750)) (pair (pair tested19751 tested19752) (pair tested19753 (pair tested19754 tested19755)))) (pair (pair (pair tested19756 tested19757) (pair tested19759 (pair tested19760 tested19761))) (pair (pair tested19762 tested19763) (pair tested19764 (pair tested19765 tested19766))))) (pair (pair (pair (pair tested19768 tested19769) (pair tested19770 (pair tested19771 tested19772))) (pair (pair tested19774 tested19775) (pair tested19776 (pair tested19777 tested19778)))) (pair (pair (pair tested19779 tested19780) (pair tested19781 (pair tested19783 tested19784))) (pair (pair tested19785 tested19786) (pair tested19787 (pair tested19788 tested19789)))))) (pair (pair (pair (pair (pair tested19790 tested19791) (pair tested19792 (pair tested19793 tested19794))) (pair (pair tested19795 tested19796) (pair tested19797 (pair tested19798 tested19799)))) (pair (pair (pair tested19800 tested19801) (pair tested19802 (pair tested19804 tested19805))) (pair (pair tested19806 tested19807) (pair tested19809 (pair tested19810 tested19811))))) (pair (pair (pair (pair tested19812 tested19813) (pair tested19814 (pair tested19815 tested19816))) (pair (pair tested19817 tested19818) (pair tested19819 (pair tested19820 tested19821)))) (pair (pair (pair tested19822 tested19823) (pair tested19824 (pair tested19825 tested19826))) (pair (pair tested19828 tested19829) (pair tested19830 (pair tested19831 tested19832))))))))

end A366724.Junco
#print axioms A366724.Junco.page19663
