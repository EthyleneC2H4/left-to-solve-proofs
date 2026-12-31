import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at5746p0 : part 5746 0 = true := by decide +kernel
theorem at5746p1 : part 5746 1 = true := by decide +kernel
theorem at5746p2 : part 5746 2 = true := by decide +kernel
theorem at5746p3 : part 5746 3 = true := by decide +kernel
theorem tested5746 : Done 5746 5747 := one (join at5746p0 at5746p1 at5746p2 at5746p3)
theorem at5747 : job kept 5747 = true := by decide +kernel
theorem tested5747 : Done 5747 5748 := one at5747
theorem at5748 : job kept 5748 = true := by decide +kernel
theorem tested5748 : Done 5748 5749 := one at5748
theorem at5749 : job kept 5749 = true := by decide +kernel
theorem tested5749 : Done 5749 5750 := one at5749
theorem at5750 : batch kept 5750 2 = true := by decide +kernel
theorem tested5750 : Done 5750 5752 := lane at5750
theorem at5752 : job kept 5752 = true := by decide +kernel
theorem tested5752 : Done 5752 5753 := one at5752
theorem at5753 : job kept 5753 = true := by decide +kernel
theorem tested5753 : Done 5753 5754 := one at5753
theorem at5754 : job kept 5754 = true := by decide +kernel
theorem tested5754 : Done 5754 5755 := one at5754
theorem at5755 : job kept 5755 = true := by decide +kernel
theorem tested5755 : Done 5755 5756 := one at5755
theorem at5756 : job kept 5756 = true := by decide +kernel
theorem tested5756 : Done 5756 5757 := one at5756
theorem at5757 : job kept 5757 = true := by decide +kernel
theorem tested5757 : Done 5757 5758 := one at5757
theorem at5758 : job kept 5758 = true := by decide +kernel
theorem tested5758 : Done 5758 5759 := one at5758
theorem at5759 : job kept 5759 = true := by decide +kernel
theorem tested5759 : Done 5759 5760 := one at5759
theorem at5760 : job kept 5760 = true := by decide +kernel
theorem tested5760 : Done 5760 5761 := one at5760
theorem at5761p0 : part 5761 0 = true := by decide +kernel
theorem at5761p1 : part 5761 1 = true := by decide +kernel
theorem at5761p2 : part 5761 2 = true := by decide +kernel
theorem at5761p3 : part 5761 3 = true := by decide +kernel
theorem tested5761 : Done 5761 5762 := one (join at5761p0 at5761p1 at5761p2 at5761p3)
theorem at5762 : batch kept 5762 2 = true := by decide +kernel
theorem tested5762 : Done 5762 5764 := lane at5762
theorem at5764p0 : part 5764 0 = true := by decide +kernel
theorem at5764p1 : part 5764 1 = true := by decide +kernel
theorem at5764p2 : part 5764 2 = true := by decide +kernel
theorem at5764p3 : part 5764 3 = true := by decide +kernel
theorem tested5764 : Done 5764 5765 := one (join at5764p0 at5764p1 at5764p2 at5764p3)
theorem at5765 : job kept 5765 = true := by decide +kernel
theorem tested5765 : Done 5765 5766 := one at5765
theorem at5766 : job kept 5766 = true := by decide +kernel
theorem tested5766 : Done 5766 5767 := one at5766
theorem at5767 : job kept 5767 = true := by decide +kernel
theorem tested5767 : Done 5767 5768 := one at5767
theorem at5768 : job kept 5768 = true := by decide +kernel
theorem tested5768 : Done 5768 5769 := one at5768
theorem at5769p0 : part 5769 0 = true := by decide +kernel
theorem at5769p1 : part 5769 1 = true := by decide +kernel
theorem at5769p2 : part 5769 2 = true := by decide +kernel
theorem at5769p3 : part 5769 3 = true := by decide +kernel
theorem tested5769 : Done 5769 5770 := one (join at5769p0 at5769p1 at5769p2 at5769p3)
theorem at5770p0 : part 5770 0 = true := by decide +kernel
theorem at5770p1 : part 5770 1 = true := by decide +kernel
theorem at5770p2 : part 5770 2 = true := by decide +kernel
theorem at5770p3 : part 5770 3 = true := by decide +kernel
theorem tested5770 : Done 5770 5771 := one (join at5770p0 at5770p1 at5770p2 at5770p3)
theorem at5771 : batch kept 5771 2 = true := by decide +kernel
theorem tested5771 : Done 5771 5773 := lane at5771
theorem at5773 : batch kept 5773 2 = true := by decide +kernel
theorem tested5773 : Done 5773 5775 := lane at5773
theorem at5775 : job kept 5775 = true := by decide +kernel
theorem tested5775 : Done 5775 5776 := one at5775
theorem at5776p0 : part 5776 0 = true := by decide +kernel
theorem at5776p1 : part 5776 1 = true := by decide +kernel
theorem at5776p2 : part 5776 2 = true := by decide +kernel
theorem at5776p3 : part 5776 3 = true := by decide +kernel
theorem tested5776 : Done 5776 5777 := one (join at5776p0 at5776p1 at5776p2 at5776p3)
theorem at5777 : job kept 5777 = true := by decide +kernel
theorem tested5777 : Done 5777 5778 := one at5777
theorem at5778 : job kept 5778 = true := by decide +kernel
theorem tested5778 : Done 5778 5779 := one at5778
theorem at5779 : job kept 5779 = true := by decide +kernel
theorem tested5779 : Done 5779 5780 := one at5779
theorem at5780 : job kept 5780 = true := by decide +kernel
theorem tested5780 : Done 5780 5781 := one at5780
theorem at5781 : job kept 5781 = true := by decide +kernel
theorem tested5781 : Done 5781 5782 := one at5781
theorem at5782 : job kept 5782 = true := by decide +kernel
theorem tested5782 : Done 5782 5783 := one at5782
theorem at5783 : job kept 5783 = true := by decide +kernel
theorem tested5783 : Done 5783 5784 := one at5783
theorem at5784p0 : part 5784 0 = true := by decide +kernel
theorem at5784p1 : part 5784 1 = true := by decide +kernel
theorem at5784p2 : part 5784 2 = true := by decide +kernel
theorem at5784p3 : part 5784 3 = true := by decide +kernel
theorem tested5784 : Done 5784 5785 := one (join at5784p0 at5784p1 at5784p2 at5784p3)
theorem at5785p0 : part 5785 0 = true := by decide +kernel
theorem at5785p1 : part 5785 1 = true := by decide +kernel
theorem at5785p2 : part 5785 2 = true := by decide +kernel
theorem at5785p3 : part 5785 3 = true := by decide +kernel
theorem tested5785 : Done 5785 5786 := one (join at5785p0 at5785p1 at5785p2 at5785p3)
theorem at5786 : batch kept 5786 2 = true := by decide +kernel
theorem tested5786 : Done 5786 5788 := lane at5786
theorem at5788p0 : part 5788 0 = true := by decide +kernel
theorem at5788p1 : part 5788 1 = true := by decide +kernel
theorem at5788p2 : part 5788 2 = true := by decide +kernel
theorem at5788p3 : part 5788 3 = true := by decide +kernel
theorem tested5788 : Done 5788 5789 := one (join at5788p0 at5788p1 at5788p2 at5788p3)
theorem at5789 : job kept 5789 = true := by decide +kernel
theorem tested5789 : Done 5789 5790 := one at5789
theorem at5790 : job kept 5790 = true := by decide +kernel
theorem tested5790 : Done 5790 5791 := one at5790
theorem at5791 : job kept 5791 = true := by decide +kernel
theorem tested5791 : Done 5791 5792 := one at5791
theorem at5792 : job kept 5792 = true := by decide +kernel
theorem tested5792 : Done 5792 5793 := one at5792
theorem at5793 : job kept 5793 = true := by decide +kernel
theorem tested5793 : Done 5793 5794 := one at5793
theorem at5794 : job kept 5794 = true := by decide +kernel
theorem tested5794 : Done 5794 5795 := one at5794
theorem at5795 : job kept 5795 = true := by decide +kernel
theorem tested5795 : Done 5795 5796 := one at5795
theorem at5796 : job kept 5796 = true := by decide +kernel
theorem tested5796 : Done 5796 5797 := one at5796
theorem at5797 : job kept 5797 = true := by decide +kernel
theorem tested5797 : Done 5797 5798 := one at5797
theorem at5798 : batch kept 5798 2 = true := by decide +kernel
theorem tested5798 : Done 5798 5800 := lane at5798
theorem at5800p0 : part 5800 0 = true := by decide +kernel
theorem at5800p1 : part 5800 1 = true := by decide +kernel
theorem at5800p2 : part 5800 2 = true := by decide +kernel
theorem at5800p3 : part 5800 3 = true := by decide +kernel
theorem tested5800 : Done 5800 5801 := one (join at5800p0 at5800p1 at5800p2 at5800p3)
theorem at5801 : job kept 5801 = true := by decide +kernel
theorem tested5801 : Done 5801 5802 := one at5801
theorem at5802 : job kept 5802 = true := by decide +kernel
theorem tested5802 : Done 5802 5803 := one at5802
theorem at5803 : job kept 5803 = true := by decide +kernel
theorem tested5803 : Done 5803 5804 := one at5803
theorem at5804 : job kept 5804 = true := by decide +kernel
theorem tested5804 : Done 5804 5805 := one at5804
theorem at5805 : job kept 5805 = true := by decide +kernel
theorem tested5805 : Done 5805 5806 := one at5805
theorem at5806 : job kept 5806 = true := by decide +kernel
theorem tested5806 : Done 5806 5807 := one at5806
theorem at5807 : batch kept 5807 2 = true := by decide +kernel
theorem tested5807 : Done 5807 5809 := lane at5807
theorem at5809p0 : part 5809 0 = true := by decide +kernel
theorem at5809p1 : part 5809 1 = true := by decide +kernel
theorem at5809p2 : part 5809 2 = true := by decide +kernel
theorem at5809p3 : part 5809 3 = true := by decide +kernel
theorem tested5809 : Done 5809 5810 := one (join at5809p0 at5809p1 at5809p2 at5809p3)
theorem at5810 : job kept 5810 = true := by decide +kernel
theorem tested5810 : Done 5810 5811 := one at5810
theorem at5811 : job kept 5811 = true := by decide +kernel
theorem tested5811 : Done 5811 5812 := one at5811
theorem at5812p0 : part 5812 0 = true := by decide +kernel
theorem at5812p1 : part 5812 1 = true := by decide +kernel
theorem at5812p2 : part 5812 2 = true := by decide +kernel
theorem at5812p3 : part 5812 3 = true := by decide +kernel
theorem tested5812 : Done 5812 5813 := one (join at5812p0 at5812p1 at5812p2 at5812p3)
theorem at5813 : job kept 5813 = true := by decide +kernel
theorem tested5813 : Done 5813 5814 := one at5813
theorem at5814 : job kept 5814 = true := by decide +kernel
theorem tested5814 : Done 5814 5815 := one at5814
theorem at5815 : job kept 5815 = true := by decide +kernel
theorem tested5815 : Done 5815 5816 := one at5815
theorem at5816 : job kept 5816 = true := by decide +kernel
theorem tested5816 : Done 5816 5817 := one at5816
theorem at5817 : job kept 5817 = true := by decide +kernel
theorem tested5817 : Done 5817 5818 := one at5817
theorem at5818 : job kept 5818 = true := by decide +kernel
theorem tested5818 : Done 5818 5819 := one at5818
theorem at5819 : job kept 5819 = true := by decide +kernel
theorem tested5819 : Done 5819 5820 := one at5819
theorem at5820 : job kept 5820 = true := by decide +kernel
theorem tested5820 : Done 5820 5821 := one at5820
theorem at5821 : job kept 5821 = true := by decide +kernel
theorem tested5821 : Done 5821 5822 := one at5821
theorem at5822 : batch kept 5822 2 = true := by decide +kernel
theorem tested5822 : Done 5822 5824 := lane at5822
theorem at5824p0 : part 5824 0 = true := by decide +kernel
theorem at5824p1 : part 5824 1 = true := by decide +kernel
theorem at5824p2 : part 5824 2 = true := by decide +kernel
theorem at5824p3 : part 5824 3 = true := by decide +kernel
theorem tested5824 : Done 5824 5825 := one (join at5824p0 at5824p1 at5824p2 at5824p3)
theorem at5825 : job kept 5825 = true := by decide +kernel
theorem tested5825 : Done 5825 5826 := one at5825
theorem at5826 : job kept 5826 = true := by decide +kernel
theorem tested5826 : Done 5826 5827 := one at5826
theorem at5827 : batch kept 5827 2 = true := by decide +kernel
theorem tested5827 : Done 5827 5829 := lane at5827
theorem at5829 : job kept 5829 = true := by decide +kernel
theorem tested5829 : Done 5829 5830 := one at5829
theorem at5830p0 : part 5830 0 = true := by decide +kernel
theorem at5830p1 : part 5830 1 = true := by decide +kernel
theorem at5830p2 : part 5830 2 = true := by decide +kernel
theorem at5830p3 : part 5830 3 = true := by decide +kernel
theorem tested5830 : Done 5830 5831 := one (join at5830p0 at5830p1 at5830p2 at5830p3)
theorem at5831 : job kept 5831 = true := by decide +kernel
theorem tested5831 : Done 5831 5832 := one at5831
theorem at5832 : job kept 5832 = true := by decide +kernel
theorem tested5832 : Done 5832 5833 := one at5832
theorem at5833p0 : part 5833 0 = true := by decide +kernel
theorem at5833p1 : part 5833 1 = true := by decide +kernel
theorem at5833p2 : part 5833 2 = true := by decide +kernel
theorem at5833p3 : part 5833 3 = true := by decide +kernel
theorem tested5833 : Done 5833 5834 := one (join at5833p0 at5833p1 at5833p2 at5833p3)
theorem at5834 : batch kept 5834 2 = true := by decide +kernel
theorem tested5834 : Done 5834 5836 := lane at5834
theorem at5836p0 : part 5836 0 = true := by decide +kernel
theorem at5836p1 : part 5836 1 = true := by decide +kernel
theorem at5836p2 : part 5836 2 = true := by decide +kernel
theorem at5836p3 : part 5836 3 = true := by decide +kernel
theorem tested5836 : Done 5836 5837 := one (join at5836p0 at5836p1 at5836p2 at5836p3)
theorem at5837 : batch kept 5837 2 = true := by decide +kernel
theorem tested5837 : Done 5837 5839 := lane at5837
theorem at5839 : job kept 5839 = true := by decide +kernel
theorem tested5839 : Done 5839 5840 := one at5839
theorem at5840 : job kept 5840 = true := by decide +kernel
theorem tested5840 : Done 5840 5841 := one at5840
theorem at5841 : job kept 5841 = true := by decide +kernel
theorem tested5841 : Done 5841 5842 := one at5841
theorem at5842 : job kept 5842 = true := by decide +kernel
theorem tested5842 : Done 5842 5843 := one at5842
theorem at5843 : job kept 5843 = true := by decide +kernel
theorem tested5843 : Done 5843 5844 := one at5843
theorem at5844p0 : part 5844 0 = true := by decide +kernel
theorem at5844p1 : part 5844 1 = true := by decide +kernel
theorem at5844p2 : part 5844 2 = true := by decide +kernel
theorem at5844p3 : part 5844 3 = true := by decide +kernel
theorem tested5844 : Done 5844 5845 := one (join at5844p0 at5844p1 at5844p2 at5844p3)
theorem at5845 : job kept 5845 = true := by decide +kernel
theorem tested5845 : Done 5845 5846 := one at5845
theorem at5846 : job kept 5846 = true := by decide +kernel
theorem tested5846 : Done 5846 5847 := one at5846
theorem at5847 : job kept 5847 = true := by decide +kernel
theorem tested5847 : Done 5847 5848 := one at5847
theorem at5848 : job kept 5848 = true := by decide +kernel
theorem tested5848 : Done 5848 5849 := one at5848
theorem at5849 : job kept 5849 = true := by decide +kernel
theorem tested5849 : Done 5849 5850 := one at5849
theorem at5850 : job kept 5850 = true := by decide +kernel
theorem tested5850 : Done 5850 5851 := one at5850
theorem at5851 : job kept 5851 = true := by decide +kernel
theorem tested5851 : Done 5851 5852 := one at5851
theorem at5852 : batch kept 5852 2 = true := by decide +kernel
theorem tested5852 : Done 5852 5854 := lane at5852
theorem at5854p0 : part 5854 0 = true := by decide +kernel
theorem at5854p1 : part 5854 1 = true := by decide +kernel
theorem at5854p2 : part 5854 2 = true := by decide +kernel
theorem at5854p3 : part 5854 3 = true := by decide +kernel
theorem tested5854 : Done 5854 5855 := one (join at5854p0 at5854p1 at5854p2 at5854p3)
theorem at5855 : job kept 5855 = true := by decide +kernel
theorem tested5855 : Done 5855 5856 := one at5855
theorem at5856 : job kept 5856 = true := by decide +kernel
theorem tested5856 : Done 5856 5857 := one at5856
theorem at5857 : job kept 5857 = true := by decide +kernel
theorem tested5857 : Done 5857 5858 := one at5857
theorem at5858 : batch kept 5858 2 = true := by decide +kernel
theorem tested5858 : Done 5858 5860 := lane at5858
theorem at5860p0 : part 5860 0 = true := by decide +kernel
theorem at5860p1 : part 5860 1 = true := by decide +kernel
theorem at5860p2 : part 5860 2 = true := by decide +kernel
theorem at5860p3 : part 5860 3 = true := by decide +kernel
theorem tested5860 : Done 5860 5861 := one (join at5860p0 at5860p1 at5860p2 at5860p3)
theorem at5861 : batch kept 5861 2 = true := by decide +kernel
theorem tested5861 : Done 5861 5863 := lane at5861
theorem at5863 : batch kept 5863 2 = true := by decide +kernel
theorem tested5863 : Done 5863 5865 := lane at5863
theorem at5865p0 : part 5865 0 = true := by decide +kernel
theorem at5865p1 : part 5865 1 = true := by decide +kernel
theorem at5865p2 : part 5865 2 = true := by decide +kernel
theorem at5865p3 : part 5865 3 = true := by decide +kernel
theorem tested5865 : Done 5865 5866 := one (join at5865p0 at5865p1 at5865p2 at5865p3)
theorem at5866 : job kept 5866 = true := by decide +kernel
theorem tested5866 : Done 5866 5867 := one at5866
theorem at5867 : job kept 5867 = true := by decide +kernel
theorem tested5867 : Done 5867 5868 := one at5867
theorem at5868 : job kept 5868 = true := by decide +kernel
theorem tested5868 : Done 5868 5869 := one at5868
theorem at5869 : job kept 5869 = true := by decide +kernel
theorem tested5869 : Done 5869 5870 := one at5869
theorem at5870 : batch kept 5870 2 = true := by decide +kernel
theorem tested5870 : Done 5870 5872 := lane at5870
theorem at5872p0 : part 5872 0 = true := by decide +kernel
theorem at5872p1 : part 5872 1 = true := by decide +kernel
theorem at5872p2 : part 5872 2 = true := by decide +kernel
theorem at5872p3 : part 5872 3 = true := by decide +kernel
theorem tested5872 : Done 5872 5873 := one (join at5872p0 at5872p1 at5872p2 at5872p3)
theorem at5873 : job kept 5873 = true := by decide +kernel
theorem tested5873 : Done 5873 5874 := one at5873
theorem at5874p0 : part 5874 0 = true := by decide +kernel
theorem at5874p1 : part 5874 1 = true := by decide +kernel
theorem at5874p2 : part 5874 2 = true := by decide +kernel
theorem at5874p3 : part 5874 3 = true := by decide +kernel
theorem tested5874 : Done 5874 5875 := one (join at5874p0 at5874p1 at5874p2 at5874p3)
theorem at5875 : job kept 5875 = true := by decide +kernel
theorem tested5875 : Done 5875 5876 := one at5875
theorem at5876 : batch kept 5876 2 = true := by decide +kernel
theorem tested5876 : Done 5876 5878 := lane at5876
theorem at5878 : job kept 5878 = true := by decide +kernel
theorem tested5878 : Done 5878 5879 := one at5878
theorem at5879 : job kept 5879 = true := by decide +kernel
theorem tested5879 : Done 5879 5880 := one at5879
theorem at5880 : job kept 5880 = true := by decide +kernel
theorem tested5880 : Done 5880 5881 := one at5880
theorem at5881p0 : part 5881 0 = true := by decide +kernel
theorem at5881p1 : part 5881 1 = true := by decide +kernel
theorem at5881p2 : part 5881 2 = true := by decide +kernel
theorem at5881p3 : part 5881 3 = true := by decide +kernel
theorem tested5881 : Done 5881 5882 := one (join at5881p0 at5881p1 at5881p2 at5881p3)
theorem at5882 : batch kept 5882 2 = true := by decide +kernel
theorem tested5882 : Done 5882 5884 := lane at5882
theorem at5884p0 : part 5884 0 = true := by decide +kernel
theorem at5884p1 : part 5884 1 = true := by decide +kernel
theorem at5884p2 : part 5884 2 = true := by decide +kernel
theorem at5884p3 : part 5884 3 = true := by decide +kernel
theorem tested5884 : Done 5884 5885 := one (join at5884p0 at5884p1 at5884p2 at5884p3)
theorem at5885 : job kept 5885 = true := by decide +kernel
theorem tested5885 : Done 5885 5886 := one at5885
theorem at5886 : job kept 5886 = true := by decide +kernel
theorem tested5886 : Done 5886 5887 := one at5886
theorem at5887 : batch kept 5887 2 = true := by decide +kernel
theorem tested5887 : Done 5887 5889 := lane at5887
theorem at5889p0 : part 5889 0 = true := by decide +kernel
theorem at5889p1 : part 5889 1 = true := by decide +kernel
theorem at5889p2 : part 5889 2 = true := by decide +kernel
theorem at5889p3 : part 5889 3 = true := by decide +kernel
theorem tested5889 : Done 5889 5890 := one (join at5889p0 at5889p1 at5889p2 at5889p3)
theorem at5890 : job kept 5890 = true := by decide +kernel
theorem tested5890 : Done 5890 5891 := one at5890
theorem at5891 : job kept 5891 = true := by decide +kernel
theorem tested5891 : Done 5891 5892 := one at5891
theorem at5892 : job kept 5892 = true := by decide +kernel
theorem tested5892 : Done 5892 5893 := one at5892
theorem at5893 : job kept 5893 = true := by decide +kernel
theorem tested5893 : Done 5893 5894 := one at5893
theorem at5894 : batch kept 5894 2 = true := by decide +kernel
theorem tested5894 : Done 5894 5896 := lane at5894
theorem at5896p0 : part 5896 0 = true := by decide +kernel
theorem at5896p1 : part 5896 1 = true := by decide +kernel
theorem at5896p2 : part 5896 2 = true := by decide +kernel
theorem at5896p3 : part 5896 3 = true := by decide +kernel
theorem tested5896 : Done 5896 5897 := one (join at5896p0 at5896p1 at5896p2 at5896p3)
theorem at5897 : batch kept 5897 2 = true := by decide +kernel
theorem tested5897 : Done 5897 5899 := lane at5897
theorem at5899 : job kept 5899 = true := by decide +kernel
theorem tested5899 : Done 5899 5900 := one at5899
theorem at5900 : job kept 5900 = true := by decide +kernel
theorem tested5900 : Done 5900 5901 := one at5900
theorem at5901 : job kept 5901 = true := by decide +kernel
theorem tested5901 : Done 5901 5902 := one at5901
theorem at5902 : job kept 5902 = true := by decide +kernel
theorem tested5902 : Done 5902 5903 := one at5902
theorem at5903 : job kept 5903 = true := by decide +kernel
theorem tested5903 : Done 5903 5904 := one at5903
theorem at5904 : job kept 5904 = true := by decide +kernel
theorem tested5904 : Done 5904 5905 := one at5904
theorem at5905p0 : part 5905 0 = true := by decide +kernel
theorem at5905p1 : part 5905 1 = true := by decide +kernel
theorem at5905p2 : part 5905 2 = true := by decide +kernel
theorem at5905p3 : part 5905 3 = true := by decide +kernel
theorem tested5905 : Done 5905 5906 := one (join at5905p0 at5905p1 at5905p2 at5905p3)
theorem at5906 : batch kept 5906 2 = true := by decide +kernel
theorem tested5906 : Done 5906 5908 := lane at5906
theorem at5908 : job kept 5908 = true := by decide +kernel
theorem tested5908 : Done 5908 5909 := one at5908
theorem at5909 : job kept 5909 = true := by decide +kernel
theorem tested5909 : Done 5909 5910 := one at5909
theorem at5910 : job kept 5910 = true := by decide +kernel
theorem tested5910 : Done 5910 5911 := one at5910
theorem at5911 : job kept 5911 = true := by decide +kernel
theorem tested5911 : Done 5911 5912 := one at5911
theorem at5912 : job kept 5912 = true := by decide +kernel
theorem tested5912 : Done 5912 5913 := one at5912
theorem at5913 : job kept 5913 = true := by decide +kernel
theorem tested5913 : Done 5913 5914 := one at5913
theorem at5914p0 : part 5914 0 = true := by decide +kernel
theorem at5914p1 : part 5914 1 = true := by decide +kernel
theorem at5914p2 : part 5914 2 = true := by decide +kernel
theorem at5914p3 : part 5914 3 = true := by decide +kernel
theorem tested5914 : Done 5914 5915 := one (join at5914p0 at5914p1 at5914p2 at5914p3)
theorem at5915 : job kept 5915 = true := by decide +kernel
theorem tested5915 : Done 5915 5916 := one at5915
theorem at5916p0 : part 5916 0 = true := by decide +kernel
theorem at5916p1 : part 5916 1 = true := by decide +kernel
theorem at5916p2 : part 5916 2 = true := by decide +kernel
theorem at5916p3 : part 5916 3 = true := by decide +kernel
theorem tested5916 : Done 5916 5917 := one (join at5916p0 at5916p1 at5916p2 at5916p3)
theorem at5917 : batch kept 5917 2 = true := by decide +kernel
theorem tested5917 : Done 5917 5919 := lane at5917
theorem at5919 : job kept 5919 = true := by decide +kernel
theorem tested5919 : Done 5919 5920 := one at5919
theorem at5920p0 : part 5920 0 = true := by decide +kernel
theorem at5920p1 : part 5920 1 = true := by decide +kernel
theorem at5920p2 : part 5920 2 = true := by decide +kernel
theorem at5920p3 : part 5920 3 = true := by decide +kernel
theorem tested5920 : Done 5920 5921 := one (join at5920p0 at5920p1 at5920p2 at5920p3)
theorem at5921 : job kept 5921 = true := by decide +kernel
theorem tested5921 : Done 5921 5922 := one at5921
theorem at5922 : job kept 5922 = true := by decide +kernel
theorem tested5922 : Done 5922 5923 := one at5922
theorem at5923 : job kept 5923 = true := by decide +kernel
theorem tested5923 : Done 5923 5924 := one at5923
theorem at5924 : job kept 5924 = true := by decide +kernel
theorem tested5924 : Done 5924 5925 := one at5924
theorem at5925 : job kept 5925 = true := by decide +kernel
theorem tested5925 : Done 5925 5926 := one at5925
theorem at5926 : job kept 5926 = true := by decide +kernel
theorem tested5926 : Done 5926 5927 := one at5926
theorem at5927 : job kept 5927 = true := by decide +kernel
theorem tested5927 : Done 5927 5928 := one at5927
theorem at5928 : job kept 5928 = true := by decide +kernel
theorem tested5928 : Done 5928 5929 := one at5928
theorem at5929p0 : part 5929 0 = true := by decide +kernel
theorem at5929p1 : part 5929 1 = true := by decide +kernel
theorem at5929p2 : part 5929 2 = true := by decide +kernel
theorem at5929p3 : part 5929 3 = true := by decide +kernel
theorem tested5929 : Done 5929 5930 := one (join at5929p0 at5929p1 at5929p2 at5929p3)
theorem at5930 : job kept 5930 = true := by decide +kernel
theorem tested5930 : Done 5930 5931 := one at5930
theorem at5931 : job kept 5931 = true := by decide +kernel
theorem tested5931 : Done 5931 5932 := one at5931
theorem at5932 : job kept 5932 = true := by decide +kernel
theorem tested5932 : Done 5932 5933 := one at5932
theorem at5933 : job kept 5933 = true := by decide +kernel
theorem tested5933 : Done 5933 5934 := one at5933
theorem at5934 : job kept 5934 = true := by decide +kernel
theorem tested5934 : Done 5934 5935 := one at5934
theorem at5935 : job kept 5935 = true := by decide +kernel
theorem tested5935 : Done 5935 5936 := one at5935
theorem at5936 : job kept 5936 = true := by decide +kernel
theorem tested5936 : Done 5936 5937 := one at5936
theorem at5937p0 : part 5937 0 = true := by decide +kernel
theorem at5937p1 : part 5937 1 = true := by decide +kernel
theorem at5937p2 : part 5937 2 = true := by decide +kernel
theorem at5937p3 : part 5937 3 = true := by decide +kernel
theorem tested5937 : Done 5937 5938 := one (join at5937p0 at5937p1 at5937p2 at5937p3)
theorem at5938 : job kept 5938 = true := by decide +kernel
theorem tested5938 : Done 5938 5939 := one at5938
theorem at5939 : job kept 5939 = true := by decide +kernel
theorem tested5939 : Done 5939 5940 := one at5939
theorem at5940 : job kept 5940 = true := by decide +kernel
theorem tested5940 : Done 5940 5941 := one at5940
theorem at5941 : job kept 5941 = true := by decide +kernel
theorem tested5941 : Done 5941 5942 := one at5941
theorem at5942 : batch kept 5942 2 = true := by decide +kernel
theorem tested5942 : Done 5942 5944 := lane at5942
theorem at5944p0 : part 5944 0 = true := by decide +kernel
theorem at5944p1 : part 5944 1 = true := by decide +kernel
theorem at5944p2 : part 5944 2 = true := by decide +kernel
theorem at5944p3 : part 5944 3 = true := by decide +kernel
theorem tested5944 : Done 5944 5945 := one (join at5944p0 at5944p1 at5944p2 at5944p3)
theorem at5945 : job kept 5945 = true := by decide +kernel
theorem tested5945 : Done 5945 5946 := one at5945
theorem at5946 : job kept 5946 = true := by decide +kernel
theorem tested5946 : Done 5946 5947 := one at5946
theorem at5947 : batch kept 5947 2 = true := by decide +kernel
theorem tested5947 : Done 5947 5949 := lane at5947
theorem at5949 : job kept 5949 = true := by decide +kernel
theorem tested5949 : Done 5949 5950 := one at5949
theorem at5950 : job kept 5950 = true := by decide +kernel
theorem tested5950 : Done 5950 5951 := one at5950
theorem at5951 : job kept 5951 = true := by decide +kernel
theorem tested5951 : Done 5951 5952 := one at5951
theorem at5952 : job kept 5952 = true := by decide +kernel
theorem tested5952 : Done 5952 5953 := one at5952
theorem at5953 : job kept 5953 = true := by decide +kernel
theorem tested5953 : Done 5953 5954 := one at5953
theorem at5954 : batch kept 5954 2 = true := by decide +kernel
theorem tested5954 : Done 5954 5956 := lane at5954
theorem at5956p0 : part 5956 0 = true := by decide +kernel
theorem at5956p1 : part 5956 1 = true := by decide +kernel
theorem at5956p2 : part 5956 2 = true := by decide +kernel
theorem at5956p3 : part 5956 3 = true := by decide +kernel
theorem tested5956 : Done 5956 5957 := one (join at5956p0 at5956p1 at5956p2 at5956p3)
theorem at5957 : batch kept 5957 2 = true := by decide +kernel
theorem tested5957 : Done 5957 5959 := lane at5957
theorem at5959 : job kept 5959 = true := by decide +kernel
theorem tested5959 : Done 5959 5960 := one at5959
theorem at5960 : job kept 5960 = true := by decide +kernel
theorem tested5960 : Done 5960 5961 := one at5960
theorem at5961 : job kept 5961 = true := by decide +kernel
theorem tested5961 : Done 5961 5962 := one at5961

