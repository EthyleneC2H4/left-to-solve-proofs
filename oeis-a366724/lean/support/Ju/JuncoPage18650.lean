import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at18650 : job kept 18650 = true := by decide +kernel
theorem tested18650 : Done 18650 18651 := one at18650
theorem at18651 : job kept 18651 = true := by decide +kernel
theorem tested18651 : Done 18651 18652 := one at18651
theorem at18652 : job kept 18652 = true := by decide +kernel
theorem tested18652 : Done 18652 18653 := one at18652
theorem at18653 : job kept 18653 = true := by decide +kernel
theorem tested18653 : Done 18653 18654 := one at18653
theorem at18654p0 : part 18654 0 = true := by decide +kernel
theorem at18654p1 : part 18654 1 = true := by decide +kernel
theorem at18654p2 : part 18654 2 = true := by decide +kernel
theorem at18654p3 : part 18654 3 = true := by decide +kernel
theorem tested18654 : Done 18654 18655 := one (join at18654p0 at18654p1 at18654p2 at18654p3)
theorem at18655 : job kept 18655 = true := by decide +kernel
theorem tested18655 : Done 18655 18656 := one at18655
theorem at18656 : job kept 18656 = true := by decide +kernel
theorem tested18656 : Done 18656 18657 := one at18656
theorem at18657p0 : part 18657 0 = true := by decide +kernel
theorem at18657p1 : part 18657 1 = true := by decide +kernel
theorem at18657p2 : part 18657 2 = true := by decide +kernel
theorem at18657p3 : part 18657 3 = true := by decide +kernel
theorem tested18657 : Done 18657 18658 := one (join at18657p0 at18657p1 at18657p2 at18657p3)
theorem at18658 : job kept 18658 = true := by decide +kernel
theorem tested18658 : Done 18658 18659 := one at18658
theorem at18659 : job kept 18659 = true := by decide +kernel
theorem tested18659 : Done 18659 18660 := one at18659
theorem at18660 : job kept 18660 = true := by decide +kernel
theorem tested18660 : Done 18660 18661 := one at18660
theorem at18661 : job kept 18661 = true := by decide +kernel
theorem tested18661 : Done 18661 18662 := one at18661
theorem at18662 : batch kept 18662 2 = true := by decide +kernel
theorem tested18662 : Done 18662 18664 := lane at18662
theorem at18664p0 : part 18664 0 = true := by decide +kernel
theorem at18664p1 : part 18664 1 = true := by decide +kernel
theorem at18664p2 : part 18664 2 = true := by decide +kernel
theorem at18664p3 : part 18664 3 = true := by decide +kernel
theorem tested18664 : Done 18664 18665 := one (join at18664p0 at18664p1 at18664p2 at18664p3)
theorem at18665 : job kept 18665 = true := by decide +kernel
theorem tested18665 : Done 18665 18666 := one at18665
theorem at18666 : job kept 18666 = true := by decide +kernel
theorem tested18666 : Done 18666 18667 := one at18666
theorem at18667 : job kept 18667 = true := by decide +kernel
theorem tested18667 : Done 18667 18668 := one at18667
theorem at18668 : job kept 18668 = true := by decide +kernel
theorem tested18668 : Done 18668 18669 := one at18668
theorem at18669 : job kept 18669 = true := by decide +kernel
theorem tested18669 : Done 18669 18670 := one at18669
theorem at18670p0 : part 18670 0 = true := by decide +kernel
theorem at18670p1 : part 18670 1 = true := by decide +kernel
theorem at18670p2 : part 18670 2 = true := by decide +kernel
theorem at18670p3 : part 18670 3 = true := by decide +kernel
theorem tested18670 : Done 18670 18671 := one (join at18670p0 at18670p1 at18670p2 at18670p3)
theorem at18671 : job kept 18671 = true := by decide +kernel
theorem tested18671 : Done 18671 18672 := one at18671
theorem at18672 : job kept 18672 = true := by decide +kernel
theorem tested18672 : Done 18672 18673 := one at18672
theorem at18673p0 : part 18673 0 = true := by decide +kernel
theorem at18673p1 : part 18673 1 = true := by decide +kernel
theorem at18673p2 : part 18673 2 = true := by decide +kernel
theorem at18673p3 : part 18673 3 = true := by decide +kernel
theorem tested18673 : Done 18673 18674 := one (join at18673p0 at18673p1 at18673p2 at18673p3)
theorem at18674 : job kept 18674 = true := by decide +kernel
theorem tested18674 : Done 18674 18675 := one at18674
theorem at18675 : job kept 18675 = true := by decide +kernel
theorem tested18675 : Done 18675 18676 := one at18675
theorem at18676p0 : part 18676 0 = true := by decide +kernel
theorem at18676p1 : part 18676 1 = true := by decide +kernel
theorem at18676p2 : part 18676 2 = true := by decide +kernel
theorem at18676p3 : part 18676 3 = true := by decide +kernel
theorem tested18676 : Done 18676 18677 := one (join at18676p0 at18676p1 at18676p2 at18676p3)
theorem at18677 : job kept 18677 = true := by decide +kernel
theorem tested18677 : Done 18677 18678 := one at18677
theorem at18678 : job kept 18678 = true := by decide +kernel
theorem tested18678 : Done 18678 18679 := one at18678
theorem at18679 : job kept 18679 = true := by decide +kernel
theorem tested18679 : Done 18679 18680 := one at18679
theorem at18680 : job kept 18680 = true := by decide +kernel
theorem tested18680 : Done 18680 18681 := one at18680
theorem at18681p0 : part 18681 0 = true := by decide +kernel
theorem at18681p1 : part 18681 1 = true := by decide +kernel
theorem at18681p2 : part 18681 2 = true := by decide +kernel
theorem at18681p3 : part 18681 3 = true := by decide +kernel
theorem tested18681 : Done 18681 18682 := one (join at18681p0 at18681p1 at18681p2 at18681p3)
theorem at18682 : job kept 18682 = true := by decide +kernel
theorem tested18682 : Done 18682 18683 := one at18682
theorem at18683 : job kept 18683 = true := by decide +kernel
theorem tested18683 : Done 18683 18684 := one at18683
theorem at18684p0 : part 18684 0 = true := by decide +kernel
theorem at18684p1 : part 18684 1 = true := by decide +kernel
theorem at18684p2 : part 18684 2 = true := by decide +kernel
theorem at18684p3 : part 18684 3 = true := by decide +kernel
theorem tested18684 : Done 18684 18685 := one (join at18684p0 at18684p1 at18684p2 at18684p3)
theorem at18685 : job kept 18685 = true := by decide +kernel
theorem tested18685 : Done 18685 18686 := one at18685
theorem at18686 : batch kept 18686 2 = true := by decide +kernel
theorem tested18686 : Done 18686 18688 := lane at18686
theorem at18688 : job kept 18688 = true := by decide +kernel
theorem tested18688 : Done 18688 18689 := one at18688
theorem at18689 : job kept 18689 = true := by decide +kernel
theorem tested18689 : Done 18689 18690 := one at18689
theorem at18690 : job kept 18690 = true := by decide +kernel
theorem tested18690 : Done 18690 18691 := one at18690
theorem at18691 : job kept 18691 = true := by decide +kernel
theorem tested18691 : Done 18691 18692 := one at18691
theorem at18692 : batch kept 18692 2 = true := by decide +kernel
theorem tested18692 : Done 18692 18694 := lane at18692
theorem at18694p0 : part 18694 0 = true := by decide +kernel
theorem at18694p1 : part 18694 1 = true := by decide +kernel
theorem at18694p2 : part 18694 2 = true := by decide +kernel
theorem at18694p3 : part 18694 3 = true := by decide +kernel
theorem tested18694 : Done 18694 18695 := one (join at18694p0 at18694p1 at18694p2 at18694p3)
theorem at18695 : job kept 18695 = true := by decide +kernel
theorem tested18695 : Done 18695 18696 := one at18695
theorem at18696p0 : part 18696 0 = true := by decide +kernel
theorem at18696p1 : part 18696 1 = true := by decide +kernel
theorem at18696p2 : part 18696 2 = true := by decide +kernel
theorem at18696p3 : part 18696 3 = true := by decide +kernel
theorem tested18696 : Done 18696 18697 := one (join at18696p0 at18696p1 at18696p2 at18696p3)
theorem at18697p0 : part 18697 0 = true := by decide +kernel
theorem at18697p1 : part 18697 1 = true := by decide +kernel
theorem at18697p2 : part 18697 2 = true := by decide +kernel
theorem at18697p3 : part 18697 3 = true := by decide +kernel
theorem tested18697 : Done 18697 18698 := one (join at18697p0 at18697p1 at18697p2 at18697p3)
theorem at18698 : job kept 18698 = true := by decide +kernel
theorem tested18698 : Done 18698 18699 := one at18698
theorem at18699 : job kept 18699 = true := by decide +kernel
theorem tested18699 : Done 18699 18700 := one at18699
theorem at18700p0 : part 18700 0 = true := by decide +kernel
theorem at18700p1 : part 18700 1 = true := by decide +kernel
theorem at18700p2 : part 18700 2 = true := by decide +kernel
theorem at18700p3 : part 18700 3 = true := by decide +kernel
theorem tested18700 : Done 18700 18701 := one (join at18700p0 at18700p1 at18700p2 at18700p3)
theorem at18701 : batch kept 18701 2 = true := by decide +kernel
theorem tested18701 : Done 18701 18703 := lane at18701
theorem at18703 : job kept 18703 = true := by decide +kernel
theorem tested18703 : Done 18703 18704 := one at18703
theorem at18704 : job kept 18704 = true := by decide +kernel
theorem tested18704 : Done 18704 18705 := one at18704
theorem at18705p0 : part 18705 0 = true := by decide +kernel
theorem at18705p1 : part 18705 1 = true := by decide +kernel
theorem at18705p2 : part 18705 2 = true := by decide +kernel
theorem at18705p3 : part 18705 3 = true := by decide +kernel
theorem tested18705 : Done 18705 18706 := one (join at18705p0 at18705p1 at18705p2 at18705p3)
theorem at18706p0 : part 18706 0 = true := by decide +kernel
theorem at18706p1 : part 18706 1 = true := by decide +kernel
theorem at18706p2 : part 18706 2 = true := by decide +kernel
theorem at18706p3 : part 18706 3 = true := by decide +kernel
theorem tested18706 : Done 18706 18707 := one (join at18706p0 at18706p1 at18706p2 at18706p3)
theorem at18707 : job kept 18707 = true := by decide +kernel
theorem tested18707 : Done 18707 18708 := one at18707
theorem at18708 : job kept 18708 = true := by decide +kernel
theorem tested18708 : Done 18708 18709 := one at18708
theorem at18709 : job kept 18709 = true := by decide +kernel
theorem tested18709 : Done 18709 18710 := one at18709
theorem at18710 : job kept 18710 = true := by decide +kernel
theorem tested18710 : Done 18710 18711 := one at18710
theorem at18711 : job kept 18711 = true := by decide +kernel
theorem tested18711 : Done 18711 18712 := one at18711
theorem at18712p0 : part 18712 0 = true := by decide +kernel
theorem at18712p1 : part 18712 1 = true := by decide +kernel
theorem at18712p2 : part 18712 2 = true := by decide +kernel
theorem at18712p3 : part 18712 3 = true := by decide +kernel
theorem tested18712 : Done 18712 18713 := one (join at18712p0 at18712p1 at18712p2 at18712p3)
theorem at18713 : job kept 18713 = true := by decide +kernel
theorem tested18713 : Done 18713 18714 := one at18713
theorem at18714 : job kept 18714 = true := by decide +kernel
theorem tested18714 : Done 18714 18715 := one at18714
theorem at18715 : job kept 18715 = true := by decide +kernel
theorem tested18715 : Done 18715 18716 := one at18715
theorem at18716 : job kept 18716 = true := by decide +kernel
theorem tested18716 : Done 18716 18717 := one at18716
theorem at18717 : job kept 18717 = true := by decide +kernel
theorem tested18717 : Done 18717 18718 := one at18717
theorem at18718 : job kept 18718 = true := by decide +kernel
theorem tested18718 : Done 18718 18719 := one at18718
theorem at18719 : job kept 18719 = true := by decide +kernel
theorem tested18719 : Done 18719 18720 := one at18719
theorem at18720p0 : part 18720 0 = true := by decide +kernel
theorem at18720p1 : part 18720 1 = true := by decide +kernel
theorem at18720p2 : part 18720 2 = true := by decide +kernel
theorem at18720p3 : part 18720 3 = true := by decide +kernel
theorem tested18720 : Done 18720 18721 := one (join at18720p0 at18720p1 at18720p2 at18720p3)
theorem at18721p0 : part 18721 0 = true := by decide +kernel
theorem at18721p1 : part 18721 1 = true := by decide +kernel
theorem at18721p2 : part 18721 2 = true := by decide +kernel
theorem at18721p3 : part 18721 3 = true := by decide +kernel
theorem tested18721 : Done 18721 18722 := one (join at18721p0 at18721p1 at18721p2 at18721p3)
theorem at18722 : batch kept 18722 2 = true := by decide +kernel
theorem tested18722 : Done 18722 18724 := lane at18722
theorem at18724p0 : part 18724 0 = true := by decide +kernel
theorem at18724p1 : part 18724 1 = true := by decide +kernel
theorem at18724p2 : part 18724 2 = true := by decide +kernel
theorem at18724p3 : part 18724 3 = true := by decide +kernel
theorem tested18724 : Done 18724 18725 := one (join at18724p0 at18724p1 at18724p2 at18724p3)
theorem at18725 : job kept 18725 = true := by decide +kernel
theorem tested18725 : Done 18725 18726 := one at18725
theorem at18726p0 : part 18726 0 = true := by decide +kernel
theorem at18726p1 : part 18726 1 = true := by decide +kernel
theorem at18726p2 : part 18726 2 = true := by decide +kernel
theorem at18726p3 : part 18726 3 = true := by decide +kernel
theorem tested18726 : Done 18726 18727 := one (join at18726p0 at18726p1 at18726p2 at18726p3)
theorem at18727 : job kept 18727 = true := by decide +kernel
theorem tested18727 : Done 18727 18728 := one at18727
theorem at18728 : job kept 18728 = true := by decide +kernel
theorem tested18728 : Done 18728 18729 := one at18728
theorem at18729p0 : part 18729 0 = true := by decide +kernel
theorem at18729p1 : part 18729 1 = true := by decide +kernel
theorem at18729p2 : part 18729 2 = true := by decide +kernel
theorem at18729p3 : part 18729 3 = true := by decide +kernel
theorem tested18729 : Done 18729 18730 := one (join at18729p0 at18729p1 at18729p2 at18729p3)
theorem at18730 : job kept 18730 = true := by decide +kernel
theorem tested18730 : Done 18730 18731 := one at18730
theorem at18731 : job kept 18731 = true := by decide +kernel
theorem tested18731 : Done 18731 18732 := one at18731
theorem at18732 : job kept 18732 = true := by decide +kernel
theorem tested18732 : Done 18732 18733 := one at18732
theorem at18733 : job kept 18733 = true := by decide +kernel
theorem tested18733 : Done 18733 18734 := one at18733
theorem at18734 : job kept 18734 = true := by decide +kernel
theorem tested18734 : Done 18734 18735 := one at18734
theorem at18735 : job kept 18735 = true := by decide +kernel
theorem tested18735 : Done 18735 18736 := one at18735
theorem at18736p0 : part 18736 0 = true := by decide +kernel
theorem at18736p1 : part 18736 1 = true := by decide +kernel
theorem at18736p2 : part 18736 2 = true := by decide +kernel
theorem at18736p3 : part 18736 3 = true := by decide +kernel
theorem tested18736 : Done 18736 18737 := one (join at18736p0 at18736p1 at18736p2 at18736p3)
theorem at18737 : job kept 18737 = true := by decide +kernel
theorem tested18737 : Done 18737 18738 := one at18737
theorem at18738 : job kept 18738 = true := by decide +kernel
theorem tested18738 : Done 18738 18739 := one at18738
theorem at18739 : job kept 18739 = true := by decide +kernel
theorem tested18739 : Done 18739 18740 := one at18739
theorem at18740 : job kept 18740 = true := by decide +kernel
theorem tested18740 : Done 18740 18741 := one at18740
theorem at18741 : job kept 18741 = true := by decide +kernel
theorem tested18741 : Done 18741 18742 := one at18741
theorem at18742 : job kept 18742 = true := by decide +kernel
theorem tested18742 : Done 18742 18743 := one at18742
theorem at18743 : job kept 18743 = true := by decide +kernel
theorem tested18743 : Done 18743 18744 := one at18743
theorem at18744p0 : part 18744 0 = true := by decide +kernel
theorem at18744p1 : part 18744 1 = true := by decide +kernel
theorem at18744p2 : part 18744 2 = true := by decide +kernel
theorem at18744p3 : part 18744 3 = true := by decide +kernel
theorem tested18744 : Done 18744 18745 := one (join at18744p0 at18744p1 at18744p2 at18744p3)
theorem at18745p0 : part 18745 0 = true := by decide +kernel
theorem at18745p1 : part 18745 1 = true := by decide +kernel
theorem at18745p2 : part 18745 2 = true := by decide +kernel
theorem at18745p3 : part 18745 3 = true := by decide +kernel
theorem tested18745 : Done 18745 18746 := one (join at18745p0 at18745p1 at18745p2 at18745p3)
theorem at18746 : batch kept 18746 2 = true := by decide +kernel
theorem tested18746 : Done 18746 18748 := lane at18746
theorem at18748p0 : part 18748 0 = true := by decide +kernel
theorem at18748p1 : part 18748 1 = true := by decide +kernel
theorem at18748p2 : part 18748 2 = true := by decide +kernel
theorem at18748p3 : part 18748 3 = true := by decide +kernel
theorem tested18748 : Done 18748 18749 := one (join at18748p0 at18748p1 at18748p2 at18748p3)
theorem at18749 : job kept 18749 = true := by decide +kernel
theorem tested18749 : Done 18749 18750 := one at18749
theorem at18750 : job kept 18750 = true := by decide +kernel
theorem tested18750 : Done 18750 18751 := one at18750
theorem at18751 : job kept 18751 = true := by decide +kernel
theorem tested18751 : Done 18751 18752 := one at18751
theorem at18752 : job kept 18752 = true := by decide +kernel
theorem tested18752 : Done 18752 18753 := one at18752
theorem at18753 : job kept 18753 = true := by decide +kernel
theorem tested18753 : Done 18753 18754 := one at18753
theorem at18754p0 : part 18754 0 = true := by decide +kernel
theorem at18754p1 : part 18754 1 = true := by decide +kernel
theorem at18754p2 : part 18754 2 = true := by decide +kernel
theorem at18754p3 : part 18754 3 = true := by decide +kernel
theorem tested18754 : Done 18754 18755 := one (join at18754p0 at18754p1 at18754p2 at18754p3)
theorem at18755 : job kept 18755 = true := by decide +kernel
theorem tested18755 : Done 18755 18756 := one at18755
theorem at18756p0 : part 18756 0 = true := by decide +kernel
theorem at18756p1 : part 18756 1 = true := by decide +kernel
theorem at18756p2 : part 18756 2 = true := by decide +kernel
theorem at18756p3 : part 18756 3 = true := by decide +kernel
theorem tested18756 : Done 18756 18757 := one (join at18756p0 at18756p1 at18756p2 at18756p3)
theorem at18757 : batch kept 18757 2 = true := by decide +kernel
theorem tested18757 : Done 18757 18759 := lane at18757
theorem at18759 : job kept 18759 = true := by decide +kernel
theorem tested18759 : Done 18759 18760 := one at18759
theorem at18760p0 : part 18760 0 = true := by decide +kernel
theorem at18760p1 : part 18760 1 = true := by decide +kernel
theorem at18760p2 : part 18760 2 = true := by decide +kernel
theorem at18760p3 : part 18760 3 = true := by decide +kernel
theorem tested18760 : Done 18760 18761 := one (join at18760p0 at18760p1 at18760p2 at18760p3)
theorem at18761 : job kept 18761 = true := by decide +kernel
theorem tested18761 : Done 18761 18762 := one at18761
theorem at18762 : job kept 18762 = true := by decide +kernel
theorem tested18762 : Done 18762 18763 := one at18762
theorem at18763 : job kept 18763 = true := by decide +kernel
theorem tested18763 : Done 18763 18764 := one at18763
theorem at18764 : job kept 18764 = true := by decide +kernel
theorem tested18764 : Done 18764 18765 := one at18764
theorem at18765 : job kept 18765 = true := by decide +kernel
theorem tested18765 : Done 18765 18766 := one at18765
theorem at18766p0 : part 18766 0 = true := by decide +kernel
theorem at18766p1 : part 18766 1 = true := by decide +kernel
theorem at18766p2 : part 18766 2 = true := by decide +kernel
theorem at18766p3 : part 18766 3 = true := by decide +kernel
theorem tested18766 : Done 18766 18767 := one (join at18766p0 at18766p1 at18766p2 at18766p3)
theorem at18767 : job kept 18767 = true := by decide +kernel
theorem tested18767 : Done 18767 18768 := one at18767
theorem at18768 : job kept 18768 = true := by decide +kernel
theorem tested18768 : Done 18768 18769 := one at18768
theorem at18769p0 : part 18769 0 = true := by decide +kernel
theorem at18769p1 : part 18769 1 = true := by decide +kernel
theorem at18769p2 : part 18769 2 = true := by decide +kernel
theorem at18769p3 : part 18769 3 = true := by decide +kernel
theorem tested18769 : Done 18769 18770 := one (join at18769p0 at18769p1 at18769p2 at18769p3)
theorem at18770 : job kept 18770 = true := by decide +kernel
theorem tested18770 : Done 18770 18771 := one at18770
theorem at18771 : job kept 18771 = true := by decide +kernel
theorem tested18771 : Done 18771 18772 := one at18771
theorem at18772p0 : part 18772 0 = true := by decide +kernel
theorem at18772p1 : part 18772 1 = true := by decide +kernel
theorem at18772p2 : part 18772 2 = true := by decide +kernel
theorem at18772p3 : part 18772 3 = true := by decide +kernel
theorem tested18772 : Done 18772 18773 := one (join at18772p0 at18772p1 at18772p2 at18772p3)
theorem at18773 : job kept 18773 = true := by decide +kernel
theorem tested18773 : Done 18773 18774 := one at18773
theorem at18774 : job kept 18774 = true := by decide +kernel
theorem tested18774 : Done 18774 18775 := one at18774
theorem at18775 : job kept 18775 = true := by decide +kernel
theorem tested18775 : Done 18775 18776 := one at18775
theorem at18776 : job kept 18776 = true := by decide +kernel
theorem tested18776 : Done 18776 18777 := one at18776
theorem at18777 : job kept 18777 = true := by decide +kernel
theorem tested18777 : Done 18777 18778 := one at18777
theorem at18778 : job kept 18778 = true := by decide +kernel
theorem tested18778 : Done 18778 18779 := one at18778
theorem at18779 : job kept 18779 = true := by decide +kernel
theorem tested18779 : Done 18779 18780 := one at18779
theorem at18780p0 : part 18780 0 = true := by decide +kernel
theorem at18780p1 : part 18780 1 = true := by decide +kernel
theorem at18780p2 : part 18780 2 = true := by decide +kernel
theorem at18780p3 : part 18780 3 = true := by decide +kernel
theorem tested18780 : Done 18780 18781 := one (join at18780p0 at18780p1 at18780p2 at18780p3)
theorem at18781 : job kept 18781 = true := by decide +kernel
theorem tested18781 : Done 18781 18782 := one at18781
theorem at18782 : batch kept 18782 2 = true := by decide +kernel
theorem tested18782 : Done 18782 18784 := lane at18782
theorem at18784p0 : part 18784 0 = true := by decide +kernel
theorem at18784p1 : part 18784 1 = true := by decide +kernel
theorem at18784p2 : part 18784 2 = true := by decide +kernel
theorem at18784p3 : part 18784 3 = true := by decide +kernel
theorem tested18784 : Done 18784 18785 := one (join at18784p0 at18784p1 at18784p2 at18784p3)
theorem at18785 : job kept 18785 = true := by decide +kernel
theorem tested18785 : Done 18785 18786 := one at18785
theorem at18786 : job kept 18786 = true := by decide +kernel
theorem tested18786 : Done 18786 18787 := one at18786
theorem at18787 : job kept 18787 = true := by decide +kernel
theorem tested18787 : Done 18787 18788 := one at18787
theorem at18788 : job kept 18788 = true := by decide +kernel
theorem tested18788 : Done 18788 18789 := one at18788
theorem at18789 : job kept 18789 = true := by decide +kernel
theorem tested18789 : Done 18789 18790 := one at18789
theorem at18790p0 : part 18790 0 = true := by decide +kernel
theorem at18790p1 : part 18790 1 = true := by decide +kernel
theorem at18790p2 : part 18790 2 = true := by decide +kernel
theorem at18790p3 : part 18790 3 = true := by decide +kernel
theorem tested18790 : Done 18790 18791 := one (join at18790p0 at18790p1 at18790p2 at18790p3)
theorem at18791 : job kept 18791 = true := by decide +kernel
theorem tested18791 : Done 18791 18792 := one at18791
theorem at18792 : job kept 18792 = true := by decide +kernel
theorem tested18792 : Done 18792 18793 := one at18792
theorem at18793p0 : part 18793 0 = true := by decide +kernel
theorem at18793p1 : part 18793 1 = true := by decide +kernel
theorem at18793p2 : part 18793 2 = true := by decide +kernel
theorem at18793p3 : part 18793 3 = true := by decide +kernel
theorem tested18793 : Done 18793 18794 := one (join at18793p0 at18793p1 at18793p2 at18793p3)
theorem at18794 : job kept 18794 = true := by decide +kernel
theorem tested18794 : Done 18794 18795 := one at18794
theorem at18795 : job kept 18795 = true := by decide +kernel
theorem tested18795 : Done 18795 18796 := one at18795
theorem at18796p0 : part 18796 0 = true := by decide +kernel
theorem at18796p1 : part 18796 1 = true := by decide +kernel
theorem at18796p2 : part 18796 2 = true := by decide +kernel
theorem at18796p3 : part 18796 3 = true := by decide +kernel
theorem tested18796 : Done 18796 18797 := one (join at18796p0 at18796p1 at18796p2 at18796p3)
theorem at18797 : batch kept 18797 2 = true := by decide +kernel
theorem tested18797 : Done 18797 18799 := lane at18797
theorem at18799 : job kept 18799 = true := by decide +kernel
theorem tested18799 : Done 18799 18800 := one at18799
theorem at18800 : job kept 18800 = true := by decide +kernel
theorem tested18800 : Done 18800 18801 := one at18800
theorem at18801p0 : part 18801 0 = true := by decide +kernel
theorem at18801p1 : part 18801 1 = true := by decide +kernel
theorem at18801p2 : part 18801 2 = true := by decide +kernel
theorem at18801p3 : part 18801 3 = true := by decide +kernel
theorem tested18801 : Done 18801 18802 := one (join at18801p0 at18801p1 at18801p2 at18801p3)
theorem at18802 : job kept 18802 = true := by decide +kernel
theorem tested18802 : Done 18802 18803 := one at18802
theorem at18803 : job kept 18803 = true := by decide +kernel
theorem tested18803 : Done 18803 18804 := one at18803
theorem at18804p0 : part 18804 0 = true := by decide +kernel
theorem at18804p1 : part 18804 1 = true := by decide +kernel
theorem at18804p2 : part 18804 2 = true := by decide +kernel
theorem at18804p3 : part 18804 3 = true := by decide +kernel
theorem tested18804 : Done 18804 18805 := one (join at18804p0 at18804p1 at18804p2 at18804p3)
theorem at18805 : job kept 18805 = true := by decide +kernel
theorem tested18805 : Done 18805 18806 := one at18805
theorem at18806 : batch kept 18806 2 = true := by decide +kernel
theorem tested18806 : Done 18806 18808 := lane at18806
theorem at18808p0 : part 18808 0 = true := by decide +kernel
theorem at18808p1 : part 18808 1 = true := by decide +kernel
theorem at18808p2 : part 18808 2 = true := by decide +kernel
theorem at18808p3 : part 18808 3 = true := by decide +kernel
theorem tested18808 : Done 18808 18809 := one (join at18808p0 at18808p1 at18808p2 at18808p3)
theorem at18809 : job kept 18809 = true := by decide +kernel
theorem tested18809 : Done 18809 18810 := one at18809
theorem at18810 : job kept 18810 = true := by decide +kernel
theorem tested18810 : Done 18810 18811 := one at18810
theorem at18811 : job kept 18811 = true := by decide +kernel
theorem tested18811 : Done 18811 18812 := one at18811
theorem at18812 : batch kept 18812 2 = true := by decide +kernel
theorem tested18812 : Done 18812 18814 := lane at18812
theorem at18814p0 : part 18814 0 = true := by decide +kernel
theorem at18814p1 : part 18814 1 = true := by decide +kernel
theorem at18814p2 : part 18814 2 = true := by decide +kernel
theorem at18814p3 : part 18814 3 = true := by decide +kernel
theorem tested18814 : Done 18814 18815 := one (join at18814p0 at18814p1 at18814p2 at18814p3)
theorem at18815 : job kept 18815 = true := by decide +kernel
theorem tested18815 : Done 18815 18816 := one at18815
theorem at18816p0 : part 18816 0 = true := by decide +kernel
theorem at18816p1 : part 18816 1 = true := by decide +kernel
theorem at18816p2 : part 18816 2 = true := by decide +kernel
theorem at18816p3 : part 18816 3 = true := by decide +kernel
theorem tested18816 : Done 18816 18817 := one (join at18816p0 at18816p1 at18816p2 at18816p3)
theorem at18817p0 : part 18817 0 = true := by decide +kernel
theorem at18817p1 : part 18817 1 = true := by decide +kernel
theorem at18817p2 : part 18817 2 = true := by decide +kernel
theorem at18817p3 : part 18817 3 = true := by decide +kernel
theorem tested18817 : Done 18817 18818 := one (join at18817p0 at18817p1 at18817p2 at18817p3)
theorem at18818 : batch kept 18818 2 = true := by decide +kernel
theorem tested18818 : Done 18818 18820 := lane at18818

