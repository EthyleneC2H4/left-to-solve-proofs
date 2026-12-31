import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at28651 : job kept 28651 = true := by decide +kernel
theorem tested28651 : Done 28651 28652 := one at28651
theorem at28652 : job kept 28652 = true := by decide +kernel
theorem tested28652 : Done 28652 28653 := one at28652
theorem at28653 : job kept 28653 = true := by decide +kernel
theorem tested28653 : Done 28653 28654 := one at28653
theorem at28654p0 : part 28654 0 = true := by decide +kernel
theorem at28654p1 : part 28654 1 = true := by decide +kernel
theorem at28654p2 : part 28654 2 = true := by decide +kernel
theorem at28654p3 : part 28654 3 = true := by decide +kernel
theorem tested28654 : Done 28654 28655 := one (join at28654p0 at28654p1 at28654p2 at28654p3)
theorem at28655 : job kept 28655 = true := by decide +kernel
theorem tested28655 : Done 28655 28656 := one at28655
theorem at28656 : job kept 28656 = true := by decide +kernel
theorem tested28656 : Done 28656 28657 := one at28656
theorem at28657p0 : part 28657 0 = true := by decide +kernel
theorem at28657p1 : part 28657 1 = true := by decide +kernel
theorem at28657p2 : part 28657 2 = true := by decide +kernel
theorem at28657p3 : part 28657 3 = true := by decide +kernel
theorem tested28657 : Done 28657 28658 := one (join at28657p0 at28657p1 at28657p2 at28657p3)
theorem at28658 : job kept 28658 = true := by decide +kernel
theorem tested28658 : Done 28658 28659 := one at28658
theorem at28659 : job kept 28659 = true := by decide +kernel
theorem tested28659 : Done 28659 28660 := one at28659
theorem at28660p0 : part 28660 0 = true := by decide +kernel
theorem at28660p1 : part 28660 1 = true := by decide +kernel
theorem at28660p2 : part 28660 2 = true := by decide +kernel
theorem at28660p3 : part 28660 3 = true := by decide +kernel
theorem tested28660 : Done 28660 28661 := one (join at28660p0 at28660p1 at28660p2 at28660p3)
theorem at28661 : batch kept 28661 2 = true := by decide +kernel
theorem tested28661 : Done 28661 28663 := lane at28661
theorem at28663 : job kept 28663 = true := by decide +kernel
theorem tested28663 : Done 28663 28664 := one at28663
theorem at28664 : job kept 28664 = true := by decide +kernel
theorem tested28664 : Done 28664 28665 := one at28664
theorem at28665 : job kept 28665 = true := by decide +kernel
theorem tested28665 : Done 28665 28666 := one at28665
theorem at28666p0 : part 28666 0 = true := by decide +kernel
theorem at28666p1 : part 28666 1 = true := by decide +kernel
theorem at28666p2 : part 28666 2 = true := by decide +kernel
theorem at28666p3 : part 28666 3 = true := by decide +kernel
theorem tested28666 : Done 28666 28667 := one (join at28666p0 at28666p1 at28666p2 at28666p3)
theorem at28667 : job kept 28667 = true := by decide +kernel
theorem tested28667 : Done 28667 28668 := one at28667
theorem at28668 : job kept 28668 = true := by decide +kernel
theorem tested28668 : Done 28668 28669 := one at28668
theorem at28669 : job kept 28669 = true := by decide +kernel
theorem tested28669 : Done 28669 28670 := one at28669
theorem at28670 : job kept 28670 = true := by decide +kernel
theorem tested28670 : Done 28670 28671 := one at28670
theorem at28671 : job kept 28671 = true := by decide +kernel
theorem tested28671 : Done 28671 28672 := one at28671
theorem at28672 : job kept 28672 = true := by decide +kernel
theorem tested28672 : Done 28672 28673 := one at28672
theorem at28673 : job kept 28673 = true := by decide +kernel
theorem tested28673 : Done 28673 28674 := one at28673
theorem at28674 : job kept 28674 = true := by decide +kernel
theorem tested28674 : Done 28674 28675 := one at28674
theorem at28675 : job kept 28675 = true := by decide +kernel
theorem tested28675 : Done 28675 28676 := one at28675
theorem at28676 : batch kept 28676 2 = true := by decide +kernel
theorem tested28676 : Done 28676 28678 := lane at28676
theorem at28678 : job kept 28678 = true := by decide +kernel
theorem tested28678 : Done 28678 28679 := one at28678
theorem at28679 : job kept 28679 = true := by decide +kernel
theorem tested28679 : Done 28679 28680 := one at28679
theorem at28680p0 : part 28680 0 = true := by decide +kernel
theorem at28680p1 : part 28680 1 = true := by decide +kernel
theorem at28680p2 : part 28680 2 = true := by decide +kernel
theorem at28680p3 : part 28680 3 = true := by decide +kernel
theorem tested28680 : Done 28680 28681 := one (join at28680p0 at28680p1 at28680p2 at28680p3)
theorem at28681p0 : part 28681 0 = true := by decide +kernel
theorem at28681p1 : part 28681 1 = true := by decide +kernel
theorem at28681p2 : part 28681 2 = true := by decide +kernel
theorem at28681p3 : part 28681 3 = true := by decide +kernel
theorem tested28681 : Done 28681 28682 := one (join at28681p0 at28681p1 at28681p2 at28681p3)
theorem at28682 : batch kept 28682 2 = true := by decide +kernel
theorem tested28682 : Done 28682 28684 := lane at28682
theorem at28684p0 : part 28684 0 = true := by decide +kernel
theorem at28684p1 : part 28684 1 = true := by decide +kernel
theorem at28684p2 : part 28684 2 = true := by decide +kernel
theorem at28684p3 : part 28684 3 = true := by decide +kernel
theorem tested28684 : Done 28684 28685 := one (join at28684p0 at28684p1 at28684p2 at28684p3)
theorem at28685 : job kept 28685 = true := by decide +kernel
theorem tested28685 : Done 28685 28686 := one at28685
theorem at28686 : job kept 28686 = true := by decide +kernel
theorem tested28686 : Done 28686 28687 := one at28686
theorem at28687 : job kept 28687 = true := by decide +kernel
theorem tested28687 : Done 28687 28688 := one at28687
theorem at28688 : job kept 28688 = true := by decide +kernel
theorem tested28688 : Done 28688 28689 := one at28688
theorem at28689p0 : part 28689 0 = true := by decide +kernel
theorem at28689p1 : part 28689 1 = true := by decide +kernel
theorem at28689p2 : part 28689 2 = true := by decide +kernel
theorem at28689p3 : part 28689 3 = true := by decide +kernel
theorem tested28689 : Done 28689 28690 := one (join at28689p0 at28689p1 at28689p2 at28689p3)
theorem at28690 : job kept 28690 = true := by decide +kernel
theorem tested28690 : Done 28690 28691 := one at28690
theorem at28691 : job kept 28691 = true := by decide +kernel
theorem tested28691 : Done 28691 28692 := one at28691
theorem at28692 : job kept 28692 = true := by decide +kernel
theorem tested28692 : Done 28692 28693 := one at28692
theorem at28693 : job kept 28693 = true := by decide +kernel
theorem tested28693 : Done 28693 28694 := one at28693
theorem at28694 : job kept 28694 = true := by decide +kernel
theorem tested28694 : Done 28694 28695 := one at28694
theorem at28695 : job kept 28695 = true := by decide +kernel
theorem tested28695 : Done 28695 28696 := one at28695
theorem at28696p0 : part 28696 0 = true := by decide +kernel
theorem at28696p1 : part 28696 1 = true := by decide +kernel
theorem at28696p2 : part 28696 2 = true := by decide +kernel
theorem at28696p3 : part 28696 3 = true := by decide +kernel
theorem tested28696 : Done 28696 28697 := one (join at28696p0 at28696p1 at28696p2 at28696p3)
theorem at28697 : job kept 28697 = true := by decide +kernel
theorem tested28697 : Done 28697 28698 := one at28697
theorem at28698 : job kept 28698 = true := by decide +kernel
theorem tested28698 : Done 28698 28699 := one at28698
theorem at28699 : job kept 28699 = true := by decide +kernel
theorem tested28699 : Done 28699 28700 := one at28699
theorem at28700 : job kept 28700 = true := by decide +kernel
theorem tested28700 : Done 28700 28701 := one at28700
theorem at28701 : job kept 28701 = true := by decide +kernel
theorem tested28701 : Done 28701 28702 := one at28701
theorem at28702 : job kept 28702 = true := by decide +kernel
theorem tested28702 : Done 28702 28703 := one at28702
theorem at28703 : job kept 28703 = true := by decide +kernel
theorem tested28703 : Done 28703 28704 := one at28703
theorem at28704 : job kept 28704 = true := by decide +kernel
theorem tested28704 : Done 28704 28705 := one at28704
theorem at28705p0 : part 28705 0 = true := by decide +kernel
theorem at28705p1 : part 28705 1 = true := by decide +kernel
theorem at28705p2 : part 28705 2 = true := by decide +kernel
theorem at28705p3 : part 28705 3 = true := by decide +kernel
theorem tested28705 : Done 28705 28706 := one (join at28705p0 at28705p1 at28705p2 at28705p3)
theorem at28706 : job kept 28706 = true := by decide +kernel
theorem tested28706 : Done 28706 28707 := one at28706
theorem at28707 : job kept 28707 = true := by decide +kernel
theorem tested28707 : Done 28707 28708 := one at28707
theorem at28708p0 : part 28708 0 = true := by decide +kernel
theorem at28708p1 : part 28708 1 = true := by decide +kernel
theorem at28708p2 : part 28708 2 = true := by decide +kernel
theorem at28708p3 : part 28708 3 = true := by decide +kernel
theorem tested28708 : Done 28708 28709 := one (join at28708p0 at28708p1 at28708p2 at28708p3)
theorem at28709 : job kept 28709 = true := by decide +kernel
theorem tested28709 : Done 28709 28710 := one at28709
theorem at28710 : job kept 28710 = true := by decide +kernel
theorem tested28710 : Done 28710 28711 := one at28710
theorem at28711 : job kept 28711 = true := by decide +kernel
theorem tested28711 : Done 28711 28712 := one at28711
theorem at28712 : job kept 28712 = true := by decide +kernel
theorem tested28712 : Done 28712 28713 := one at28712
theorem at28713 : job kept 28713 = true := by decide +kernel
theorem tested28713 : Done 28713 28714 := one at28713
theorem at28714p0 : part 28714 0 = true := by decide +kernel
theorem at28714p1 : part 28714 1 = true := by decide +kernel
theorem at28714p2 : part 28714 2 = true := by decide +kernel
theorem at28714p3 : part 28714 3 = true := by decide +kernel
theorem tested28714 : Done 28714 28715 := one (join at28714p0 at28714p1 at28714p2 at28714p3)
theorem at28715 : job kept 28715 = true := by decide +kernel
theorem tested28715 : Done 28715 28716 := one at28715
theorem at28716p0 : part 28716 0 = true := by decide +kernel
theorem at28716p1 : part 28716 1 = true := by decide +kernel
theorem at28716p2 : part 28716 2 = true := by decide +kernel
theorem at28716p3 : part 28716 3 = true := by decide +kernel
theorem tested28716 : Done 28716 28717 := one (join at28716p0 at28716p1 at28716p2 at28716p3)
theorem at28717 : batch kept 28717 2 = true := by decide +kernel
theorem tested28717 : Done 28717 28719 := lane at28717
theorem at28719 : job kept 28719 = true := by decide +kernel
theorem tested28719 : Done 28719 28720 := one at28719
theorem at28720p0 : part 28720 0 = true := by decide +kernel
theorem at28720p1 : part 28720 1 = true := by decide +kernel
theorem at28720p2 : part 28720 2 = true := by decide +kernel
theorem at28720p3 : part 28720 3 = true := by decide +kernel
theorem tested28720 : Done 28720 28721 := one (join at28720p0 at28720p1 at28720p2 at28720p3)
theorem at28721 : job kept 28721 = true := by decide +kernel
theorem tested28721 : Done 28721 28722 := one at28721
theorem at28722 : job kept 28722 = true := by decide +kernel
theorem tested28722 : Done 28722 28723 := one at28722
theorem at28723 : job kept 28723 = true := by decide +kernel
theorem tested28723 : Done 28723 28724 := one at28723
theorem at28724 : job kept 28724 = true := by decide +kernel
theorem tested28724 : Done 28724 28725 := one at28724
theorem at28725 : job kept 28725 = true := by decide +kernel
theorem tested28725 : Done 28725 28726 := one at28725
theorem at28726p0 : part 28726 0 = true := by decide +kernel
theorem at28726p1 : part 28726 1 = true := by decide +kernel
theorem at28726p2 : part 28726 2 = true := by decide +kernel
theorem at28726p3 : part 28726 3 = true := by decide +kernel
theorem tested28726 : Done 28726 28727 := one (join at28726p0 at28726p1 at28726p2 at28726p3)
theorem at28727 : job kept 28727 = true := by decide +kernel
theorem tested28727 : Done 28727 28728 := one at28727
theorem at28728 : job kept 28728 = true := by decide +kernel
theorem tested28728 : Done 28728 28729 := one at28728
theorem at28729p0 : part 28729 0 = true := by decide +kernel
theorem at28729p1 : part 28729 1 = true := by decide +kernel
theorem at28729p2 : part 28729 2 = true := by decide +kernel
theorem at28729p3 : part 28729 3 = true := by decide +kernel
theorem tested28729 : Done 28729 28730 := one (join at28729p0 at28729p1 at28729p2 at28729p3)
theorem at28730 : job kept 28730 = true := by decide +kernel
theorem tested28730 : Done 28730 28731 := one at28730
theorem at28731 : job kept 28731 = true := by decide +kernel
theorem tested28731 : Done 28731 28732 := one at28731
theorem at28732 : job kept 28732 = true := by decide +kernel
theorem tested28732 : Done 28732 28733 := one at28732
theorem at28733 : job kept 28733 = true := by decide +kernel
theorem tested28733 : Done 28733 28734 := one at28733
theorem at28734p0 : part 28734 0 = true := by decide +kernel
theorem at28734p1 : part 28734 1 = true := by decide +kernel
theorem at28734p2 : part 28734 2 = true := by decide +kernel
theorem at28734p3 : part 28734 3 = true := by decide +kernel
theorem tested28734 : Done 28734 28735 := one (join at28734p0 at28734p1 at28734p2 at28734p3)
theorem at28735 : job kept 28735 = true := by decide +kernel
theorem tested28735 : Done 28735 28736 := one at28735
theorem at28736 : job kept 28736 = true := by decide +kernel
theorem tested28736 : Done 28736 28737 := one at28736
theorem at28737 : job kept 28737 = true := by decide +kernel
theorem tested28737 : Done 28737 28738 := one at28737
theorem at28738 : job kept 28738 = true := by decide +kernel
theorem tested28738 : Done 28738 28739 := one at28738
theorem at28739 : job kept 28739 = true := by decide +kernel
theorem tested28739 : Done 28739 28740 := one at28739
theorem at28740 : job kept 28740 = true := by decide +kernel
theorem tested28740 : Done 28740 28741 := one at28740
theorem at28741 : job kept 28741 = true := by decide +kernel
theorem tested28741 : Done 28741 28742 := one at28741
theorem at28742 : batch kept 28742 2 = true := by decide +kernel
theorem tested28742 : Done 28742 28744 := lane at28742
theorem at28744p0 : part 28744 0 = true := by decide +kernel
theorem at28744p1 : part 28744 1 = true := by decide +kernel
theorem at28744p2 : part 28744 2 = true := by decide +kernel
theorem at28744p3 : part 28744 3 = true := by decide +kernel
theorem tested28744 : Done 28744 28745 := one (join at28744p0 at28744p1 at28744p2 at28744p3)
theorem at28745 : job kept 28745 = true := by decide +kernel
theorem tested28745 : Done 28745 28746 := one at28745
theorem at28746 : job kept 28746 = true := by decide +kernel
theorem tested28746 : Done 28746 28747 := one at28746
theorem at28747 : job kept 28747 = true := by decide +kernel
theorem tested28747 : Done 28747 28748 := one at28747
theorem at28748 : job kept 28748 = true := by decide +kernel
theorem tested28748 : Done 28748 28749 := one at28748
theorem at28749 : job kept 28749 = true := by decide +kernel
theorem tested28749 : Done 28749 28750 := one at28749
theorem at28750p0 : part 28750 0 = true := by decide +kernel
theorem at28750p1 : part 28750 1 = true := by decide +kernel
theorem at28750p2 : part 28750 2 = true := by decide +kernel
theorem at28750p3 : part 28750 3 = true := by decide +kernel
theorem tested28750 : Done 28750 28751 := one (join at28750p0 at28750p1 at28750p2 at28750p3)
theorem at28751 : job kept 28751 = true := by decide +kernel
theorem tested28751 : Done 28751 28752 := one at28751
theorem at28752 : job kept 28752 = true := by decide +kernel
theorem tested28752 : Done 28752 28753 := one at28752
theorem at28753p0 : part 28753 0 = true := by decide +kernel
theorem at28753p1 : part 28753 1 = true := by decide +kernel
theorem at28753p2 : part 28753 2 = true := by decide +kernel
theorem at28753p3 : part 28753 3 = true := by decide +kernel
theorem tested28753 : Done 28753 28754 := one (join at28753p0 at28753p1 at28753p2 at28753p3)
theorem at28754 : job kept 28754 = true := by decide +kernel
theorem tested28754 : Done 28754 28755 := one at28754
theorem at28755 : job kept 28755 = true := by decide +kernel
theorem tested28755 : Done 28755 28756 := one at28755
theorem at28756p0 : part 28756 0 = true := by decide +kernel
theorem at28756p1 : part 28756 1 = true := by decide +kernel
theorem at28756p2 : part 28756 2 = true := by decide +kernel
theorem at28756p3 : part 28756 3 = true := by decide +kernel
theorem tested28756 : Done 28756 28757 := one (join at28756p0 at28756p1 at28756p2 at28756p3)
theorem at28757 : job kept 28757 = true := by decide +kernel
theorem tested28757 : Done 28757 28758 := one at28757
theorem at28758 : job kept 28758 = true := by decide +kernel
theorem tested28758 : Done 28758 28759 := one at28758
theorem at28759 : job kept 28759 = true := by decide +kernel
theorem tested28759 : Done 28759 28760 := one at28759
theorem at28760 : job kept 28760 = true := by decide +kernel
theorem tested28760 : Done 28760 28761 := one at28760
theorem at28761p0 : part 28761 0 = true := by decide +kernel
theorem at28761p1 : part 28761 1 = true := by decide +kernel
theorem at28761p2 : part 28761 2 = true := by decide +kernel
theorem at28761p3 : part 28761 3 = true := by decide +kernel
theorem tested28761 : Done 28761 28762 := one (join at28761p0 at28761p1 at28761p2 at28761p3)
theorem at28762 : job kept 28762 = true := by decide +kernel
theorem tested28762 : Done 28762 28763 := one at28762
theorem at28763 : job kept 28763 = true := by decide +kernel
theorem tested28763 : Done 28763 28764 := one at28763
theorem at28764p0 : part 28764 0 = true := by decide +kernel
theorem at28764p1 : part 28764 1 = true := by decide +kernel
theorem at28764p2 : part 28764 2 = true := by decide +kernel
theorem at28764p3 : part 28764 3 = true := by decide +kernel
theorem tested28764 : Done 28764 28765 := one (join at28764p0 at28764p1 at28764p2 at28764p3)
theorem at28765 : job kept 28765 = true := by decide +kernel
theorem tested28765 : Done 28765 28766 := one at28765
theorem at28766 : batch kept 28766 2 = true := by decide +kernel
theorem tested28766 : Done 28766 28768 := lane at28766
theorem at28768 : job kept 28768 = true := by decide +kernel
theorem tested28768 : Done 28768 28769 := one at28768
theorem at28769 : job kept 28769 = true := by decide +kernel
theorem tested28769 : Done 28769 28770 := one at28769
theorem at28770 : job kept 28770 = true := by decide +kernel
theorem tested28770 : Done 28770 28771 := one at28770
theorem at28771 : job kept 28771 = true := by decide +kernel
theorem tested28771 : Done 28771 28772 := one at28771
theorem at28772 : batch kept 28772 2 = true := by decide +kernel
theorem tested28772 : Done 28772 28774 := lane at28772
theorem at28774p0 : part 28774 0 = true := by decide +kernel
theorem at28774p1 : part 28774 1 = true := by decide +kernel
theorem at28774p2 : part 28774 2 = true := by decide +kernel
theorem at28774p3 : part 28774 3 = true := by decide +kernel
theorem tested28774 : Done 28774 28775 := one (join at28774p0 at28774p1 at28774p2 at28774p3)
theorem at28775 : job kept 28775 = true := by decide +kernel
theorem tested28775 : Done 28775 28776 := one at28775
theorem at28776p0 : part 28776 0 = true := by decide +kernel
theorem at28776p1 : part 28776 1 = true := by decide +kernel
theorem at28776p2 : part 28776 2 = true := by decide +kernel
theorem at28776p3 : part 28776 3 = true := by decide +kernel
theorem tested28776 : Done 28776 28777 := one (join at28776p0 at28776p1 at28776p2 at28776p3)
theorem at28777p0 : part 28777 0 = true := by decide +kernel
theorem at28777p1 : part 28777 1 = true := by decide +kernel
theorem at28777p2 : part 28777 2 = true := by decide +kernel
theorem at28777p3 : part 28777 3 = true := by decide +kernel
theorem tested28777 : Done 28777 28778 := one (join at28777p0 at28777p1 at28777p2 at28777p3)
theorem at28778 : job kept 28778 = true := by decide +kernel
theorem tested28778 : Done 28778 28779 := one at28778
theorem at28779 : job kept 28779 = true := by decide +kernel
theorem tested28779 : Done 28779 28780 := one at28779
theorem at28780p0 : part 28780 0 = true := by decide +kernel
theorem at28780p1 : part 28780 1 = true := by decide +kernel
theorem at28780p2 : part 28780 2 = true := by decide +kernel
theorem at28780p3 : part 28780 3 = true := by decide +kernel
theorem tested28780 : Done 28780 28781 := one (join at28780p0 at28780p1 at28780p2 at28780p3)
theorem at28781 : batch kept 28781 2 = true := by decide +kernel
theorem tested28781 : Done 28781 28783 := lane at28781
theorem at28783 : job kept 28783 = true := by decide +kernel
theorem tested28783 : Done 28783 28784 := one at28783
theorem at28784 : job kept 28784 = true := by decide +kernel
theorem tested28784 : Done 28784 28785 := one at28784
theorem at28785p0 : part 28785 0 = true := by decide +kernel
theorem at28785p1 : part 28785 1 = true := by decide +kernel
theorem at28785p2 : part 28785 2 = true := by decide +kernel
theorem at28785p3 : part 28785 3 = true := by decide +kernel
theorem tested28785 : Done 28785 28786 := one (join at28785p0 at28785p1 at28785p2 at28785p3)
theorem at28786p0 : part 28786 0 = true := by decide +kernel
theorem at28786p1 : part 28786 1 = true := by decide +kernel
theorem at28786p2 : part 28786 2 = true := by decide +kernel
theorem at28786p3 : part 28786 3 = true := by decide +kernel
theorem tested28786 : Done 28786 28787 := one (join at28786p0 at28786p1 at28786p2 at28786p3)
theorem at28787 : job kept 28787 = true := by decide +kernel
theorem tested28787 : Done 28787 28788 := one at28787
theorem at28788 : job kept 28788 = true := by decide +kernel
theorem tested28788 : Done 28788 28789 := one at28788
theorem at28789 : job kept 28789 = true := by decide +kernel
theorem tested28789 : Done 28789 28790 := one at28789
theorem at28790 : job kept 28790 = true := by decide +kernel
theorem tested28790 : Done 28790 28791 := one at28790
theorem at28791 : job kept 28791 = true := by decide +kernel
theorem tested28791 : Done 28791 28792 := one at28791
theorem at28792p0 : part 28792 0 = true := by decide +kernel
theorem at28792p1 : part 28792 1 = true := by decide +kernel
theorem at28792p2 : part 28792 2 = true := by decide +kernel
theorem at28792p3 : part 28792 3 = true := by decide +kernel
theorem tested28792 : Done 28792 28793 := one (join at28792p0 at28792p1 at28792p2 at28792p3)
theorem at28793 : job kept 28793 = true := by decide +kernel
theorem tested28793 : Done 28793 28794 := one at28793
theorem at28794 : job kept 28794 = true := by decide +kernel
theorem tested28794 : Done 28794 28795 := one at28794
theorem at28795 : job kept 28795 = true := by decide +kernel
theorem tested28795 : Done 28795 28796 := one at28795
theorem at28796 : job kept 28796 = true := by decide +kernel
theorem tested28796 : Done 28796 28797 := one at28796
theorem at28797 : job kept 28797 = true := by decide +kernel
theorem tested28797 : Done 28797 28798 := one at28797
theorem at28798 : job kept 28798 = true := by decide +kernel
theorem tested28798 : Done 28798 28799 := one at28798
theorem at28799 : job kept 28799 = true := by decide +kernel
theorem tested28799 : Done 28799 28800 := one at28799
theorem at28800p0 : part 28800 0 = true := by decide +kernel
theorem at28800p1 : part 28800 1 = true := by decide +kernel
theorem at28800p2 : part 28800 2 = true := by decide +kernel
theorem at28800p3 : part 28800 3 = true := by decide +kernel
theorem tested28800 : Done 28800 28801 := one (join at28800p0 at28800p1 at28800p2 at28800p3)
theorem at28801p0 : part 28801 0 = true := by decide +kernel
theorem at28801p1 : part 28801 1 = true := by decide +kernel
theorem at28801p2 : part 28801 2 = true := by decide +kernel
theorem at28801p3 : part 28801 3 = true := by decide +kernel
theorem tested28801 : Done 28801 28802 := one (join at28801p0 at28801p1 at28801p2 at28801p3)
theorem at28802 : batch kept 28802 2 = true := by decide +kernel
theorem tested28802 : Done 28802 28804 := lane at28802
theorem at28804p0 : part 28804 0 = true := by decide +kernel
theorem at28804p1 : part 28804 1 = true := by decide +kernel
theorem at28804p2 : part 28804 2 = true := by decide +kernel
theorem at28804p3 : part 28804 3 = true := by decide +kernel
theorem tested28804 : Done 28804 28805 := one (join at28804p0 at28804p1 at28804p2 at28804p3)
theorem at28805 : job kept 28805 = true := by decide +kernel
theorem tested28805 : Done 28805 28806 := one at28805
theorem at28806p0 : part 28806 0 = true := by decide +kernel
theorem at28806p1 : part 28806 1 = true := by decide +kernel
theorem at28806p2 : part 28806 2 = true := by decide +kernel
theorem at28806p3 : part 28806 3 = true := by decide +kernel
theorem tested28806 : Done 28806 28807 := one (join at28806p0 at28806p1 at28806p2 at28806p3)
theorem at28807 : job kept 28807 = true := by decide +kernel
theorem tested28807 : Done 28807 28808 := one at28807
theorem at28808 : job kept 28808 = true := by decide +kernel
theorem tested28808 : Done 28808 28809 := one at28808
theorem at28809p0 : part 28809 0 = true := by decide +kernel
theorem at28809p1 : part 28809 1 = true := by decide +kernel
theorem at28809p2 : part 28809 2 = true := by decide +kernel
theorem at28809p3 : part 28809 3 = true := by decide +kernel
theorem tested28809 : Done 28809 28810 := one (join at28809p0 at28809p1 at28809p2 at28809p3)
theorem at28810 : job kept 28810 = true := by decide +kernel
theorem tested28810 : Done 28810 28811 := one at28810
theorem at28811 : job kept 28811 = true := by decide +kernel
theorem tested28811 : Done 28811 28812 := one at28811
theorem at28812 : job kept 28812 = true := by decide +kernel
theorem tested28812 : Done 28812 28813 := one at28812
theorem at28813 : job kept 28813 = true := by decide +kernel
theorem tested28813 : Done 28813 28814 := one at28813
theorem at28814 : job kept 28814 = true := by decide +kernel
theorem tested28814 : Done 28814 28815 := one at28814
theorem at28815 : job kept 28815 = true := by decide +kernel
theorem tested28815 : Done 28815 28816 := one at28815
theorem at28816p0 : part 28816 0 = true := by decide +kernel
theorem at28816p1 : part 28816 1 = true := by decide +kernel
theorem at28816p2 : part 28816 2 = true := by decide +kernel
theorem at28816p3 : part 28816 3 = true := by decide +kernel
theorem tested28816 : Done 28816 28817 := one (join at28816p0 at28816p1 at28816p2 at28816p3)
theorem at28817 : job kept 28817 = true := by decide +kernel
theorem tested28817 : Done 28817 28818 := one at28817
theorem at28818 : job kept 28818 = true := by decide +kernel
theorem tested28818 : Done 28818 28819 := one at28818
theorem at28819 : job kept 28819 = true := by decide +kernel
theorem tested28819 : Done 28819 28820 := one at28819
theorem at28820 : job kept 28820 = true := by decide +kernel
theorem tested28820 : Done 28820 28821 := one at28820
theorem at28821 : job kept 28821 = true := by decide +kernel
theorem tested28821 : Done 28821 28822 := one at28821
theorem at28822 : job kept 28822 = true := by decide +kernel
theorem tested28822 : Done 28822 28823 := one at28822
theorem at28823 : job kept 28823 = true := by decide +kernel
theorem tested28823 : Done 28823 28824 := one at28823
theorem at28824p0 : part 28824 0 = true := by decide +kernel
theorem at28824p1 : part 28824 1 = true := by decide +kernel
theorem at28824p2 : part 28824 2 = true := by decide +kernel
theorem at28824p3 : part 28824 3 = true := by decide +kernel
theorem tested28824 : Done 28824 28825 := one (join at28824p0 at28824p1 at28824p2 at28824p3)
theorem at28825p0 : part 28825 0 = true := by decide +kernel
theorem at28825p1 : part 28825 1 = true := by decide +kernel
theorem at28825p2 : part 28825 2 = true := by decide +kernel
theorem at28825p3 : part 28825 3 = true := by decide +kernel
theorem tested28825 : Done 28825 28826 := one (join at28825p0 at28825p1 at28825p2 at28825p3)