theorem page5746 : Done 5746 5962 :=
  (pair (pair (pair (pair (pair (pair (pair tested5746 tested5747) (pair tested5748 (pair tested5749 tested5750))) (pair (pair tested5752 (pair tested5753 tested5754)) (pair tested5755 (pair tested5756 tested5757)))) (pair (pair (pair tested5758 (pair tested5759 tested5760)) (pair tested5761 (pair tested5762 tested5764))) (pair (pair tested5765 (pair tested5766 tested5767)) (pair tested5768 (pair tested5769 tested5770))))) (pair (pair (pair (pair tested5771 (pair tested5773 tested5775)) (pair tested5776 (pair tested5777 tested5778))) (pair (pair tested5779 (pair tested5780 tested5781)) (pair tested5782 (pair tested5783 tested5784)))) (pair (pair (pair tested5785 (pair tested5786 tested5788)) (pair tested5789 (pair tested5790 tested5791))) (pair (pair tested5792 (pair tested5793 tested5794)) (pair tested5795 (pair tested5796 tested5797)))))) (pair (pair (pair (pair (pair tested5798 tested5800) (pair tested5801 (pair tested5802 tested5803))) (pair (pair tested5804 (pair tested5805 tested5806)) (pair tested5807 (pair tested5809 tested5810)))) (pair (pair (pair tested5811 (pair tested5812 tested5813)) (pair tested5814 (pair tested5815 tested5816))) (pair (pair tested5817 (pair tested5818 tested5819)) (pair tested5820 (pair tested5821 tested5822))))) (pair (pair (pair (pair tested5824 (pair tested5825 tested5826)) (pair tested5827 (pair tested5829 tested5830))) (pair (pair tested5831 (pair tested5832 tested5833)) (pair tested5834 (pair tested5836 tested5837)))) (pair (pair (pair tested5839 (pair tested5840 tested5841)) (pair tested5842 (pair tested5843 tested5844))) (pair (pair tested5845 (pair tested5846 tested5847)) (pair tested5848 (pair tested5849 tested5850))))))) (pair (pair (pair (pair (pair (pair tested5851 tested5852) (pair tested5854 (pair tested5855 tested5856))) (pair (pair tested5857 (pair tested5858 tested5860)) (pair tested5861 (pair tested5863 tested5865)))) (pair (pair (pair tested5866 (pair tested5867 tested5868)) (pair tested5869 (pair tested5870 tested5872))) (pair (pair tested5873 (pair tested5874 tested5875)) (pair tested5876 (pair tested5878 tested5879))))) (pair (pair (pair (pair tested5880 (pair tested5881 tested5882)) (pair tested5884 (pair tested5885 tested5886))) (pair (pair tested5887 (pair tested5889 tested5890)) (pair tested5891 (pair tested5892 tested5893)))) (pair (pair (pair tested5894 (pair tested5896 tested5897)) (pair tested5899 (pair tested5900 tested5901))) (pair (pair tested5902 (pair tested5903 tested5904)) (pair tested5905 (pair tested5906 tested5908)))))) (pair (pair (pair (pair (pair tested5909 (pair tested5910 tested5911)) (pair tested5912 (pair tested5913 tested5914))) (pair (pair tested5915 (pair tested5916 tested5917)) (pair tested5919 (pair tested5920 tested5921)))) (pair (pair (pair tested5922 (pair tested5923 tested5924)) (pair tested5925 (pair tested5926 tested5927))) (pair (pair tested5928 (pair tested5929 tested5930)) (pair tested5931 (pair tested5932 tested5933))))) (pair (pair (pair (pair tested5934 (pair tested5935 tested5936)) (pair tested5937 (pair tested5938 tested5939))) (pair (pair tested5940 (pair tested5941 tested5942)) (pair tested5944 (pair tested5945 tested5946)))) (pair (pair (pair tested5947 (pair tested5949 tested5950)) (pair tested5951 (pair tested5952 tested5953))) (pair (pair tested5954 (pair tested5956 tested5957)) (pair tested5959 (pair tested5960 tested5961))))))))

end A366724.Junco
#print axioms A366724.Junco.page5746
