import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at82602 : batch kept 82602 3 = true := by decide +kernel
theorem tested82602 : Done 82602 82605 := lane at82602
theorem at82605 : job kept 82605 = true := by decide +kernel
theorem tested82605 : Done 82605 82606 := one at82605
theorem at82606 : job kept 82606 = true := by decide +kernel
theorem tested82606 : Done 82606 82607 := one at82606
theorem at82607 : batch kept 82607 2 = true := by decide +kernel
theorem tested82607 : Done 82607 82609 := lane at82607
theorem at82609p0 : part 82609 0 = true := by decide +kernel
theorem at82609p1 : part 82609 1 = true := by decide +kernel
theorem at82609p2 : part 82609 2 = true := by decide +kernel
theorem at82609p3 : part 82609 3 = true := by decide +kernel
theorem tested82609 : Done 82609 82610 := one (join at82609p0 at82609p1 at82609p2 at82609p3)
theorem at82610 : batch kept 82610 2 = true := by decide +kernel
theorem tested82610 : Done 82610 82612 := lane at82610
theorem at82612 : batch kept 82612 2 = true := by decide +kernel
theorem tested82612 : Done 82612 82614 := lane at82612
theorem at82614 : job kept 82614 = true := by decide +kernel
theorem tested82614 : Done 82614 82615 := one at82614
theorem at82615 : batch kept 82615 2 = true := by decide +kernel
theorem tested82615 : Done 82615 82617 := lane at82615
theorem at82617 : job kept 82617 = true := by decide +kernel
theorem tested82617 : Done 82617 82618 := one at82617
theorem at82618 : batch kept 82618 2 = true := by decide +kernel
theorem tested82618 : Done 82618 82620 := lane at82618
theorem at82620 : job kept 82620 = true := by decide +kernel
theorem tested82620 : Done 82620 82621 := one at82620
theorem at82621 : batch kept 82621 3 = true := by decide +kernel
theorem tested82621 : Done 82621 82624 := lane at82621
theorem at82624 : job kept 82624 = true := by decide +kernel
theorem tested82624 : Done 82624 82625 := one at82624
theorem at82625 : batch kept 82625 2 = true := by decide +kernel
theorem tested82625 : Done 82625 82627 := lane at82625
theorem at82627 : batch kept 82627 3 = true := by decide +kernel
theorem tested82627 : Done 82627 82630 := lane at82627
theorem at82630 : job kept 82630 = true := by decide +kernel
theorem tested82630 : Done 82630 82631 := one at82630
theorem at82631 : batch kept 82631 2 = true := by decide +kernel
theorem tested82631 : Done 82631 82633 := lane at82631
theorem at82633 : job kept 82633 = true := by decide +kernel
theorem tested82633 : Done 82633 82634 := one at82633
theorem at82634 : batch kept 82634 2 = true := by decide +kernel
theorem tested82634 : Done 82634 82636 := lane at82634
theorem at82636p0 : part 82636 0 = true := by decide +kernel
theorem at82636p1 : part 82636 1 = true := by decide +kernel
theorem at82636p2 : part 82636 2 = true := by decide +kernel
theorem at82636p3 : part 82636 3 = true := by decide +kernel
theorem tested82636 : Done 82636 82637 := one (join at82636p0 at82636p1 at82636p2 at82636p3)
theorem at82637 : batch kept 82637 4 = true := by decide +kernel
theorem tested82637 : Done 82637 82641 := lane at82637
theorem at82641 : job kept 82641 = true := by decide +kernel
theorem tested82641 : Done 82641 82642 := one at82641
theorem at82642 : batch kept 82642 2 = true := by decide +kernel
theorem tested82642 : Done 82642 82644 := lane at82642
theorem at82644 : job kept 82644 = true := by decide +kernel
theorem tested82644 : Done 82644 82645 := one at82644
theorem at82645 : batch kept 82645 3 = true := by decide +kernel
theorem tested82645 : Done 82645 82648 := lane at82645
theorem at82648 : job kept 82648 = true := by decide +kernel
theorem tested82648 : Done 82648 82649 := one at82648
theorem at82649 : batch kept 82649 2 = true := by decide +kernel
theorem tested82649 : Done 82649 82651 := lane at82649
theorem at82651 : batch kept 82651 2 = true := by decide +kernel
theorem tested82651 : Done 82651 82653 := lane at82651
theorem at82653 : job kept 82653 = true := by decide +kernel
theorem tested82653 : Done 82653 82654 := one at82653
theorem at82654 : job kept 82654 = true := by decide +kernel
theorem tested82654 : Done 82654 82655 := one at82654
theorem at82655 : batch kept 82655 2 = true := by decide +kernel
theorem tested82655 : Done 82655 82657 := lane at82655
theorem at82657 : job kept 82657 = true := by decide +kernel
theorem tested82657 : Done 82657 82658 := one at82657
theorem at82658 : batch kept 82658 2 = true := by decide +kernel
theorem tested82658 : Done 82658 82660 := lane at82658
theorem at82660 : job kept 82660 = true := by decide +kernel
theorem tested82660 : Done 82660 82661 := one at82660
theorem at82661 : batch kept 82661 3 = true := by decide +kernel
theorem tested82661 : Done 82661 82664 := lane at82661
theorem at82664 : job kept 82664 = true := by decide +kernel
theorem tested82664 : Done 82664 82665 := one at82664
theorem at82665 : job kept 82665 = true := by decide +kernel
theorem tested82665 : Done 82665 82666 := one at82665
theorem at82666 : batch kept 82666 2 = true := by decide +kernel
theorem tested82666 : Done 82666 82668 := lane at82666
theorem at82668 : job kept 82668 = true := by decide +kernel
theorem tested82668 : Done 82668 82669 := one at82668
theorem at82669 : batch kept 82669 2 = true := by decide +kernel
theorem tested82669 : Done 82669 82671 := lane at82669
theorem at82671 : job kept 82671 = true := by decide +kernel
theorem tested82671 : Done 82671 82672 := one at82671
theorem at82672 : job kept 82672 = true := by decide +kernel
theorem tested82672 : Done 82672 82673 := one at82672
theorem at82673 : batch kept 82673 3 = true := by decide +kernel
theorem tested82673 : Done 82673 82676 := lane at82673
theorem at82676 : batch kept 82676 2 = true := by decide +kernel
theorem tested82676 : Done 82676 82678 := lane at82676
theorem at82678 : batch kept 82678 2 = true := by decide +kernel
theorem tested82678 : Done 82678 82680 := lane at82678
theorem at82680 : job kept 82680 = true := by decide +kernel
theorem tested82680 : Done 82680 82681 := one at82680
theorem at82681 : job kept 82681 = true := by decide +kernel
theorem tested82681 : Done 82681 82682 := one at82681
theorem at82682 : batch kept 82682 2 = true := by decide +kernel
theorem tested82682 : Done 82682 82684 := lane at82682
theorem at82684 : job kept 82684 = true := by decide +kernel
theorem tested82684 : Done 82684 82685 := one at82684
theorem at82685 : batch kept 82685 2 = true := by decide +kernel
theorem tested82685 : Done 82685 82687 := lane at82685
theorem at82687 : batch kept 82687 2 = true := by decide +kernel
theorem tested82687 : Done 82687 82689 := lane at82687
theorem at82689 : job kept 82689 = true := by decide +kernel
theorem tested82689 : Done 82689 82690 := one at82689
theorem at82690 : job kept 82690 = true := by decide +kernel
theorem tested82690 : Done 82690 82691 := one at82690
theorem at82691 : batch kept 82691 2 = true := by decide +kernel
theorem tested82691 : Done 82691 82693 := lane at82691
theorem at82693 : batch kept 82693 3 = true := by decide +kernel
theorem tested82693 : Done 82693 82696 := lane at82693
theorem at82696 : job kept 82696 = true := by decide +kernel
theorem tested82696 : Done 82696 82697 := one at82696
theorem at82697 : batch kept 82697 2 = true := by decide +kernel
theorem tested82697 : Done 82697 82699 := lane at82697
theorem at82699 : job kept 82699 = true := by decide +kernel
theorem tested82699 : Done 82699 82700 := one at82699
theorem at82700 : batch kept 82700 3 = true := by decide +kernel
theorem tested82700 : Done 82700 82703 := lane at82700
theorem at82703 : job kept 82703 = true := by decide +kernel
theorem tested82703 : Done 82703 82704 := one at82703
theorem at82704 : job kept 82704 = true := by decide +kernel
theorem tested82704 : Done 82704 82705 := one at82704
theorem at82705 : job kept 82705 = true := by decide +kernel
theorem tested82705 : Done 82705 82706 := one at82705
theorem at82706 : batch kept 82706 2 = true := by decide +kernel
theorem tested82706 : Done 82706 82708 := lane at82706
theorem at82708 : batch kept 82708 2 = true := by decide +kernel
theorem tested82708 : Done 82708 82710 := lane at82708
theorem at82710 : job kept 82710 = true := by decide +kernel
theorem tested82710 : Done 82710 82711 := one at82710
theorem at82711 : batch kept 82711 2 = true := by decide +kernel
theorem tested82711 : Done 82711 82713 := lane at82711
theorem at82713 : job kept 82713 = true := by decide +kernel
theorem tested82713 : Done 82713 82714 := one at82713
theorem at82714 : job kept 82714 = true := by decide +kernel
theorem tested82714 : Done 82714 82715 := one at82714
theorem at82715 : batch kept 82715 2 = true := by decide +kernel
theorem tested82715 : Done 82715 82717 := lane at82715
theorem at82717 : batch kept 82717 3 = true := by decide +kernel
theorem tested82717 : Done 82717 82720 := lane at82717
theorem at82720 : job kept 82720 = true := by decide +kernel
theorem tested82720 : Done 82720 82721 := one at82720
theorem at82721 : batch kept 82721 3 = true := by decide +kernel
theorem tested82721 : Done 82721 82724 := lane at82721
theorem at82724 : batch kept 82724 2 = true := by decide +kernel
theorem tested82724 : Done 82724 82726 := lane at82724
theorem at82726 : batch kept 82726 2 = true := by decide +kernel
theorem tested82726 : Done 82726 82728 := lane at82726
theorem at82728 : job kept 82728 = true := by decide +kernel
theorem tested82728 : Done 82728 82729 := one at82728
theorem at82729 : job kept 82729 = true := by decide +kernel
theorem tested82729 : Done 82729 82730 := one at82729
theorem at82730 : batch kept 82730 2 = true := by decide +kernel
theorem tested82730 : Done 82730 82732 := lane at82730
theorem at82732 : job kept 82732 = true := by decide +kernel
theorem tested82732 : Done 82732 82733 := one at82732
theorem at82733 : job kept 82733 = true := by decide +kernel
theorem tested82733 : Done 82733 82734 := one at82733
theorem at82734 : job kept 82734 = true := by decide +kernel
theorem tested82734 : Done 82734 82735 := one at82734
theorem at82735 : batch kept 82735 2 = true := by decide +kernel
theorem tested82735 : Done 82735 82737 := lane at82735
theorem at82737 : batch kept 82737 2 = true := by decide +kernel
theorem tested82737 : Done 82737 82739 := lane at82737
theorem at82739 : batch kept 82739 2 = true := by decide +kernel
theorem tested82739 : Done 82739 82741 := lane at82739
theorem at82741 : batch kept 82741 2 = true := by decide +kernel
theorem tested82741 : Done 82741 82743 := lane at82741
theorem at82743 : job kept 82743 = true := by decide +kernel
theorem tested82743 : Done 82743 82744 := one at82743
theorem at82744 : job kept 82744 = true := by decide +kernel
theorem tested82744 : Done 82744 82745 := one at82744
theorem at82745 : job kept 82745 = true := by decide +kernel
theorem tested82745 : Done 82745 82746 := one at82745
theorem at82746 : batch kept 82746 2 = true := by decide +kernel
theorem tested82746 : Done 82746 82748 := lane at82746
theorem at82748 : batch kept 82748 2 = true := by decide +kernel
theorem tested82748 : Done 82748 82750 := lane at82748
theorem at82750 : batch kept 82750 2 = true := by decide +kernel
theorem tested82750 : Done 82750 82752 := lane at82750
theorem at82752 : job kept 82752 = true := by decide +kernel
theorem tested82752 : Done 82752 82753 := one at82752
theorem at82753 : job kept 82753 = true := by decide +kernel
theorem tested82753 : Done 82753 82754 := one at82753
theorem at82754 : batch kept 82754 2 = true := by decide +kernel
theorem tested82754 : Done 82754 82756 := lane at82754
theorem at82756p0 : part 82756 0 = true := by decide +kernel
theorem at82756p1 : part 82756 1 = true := by decide +kernel
theorem at82756p2 : part 82756 2 = true := by decide +kernel
theorem at82756p3 : part 82756 3 = true := by decide +kernel
theorem tested82756 : Done 82756 82757 := one (join at82756p0 at82756p1 at82756p2 at82756p3)
theorem at82757 : batch kept 82757 3 = true := by decide +kernel
theorem tested82757 : Done 82757 82760 := lane at82757
theorem at82760 : job kept 82760 = true := by decide +kernel
theorem tested82760 : Done 82760 82761 := one at82760
theorem at82761 : job kept 82761 = true := by decide +kernel
theorem tested82761 : Done 82761 82762 := one at82761
theorem at82762 : batch kept 82762 2 = true := by decide +kernel
theorem tested82762 : Done 82762 82764 := lane at82762
theorem at82764 : job kept 82764 = true := by decide +kernel
theorem tested82764 : Done 82764 82765 := one at82764
theorem at82765 : batch kept 82765 3 = true := by decide +kernel
theorem tested82765 : Done 82765 82768 := lane at82765
theorem at82768 : job kept 82768 = true := by decide +kernel
theorem tested82768 : Done 82768 82769 := one at82768
theorem at82769 : job kept 82769 = true := by decide +kernel
theorem tested82769 : Done 82769 82770 := one at82769
theorem at82770 : job kept 82770 = true := by decide +kernel
theorem tested82770 : Done 82770 82771 := one at82770
theorem at82771 : batch kept 82771 3 = true := by decide +kernel
theorem tested82771 : Done 82771 82774 := lane at82771
theorem at82774 : job kept 82774 = true := by decide +kernel
theorem tested82774 : Done 82774 82775 := one at82774
theorem at82775 : job kept 82775 = true := by decide +kernel
theorem tested82775 : Done 82775 82776 := one at82775
theorem at82776 : job kept 82776 = true := by decide +kernel
theorem tested82776 : Done 82776 82777 := one at82776
theorem at82777 : job kept 82777 = true := by decide +kernel
theorem tested82777 : Done 82777 82778 := one at82777
theorem at82778 : batch kept 82778 2 = true := by decide +kernel
theorem tested82778 : Done 82778 82780 := lane at82778
theorem at82780 : job kept 82780 = true := by decide +kernel
theorem tested82780 : Done 82780 82781 := one at82780
theorem at82781 : batch kept 82781 3 = true := by decide +kernel
theorem tested82781 : Done 82781 82784 := lane at82781
theorem at82784 : job kept 82784 = true := by decide +kernel
theorem tested82784 : Done 82784 82785 := one at82784
theorem at82785 : job kept 82785 = true := by decide +kernel
theorem tested82785 : Done 82785 82786 := one at82785
theorem at82786 : batch kept 82786 2 = true := by decide +kernel
theorem tested82786 : Done 82786 82788 := lane at82786
theorem at82788 : job kept 82788 = true := by decide +kernel
theorem tested82788 : Done 82788 82789 := one at82788
theorem at82789 : batch kept 82789 2 = true := by decide +kernel
theorem tested82789 : Done 82789 82791 := lane at82789
theorem at82791 : job kept 82791 = true := by decide +kernel
theorem tested82791 : Done 82791 82792 := one at82791
theorem at82792 : batch kept 82792 2 = true := by decide +kernel
theorem tested82792 : Done 82792 82794 := lane at82792
theorem at82794 : job kept 82794 = true := by decide +kernel
theorem tested82794 : Done 82794 82795 := one at82794
theorem at82795 : batch kept 82795 2 = true := by decide +kernel
theorem tested82795 : Done 82795 82797 := lane at82795
theorem at82797 : job kept 82797 = true := by decide +kernel
theorem tested82797 : Done 82797 82798 := one at82797
theorem at82798 : batch kept 82798 2 = true := by decide +kernel
theorem tested82798 : Done 82798 82800 := lane at82798
theorem at82800 : job kept 82800 = true := by decide +kernel
theorem tested82800 : Done 82800 82801 := one at82800
theorem at82801 : job kept 82801 = true := by decide +kernel
theorem tested82801 : Done 82801 82802 := one at82801
theorem at82802 : batch kept 82802 2 = true := by decide +kernel
theorem tested82802 : Done 82802 82804 := lane at82802
theorem at82804p0 : part 82804 0 = true := by decide +kernel
theorem at82804p1 : part 82804 1 = true := by decide +kernel
theorem at82804p2 : part 82804 2 = true := by decide +kernel
theorem at82804p3 : part 82804 3 = true := by decide +kernel
theorem tested82804 : Done 82804 82805 := one (join at82804p0 at82804p1 at82804p2 at82804p3)
theorem at82805 : batch kept 82805 3 = true := by decide +kernel
theorem tested82805 : Done 82805 82808 := lane at82805
theorem at82808 : job kept 82808 = true := by decide +kernel
theorem tested82808 : Done 82808 82809 := one at82808
theorem at82809 : job kept 82809 = true := by decide +kernel
theorem tested82809 : Done 82809 82810 := one at82809
theorem at82810 : batch kept 82810 2 = true := by decide +kernel
theorem tested82810 : Done 82810 82812 := lane at82810
theorem at82812 : batch kept 82812 3 = true := by decide +kernel
theorem tested82812 : Done 82812 82815 := lane at82812
theorem at82815 : job kept 82815 = true := by decide +kernel
theorem tested82815 : Done 82815 82816 := one at82815
theorem at82816p0 : part 82816 0 = true := by decide +kernel
theorem at82816p1 : part 82816 1 = true := by decide +kernel
theorem at82816p2 : part 82816 2 = true := by decide +kernel
theorem at82816p3 : part 82816 3 = true := by decide +kernel
theorem tested82816 : Done 82816 82817 := one (join at82816p0 at82816p1 at82816p2 at82816p3)
theorem at82817 : batch kept 82817 2 = true := by decide +kernel
theorem tested82817 : Done 82817 82819 := lane at82817
theorem at82819 : batch kept 82819 2 = true := by decide +kernel
theorem tested82819 : Done 82819 82821 := lane at82819
theorem at82821 : batch kept 82821 3 = true := by decide +kernel
theorem tested82821 : Done 82821 82824 := lane at82821
theorem at82824 : job kept 82824 = true := by decide +kernel
theorem tested82824 : Done 82824 82825 := one at82824
theorem at82825p0 : part 82825 0 = true := by decide +kernel
theorem at82825p1 : part 82825 1 = true := by decide +kernel
theorem at82825p2 : part 82825 2 = true := by decide +kernel
theorem at82825p3 : part 82825 3 = true := by decide +kernel
theorem tested82825 : Done 82825 82826 := one (join at82825p0 at82825p1 at82825p2 at82825p3)
theorem at82826 : batch kept 82826 2 = true := by decide +kernel
theorem tested82826 : Done 82826 82828 := lane at82826
theorem at82828 : batch kept 82828 2 = true := by decide +kernel
theorem tested82828 : Done 82828 82830 := lane at82828
theorem at82830 : job kept 82830 = true := by decide +kernel
theorem tested82830 : Done 82830 82831 := one at82830
theorem at82831 : batch kept 82831 2 = true := by decide +kernel
theorem tested82831 : Done 82831 82833 := lane at82831
theorem at82833 : job kept 82833 = true := by decide +kernel
theorem tested82833 : Done 82833 82834 := one at82833
theorem at82834 : batch kept 82834 2 = true := by decide +kernel
theorem tested82834 : Done 82834 82836 := lane at82834
theorem at82836 : job kept 82836 = true := by decide +kernel
theorem tested82836 : Done 82836 82837 := one at82836
theorem at82837 : batch kept 82837 3 = true := by decide +kernel
theorem tested82837 : Done 82837 82840 := lane at82837
theorem at82840 : job kept 82840 = true := by decide +kernel
theorem tested82840 : Done 82840 82841 := one at82840
theorem at82841 : batch kept 82841 3 = true := by decide +kernel
theorem tested82841 : Done 82841 82844 := lane at82841
theorem at82844 : batch kept 82844 2 = true := by decide +kernel
theorem tested82844 : Done 82844 82846 := lane at82844
theorem at82846 : job kept 82846 = true := by decide +kernel
theorem tested82846 : Done 82846 82847 := one at82846
theorem at82847 : batch kept 82847 2 = true := by decide +kernel
theorem tested82847 : Done 82847 82849 := lane at82847
theorem at82849 : job kept 82849 = true := by decide +kernel
theorem tested82849 : Done 82849 82850 := one at82849
theorem at82850 : batch kept 82850 2 = true := by decide +kernel
theorem tested82850 : Done 82850 82852 := lane at82850
theorem at82852 : batch kept 82852 2 = true := by decide +kernel
theorem tested82852 : Done 82852 82854 := lane at82852
theorem at82854 : job kept 82854 = true := by decide +kernel
theorem tested82854 : Done 82854 82855 := one at82854
theorem at82855 : batch kept 82855 2 = true := by decide +kernel
theorem tested82855 : Done 82855 82857 := lane at82855
theorem at82857 : job kept 82857 = true := by decide +kernel
theorem tested82857 : Done 82857 82858 := one at82857
theorem at82858 : batch kept 82858 2 = true := by decide +kernel
theorem tested82858 : Done 82858 82860 := lane at82858
theorem at82860 : job kept 82860 = true := by decide +kernel
theorem tested82860 : Done 82860 82861 := one at82860
theorem at82861 : batch kept 82861 3 = true := by decide +kernel
theorem tested82861 : Done 82861 82864 := lane at82861
theorem at82864 : job kept 82864 = true := by decide +kernel
theorem tested82864 : Done 82864 82865 := one at82864
theorem at82865 : batch kept 82865 2 = true := by decide +kernel
theorem tested82865 : Done 82865 82867 := lane at82865
theorem at82867 : batch kept 82867 3 = true := by decide +kernel
theorem tested82867 : Done 82867 82870 := lane at82867
theorem at82870 : batch kept 82870 2 = true := by decide +kernel
theorem tested82870 : Done 82870 82872 := lane at82870
theorem at82872 : job kept 82872 = true := by decide +kernel
theorem tested82872 : Done 82872 82873 := one at82872
theorem at82873 : job kept 82873 = true := by decide +kernel
theorem tested82873 : Done 82873 82874 := one at82873
theorem at82874 : batch kept 82874 2 = true := by decide +kernel
theorem tested82874 : Done 82874 82876 := lane at82874
theorem at82876 : job kept 82876 = true := by decide +kernel
theorem tested82876 : Done 82876 82877 := one at82876
theorem at82877 : batch kept 82877 2 = true := by decide +kernel
theorem tested82877 : Done 82877 82879 := lane at82877
theorem at82879 : batch kept 82879 2 = true := by decide +kernel
theorem tested82879 : Done 82879 82881 := lane at82879
theorem at82881 : job kept 82881 = true := by decide +kernel
theorem tested82881 : Done 82881 82882 := one at82881
theorem at82882 : batch kept 82882 2 = true := by decide +kernel
theorem tested82882 : Done 82882 82884 := lane at82882
theorem at82884 : job kept 82884 = true := by decide +kernel
theorem tested82884 : Done 82884 82885 := one at82884
theorem at82885 : batch kept 82885 3 = true := by decide +kernel
theorem tested82885 : Done 82885 82888 := lane at82885
theorem at82888 : job kept 82888 = true := by decide +kernel
theorem tested82888 : Done 82888 82889 := one at82888
theorem at82889 : batch kept 82889 2 = true := by decide +kernel
theorem tested82889 : Done 82889 82891 := lane at82889
theorem at82891 : batch kept 82891 3 = true := by decide +kernel
theorem tested82891 : Done 82891 82894 := lane at82891
theorem at82894 : job kept 82894 = true := by decide +kernel
theorem tested82894 : Done 82894 82895 := one at82894
theorem at82895 : job kept 82895 = true := by decide +kernel
theorem tested82895 : Done 82895 82896 := one at82895
theorem at82896 : job kept 82896 = true := by decide +kernel
theorem tested82896 : Done 82896 82897 := one at82896
theorem at82897 : job kept 82897 = true := by decide +kernel
theorem tested82897 : Done 82897 82898 := one at82897
theorem at82898 : batch kept 82898 2 = true := by decide +kernel
theorem tested82898 : Done 82898 82900 := lane at82898
theorem at82900 : job kept 82900 = true := by decide +kernel
theorem tested82900 : Done 82900 82901 := one at82900
theorem at82901 : batch kept 82901 3 = true := by decide +kernel
theorem tested82901 : Done 82901 82904 := lane at82901
theorem at82904 : job kept 82904 = true := by decide +kernel
theorem tested82904 : Done 82904 82905 := one at82904
theorem at82905 : job kept 82905 = true := by decide +kernel
theorem tested82905 : Done 82905 82906 := one at82905
theorem at82906 : batch kept 82906 2 = true := by decide +kernel
theorem tested82906 : Done 82906 82908 := lane at82906
theorem at82908 : job kept 82908 = true := by decide +kernel
theorem tested82908 : Done 82908 82909 := one at82908
theorem at82909 : batch kept 82909 2 = true := by decide +kernel
theorem tested82909 : Done 82909 82911 := lane at82909
theorem at82911 : batch kept 82911 2 = true := by decide +kernel
theorem tested82911 : Done 82911 82913 := lane at82911
theorem at82913 : job kept 82913 = true := by decide +kernel
theorem tested82913 : Done 82913 82914 := one at82913
theorem at82914 : job kept 82914 = true := by decide +kernel
theorem tested82914 : Done 82914 82915 := one at82914
theorem at82915 : batch kept 82915 3 = true := by decide +kernel
theorem tested82915 : Done 82915 82918 := lane at82915
theorem at82918 : batch kept 82918 2 = true := by decide +kernel
theorem tested82918 : Done 82918 82920 := lane at82918
theorem at82920 : job kept 82920 = true := by decide +kernel
theorem tested82920 : Done 82920 82921 := one at82920
theorem at82921p0 : part 82921 0 = true := by decide +kernel
theorem at82921p1 : part 82921 1 = true := by decide +kernel
theorem at82921p2 : part 82921 2 = true := by decide +kernel
theorem at82921p3 : part 82921 3 = true := by decide +kernel
theorem tested82921 : Done 82921 82922 := one (join at82921p0 at82921p1 at82921p2 at82921p3)
theorem at82922 : batch kept 82922 2 = true := by decide +kernel
theorem tested82922 : Done 82922 82924 := lane at82922
theorem at82924p0 : part 82924 0 = true := by decide +kernel
theorem at82924p1 : part 82924 1 = true := by decide +kernel
theorem at82924p2 : part 82924 2 = true := by decide +kernel
theorem at82924p3 : part 82924 3 = true := by decide +kernel
theorem tested82924 : Done 82924 82925 := one (join at82924p0 at82924p1 at82924p2 at82924p3)
theorem at82925 : batch kept 82925 4 = true := by decide +kernel
theorem tested82925 : Done 82925 82929 := lane at82925
theorem at82929 : job kept 82929 = true := by decide +kernel
theorem tested82929 : Done 82929 82930 := one at82929
theorem at82930 : job kept 82930 = true := by decide +kernel
theorem tested82930 : Done 82930 82931 := one at82930
theorem at82931 : batch kept 82931 3 = true := by decide +kernel
theorem tested82931 : Done 82931 82934 := lane at82931
theorem at82934 : batch kept 82934 2 = true := by decide +kernel
theorem tested82934 : Done 82934 82936 := lane at82934
theorem at82936 : job kept 82936 = true := by decide +kernel
theorem tested82936 : Done 82936 82937 := one at82936
theorem at82937 : batch kept 82937 2 = true := by decide +kernel
theorem tested82937 : Done 82937 82939 := lane at82937
theorem at82939 : batch kept 82939 3 = true := by decide +kernel
theorem tested82939 : Done 82939 82942 := lane at82939
theorem at82942 : batch kept 82942 2 = true := by decide +kernel
theorem tested82942 : Done 82942 82944 := lane at82942
theorem at82944 : job kept 82944 = true := by decide +kernel
theorem tested82944 : Done 82944 82945 := one at82944
theorem at82945p0 : part 82945 0 = true := by decide +kernel
theorem at82945p1 : part 82945 1 = true := by decide +kernel
theorem at82945p2 : part 82945 2 = true := by decide +kernel
theorem at82945p3 : part 82945 3 = true := by decide +kernel
theorem tested82945 : Done 82945 82946 := one (join at82945p0 at82945p1 at82945p2 at82945p3)
theorem at82946 : batch kept 82946 2 = true := by decide +kernel
theorem tested82946 : Done 82946 82948 := lane at82946
theorem at82948 : batch kept 82948 2 = true := by decide +kernel
theorem tested82948 : Done 82948 82950 := lane at82948
theorem at82950 : job kept 82950 = true := by decide +kernel
theorem tested82950 : Done 82950 82951 := one at82950
theorem at82951 : batch kept 82951 2 = true := by decide +kernel
theorem tested82951 : Done 82951 82953 := lane at82951
theorem at82953 : job kept 82953 = true := by decide +kernel
theorem tested82953 : Done 82953 82954 := one at82953
theorem at82954 : batch kept 82954 2 = true := by decide +kernel
theorem tested82954 : Done 82954 82956 := lane at82954
theorem at82956 : job kept 82956 = true := by decide +kernel
theorem tested82956 : Done 82956 82957 := one at82956
theorem at82957 : batch kept 82957 3 = true := by decide +kernel
theorem tested82957 : Done 82957 82960 := lane at82957
theorem at82960 : job kept 82960 = true := by decide +kernel
theorem tested82960 : Done 82960 82961 := one at82960
theorem at82961 : batch kept 82961 3 = true := by decide +kernel
theorem tested82961 : Done 82961 82964 := lane at82961
theorem at82964 : batch kept 82964 2 = true := by decide +kernel
theorem tested82964 : Done 82964 82966 := lane at82964
theorem at82966 : job kept 82966 = true := by decide +kernel
theorem tested82966 : Done 82966 82967 := one at82966
theorem at82967 : batch kept 82967 2 = true := by decide +kernel
theorem tested82967 : Done 82967 82969 := lane at82967
theorem at82969 : job kept 82969 = true := by decide +kernel
theorem tested82969 : Done 82969 82970 := one at82969
theorem at82970 : batch kept 82970 2 = true := by decide +kernel
theorem tested82970 : Done 82970 82972 := lane at82970
theorem at82972 : job kept 82972 = true := by decide +kernel
theorem tested82972 : Done 82972 82973 := one at82972
theorem at82973 : batch kept 82973 3 = true := by decide +kernel
theorem tested82973 : Done 82973 82976 := lane at82973
theorem at82976 : job kept 82976 = true := by decide +kernel
theorem tested82976 : Done 82976 82977 := one at82976
theorem at82977 : job kept 82977 = true := by decide +kernel
theorem tested82977 : Done 82977 82978 := one at82977
theorem at82978 : batch kept 82978 2 = true := by decide +kernel
theorem tested82978 : Done 82978 82980 := lane at82978
theorem at82980 : job kept 82980 = true := by decide +kernel
theorem tested82980 : Done 82980 82981 := one at82980
theorem at82981 : batch kept 82981 3 = true := by decide +kernel
theorem tested82981 : Done 82981 82984 := lane at82981
theorem at82984p0 : part 82984 0 = true := by decide +kernel
theorem at82984p1 : part 82984 1 = true := by decide +kernel
theorem at82984p2 : part 82984 2 = true := by decide +kernel
theorem at82984p3 : part 82984 3 = true := by decide +kernel
theorem tested82984 : Done 82984 82985 := one (join at82984p0 at82984p1 at82984p2 at82984p3)
theorem at82985 : job kept 82985 = true := by decide +kernel
theorem tested82985 : Done 82985 82986 := one at82985
theorem at82986 : job kept 82986 = true := by decide +kernel
theorem tested82986 : Done 82986 82987 := one at82986
theorem at82987 : batch kept 82987 3 = true := by decide +kernel
theorem tested82987 : Done 82987 82990 := lane at82987
theorem at82990 : batch kept 82990 2 = true := by decide +kernel
theorem tested82990 : Done 82990 82992 := lane at82990
theorem at82992 : job kept 82992 = true := by decide +kernel
theorem tested82992 : Done 82992 82993 := one at82992
theorem at82993 : job kept 82993 = true := by decide +kernel
theorem tested82993 : Done 82993 82994 := one at82993
theorem at82994 : batch kept 82994 2 = true := by decide +kernel
theorem tested82994 : Done 82994 82996 := lane at82994
theorem at82996 : job kept 82996 = true := by decide +kernel
theorem tested82996 : Done 82996 82997 := one at82996
theorem at82997 : batch kept 82997 3 = true := by decide +kernel
theorem tested82997 : Done 82997 83000 := lane at82997
theorem at83000 : job kept 83000 = true := by decide +kernel
theorem tested83000 : Done 83000 83001 := one at83000
theorem at83001 : job kept 83001 = true := by decide +kernel
theorem tested83001 : Done 83001 83002 := one at83001
theorem at83002 : batch kept 83002 2 = true := by decide +kernel
theorem tested83002 : Done 83002 83004 := lane at83002
theorem at83004 : job kept 83004 = true := by decide +kernel
theorem tested83004 : Done 83004 83005 := one at83004
theorem at83005 : batch kept 83005 3 = true := by decide +kernel
theorem tested83005 : Done 83005 83008 := lane at83005
theorem at83008 : job kept 83008 = true := by decide +kernel
theorem tested83008 : Done 83008 83009 := one at83008
theorem at83009 : batch kept 83009 2 = true := by decide +kernel
theorem tested83009 : Done 83009 83011 := lane at83009
theorem at83011 : batch kept 83011 3 = true := by decide +kernel
theorem tested83011 : Done 83011 83014 := lane at83011
theorem at83014 : job kept 83014 = true := by decide +kernel
theorem tested83014 : Done 83014 83015 := one at83014
theorem at83015 : batch kept 83015 2 = true := by decide +kernel
theorem tested83015 : Done 83015 83017 := lane at83015
theorem at83017 : job kept 83017 = true := by decide +kernel
theorem tested83017 : Done 83017 83018 := one at83017
theorem at83018 : batch kept 83018 2 = true := by decide +kernel
theorem tested83018 : Done 83018 83020 := lane at83018
theorem at83020 : job kept 83020 = true := by decide +kernel
theorem tested83020 : Done 83020 83021 := one at83020
theorem at83021 : batch kept 83021 3 = true := by decide +kernel
theorem tested83021 : Done 83021 83024 := lane at83021
theorem at83024 : batch kept 83024 2 = true := by decide +kernel
theorem tested83024 : Done 83024 83026 := lane at83024
theorem at83026 : job kept 83026 = true := by decide +kernel
theorem tested83026 : Done 83026 83027 := one at83026
theorem at83027 : batch kept 83027 2 = true := by decide +kernel
theorem tested83027 : Done 83027 83029 := lane at83027
theorem at83029 : batch kept 83029 2 = true := by decide +kernel
theorem tested83029 : Done 83029 83031 := lane at83029
theorem at83031 : batch kept 83031 2 = true := by decide +kernel
theorem tested83031 : Done 83031 83033 := lane at83031
theorem at83033 : batch kept 83033 2 = true := by decide +kernel
theorem tested83033 : Done 83033 83035 := lane at83033
theorem at83035 : batch kept 83035 2 = true := by decide +kernel
theorem tested83035 : Done 83035 83037 := lane at83035
theorem at83037 : batch kept 83037 3 = true := by decide +kernel
theorem tested83037 : Done 83037 83040 := lane at83037
theorem at83040 : job kept 83040 = true := by decide +kernel
theorem tested83040 : Done 83040 83041 := one at83040
theorem at83041 : job kept 83041 = true := by decide +kernel
theorem tested83041 : Done 83041 83042 := one at83041
theorem at83042 : batch kept 83042 2 = true := by decide +kernel
theorem tested83042 : Done 83042 83044 := lane at83042
theorem at83044 : job kept 83044 = true := by decide +kernel
theorem tested83044 : Done 83044 83045 := one at83044
theorem at83045 : batch kept 83045 4 = true := by decide +kernel
theorem tested83045 : Done 83045 83049 := lane at83045
theorem at83049p0 : part 83049 0 = true := by decide +kernel
theorem at83049p1 : part 83049 1 = true := by decide +kernel
theorem at83049p2 : part 83049 2 = true := by decide +kernel
theorem at83049p3 : part 83049 3 = true := by decide +kernel
theorem tested83049 : Done 83049 83050 := one (join at83049p0 at83049p1 at83049p2 at83049p3)
theorem at83050 : job kept 83050 = true := by decide +kernel
theorem tested83050 : Done 83050 83051 := one at83050
theorem at83051 : batch kept 83051 4 = true := by decide +kernel
theorem tested83051 : Done 83051 83055 := lane at83051
theorem at83055 : job kept 83055 = true := by decide +kernel
theorem tested83055 : Done 83055 83056 := one at83055
theorem at83056p0 : part 83056 0 = true := by decide +kernel
theorem at83056p1 : part 83056 1 = true := by decide +kernel
theorem at83056p2 : part 83056 2 = true := by decide +kernel
theorem at83056p3 : part 83056 3 = true := by decide +kernel
theorem tested83056 : Done 83056 83057 := one (join at83056p0 at83056p1 at83056p2 at83056p3)