theorem page28651 : Done 28651 28826 :=
  (pair (pair (pair (pair (pair (pair (pair tested28651 tested28652) (pair tested28653 (pair tested28654 tested28655))) (pair (pair tested28656 tested28657) (pair tested28658 (pair tested28659 tested28660)))) (pair (pair (pair tested28661 tested28663) (pair tested28664 (pair tested28665 tested28666))) (pair (pair tested28667 tested28668) (pair tested28669 (pair tested28670 tested28671))))) (pair (pair (pair (pair tested28672 tested28673) (pair tested28674 (pair tested28675 tested28676))) (pair (pair tested28678 tested28679) (pair tested28680 (pair tested28681 tested28682)))) (pair (pair (pair tested28684 tested28685) (pair tested28686 (pair tested28687 tested28688))) (pair (pair tested28689 (pair tested28690 tested28691)) (pair tested28692 (pair tested28693 tested28694)))))) (pair (pair (pair (pair (pair tested28695 tested28696) (pair tested28697 (pair tested28698 tested28699))) (pair (pair tested28700 tested28701) (pair tested28702 (pair tested28703 tested28704)))) (pair (pair (pair tested28705 tested28706) (pair tested28707 (pair tested28708 tested28709))) (pair (pair tested28710 (pair tested28711 tested28712)) (pair tested28713 (pair tested28714 tested28715))))) (pair (pair (pair (pair tested28716 tested28717) (pair tested28719 (pair tested28720 tested28721))) (pair (pair tested28722 tested28723) (pair tested28724 (pair tested28725 tested28726)))) (pair (pair (pair tested28727 tested28728) (pair tested28729 (pair tested28730 tested28731))) (pair (pair tested28732 (pair tested28733 tested28734)) (pair tested28735 (pair tested28736 tested28737))))))) (pair (pair (pair (pair (pair (pair tested28738 tested28739) (pair tested28740 (pair tested28741 tested28742))) (pair (pair tested28744 tested28745) (pair tested28746 (pair tested28747 tested28748)))) (pair (pair (pair tested28749 tested28750) (pair tested28751 (pair tested28752 tested28753))) (pair (pair tested28754 tested28755) (pair tested28756 (pair tested28757 tested28758))))) (pair (pair (pair (pair tested28759 tested28760) (pair tested28761 (pair tested28762 tested28763))) (pair (pair tested28764 tested28765) (pair tested28766 (pair tested28768 tested28769)))) (pair (pair (pair tested28770 tested28771) (pair tested28772 (pair tested28774 tested28775))) (pair (pair tested28776 (pair tested28777 tested28778)) (pair tested28779 (pair tested28780 tested28781)))))) (pair (pair (pair (pair (pair tested28783 tested28784) (pair tested28785 (pair tested28786 tested28787))) (pair (pair tested28788 tested28789) (pair tested28790 (pair tested28791 tested28792)))) (pair (pair (pair tested28793 tested28794) (pair tested28795 (pair tested28796 tested28797))) (pair (pair tested28798 (pair tested28799 tested28800)) (pair tested28801 (pair tested28802 tested28804))))) (pair (pair (pair (pair tested28805 tested28806) (pair tested28807 (pair tested28808 tested28809))) (pair (pair tested28810 tested28811) (pair tested28812 (pair tested28813 tested28814)))) (pair (pair (pair tested28815 tested28816) (pair tested28817 (pair tested28818 tested28819))) (pair (pair tested28820 (pair tested28821 tested28822)) (pair tested28823 (pair tested28824 tested28825))))))))

end A366724.Junco
#print axioms A366724.Junco.page28651
