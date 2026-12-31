import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at64619 : job kept 64619 = true := by decide +kernel
theorem tested64619 : Done 64619 64620 := one at64619
theorem at64620 : job kept 64620 = true := by decide +kernel
theorem tested64620 : Done 64620 64621 := one at64620
theorem at64621 : batch kept 64621 2 = true := by decide +kernel
theorem tested64621 : Done 64621 64623 := lane at64621
theorem at64623 : job kept 64623 = true := by decide +kernel
theorem tested64623 : Done 64623 64624 := one at64623
theorem at64624p0 : part 64624 0 = true := by decide +kernel
theorem at64624p1 : part 64624 1 = true := by decide +kernel
theorem at64624p2 : part 64624 2 = true := by decide +kernel
theorem at64624p3 : part 64624 3 = true := by decide +kernel
theorem tested64624 : Done 64624 64625 := one (join at64624p0 at64624p1 at64624p2 at64624p3)
theorem at64625 : job kept 64625 = true := by decide +kernel
theorem tested64625 : Done 64625 64626 := one at64625
theorem at64626 : job kept 64626 = true := by decide +kernel
theorem tested64626 : Done 64626 64627 := one at64626
theorem at64627 : batch kept 64627 3 = true := by decide +kernel
theorem tested64627 : Done 64627 64630 := lane at64627
theorem at64630 : job kept 64630 = true := by decide +kernel
theorem tested64630 : Done 64630 64631 := one at64630
theorem at64631 : job kept 64631 = true := by decide +kernel
theorem tested64631 : Done 64631 64632 := one at64631
theorem at64632 : job kept 64632 = true := by decide +kernel
theorem tested64632 : Done 64632 64633 := one at64632
theorem at64633p0 : part 64633 0 = true := by decide +kernel
theorem at64633p1 : part 64633 1 = true := by decide +kernel
theorem at64633p2 : part 64633 2 = true := by decide +kernel
theorem at64633p3 : part 64633 3 = true := by decide +kernel
theorem tested64633 : Done 64633 64634 := one (join at64633p0 at64633p1 at64633p2 at64633p3)
theorem at64634 : batch kept 64634 2 = true := by decide +kernel
theorem tested64634 : Done 64634 64636 := lane at64634
theorem at64636p0 : part 64636 0 = true := by decide +kernel
theorem at64636p1 : part 64636 1 = true := by decide +kernel
theorem at64636p2 : part 64636 2 = true := by decide +kernel
theorem at64636p3 : part 64636 3 = true := by decide +kernel
theorem tested64636 : Done 64636 64637 := one (join at64636p0 at64636p1 at64636p2 at64636p3)
theorem at64637 : batch kept 64637 2 = true := by decide +kernel
theorem tested64637 : Done 64637 64639 := lane at64637
theorem at64639 : job kept 64639 = true := by decide +kernel
theorem tested64639 : Done 64639 64640 := one at64639
theorem at64640 : job kept 64640 = true := by decide +kernel
theorem tested64640 : Done 64640 64641 := one at64640
theorem at64641 : job kept 64641 = true := by decide +kernel
theorem tested64641 : Done 64641 64642 := one at64641
theorem at64642 : batch kept 64642 2 = true := by decide +kernel
theorem tested64642 : Done 64642 64644 := lane at64642
theorem at64644p0 : part 64644 0 = true := by decide +kernel
theorem at64644p1 : part 64644 1 = true := by decide +kernel
theorem at64644p2 : part 64644 2 = true := by decide +kernel
theorem at64644p3 : part 64644 3 = true := by decide +kernel
theorem tested64644 : Done 64644 64645 := one (join at64644p0 at64644p1 at64644p2 at64644p3)
theorem at64645 : batch kept 64645 2 = true := by decide +kernel
theorem tested64645 : Done 64645 64647 := lane at64645
theorem at64647 : job kept 64647 = true := by decide +kernel
theorem tested64647 : Done 64647 64648 := one at64647
theorem at64648 : job kept 64648 = true := by decide +kernel
theorem tested64648 : Done 64648 64649 := one at64648
theorem at64649 : job kept 64649 = true := by decide +kernel
theorem tested64649 : Done 64649 64650 := one at64649
theorem at64650 : job kept 64650 = true := by decide +kernel
theorem tested64650 : Done 64650 64651 := one at64650
theorem at64651 : job kept 64651 = true := by decide +kernel
theorem tested64651 : Done 64651 64652 := one at64651
theorem at64652 : batch kept 64652 2 = true := by decide +kernel
theorem tested64652 : Done 64652 64654 := lane at64652
theorem at64654p0 : part 64654 0 = true := by decide +kernel
theorem at64654p1 : part 64654 1 = true := by decide +kernel
theorem at64654p2 : part 64654 2 = true := by decide +kernel
theorem at64654p3 : part 64654 3 = true := by decide +kernel
theorem tested64654 : Done 64654 64655 := one (join at64654p0 at64654p1 at64654p2 at64654p3)
theorem at64655 : job kept 64655 = true := by decide +kernel
theorem tested64655 : Done 64655 64656 := one at64655
theorem at64656 : job kept 64656 = true := by decide +kernel
theorem tested64656 : Done 64656 64657 := one at64656
theorem at64657 : job kept 64657 = true := by decide +kernel
theorem tested64657 : Done 64657 64658 := one at64657
theorem at64658 : batch kept 64658 2 = true := by decide +kernel
theorem tested64658 : Done 64658 64660 := lane at64658
theorem at64660p0 : part 64660 0 = true := by decide +kernel
theorem at64660p1 : part 64660 1 = true := by decide +kernel
theorem at64660p2 : part 64660 2 = true := by decide +kernel
theorem at64660p3 : part 64660 3 = true := by decide +kernel
theorem tested64660 : Done 64660 64661 := one (join at64660p0 at64660p1 at64660p2 at64660p3)
theorem at64661 : batch kept 64661 2 = true := by decide +kernel
theorem tested64661 : Done 64661 64663 := lane at64661
theorem at64663 : batch kept 64663 2 = true := by decide +kernel
theorem tested64663 : Done 64663 64665 := lane at64663
theorem at64665 : job kept 64665 = true := by decide +kernel
theorem tested64665 : Done 64665 64666 := one at64665
theorem at64666 : job kept 64666 = true := by decide +kernel
theorem tested64666 : Done 64666 64667 := one at64666
theorem at64667 : job kept 64667 = true := by decide +kernel
theorem tested64667 : Done 64667 64668 := one at64667
theorem at64668 : job kept 64668 = true := by decide +kernel
theorem tested64668 : Done 64668 64669 := one at64668
theorem at64669 : batch kept 64669 2 = true := by decide +kernel
theorem tested64669 : Done 64669 64671 := lane at64669
theorem at64671 : job kept 64671 = true := by decide +kernel
theorem tested64671 : Done 64671 64672 := one at64671
theorem at64672 : job kept 64672 = true := by decide +kernel
theorem tested64672 : Done 64672 64673 := one at64672
theorem at64673 : job kept 64673 = true := by decide +kernel
theorem tested64673 : Done 64673 64674 := one at64673
theorem at64674 : job kept 64674 = true := by decide +kernel
theorem tested64674 : Done 64674 64675 := one at64674
theorem at64675 : job kept 64675 = true := by decide +kernel
theorem tested64675 : Done 64675 64676 := one at64675
theorem at64676 : batch kept 64676 2 = true := by decide +kernel
theorem tested64676 : Done 64676 64678 := lane at64676
theorem at64678 : batch kept 64678 2 = true := by decide +kernel
theorem tested64678 : Done 64678 64680 := lane at64678
theorem at64680 : job kept 64680 = true := by decide +kernel
theorem tested64680 : Done 64680 64681 := one at64680
theorem at64681p0 : part 64681 0 = true := by decide +kernel
theorem at64681p1 : part 64681 1 = true := by decide +kernel
theorem at64681p2 : part 64681 2 = true := by decide +kernel
theorem at64681p3 : part 64681 3 = true := by decide +kernel
theorem tested64681 : Done 64681 64682 := one (join at64681p0 at64681p1 at64681p2 at64681p3)
theorem at64682 : batch kept 64682 2 = true := by decide +kernel
theorem tested64682 : Done 64682 64684 := lane at64682
theorem at64684p0 : part 64684 0 = true := by decide +kernel
theorem at64684p1 : part 64684 1 = true := by decide +kernel
theorem at64684p2 : part 64684 2 = true := by decide +kernel
theorem at64684p3 : part 64684 3 = true := by decide +kernel
theorem tested64684 : Done 64684 64685 := one (join at64684p0 at64684p1 at64684p2 at64684p3)
theorem at64685 : job kept 64685 = true := by decide +kernel
theorem tested64685 : Done 64685 64686 := one at64685
theorem at64686 : job kept 64686 = true := by decide +kernel
theorem tested64686 : Done 64686 64687 := one at64686
theorem at64687 : batch kept 64687 2 = true := by decide +kernel
theorem tested64687 : Done 64687 64689 := lane at64687
theorem at64689p0 : part 64689 0 = true := by decide +kernel
theorem at64689p1 : part 64689 1 = true := by decide +kernel
theorem at64689p2 : part 64689 2 = true := by decide +kernel
theorem at64689p3 : part 64689 3 = true := by decide +kernel
theorem tested64689 : Done 64689 64690 := one (join at64689p0 at64689p1 at64689p2 at64689p3)
theorem at64690 : job kept 64690 = true := by decide +kernel
theorem tested64690 : Done 64690 64691 := one at64690
theorem at64691 : batch kept 64691 2 = true := by decide +kernel
theorem tested64691 : Done 64691 64693 := lane at64691
theorem at64693 : batch kept 64693 2 = true := by decide +kernel
theorem tested64693 : Done 64693 64695 := lane at64693
theorem at64695 : job kept 64695 = true := by decide +kernel
theorem tested64695 : Done 64695 64696 := one at64695
theorem at64696p0 : part 64696 0 = true := by decide +kernel
theorem at64696p1 : part 64696 1 = true := by decide +kernel
theorem at64696p2 : part 64696 2 = true := by decide +kernel
theorem at64696p3 : part 64696 3 = true := by decide +kernel
theorem tested64696 : Done 64696 64697 := one (join at64696p0 at64696p1 at64696p2 at64696p3)
theorem at64697 : batch kept 64697 2 = true := by decide +kernel
theorem tested64697 : Done 64697 64699 := lane at64697
theorem at64699 : job kept 64699 = true := by decide +kernel
theorem tested64699 : Done 64699 64700 := one at64699
theorem at64700 : batch kept 64700 2 = true := by decide +kernel
theorem tested64700 : Done 64700 64702 := lane at64700
theorem at64702 : job kept 64702 = true := by decide +kernel
theorem tested64702 : Done 64702 64703 := one at64702
theorem at64703 : job kept 64703 = true := by decide +kernel
theorem tested64703 : Done 64703 64704 := one at64703
theorem at64704 : job kept 64704 = true := by decide +kernel
theorem tested64704 : Done 64704 64705 := one at64704
theorem at64705p0 : part 64705 0 = true := by decide +kernel
theorem at64705p1 : part 64705 1 = true := by decide +kernel
theorem at64705p2 : part 64705 2 = true := by decide +kernel
theorem at64705p3 : part 64705 3 = true := by decide +kernel
theorem tested64705 : Done 64705 64706 := one (join at64705p0 at64705p1 at64705p2 at64705p3)
theorem at64706 : batch kept 64706 2 = true := by decide +kernel
theorem tested64706 : Done 64706 64708 := lane at64706
theorem at64708 : job kept 64708 = true := by decide +kernel
theorem tested64708 : Done 64708 64709 := one at64708
theorem at64709 : job kept 64709 = true := by decide +kernel
theorem tested64709 : Done 64709 64710 := one at64709
theorem at64710 : job kept 64710 = true := by decide +kernel
theorem tested64710 : Done 64710 64711 := one at64710
theorem at64711 : batch kept 64711 2 = true := by decide +kernel
theorem tested64711 : Done 64711 64713 := lane at64711
theorem at64713 : job kept 64713 = true := by decide +kernel
theorem tested64713 : Done 64713 64714 := one at64713
theorem at64714p0 : part 64714 0 = true := by decide +kernel
theorem at64714p1 : part 64714 1 = true := by decide +kernel
theorem at64714p2 : part 64714 2 = true := by decide +kernel
theorem at64714p3 : part 64714 3 = true := by decide +kernel
theorem tested64714 : Done 64714 64715 := one (join at64714p0 at64714p1 at64714p2 at64714p3)
theorem at64715 : job kept 64715 = true := by decide +kernel
theorem tested64715 : Done 64715 64716 := one at64715
theorem at64716p0 : part 64716 0 = true := by decide +kernel
theorem at64716p1 : part 64716 1 = true := by decide +kernel
theorem at64716p2 : part 64716 2 = true := by decide +kernel
theorem at64716p3 : part 64716 3 = true := by decide +kernel
theorem tested64716 : Done 64716 64717 := one (join at64716p0 at64716p1 at64716p2 at64716p3)
theorem at64717 : batch kept 64717 2 = true := by decide +kernel
theorem tested64717 : Done 64717 64719 := lane at64717
theorem at64719 : job kept 64719 = true := by decide +kernel
theorem tested64719 : Done 64719 64720 := one at64719
theorem at64720 : job kept 64720 = true := by decide +kernel
theorem tested64720 : Done 64720 64721 := one at64720
theorem at64721 : job kept 64721 = true := by decide +kernel
theorem tested64721 : Done 64721 64722 := one at64721
theorem at64722 : batch kept 64722 2 = true := by decide +kernel
theorem tested64722 : Done 64722 64724 := lane at64722
theorem at64724 : job kept 64724 = true := by decide +kernel
theorem tested64724 : Done 64724 64725 := one at64724
theorem at64725 : job kept 64725 = true := by decide +kernel
theorem tested64725 : Done 64725 64726 := one at64725
theorem at64726 : job kept 64726 = true := by decide +kernel
theorem tested64726 : Done 64726 64727 := one at64726
theorem at64727 : batch kept 64727 2 = true := by decide +kernel
theorem tested64727 : Done 64727 64729 := lane at64727
theorem at64729p0 : part 64729 0 = true := by decide +kernel
theorem at64729p1 : part 64729 1 = true := by decide +kernel
theorem at64729p2 : part 64729 2 = true := by decide +kernel
theorem at64729p3 : part 64729 3 = true := by decide +kernel
theorem tested64729 : Done 64729 64730 := one (join at64729p0 at64729p1 at64729p2 at64729p3)
theorem at64730 : batch kept 64730 2 = true := by decide +kernel
theorem tested64730 : Done 64730 64732 := lane at64730
theorem at64732 : job kept 64732 = true := by decide +kernel
theorem tested64732 : Done 64732 64733 := one at64732
theorem at64733 : job kept 64733 = true := by decide +kernel
theorem tested64733 : Done 64733 64734 := one at64733
theorem at64734 : job kept 64734 = true := by decide +kernel
theorem tested64734 : Done 64734 64735 := one at64734
theorem at64735 : job kept 64735 = true := by decide +kernel
theorem tested64735 : Done 64735 64736 := one at64735
theorem at64736 : job kept 64736 = true := by decide +kernel
theorem tested64736 : Done 64736 64737 := one at64736
theorem at64737 : job kept 64737 = true := by decide +kernel
theorem tested64737 : Done 64737 64738 := one at64737
theorem at64738 : job kept 64738 = true := by decide +kernel
theorem tested64738 : Done 64738 64739 := one at64738
theorem at64739 : job kept 64739 = true := by decide +kernel
theorem tested64739 : Done 64739 64740 := one at64739
theorem at64740 : job kept 64740 = true := by decide +kernel
theorem tested64740 : Done 64740 64741 := one at64740
theorem at64741 : batch kept 64741 2 = true := by decide +kernel
theorem tested64741 : Done 64741 64743 := lane at64741
theorem at64743 : job kept 64743 = true := by decide +kernel
theorem tested64743 : Done 64743 64744 := one at64743
theorem at64744p0 : part 64744 0 = true := by decide +kernel
theorem at64744p1 : part 64744 1 = true := by decide +kernel
theorem at64744p2 : part 64744 2 = true := by decide +kernel
theorem at64744p3 : part 64744 3 = true := by decide +kernel
theorem tested64744 : Done 64744 64745 := one (join at64744p0 at64744p1 at64744p2 at64744p3)
theorem at64745 : job kept 64745 = true := by decide +kernel
theorem tested64745 : Done 64745 64746 := one at64745
theorem at64746 : job kept 64746 = true := by decide +kernel
theorem tested64746 : Done 64746 64747 := one at64746
theorem at64747 : batch kept 64747 2 = true := by decide +kernel
theorem tested64747 : Done 64747 64749 := lane at64747
theorem at64749 : job kept 64749 = true := by decide +kernel
theorem tested64749 : Done 64749 64750 := one at64749
theorem at64750 : job kept 64750 = true := by decide +kernel
theorem tested64750 : Done 64750 64751 := one at64750
theorem at64751 : job kept 64751 = true := by decide +kernel
theorem tested64751 : Done 64751 64752 := one at64751
theorem at64752 : job kept 64752 = true := by decide +kernel
theorem tested64752 : Done 64752 64753 := one at64752
theorem at64753 : job kept 64753 = true := by decide +kernel
theorem tested64753 : Done 64753 64754 := one at64753
theorem at64754 : batch kept 64754 2 = true := by decide +kernel
theorem tested64754 : Done 64754 64756 := lane at64754
theorem at64756p0 : part 64756 0 = true := by decide +kernel
theorem at64756p1 : part 64756 1 = true := by decide +kernel
theorem at64756p2 : part 64756 2 = true := by decide +kernel
theorem at64756p3 : part 64756 3 = true := by decide +kernel
theorem tested64756 : Done 64756 64757 := one (join at64756p0 at64756p1 at64756p2 at64756p3)
theorem at64757 : batch kept 64757 2 = true := by decide +kernel
theorem tested64757 : Done 64757 64759 := lane at64757
theorem at64759 : job kept 64759 = true := by decide +kernel
theorem tested64759 : Done 64759 64760 := one at64759
theorem at64760 : job kept 64760 = true := by decide +kernel
theorem tested64760 : Done 64760 64761 := one at64760
theorem at64761 : job kept 64761 = true := by decide +kernel
theorem tested64761 : Done 64761 64762 := one at64761
theorem at64762 : batch kept 64762 2 = true := by decide +kernel
theorem tested64762 : Done 64762 64764 := lane at64762
theorem at64764 : job kept 64764 = true := by decide +kernel
theorem tested64764 : Done 64764 64765 := one at64764
theorem at64765 : job kept 64765 = true := by decide +kernel
theorem tested64765 : Done 64765 64766 := one at64765
theorem at64766 : batch kept 64766 2 = true := by decide +kernel
theorem tested64766 : Done 64766 64768 := lane at64766
theorem at64768 : job kept 64768 = true := by decide +kernel
theorem tested64768 : Done 64768 64769 := one at64768
theorem at64769 : job kept 64769 = true := by decide +kernel
theorem tested64769 : Done 64769 64770 := one at64769
theorem at64770 : job kept 64770 = true := by decide +kernel
theorem tested64770 : Done 64770 64771 := one at64770
theorem at64771 : job kept 64771 = true := by decide +kernel
theorem tested64771 : Done 64771 64772 := one at64771
theorem at64772 : batch kept 64772 2 = true := by decide +kernel
theorem tested64772 : Done 64772 64774 := lane at64772
theorem at64774 : job kept 64774 = true := by decide +kernel
theorem tested64774 : Done 64774 64775 := one at64774
theorem at64775 : job kept 64775 = true := by decide +kernel
theorem tested64775 : Done 64775 64776 := one at64775
theorem at64776 : job kept 64776 = true := by decide +kernel
theorem tested64776 : Done 64776 64777 := one at64776
theorem at64777p0 : part 64777 0 = true := by decide +kernel
theorem at64777p1 : part 64777 1 = true := by decide +kernel
theorem at64777p2 : part 64777 2 = true := by decide +kernel
theorem at64777p3 : part 64777 3 = true := by decide +kernel
theorem tested64777 : Done 64777 64778 := one (join at64777p0 at64777p1 at64777p2 at64777p3)
theorem at64778 : batch kept 64778 2 = true := by decide +kernel
theorem tested64778 : Done 64778 64780 := lane at64778
theorem at64780p0 : part 64780 0 = true := by decide +kernel
theorem at64780p1 : part 64780 1 = true := by decide +kernel
theorem at64780p2 : part 64780 2 = true := by decide +kernel
theorem at64780p3 : part 64780 3 = true := by decide +kernel
theorem tested64780 : Done 64780 64781 := one (join at64780p0 at64780p1 at64780p2 at64780p3)
theorem at64781 : batch kept 64781 3 = true := by decide +kernel
theorem tested64781 : Done 64781 64784 := lane at64781
theorem at64784 : job kept 64784 = true := by decide +kernel
theorem tested64784 : Done 64784 64785 := one at64784
theorem at64785 : job kept 64785 = true := by decide +kernel
theorem tested64785 : Done 64785 64786 := one at64785
theorem at64786p0 : part 64786 0 = true := by decide +kernel
theorem at64786p1 : part 64786 1 = true := by decide +kernel
theorem at64786p2 : part 64786 2 = true := by decide +kernel
theorem at64786p3 : part 64786 3 = true := by decide +kernel
theorem tested64786 : Done 64786 64787 := one (join at64786p0 at64786p1 at64786p2 at64786p3)
theorem at64787 : batch kept 64787 2 = true := by decide +kernel
theorem tested64787 : Done 64787 64789 := lane at64787
theorem at64789 : batch kept 64789 2 = true := by decide +kernel
theorem tested64789 : Done 64789 64791 := lane at64789
theorem at64791 : job kept 64791 = true := by decide +kernel
theorem tested64791 : Done 64791 64792 := one at64791
theorem at64792 : job kept 64792 = true := by decide +kernel
theorem tested64792 : Done 64792 64793 := one at64792
theorem at64793 : job kept 64793 = true := by decide +kernel
theorem tested64793 : Done 64793 64794 := one at64793
theorem at64794 : job kept 64794 = true := by decide +kernel
theorem tested64794 : Done 64794 64795 := one at64794
theorem at64795 : batch kept 64795 2 = true := by decide +kernel
theorem tested64795 : Done 64795 64797 := lane at64795
theorem at64797 : job kept 64797 = true := by decide +kernel
theorem tested64797 : Done 64797 64798 := one at64797
theorem at64798 : job kept 64798 = true := by decide +kernel
theorem tested64798 : Done 64798 64799 := one at64798
theorem at64799 : job kept 64799 = true := by decide +kernel
theorem tested64799 : Done 64799 64800 := one at64799
theorem at64800 : job kept 64800 = true := by decide +kernel
theorem tested64800 : Done 64800 64801 := one at64800
theorem at64801p0 : part 64801 0 = true := by decide +kernel
theorem at64801p1 : part 64801 1 = true := by decide +kernel
theorem at64801p2 : part 64801 2 = true := by decide +kernel
theorem at64801p3 : part 64801 3 = true := by decide +kernel
theorem tested64801 : Done 64801 64802 := one (join at64801p0 at64801p1 at64801p2 at64801p3)
theorem at64802 : batch kept 64802 2 = true := by decide +kernel
theorem tested64802 : Done 64802 64804 := lane at64802
theorem at64804p0 : part 64804 0 = true := by decide +kernel
theorem at64804p1 : part 64804 1 = true := by decide +kernel
theorem at64804p2 : part 64804 2 = true := by decide +kernel
theorem at64804p3 : part 64804 3 = true := by decide +kernel
theorem tested64804 : Done 64804 64805 := one (join at64804p0 at64804p1 at64804p2 at64804p3)
theorem at64805 : job kept 64805 = true := by decide +kernel
theorem tested64805 : Done 64805 64806 := one at64805
theorem at64806 : job kept 64806 = true := by decide +kernel
theorem tested64806 : Done 64806 64807 := one at64806
theorem at64807 : batch kept 64807 2 = true := by decide +kernel
theorem tested64807 : Done 64807 64809 := lane at64807
theorem at64809 : job kept 64809 = true := by decide +kernel
theorem tested64809 : Done 64809 64810 := one at64809
theorem at64810 : job kept 64810 = true := by decide +kernel
theorem tested64810 : Done 64810 64811 := one at64810
theorem at64811 : job kept 64811 = true := by decide +kernel
theorem tested64811 : Done 64811 64812 := one at64811
theorem at64812 : job kept 64812 = true := by decide +kernel
theorem tested64812 : Done 64812 64813 := one at64812
theorem at64813 : batch kept 64813 2 = true := by decide +kernel
theorem tested64813 : Done 64813 64815 := lane at64813
theorem at64815 : job kept 64815 = true := by decide +kernel
theorem tested64815 : Done 64815 64816 := one at64815
theorem at64816p0 : part 64816 0 = true := by decide +kernel
theorem at64816p1 : part 64816 1 = true := by decide +kernel
theorem at64816p2 : part 64816 2 = true := by decide +kernel
theorem at64816p3 : part 64816 3 = true := by decide +kernel
theorem tested64816 : Done 64816 64817 := one (join at64816p0 at64816p1 at64816p2 at64816p3)
theorem at64817 : batch kept 64817 2 = true := by decide +kernel
theorem tested64817 : Done 64817 64819 := lane at64817
theorem at64819 : job kept 64819 = true := by decide +kernel
theorem tested64819 : Done 64819 64820 := one at64819
theorem at64820 : batch kept 64820 2 = true := by decide +kernel
theorem tested64820 : Done 64820 64822 := lane at64820
theorem at64822 : job kept 64822 = true := by decide +kernel
theorem tested64822 : Done 64822 64823 := one at64822
theorem at64823 : job kept 64823 = true := by decide +kernel
theorem tested64823 : Done 64823 64824 := one at64823
theorem at64824 : job kept 64824 = true := by decide +kernel
theorem tested64824 : Done 64824 64825 := one at64824
theorem at64825p0 : part 64825 0 = true := by decide +kernel
theorem at64825p1 : part 64825 1 = true := by decide +kernel
theorem at64825p2 : part 64825 2 = true := by decide +kernel
theorem at64825p3 : part 64825 3 = true := by decide +kernel
theorem tested64825 : Done 64825 64826 := one (join at64825p0 at64825p1 at64825p2 at64825p3)
theorem at64826 : batch kept 64826 2 = true := by decide +kernel
theorem tested64826 : Done 64826 64828 := lane at64826
theorem at64828 : job kept 64828 = true := by decide +kernel
theorem tested64828 : Done 64828 64829 := one at64828
theorem at64829 : batch kept 64829 2 = true := by decide +kernel
theorem tested64829 : Done 64829 64831 := lane at64829
theorem at64831 : batch kept 64831 2 = true := by decide +kernel
theorem tested64831 : Done 64831 64833 := lane at64831
theorem at64833 : job kept 64833 = true := by decide +kernel
theorem tested64833 : Done 64833 64834 := one at64833
theorem at64834 : job kept 64834 = true := by decide +kernel
theorem tested64834 : Done 64834 64835 := one at64834
theorem at64835 : job kept 64835 = true := by decide +kernel
theorem tested64835 : Done 64835 64836 := one at64835
theorem at64836p0 : part 64836 0 = true := by decide +kernel
theorem at64836p1 : part 64836 1 = true := by decide +kernel
theorem at64836p2 : part 64836 2 = true := by decide +kernel
theorem at64836p3 : part 64836 3 = true := by decide +kernel
theorem tested64836 : Done 64836 64837 := one (join at64836p0 at64836p1 at64836p2 at64836p3)
theorem at64837 : batch kept 64837 3 = true := by decide +kernel
theorem tested64837 : Done 64837 64840 := lane at64837
theorem at64840p0 : part 64840 0 = true := by decide +kernel
theorem at64840p1 : part 64840 1 = true := by decide +kernel
theorem at64840p2 : part 64840 2 = true := by decide +kernel
theorem at64840p3 : part 64840 3 = true := by decide +kernel
theorem tested64840 : Done 64840 64841 := one (join at64840p0 at64840p1 at64840p2 at64840p3)
theorem at64841 : job kept 64841 = true := by decide +kernel
theorem tested64841 : Done 64841 64842 := one at64841
theorem at64842 : job kept 64842 = true := by decide +kernel
theorem tested64842 : Done 64842 64843 := one at64842
theorem at64843 : batch kept 64843 2 = true := by decide +kernel
theorem tested64843 : Done 64843 64845 := lane at64843
theorem at64845 : job kept 64845 = true := by decide +kernel
theorem tested64845 : Done 64845 64846 := one at64845
theorem at64846 : job kept 64846 = true := by decide +kernel
theorem tested64846 : Done 64846 64847 := one at64846
theorem at64847 : batch kept 64847 2 = true := by decide +kernel
theorem tested64847 : Done 64847 64849 := lane at64847
theorem at64849p0 : part 64849 0 = true := by decide +kernel
theorem at64849p1 : part 64849 1 = true := by decide +kernel
theorem at64849p2 : part 64849 2 = true := by decide +kernel
theorem at64849p3 : part 64849 3 = true := by decide +kernel
theorem tested64849 : Done 64849 64850 := one (join at64849p0 at64849p1 at64849p2 at64849p3)
theorem at64850 : batch kept 64850 2 = true := by decide +kernel
theorem tested64850 : Done 64850 64852 := lane at64850
theorem at64852 : job kept 64852 = true := by decide +kernel
theorem tested64852 : Done 64852 64853 := one at64852
theorem at64853 : job kept 64853 = true := by decide +kernel
theorem tested64853 : Done 64853 64854 := one at64853
theorem at64854 : job kept 64854 = true := by decide +kernel
theorem tested64854 : Done 64854 64855 := one at64854
theorem at64855 : job kept 64855 = true := by decide +kernel
theorem tested64855 : Done 64855 64856 := one at64855
theorem at64856 : job kept 64856 = true := by decide +kernel
theorem tested64856 : Done 64856 64857 := one at64856
theorem at64857 : job kept 64857 = true := by decide +kernel
theorem tested64857 : Done 64857 64858 := one at64857
theorem at64858 : batch kept 64858 2 = true := by decide +kernel
theorem tested64858 : Done 64858 64860 := lane at64858
theorem at64860 : job kept 64860 = true := by decide +kernel
theorem tested64860 : Done 64860 64861 := one at64860
theorem at64861 : job kept 64861 = true := by decide +kernel
theorem tested64861 : Done 64861 64862 := one at64861
theorem at64862 : batch kept 64862 2 = true := by decide +kernel
theorem tested64862 : Done 64862 64864 := lane at64862
theorem at64864p0 : part 64864 0 = true := by decide +kernel
theorem at64864p1 : part 64864 1 = true := by decide +kernel
theorem at64864p2 : part 64864 2 = true := by decide +kernel
theorem at64864p3 : part 64864 3 = true := by decide +kernel
theorem tested64864 : Done 64864 64865 := one (join at64864p0 at64864p1 at64864p2 at64864p3)
theorem at64865 : job kept 64865 = true := by decide +kernel
theorem tested64865 : Done 64865 64866 := one at64865
theorem at64866 : job kept 64866 = true := by decide +kernel
theorem tested64866 : Done 64866 64867 := one at64866
theorem at64867 : batch kept 64867 2 = true := by decide +kernel
theorem tested64867 : Done 64867 64869 := lane at64867
theorem at64869 : job kept 64869 = true := by decide +kernel
theorem tested64869 : Done 64869 64870 := one at64869
theorem at64870 : job kept 64870 = true := by decide +kernel
theorem tested64870 : Done 64870 64871 := one at64870
theorem at64871 : batch kept 64871 2 = true := by decide +kernel
theorem tested64871 : Done 64871 64873 := lane at64871
theorem at64873 : job kept 64873 = true := by decide +kernel
theorem tested64873 : Done 64873 64874 := one at64873
theorem at64874 : batch kept 64874 2 = true := by decide +kernel
theorem tested64874 : Done 64874 64876 := lane at64874
theorem at64876p0 : part 64876 0 = true := by decide +kernel
theorem at64876p1 : part 64876 1 = true := by decide +kernel
theorem at64876p2 : part 64876 2 = true := by decide +kernel
theorem at64876p3 : part 64876 3 = true := by decide +kernel
theorem tested64876 : Done 64876 64877 := one (join at64876p0 at64876p1 at64876p2 at64876p3)
theorem at64877 : batch kept 64877 2 = true := by decide +kernel
theorem tested64877 : Done 64877 64879 := lane at64877
theorem at64879 : job kept 64879 = true := by decide +kernel
theorem tested64879 : Done 64879 64880 := one at64879
theorem at64880 : job kept 64880 = true := by decide +kernel
theorem tested64880 : Done 64880 64881 := one at64880
theorem at64881 : job kept 64881 = true := by decide +kernel
theorem tested64881 : Done 64881 64882 := one at64881
theorem at64882 : job kept 64882 = true := by decide +kernel
theorem tested64882 : Done 64882 64883 := one at64882
theorem at64883 : job kept 64883 = true := by decide +kernel
theorem tested64883 : Done 64883 64884 := one at64883
theorem at64884p0 : part 64884 0 = true := by decide +kernel
theorem at64884p1 : part 64884 1 = true := by decide +kernel
theorem at64884p2 : part 64884 2 = true := by decide +kernel
theorem at64884p3 : part 64884 3 = true := by decide +kernel
theorem tested64884 : Done 64884 64885 := one (join at64884p0 at64884p1 at64884p2 at64884p3)
theorem at64885 : job kept 64885 = true := by decide +kernel
theorem tested64885 : Done 64885 64886 := one at64885
theorem at64886 : batch kept 64886 2 = true := by decide +kernel
theorem tested64886 : Done 64886 64888 := lane at64886
theorem at64888 : job kept 64888 = true := by decide +kernel
theorem tested64888 : Done 64888 64889 := one at64888
theorem at64889 : job kept 64889 = true := by decide +kernel
theorem tested64889 : Done 64889 64890 := one at64889
theorem at64890 : job kept 64890 = true := by decide +kernel
theorem tested64890 : Done 64890 64891 := one at64890
theorem at64891 : job kept 64891 = true := by decide +kernel
theorem tested64891 : Done 64891 64892 := one at64891
theorem at64892 : batch kept 64892 2 = true := by decide +kernel
theorem tested64892 : Done 64892 64894 := lane at64892
theorem at64894 : job kept 64894 = true := by decide +kernel
theorem tested64894 : Done 64894 64895 := one at64894
theorem at64895 : job kept 64895 = true := by decide +kernel
theorem tested64895 : Done 64895 64896 := one at64895
theorem at64896p0 : part 64896 0 = true := by decide +kernel
theorem at64896p1 : part 64896 1 = true := by decide +kernel
theorem at64896p2 : part 64896 2 = true := by decide +kernel
theorem at64896p3 : part 64896 3 = true := by decide +kernel
theorem tested64896 : Done 64896 64897 := one (join at64896p0 at64896p1 at64896p2 at64896p3)
theorem at64897 : job kept 64897 = true := by decide +kernel
theorem tested64897 : Done 64897 64898 := one at64897
theorem at64898 : batch kept 64898 2 = true := by decide +kernel
theorem tested64898 : Done 64898 64900 := lane at64898
theorem at64900 : job kept 64900 = true := by decide +kernel
theorem tested64900 : Done 64900 64901 := one at64900

