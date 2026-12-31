import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at43625 : job kept 43625 = true := by decide +kernel
theorem tested43625 : Done 43625 43626 := one at43625
theorem at43626 : job kept 43626 = true := by decide +kernel
theorem tested43626 : Done 43626 43627 := one at43626
theorem at43627 : batch kept 43627 2 = true := by decide +kernel
theorem tested43627 : Done 43627 43629 := lane at43627
theorem at43629 : job kept 43629 = true := by decide +kernel
theorem tested43629 : Done 43629 43630 := one at43629
theorem at43630p0 : part 43630 0 = true := by decide +kernel
theorem at43630p1 : part 43630 1 = true := by decide +kernel
theorem at43630p2 : part 43630 2 = true := by decide +kernel
theorem at43630p3 : part 43630 3 = true := by decide +kernel
theorem tested43630 : Done 43630 43631 := one (join at43630p0 at43630p1 at43630p2 at43630p3)
theorem at43631 : job kept 43631 = true := by decide +kernel
theorem tested43631 : Done 43631 43632 := one at43631
theorem at43632 : job kept 43632 = true := by decide +kernel
theorem tested43632 : Done 43632 43633 := one at43632
theorem at43633p0 : part 43633 0 = true := by decide +kernel
theorem at43633p1 : part 43633 1 = true := by decide +kernel
theorem at43633p2 : part 43633 2 = true := by decide +kernel
theorem at43633p3 : part 43633 3 = true := by decide +kernel
theorem tested43633 : Done 43633 43634 := one (join at43633p0 at43633p1 at43633p2 at43633p3)
theorem at43634 : batch kept 43634 2 = true := by decide +kernel
theorem tested43634 : Done 43634 43636 := lane at43634
theorem at43636p0 : part 43636 0 = true := by decide +kernel
theorem at43636p1 : part 43636 1 = true := by decide +kernel
theorem at43636p2 : part 43636 2 = true := by decide +kernel
theorem at43636p3 : part 43636 3 = true := by decide +kernel
theorem tested43636 : Done 43636 43637 := one (join at43636p0 at43636p1 at43636p2 at43636p3)
theorem at43637 : batch kept 43637 2 = true := by decide +kernel
theorem tested43637 : Done 43637 43639 := lane at43637
theorem at43639 : job kept 43639 = true := by decide +kernel
theorem tested43639 : Done 43639 43640 := one at43639
theorem at43640 : job kept 43640 = true := by decide +kernel
theorem tested43640 : Done 43640 43641 := one at43640
theorem at43641p0 : part 43641 0 = true := by decide +kernel
theorem at43641p1 : part 43641 1 = true := by decide +kernel
theorem at43641p2 : part 43641 2 = true := by decide +kernel
theorem at43641p3 : part 43641 3 = true := by decide +kernel
theorem tested43641 : Done 43641 43642 := one (join at43641p0 at43641p1 at43641p2 at43641p3)
theorem at43642 : job kept 43642 = true := by decide +kernel
theorem tested43642 : Done 43642 43643 := one at43642
theorem at43643 : job kept 43643 = true := by decide +kernel
theorem tested43643 : Done 43643 43644 := one at43643
theorem at43644p0 : part 43644 0 = true := by decide +kernel
theorem at43644p1 : part 43644 1 = true := by decide +kernel
theorem at43644p2 : part 43644 2 = true := by decide +kernel
theorem at43644p3 : part 43644 3 = true := by decide +kernel
theorem tested43644 : Done 43644 43645 := one (join at43644p0 at43644p1 at43644p2 at43644p3)
theorem at43645 : job kept 43645 = true := by decide +kernel
theorem tested43645 : Done 43645 43646 := one at43645
theorem at43646 : job kept 43646 = true := by decide +kernel
theorem tested43646 : Done 43646 43647 := one at43646
theorem at43647 : job kept 43647 = true := by decide +kernel
theorem tested43647 : Done 43647 43648 := one at43647
theorem at43648 : job kept 43648 = true := by decide +kernel
theorem tested43648 : Done 43648 43649 := one at43648
theorem at43649 : job kept 43649 = true := by decide +kernel
theorem tested43649 : Done 43649 43650 := one at43649
theorem at43650 : job kept 43650 = true := by decide +kernel
theorem tested43650 : Done 43650 43651 := one at43650
theorem at43651 : job kept 43651 = true := by decide +kernel
theorem tested43651 : Done 43651 43652 := one at43651
theorem at43652 : batch kept 43652 2 = true := by decide +kernel
theorem tested43652 : Done 43652 43654 := lane at43652
theorem at43654p0 : part 43654 0 = true := by decide +kernel
theorem at43654p1 : part 43654 1 = true := by decide +kernel
theorem at43654p2 : part 43654 2 = true := by decide +kernel
theorem at43654p3 : part 43654 3 = true := by decide +kernel
theorem tested43654 : Done 43654 43655 := one (join at43654p0 at43654p1 at43654p2 at43654p3)
theorem at43655 : job kept 43655 = true := by decide +kernel
theorem tested43655 : Done 43655 43656 := one at43655
theorem at43656 : job kept 43656 = true := by decide +kernel
theorem tested43656 : Done 43656 43657 := one at43656
theorem at43657p0 : part 43657 0 = true := by decide +kernel
theorem at43657p1 : part 43657 1 = true := by decide +kernel
theorem at43657p2 : part 43657 2 = true := by decide +kernel
theorem at43657p3 : part 43657 3 = true := by decide +kernel
theorem tested43657 : Done 43657 43658 := one (join at43657p0 at43657p1 at43657p2 at43657p3)
theorem at43658 : batch kept 43658 2 = true := by decide +kernel
theorem tested43658 : Done 43658 43660 := lane at43658
theorem at43660p0 : part 43660 0 = true := by decide +kernel
theorem at43660p1 : part 43660 1 = true := by decide +kernel
theorem at43660p2 : part 43660 2 = true := by decide +kernel
theorem at43660p3 : part 43660 3 = true := by decide +kernel
theorem tested43660 : Done 43660 43661 := one (join at43660p0 at43660p1 at43660p2 at43660p3)
theorem at43661 : batch kept 43661 2 = true := by decide +kernel
theorem tested43661 : Done 43661 43663 := lane at43661
theorem at43663 : job kept 43663 = true := by decide +kernel
theorem tested43663 : Done 43663 43664 := one at43663
theorem at43664 : job kept 43664 = true := by decide +kernel
theorem tested43664 : Done 43664 43665 := one at43664
theorem at43665p0 : part 43665 0 = true := by decide +kernel
theorem at43665p1 : part 43665 1 = true := by decide +kernel
theorem at43665p2 : part 43665 2 = true := by decide +kernel
theorem at43665p3 : part 43665 3 = true := by decide +kernel
theorem tested43665 : Done 43665 43666 := one (join at43665p0 at43665p1 at43665p2 at43665p3)
theorem at43666 : job kept 43666 = true := by decide +kernel
theorem tested43666 : Done 43666 43667 := one at43666
theorem at43667 : job kept 43667 = true := by decide +kernel
theorem tested43667 : Done 43667 43668 := one at43667
theorem at43668 : job kept 43668 = true := by decide +kernel
theorem tested43668 : Done 43668 43669 := one at43668
theorem at43669 : job kept 43669 = true := by decide +kernel
theorem tested43669 : Done 43669 43670 := one at43669
theorem at43670 : batch kept 43670 2 = true := by decide +kernel
theorem tested43670 : Done 43670 43672 := lane at43670
theorem at43672p0 : part 43672 0 = true := by decide +kernel
theorem at43672p1 : part 43672 1 = true := by decide +kernel
theorem at43672p2 : part 43672 2 = true := by decide +kernel
theorem at43672p3 : part 43672 3 = true := by decide +kernel
theorem tested43672 : Done 43672 43673 := one (join at43672p0 at43672p1 at43672p2 at43672p3)
theorem at43673 : job kept 43673 = true := by decide +kernel
theorem tested43673 : Done 43673 43674 := one at43673
theorem at43674p0 : part 43674 0 = true := by decide +kernel
theorem at43674p1 : part 43674 1 = true := by decide +kernel
theorem at43674p2 : part 43674 2 = true := by decide +kernel
theorem at43674p3 : part 43674 3 = true := by decide +kernel
theorem tested43674 : Done 43674 43675 := one (join at43674p0 at43674p1 at43674p2 at43674p3)
theorem at43675 : job kept 43675 = true := by decide +kernel
theorem tested43675 : Done 43675 43676 := one at43675
theorem at43676 : batch kept 43676 2 = true := by decide +kernel
theorem tested43676 : Done 43676 43678 := lane at43676
theorem at43678 : job kept 43678 = true := by decide +kernel
theorem tested43678 : Done 43678 43679 := one at43678
theorem at43679 : job kept 43679 = true := by decide +kernel
theorem tested43679 : Done 43679 43680 := one at43679
theorem at43680 : job kept 43680 = true := by decide +kernel
theorem tested43680 : Done 43680 43681 := one at43680
theorem at43681p0 : part 43681 0 = true := by decide +kernel
theorem at43681p1 : part 43681 1 = true := by decide +kernel
theorem at43681p2 : part 43681 2 = true := by decide +kernel
theorem at43681p3 : part 43681 3 = true := by decide +kernel
theorem tested43681 : Done 43681 43682 := one (join at43681p0 at43681p1 at43681p2 at43681p3)
theorem at43682 : batch kept 43682 2 = true := by decide +kernel
theorem tested43682 : Done 43682 43684 := lane at43682
theorem at43684p0 : part 43684 0 = true := by decide +kernel
theorem at43684p1 : part 43684 1 = true := by decide +kernel
theorem at43684p2 : part 43684 2 = true := by decide +kernel
theorem at43684p3 : part 43684 3 = true := by decide +kernel
theorem tested43684 : Done 43684 43685 := one (join at43684p0 at43684p1 at43684p2 at43684p3)
theorem at43685 : job kept 43685 = true := by decide +kernel
theorem tested43685 : Done 43685 43686 := one at43685
theorem at43686 : job kept 43686 = true := by decide +kernel
theorem tested43686 : Done 43686 43687 := one at43686
theorem at43687 : batch kept 43687 2 = true := by decide +kernel
theorem tested43687 : Done 43687 43689 := lane at43687
theorem at43689p0 : part 43689 0 = true := by decide +kernel
theorem at43689p1 : part 43689 1 = true := by decide +kernel
theorem at43689p2 : part 43689 2 = true := by decide +kernel
theorem at43689p3 : part 43689 3 = true := by decide +kernel
theorem tested43689 : Done 43689 43690 := one (join at43689p0 at43689p1 at43689p2 at43689p3)
theorem at43690 : job kept 43690 = true := by decide +kernel
theorem tested43690 : Done 43690 43691 := one at43690
theorem at43691 : job kept 43691 = true := by decide +kernel
theorem tested43691 : Done 43691 43692 := one at43691
theorem at43692 : job kept 43692 = true := by decide +kernel
theorem tested43692 : Done 43692 43693 := one at43692
theorem at43693 : job kept 43693 = true := by decide +kernel
theorem tested43693 : Done 43693 43694 := one at43693
theorem at43694 : batch kept 43694 2 = true := by decide +kernel
theorem tested43694 : Done 43694 43696 := lane at43694
theorem at43696p0 : part 43696 0 = true := by decide +kernel
theorem at43696p1 : part 43696 1 = true := by decide +kernel
theorem at43696p2 : part 43696 2 = true := by decide +kernel
theorem at43696p3 : part 43696 3 = true := by decide +kernel
theorem tested43696 : Done 43696 43697 := one (join at43696p0 at43696p1 at43696p2 at43696p3)
theorem at43697 : batch kept 43697 2 = true := by decide +kernel
theorem tested43697 : Done 43697 43699 := lane at43697
theorem at43699 : job kept 43699 = true := by decide +kernel
theorem tested43699 : Done 43699 43700 := one at43699
theorem at43700 : job kept 43700 = true := by decide +kernel
theorem tested43700 : Done 43700 43701 := one at43700
theorem at43701 : job kept 43701 = true := by decide +kernel
theorem tested43701 : Done 43701 43702 := one at43701
theorem at43702 : job kept 43702 = true := by decide +kernel
theorem tested43702 : Done 43702 43703 := one at43702
theorem at43703 : job kept 43703 = true := by decide +kernel
theorem tested43703 : Done 43703 43704 := one at43703
theorem at43704 : job kept 43704 = true := by decide +kernel
theorem tested43704 : Done 43704 43705 := one at43704
theorem at43705p0 : part 43705 0 = true := by decide +kernel
theorem at43705p1 : part 43705 1 = true := by decide +kernel
theorem at43705p2 : part 43705 2 = true := by decide +kernel
theorem at43705p3 : part 43705 3 = true := by decide +kernel
theorem tested43705 : Done 43705 43706 := one (join at43705p0 at43705p1 at43705p2 at43705p3)
theorem at43706 : batch kept 43706 2 = true := by decide +kernel
theorem tested43706 : Done 43706 43708 := lane at43706
theorem at43708 : job kept 43708 = true := by decide +kernel
theorem tested43708 : Done 43708 43709 := one at43708
theorem at43709 : job kept 43709 = true := by decide +kernel
theorem tested43709 : Done 43709 43710 := one at43709
theorem at43710 : job kept 43710 = true := by decide +kernel
theorem tested43710 : Done 43710 43711 := one at43710
theorem at43711 : job kept 43711 = true := by decide +kernel
theorem tested43711 : Done 43711 43712 := one at43711
theorem at43712 : job kept 43712 = true := by decide +kernel
theorem tested43712 : Done 43712 43713 := one at43712
theorem at43713 : job kept 43713 = true := by decide +kernel
theorem tested43713 : Done 43713 43714 := one at43713
theorem at43714p0 : part 43714 0 = true := by decide +kernel
theorem at43714p1 : part 43714 1 = true := by decide +kernel
theorem at43714p2 : part 43714 2 = true := by decide +kernel
theorem at43714p3 : part 43714 3 = true := by decide +kernel
theorem tested43714 : Done 43714 43715 := one (join at43714p0 at43714p1 at43714p2 at43714p3)
theorem at43715 : job kept 43715 = true := by decide +kernel
theorem tested43715 : Done 43715 43716 := one at43715
theorem at43716p0 : part 43716 0 = true := by decide +kernel
theorem at43716p1 : part 43716 1 = true := by decide +kernel
theorem at43716p2 : part 43716 2 = true := by decide +kernel
theorem at43716p3 : part 43716 3 = true := by decide +kernel
theorem tested43716 : Done 43716 43717 := one (join at43716p0 at43716p1 at43716p2 at43716p3)
theorem at43717 : job kept 43717 = true := by decide +kernel
theorem tested43717 : Done 43717 43718 := one at43717
theorem at43718 : batch kept 43718 2 = true := by decide +kernel
theorem tested43718 : Done 43718 43720 := lane at43718
theorem at43720p0 : part 43720 0 = true := by decide +kernel
theorem at43720p1 : part 43720 1 = true := by decide +kernel
theorem at43720p2 : part 43720 2 = true := by decide +kernel
theorem at43720p3 : part 43720 3 = true := by decide +kernel
theorem tested43720 : Done 43720 43721 := one (join at43720p0 at43720p1 at43720p2 at43720p3)
theorem at43721 : job kept 43721 = true := by decide +kernel
theorem tested43721 : Done 43721 43722 := one at43721
theorem at43722 : job kept 43722 = true := by decide +kernel
theorem tested43722 : Done 43722 43723 := one at43722
theorem at43723 : job kept 43723 = true := by decide +kernel
theorem tested43723 : Done 43723 43724 := one at43723
theorem at43724 : job kept 43724 = true := by decide +kernel
theorem tested43724 : Done 43724 43725 := one at43724
theorem at43725 : job kept 43725 = true := by decide +kernel
theorem tested43725 : Done 43725 43726 := one at43725
theorem at43726 : job kept 43726 = true := by decide +kernel
theorem tested43726 : Done 43726 43727 := one at43726
theorem at43727 : job kept 43727 = true := by decide +kernel
theorem tested43727 : Done 43727 43728 := one at43727
theorem at43728 : job kept 43728 = true := by decide +kernel
theorem tested43728 : Done 43728 43729 := one at43728
theorem at43729p0 : part 43729 0 = true := by decide +kernel
theorem at43729p1 : part 43729 1 = true := by decide +kernel
theorem at43729p2 : part 43729 2 = true := by decide +kernel
theorem at43729p3 : part 43729 3 = true := by decide +kernel
theorem tested43729 : Done 43729 43730 := one (join at43729p0 at43729p1 at43729p2 at43729p3)
theorem at43730 : job kept 43730 = true := by decide +kernel
theorem tested43730 : Done 43730 43731 := one at43730
theorem at43731 : job kept 43731 = true := by decide +kernel
theorem tested43731 : Done 43731 43732 := one at43731
theorem at43732 : job kept 43732 = true := by decide +kernel
theorem tested43732 : Done 43732 43733 := one at43732
theorem at43733 : job kept 43733 = true := by decide +kernel
theorem tested43733 : Done 43733 43734 := one at43733
theorem at43734 : job kept 43734 = true := by decide +kernel
theorem tested43734 : Done 43734 43735 := one at43734
theorem at43735 : job kept 43735 = true := by decide +kernel
theorem tested43735 : Done 43735 43736 := one at43735
theorem at43736 : job kept 43736 = true := by decide +kernel
theorem tested43736 : Done 43736 43737 := one at43736
theorem at43737p0 : part 43737 0 = true := by decide +kernel
theorem at43737p1 : part 43737 1 = true := by decide +kernel
theorem at43737p2 : part 43737 2 = true := by decide +kernel
theorem at43737p3 : part 43737 3 = true := by decide +kernel
theorem tested43737 : Done 43737 43738 := one (join at43737p0 at43737p1 at43737p2 at43737p3)
theorem at43738 : job kept 43738 = true := by decide +kernel
theorem tested43738 : Done 43738 43739 := one at43738
theorem at43739 : job kept 43739 = true := by decide +kernel
theorem tested43739 : Done 43739 43740 := one at43739
theorem at43740 : job kept 43740 = true := by decide +kernel
theorem tested43740 : Done 43740 43741 := one at43740
theorem at43741 : job kept 43741 = true := by decide +kernel
theorem tested43741 : Done 43741 43742 := one at43741
theorem at43742 : batch kept 43742 2 = true := by decide +kernel
theorem tested43742 : Done 43742 43744 := lane at43742
theorem at43744p0 : part 43744 0 = true := by decide +kernel
theorem at43744p1 : part 43744 1 = true := by decide +kernel
theorem at43744p2 : part 43744 2 = true := by decide +kernel
theorem at43744p3 : part 43744 3 = true := by decide +kernel
theorem tested43744 : Done 43744 43745 := one (join at43744p0 at43744p1 at43744p2 at43744p3)
theorem at43745 : job kept 43745 = true := by decide +kernel
theorem tested43745 : Done 43745 43746 := one at43745
theorem at43746 : job kept 43746 = true := by decide +kernel
theorem tested43746 : Done 43746 43747 := one at43746
theorem at43747 : batch kept 43747 2 = true := by decide +kernel
theorem tested43747 : Done 43747 43749 := lane at43747
theorem at43749 : job kept 43749 = true := by decide +kernel
theorem tested43749 : Done 43749 43750 := one at43749
theorem at43750 : job kept 43750 = true := by decide +kernel
theorem tested43750 : Done 43750 43751 := one at43750
theorem at43751 : job kept 43751 = true := by decide +kernel
theorem tested43751 : Done 43751 43752 := one at43751
theorem at43752 : job kept 43752 = true := by decide +kernel
theorem tested43752 : Done 43752 43753 := one at43752
theorem at43753p0 : part 43753 0 = true := by decide +kernel
theorem at43753p1 : part 43753 1 = true := by decide +kernel
theorem at43753p2 : part 43753 2 = true := by decide +kernel
theorem at43753p3 : part 43753 3 = true := by decide +kernel
theorem tested43753 : Done 43753 43754 := one (join at43753p0 at43753p1 at43753p2 at43753p3)
theorem at43754 : batch kept 43754 2 = true := by decide +kernel
theorem tested43754 : Done 43754 43756 := lane at43754
theorem at43756p0 : part 43756 0 = true := by decide +kernel
theorem at43756p1 : part 43756 1 = true := by decide +kernel
theorem at43756p2 : part 43756 2 = true := by decide +kernel
theorem at43756p3 : part 43756 3 = true := by decide +kernel
theorem tested43756 : Done 43756 43757 := one (join at43756p0 at43756p1 at43756p2 at43756p3)
theorem at43757 : batch kept 43757 2 = true := by decide +kernel
theorem tested43757 : Done 43757 43759 := lane at43757
theorem at43759 : job kept 43759 = true := by decide +kernel
theorem tested43759 : Done 43759 43760 := one at43759
theorem at43760 : job kept 43760 = true := by decide +kernel
theorem tested43760 : Done 43760 43761 := one at43760
theorem at43761p0 : part 43761 0 = true := by decide +kernel
theorem at43761p1 : part 43761 1 = true := by decide +kernel
theorem at43761p2 : part 43761 2 = true := by decide +kernel
theorem at43761p3 : part 43761 3 = true := by decide +kernel
theorem tested43761 : Done 43761 43762 := one (join at43761p0 at43761p1 at43761p2 at43761p3)
theorem at43762 : job kept 43762 = true := by decide +kernel
theorem tested43762 : Done 43762 43763 := one at43762
theorem at43763 : job kept 43763 = true := by decide +kernel
theorem tested43763 : Done 43763 43764 := one at43763
theorem at43764p0 : part 43764 0 = true := by decide +kernel
theorem at43764p1 : part 43764 1 = true := by decide +kernel
theorem at43764p2 : part 43764 2 = true := by decide +kernel
theorem at43764p3 : part 43764 3 = true := by decide +kernel
theorem tested43764 : Done 43764 43765 := one (join at43764p0 at43764p1 at43764p2 at43764p3)
theorem at43765 : job kept 43765 = true := by decide +kernel
theorem tested43765 : Done 43765 43766 := one at43765
theorem at43766 : batch kept 43766 2 = true := by decide +kernel
theorem tested43766 : Done 43766 43768 := lane at43766
theorem at43768 : job kept 43768 = true := by decide +kernel
theorem tested43768 : Done 43768 43769 := one at43768
theorem at43769 : job kept 43769 = true := by decide +kernel
theorem tested43769 : Done 43769 43770 := one at43769
theorem at43770 : job kept 43770 = true := by decide +kernel
theorem tested43770 : Done 43770 43771 := one at43770
theorem at43771 : job kept 43771 = true := by decide +kernel
theorem tested43771 : Done 43771 43772 := one at43771
theorem at43772 : batch kept 43772 2 = true := by decide +kernel
theorem tested43772 : Done 43772 43774 := lane at43772
theorem at43774 : job kept 43774 = true := by decide +kernel
theorem tested43774 : Done 43774 43775 := one at43774
theorem at43775 : job kept 43775 = true := by decide +kernel
theorem tested43775 : Done 43775 43776 := one at43775
theorem at43776 : job kept 43776 = true := by decide +kernel
theorem tested43776 : Done 43776 43777 := one at43776
theorem at43777p0 : part 43777 0 = true := by decide +kernel
theorem at43777p1 : part 43777 1 = true := by decide +kernel
theorem at43777p2 : part 43777 2 = true := by decide +kernel
theorem at43777p3 : part 43777 3 = true := by decide +kernel
theorem tested43777 : Done 43777 43778 := one (join at43777p0 at43777p1 at43777p2 at43777p3)
theorem at43778 : job kept 43778 = true := by decide +kernel
theorem tested43778 : Done 43778 43779 := one at43778
theorem at43779 : job kept 43779 = true := by decide +kernel
theorem tested43779 : Done 43779 43780 := one at43779
theorem at43780p0 : part 43780 0 = true := by decide +kernel
theorem at43780p1 : part 43780 1 = true := by decide +kernel
theorem at43780p2 : part 43780 2 = true := by decide +kernel
theorem at43780p3 : part 43780 3 = true := by decide +kernel
theorem tested43780 : Done 43780 43781 := one (join at43780p0 at43780p1 at43780p2 at43780p3)
theorem at43781 : batch kept 43781 2 = true := by decide +kernel
theorem tested43781 : Done 43781 43783 := lane at43781
theorem at43783 : job kept 43783 = true := by decide +kernel
theorem tested43783 : Done 43783 43784 := one at43783
theorem at43784 : job kept 43784 = true := by decide +kernel
theorem tested43784 : Done 43784 43785 := one at43784
theorem at43785 : job kept 43785 = true := by decide +kernel
theorem tested43785 : Done 43785 43786 := one at43785
theorem at43786p0 : part 43786 0 = true := by decide +kernel
theorem at43786p1 : part 43786 1 = true := by decide +kernel
theorem at43786p2 : part 43786 2 = true := by decide +kernel
theorem at43786p3 : part 43786 3 = true := by decide +kernel
theorem tested43786 : Done 43786 43787 := one (join at43786p0 at43786p1 at43786p2 at43786p3)
theorem at43787 : batch kept 43787 2 = true := by decide +kernel
theorem tested43787 : Done 43787 43789 := lane at43787
theorem at43789 : job kept 43789 = true := by decide +kernel
theorem tested43789 : Done 43789 43790 := one at43789
theorem at43790 : job kept 43790 = true := by decide +kernel
theorem tested43790 : Done 43790 43791 := one at43790
theorem at43791 : job kept 43791 = true := by decide +kernel
theorem tested43791 : Done 43791 43792 := one at43791
theorem at43792 : job kept 43792 = true := by decide +kernel
theorem tested43792 : Done 43792 43793 := one at43792
theorem at43793 : job kept 43793 = true := by decide +kernel
theorem tested43793 : Done 43793 43794 := one at43793
theorem at43794 : job kept 43794 = true := by decide +kernel
theorem tested43794 : Done 43794 43795 := one at43794
theorem at43795 : job kept 43795 = true := by decide +kernel
theorem tested43795 : Done 43795 43796 := one at43795
theorem at43796 : batch kept 43796 2 = true := by decide +kernel
theorem tested43796 : Done 43796 43798 := lane at43796
theorem at43798 : job kept 43798 = true := by decide +kernel
theorem tested43798 : Done 43798 43799 := one at43798
theorem at43799 : job kept 43799 = true := by decide +kernel
theorem tested43799 : Done 43799 43800 := one at43799
theorem at43800p0 : part 43800 0 = true := by decide +kernel
theorem at43800p1 : part 43800 1 = true := by decide +kernel
theorem at43800p2 : part 43800 2 = true := by decide +kernel
theorem at43800p3 : part 43800 3 = true := by decide +kernel
theorem tested43800 : Done 43800 43801 := one (join at43800p0 at43800p1 at43800p2 at43800p3)
theorem at43801p0 : part 43801 0 = true := by decide +kernel
theorem at43801p1 : part 43801 1 = true := by decide +kernel
theorem at43801p2 : part 43801 2 = true := by decide +kernel
theorem at43801p3 : part 43801 3 = true := by decide +kernel
theorem tested43801 : Done 43801 43802 := one (join at43801p0 at43801p1 at43801p2 at43801p3)
theorem at43802 : batch kept 43802 2 = true := by decide +kernel
theorem tested43802 : Done 43802 43804 := lane at43802
theorem at43804p0 : part 43804 0 = true := by decide +kernel
theorem at43804p1 : part 43804 1 = true := by decide +kernel
theorem at43804p2 : part 43804 2 = true := by decide +kernel
theorem at43804p3 : part 43804 3 = true := by decide +kernel
theorem tested43804 : Done 43804 43805 := one (join at43804p0 at43804p1 at43804p2 at43804p3)
theorem at43805 : job kept 43805 = true := by decide +kernel
theorem tested43805 : Done 43805 43806 := one at43805
theorem at43806 : job kept 43806 = true := by decide +kernel
theorem tested43806 : Done 43806 43807 := one at43806
theorem at43807 : job kept 43807 = true := by decide +kernel
theorem tested43807 : Done 43807 43808 := one at43807
theorem at43808 : job kept 43808 = true := by decide +kernel
theorem tested43808 : Done 43808 43809 := one at43808
theorem at43809p0 : part 43809 0 = true := by decide +kernel
theorem at43809p1 : part 43809 1 = true := by decide +kernel
theorem at43809p2 : part 43809 2 = true := by decide +kernel
theorem at43809p3 : part 43809 3 = true := by decide +kernel
theorem tested43809 : Done 43809 43810 := one (join at43809p0 at43809p1 at43809p2 at43809p3)
theorem at43810 : job kept 43810 = true := by decide +kernel
theorem tested43810 : Done 43810 43811 := one at43810
theorem at43811 : job kept 43811 = true := by decide +kernel
theorem tested43811 : Done 43811 43812 := one at43811
theorem at43812 : job kept 43812 = true := by decide +kernel
theorem tested43812 : Done 43812 43813 := one at43812
theorem at43813 : job kept 43813 = true := by decide +kernel
theorem tested43813 : Done 43813 43814 := one at43813
theorem at43814 : job kept 43814 = true := by decide +kernel
theorem tested43814 : Done 43814 43815 := one at43814
theorem at43815 : job kept 43815 = true := by decide +kernel
theorem tested43815 : Done 43815 43816 := one at43815
theorem at43816p0 : part 43816 0 = true := by decide +kernel
theorem at43816p1 : part 43816 1 = true := by decide +kernel
theorem at43816p2 : part 43816 2 = true := by decide +kernel
theorem at43816p3 : part 43816 3 = true := by decide +kernel
theorem tested43816 : Done 43816 43817 := one (join at43816p0 at43816p1 at43816p2 at43816p3)
theorem at43817 : job kept 43817 = true := by decide +kernel
theorem tested43817 : Done 43817 43818 := one at43817
theorem at43818 : job kept 43818 = true := by decide +kernel
theorem tested43818 : Done 43818 43819 := one at43818
theorem at43819 : job kept 43819 = true := by decide +kernel
theorem tested43819 : Done 43819 43820 := one at43819
theorem at43820 : job kept 43820 = true := by decide +kernel
theorem tested43820 : Done 43820 43821 := one at43820
theorem at43821 : job kept 43821 = true := by decide +kernel
theorem tested43821 : Done 43821 43822 := one at43821
theorem at43822 : job kept 43822 = true := by decide +kernel
theorem tested43822 : Done 43822 43823 := one at43822
theorem at43823 : job kept 43823 = true := by decide +kernel
theorem tested43823 : Done 43823 43824 := one at43823
theorem at43824 : job kept 43824 = true := by decide +kernel
theorem tested43824 : Done 43824 43825 := one at43824
theorem at43825p0 : part 43825 0 = true := by decide +kernel
theorem at43825p1 : part 43825 1 = true := by decide +kernel
theorem at43825p2 : part 43825 2 = true := by decide +kernel
theorem at43825p3 : part 43825 3 = true := by decide +kernel
theorem tested43825 : Done 43825 43826 := one (join at43825p0 at43825p1 at43825p2 at43825p3)
theorem at43826 : batch kept 43826 2 = true := by decide +kernel
theorem tested43826 : Done 43826 43828 := lane at43826
theorem at43828p0 : part 43828 0 = true := by decide +kernel
theorem at43828p1 : part 43828 1 = true := by decide +kernel
theorem at43828p2 : part 43828 2 = true := by decide +kernel
theorem at43828p3 : part 43828 3 = true := by decide +kernel
theorem tested43828 : Done 43828 43829 := one (join at43828p0 at43828p1 at43828p2 at43828p3)