theorem page18650 : Done 18650 18820 :=
  (pair (pair (pair (pair (pair (pair (pair tested18650 tested18651) (pair tested18652 tested18653)) (pair (pair tested18654 tested18655) (pair tested18656 (pair tested18657 tested18658)))) (pair (pair (pair tested18659 tested18660) (pair tested18661 (pair tested18662 tested18664))) (pair (pair tested18665 tested18666) (pair tested18667 (pair tested18668 tested18669))))) (pair (pair (pair (pair tested18670 tested18671) (pair tested18672 (pair tested18673 tested18674))) (pair (pair tested18675 tested18676) (pair tested18677 (pair tested18678 tested18679)))) (pair (pair (pair tested18680 tested18681) (pair tested18682 (pair tested18683 tested18684))) (pair (pair tested18685 tested18686) (pair tested18688 (pair tested18689 tested18690)))))) (pair (pair (pair (pair (pair tested18691 tested18692) (pair tested18694 (pair tested18695 tested18696))) (pair (pair tested18697 tested18698) (pair tested18699 (pair tested18700 tested18701)))) (pair (pair (pair tested18703 tested18704) (pair tested18705 (pair tested18706 tested18707))) (pair (pair tested18708 tested18709) (pair tested18710 (pair tested18711 tested18712))))) (pair (pair (pair (pair tested18713 tested18714) (pair tested18715 (pair tested18716 tested18717))) (pair (pair tested18718 tested18719) (pair tested18720 (pair tested18721 tested18722)))) (pair (pair (pair tested18724 tested18725) (pair tested18726 (pair tested18727 tested18728))) (pair (pair tested18729 tested18730) (pair tested18731 (pair tested18732 tested18733))))))) (pair (pair (pair (pair (pair (pair tested18734 tested18735) (pair tested18736 tested18737)) (pair (pair tested18738 tested18739) (pair tested18740 (pair tested18741 tested18742)))) (pair (pair (pair tested18743 tested18744) (pair tested18745 (pair tested18746 tested18748))) (pair (pair tested18749 tested18750) (pair tested18751 (pair tested18752 tested18753))))) (pair (pair (pair (pair tested18754 tested18755) (pair tested18756 (pair tested18757 tested18759))) (pair (pair tested18760 tested18761) (pair tested18762 (pair tested18763 tested18764)))) (pair (pair (pair tested18765 tested18766) (pair tested18767 (pair tested18768 tested18769))) (pair (pair tested18770 tested18771) (pair tested18772 (pair tested18773 tested18774)))))) (pair (pair (pair (pair (pair tested18775 tested18776) (pair tested18777 (pair tested18778 tested18779))) (pair (pair tested18780 tested18781) (pair tested18782 (pair tested18784 tested18785)))) (pair (pair (pair tested18786 tested18787) (pair tested18788 (pair tested18789 tested18790))) (pair (pair tested18791 tested18792) (pair tested18793 (pair tested18794 tested18795))))) (pair (pair (pair (pair tested18796 tested18797) (pair tested18799 (pair tested18800 tested18801))) (pair (pair tested18802 tested18803) (pair tested18804 (pair tested18805 tested18806)))) (pair (pair (pair tested18808 tested18809) (pair tested18810 (pair tested18811 tested18812))) (pair (pair tested18814 tested18815) (pair tested18816 (pair tested18817 tested18818))))))))

end A366724.Junco
#print axioms A366724.Junco.page18650