theorem page64619 : Done 64619 64901 :=
  (pair (pair (pair (pair (pair (pair (pair tested64619 (pair tested64620 tested64621)) (pair tested64623 (pair tested64624 tested64625))) (pair (pair tested64626 (pair tested64627 tested64630)) (pair (pair tested64631 tested64632) (pair tested64633 tested64634)))) (pair (pair (pair tested64636 (pair tested64637 tested64639)) (pair (pair tested64640 tested64641) (pair tested64642 tested64644))) (pair (pair tested64645 (pair tested64647 tested64648)) (pair (pair tested64649 tested64650) (pair tested64651 tested64652))))) (pair (pair (pair (pair tested64654 (pair tested64655 tested64656)) (pair (pair tested64657 tested64658) (pair tested64660 tested64661))) (pair (pair tested64663 (pair tested64665 tested64666)) (pair (pair tested64667 tested64668) (pair tested64669 tested64671)))) (pair (pair (pair tested64672 (pair tested64673 tested64674)) (pair (pair tested64675 tested64676) (pair tested64678 tested64680))) (pair (pair tested64681 (pair tested64682 tested64684)) (pair (pair tested64685 tested64686) (pair tested64687 tested64689)))))) (pair (pair (pair (pair (pair tested64690 (pair tested64691 tested64693)) (pair tested64695 (pair tested64696 tested64697))) (pair (pair tested64699 (pair tested64700 tested64702)) (pair (pair tested64703 tested64704) (pair tested64705 tested64706)))) (pair (pair (pair tested64708 (pair tested64709 tested64710)) (pair (pair tested64711 tested64713) (pair tested64714 tested64715))) (pair (pair tested64716 (pair tested64717 tested64719)) (pair (pair tested64720 tested64721) (pair tested64722 tested64724))))) (pair (pair (pair (pair tested64725 (pair tested64726 tested64727)) (pair (pair tested64729 tested64730) (pair tested64732 tested64733))) (pair (pair tested64734 (pair tested64735 tested64736)) (pair (pair tested64737 tested64738) (pair tested64739 tested64740)))) (pair (pair (pair tested64741 (pair tested64743 tested64744)) (pair (pair tested64745 tested64746) (pair tested64747 tested64749))) (pair (pair tested64750 (pair tested64751 tested64752)) (pair (pair tested64753 tested64754) (pair tested64756 tested64757))))))) (pair (pair (pair (pair (pair (pair tested64759 (pair tested64760 tested64761)) (pair tested64762 (pair tested64764 tested64765))) (pair (pair tested64766 (pair tested64768 tested64769)) (pair (pair tested64770 tested64771) (pair tested64772 tested64774)))) (pair (pair (pair tested64775 (pair tested64776 tested64777)) (pair (pair tested64778 tested64780) (pair tested64781 tested64784))) (pair (pair tested64785 (pair tested64786 tested64787)) (pair (pair tested64789 tested64791) (pair tested64792 tested64793))))) (pair (pair (pair (pair tested64794 (pair tested64795 tested64797)) (pair (pair tested64798 tested64799) (pair tested64800 tested64801))) (pair (pair tested64802 (pair tested64804 tested64805)) (pair (pair tested64806 tested64807) (pair tested64809 tested64810)))) (pair (pair (pair tested64811 (pair tested64812 tested64813)) (pair (pair tested64815 tested64816) (pair tested64817 tested64819))) (pair (pair tested64820 (pair tested64822 tested64823)) (pair (pair tested64824 tested64825) (pair tested64826 tested64828)))))) (pair (pair (pair (pair (pair tested64829 (pair tested64831 tested64833)) (pair (pair tested64834 tested64835) (pair tested64836 tested64837))) (pair (pair tested64840 (pair tested64841 tested64842)) (pair (pair tested64843 tested64845) (pair tested64846 tested64847)))) (pair (pair (pair tested64849 (pair tested64850 tested64852)) (pair (pair tested64853 tested64854) (pair tested64855 tested64856))) (pair (pair tested64857 (pair tested64858 tested64860)) (pair (pair tested64861 tested64862) (pair tested64864 tested64865))))) (pair (pair (pair (pair tested64866 (pair tested64867 tested64869)) (pair (pair tested64870 tested64871) (pair tested64873 tested64874))) (pair (pair tested64876 (pair tested64877 tested64879)) (pair (pair tested64880 tested64881) (pair tested64882 tested64883)))) (pair (pair (pair tested64884 (pair tested64885 tested64886)) (pair (pair tested64888 tested64889) (pair tested64890 tested64891))) (pair (pair tested64892 (pair tested64894 tested64895)) (pair (pair tested64896 tested64897) (pair tested64898 tested64900))))))))

end A366724.Junco
#print axioms A366724.Junco.page64619