theorem page43625 : Done 43625 43829 :=
  (pair (pair (pair (pair (pair (pair (pair tested43625 tested43626) (pair tested43627 (pair tested43629 tested43630))) (pair (pair tested43631 (pair tested43632 tested43633)) (pair tested43634 (pair tested43636 tested43637)))) (pair (pair (pair tested43639 tested43640) (pair tested43641 (pair tested43642 tested43643))) (pair (pair tested43644 (pair tested43645 tested43646)) (pair tested43647 (pair tested43648 tested43649))))) (pair (pair (pair (pair tested43650 tested43651) (pair tested43652 (pair tested43654 tested43655))) (pair (pair tested43656 (pair tested43657 tested43658)) (pair tested43660 (pair tested43661 tested43663)))) (pair (pair (pair tested43664 tested43665) (pair tested43666 (pair tested43667 tested43668))) (pair (pair tested43669 (pair tested43670 tested43672)) (pair tested43673 (pair tested43674 tested43675)))))) (pair (pair (pair (pair (pair tested43676 tested43678) (pair tested43679 (pair tested43680 tested43681))) (pair (pair tested43682 (pair tested43684 tested43685)) (pair tested43686 (pair tested43687 tested43689)))) (pair (pair (pair tested43690 tested43691) (pair tested43692 (pair tested43693 tested43694))) (pair (pair tested43696 (pair tested43697 tested43699)) (pair tested43700 (pair tested43701 tested43702))))) (pair (pair (pair (pair tested43703 tested43704) (pair tested43705 (pair tested43706 tested43708))) (pair (pair tested43709 (pair tested43710 tested43711)) (pair tested43712 (pair tested43713 tested43714)))) (pair (pair (pair tested43715 (pair tested43716 tested43717)) (pair tested43718 (pair tested43720 tested43721))) (pair (pair tested43722 (pair tested43723 tested43724)) (pair tested43725 (pair tested43726 tested43727))))))) (pair (pair (pair (pair (pair (pair tested43728 tested43729) (pair tested43730 (pair tested43731 tested43732))) (pair (pair tested43733 (pair tested43734 tested43735)) (pair tested43736 (pair tested43737 tested43738)))) (pair (pair (pair tested43739 tested43740) (pair tested43741 (pair tested43742 tested43744))) (pair (pair tested43745 (pair tested43746 tested43747)) (pair tested43749 (pair tested43750 tested43751))))) (pair (pair (pair (pair tested43752 tested43753) (pair tested43754 (pair tested43756 tested43757))) (pair (pair tested43759 (pair tested43760 tested43761)) (pair tested43762 (pair tested43763 tested43764)))) (pair (pair (pair tested43765 (pair tested43766 tested43768)) (pair tested43769 (pair tested43770 tested43771))) (pair (pair tested43772 (pair tested43774 tested43775)) (pair tested43776 (pair tested43777 tested43778)))))) (pair (pair (pair (pair (pair tested43779 tested43780) (pair tested43781 (pair tested43783 tested43784))) (pair (pair tested43785 (pair tested43786 tested43787)) (pair tested43789 (pair tested43790 tested43791)))) (pair (pair (pair tested43792 tested43793) (pair tested43794 (pair tested43795 tested43796))) (pair (pair tested43798 (pair tested43799 tested43800)) (pair tested43801 (pair tested43802 tested43804))))) (pair (pair (pair (pair tested43805 tested43806) (pair tested43807 (pair tested43808 tested43809))) (pair (pair tested43810 (pair tested43811 tested43812)) (pair tested43813 (pair tested43814 tested43815)))) (pair (pair (pair tested43816 (pair tested43817 tested43818)) (pair tested43819 (pair tested43820 tested43821))) (pair (pair tested43822 (pair tested43823 tested43824)) (pair tested43825 (pair tested43826 tested43828))))))))

end A366724.Junco
#print axioms A366724.Junco.page43625