theorem page82602 : Done 82602 83057 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested82602 tested82605) (pair tested82606 tested82607)) (pair (pair tested82609 tested82610) (pair tested82612 tested82614))) (pair (pair (pair tested82615 tested82617) (pair tested82618 tested82620)) (pair (pair tested82621 tested82624) (pair tested82625 (pair tested82627 tested82630))))) (pair (pair (pair (pair tested82631 tested82633) (pair tested82634 tested82636)) (pair (pair tested82637 tested82641) (pair tested82642 tested82644))) (pair (pair (pair tested82645 tested82648) (pair tested82649 tested82651)) (pair (pair tested82653 tested82654) (pair tested82655 (pair tested82657 tested82658)))))) (pair (pair (pair (pair (pair tested82660 tested82661) (pair tested82664 tested82665)) (pair (pair tested82666 tested82668) (pair tested82669 tested82671))) (pair (pair (pair tested82672 tested82673) (pair tested82676 tested82678)) (pair (pair tested82680 tested82681) (pair tested82682 (pair tested82684 tested82685))))) (pair (pair (pair (pair tested82687 tested82689) (pair tested82690 tested82691)) (pair (pair tested82693 tested82696) (pair tested82697 tested82699))) (pair (pair (pair tested82700 tested82703) (pair tested82704 tested82705)) (pair (pair tested82706 tested82708) (pair tested82710 (pair tested82711 tested82713))))))) (pair (pair (pair (pair (pair (pair tested82714 tested82715) (pair tested82717 tested82720)) (pair (pair tested82721 tested82724) (pair tested82726 tested82728))) (pair (pair (pair tested82729 tested82730) (pair tested82732 tested82733)) (pair (pair tested82734 tested82735) (pair tested82737 (pair tested82739 tested82741))))) (pair (pair (pair (pair tested82743 tested82744) (pair tested82745 tested82746)) (pair (pair tested82748 tested82750) (pair tested82752 tested82753))) (pair (pair (pair tested82754 tested82756) (pair tested82757 tested82760)) (pair (pair tested82761 tested82762) (pair tested82764 (pair tested82765 tested82768)))))) (pair (pair (pair (pair (pair tested82769 tested82770) (pair tested82771 tested82774)) (pair (pair tested82775 tested82776) (pair tested82777 tested82778))) (pair (pair (pair tested82780 tested82781) (pair tested82784 tested82785)) (pair (pair tested82786 tested82788) (pair tested82789 (pair tested82791 tested82792))))) (pair (pair (pair (pair tested82794 tested82795) (pair tested82797 tested82798)) (pair (pair tested82800 tested82801) (pair tested82802 (pair tested82804 tested82805)))) (pair (pair (pair tested82808 tested82809) (pair tested82810 tested82812)) (pair (pair tested82815 tested82816) (pair tested82817 (pair tested82819 tested82821)))))))) (pair (pair (pair (pair (pair (pair (pair tested82824 tested82825) (pair tested82826 tested82828)) (pair (pair tested82830 tested82831) (pair tested82833 tested82834))) (pair (pair (pair tested82836 tested82837) (pair tested82840 tested82841)) (pair (pair tested82844 tested82846) (pair tested82847 (pair tested82849 tested82850))))) (pair (pair (pair (pair tested82852 tested82854) (pair tested82855 tested82857)) (pair (pair tested82858 tested82860) (pair tested82861 tested82864))) (pair (pair (pair tested82865 tested82867) (pair tested82870 tested82872)) (pair (pair tested82873 tested82874) (pair tested82876 (pair tested82877 tested82879)))))) (pair (pair (pair (pair (pair tested82881 tested82882) (pair tested82884 tested82885)) (pair (pair tested82888 tested82889) (pair tested82891 tested82894))) (pair (pair (pair tested82895 tested82896) (pair tested82897 tested82898)) (pair (pair tested82900 tested82901) (pair tested82904 (pair tested82905 tested82906))))) (pair (pair (pair (pair tested82908 tested82909) (pair tested82911 tested82913)) (pair (pair tested82914 tested82915) (pair tested82918 tested82920))) (pair (pair (pair tested82921 tested82922) (pair tested82924 tested82925)) (pair (pair tested82929 tested82930) (pair tested82931 (pair tested82934 tested82936))))))) (pair (pair (pair (pair (pair (pair tested82937 tested82939) (pair tested82942 tested82944)) (pair (pair tested82945 tested82946) (pair tested82948 tested82950))) (pair (pair (pair tested82951 tested82953) (pair tested82954 tested82956)) (pair (pair tested82957 tested82960) (pair tested82961 (pair tested82964 tested82966))))) (pair (pair (pair (pair tested82967 tested82969) (pair tested82970 tested82972)) (pair (pair tested82973 tested82976) (pair tested82977 tested82978))) (pair (pair (pair tested82980 tested82981) (pair tested82984 tested82985)) (pair (pair tested82986 tested82987) (pair tested82990 (pair tested82992 tested82993)))))) (pair (pair (pair (pair (pair tested82994 tested82996) (pair tested82997 tested83000)) (pair (pair tested83001 tested83002) (pair tested83004 tested83005))) (pair (pair (pair tested83008 tested83009) (pair tested83011 tested83014)) (pair (pair tested83015 tested83017) (pair tested83018 (pair tested83020 tested83021))))) (pair (pair (pair (pair tested83024 tested83026) (pair tested83027 tested83029)) (pair (pair tested83031 tested83033) (pair tested83035 (pair tested83037 tested83040)))) (pair (pair (pair tested83041 tested83042) (pair tested83044 tested83045)) (pair (pair tested83049 tested83050) (pair tested83051 (pair tested83055 tested83056)))))))))

end A366724.Junco
#print axioms A366724.Junco.page82602
