import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at81713 : batch kept 81713 2 = true := by decide +kernel
theorem tested81713 : Done 81713 81715 := lane at81713
theorem at81715 : batch kept 81715 3 = true := by decide +kernel
theorem tested81715 : Done 81715 81718 := lane at81715
theorem at81718 : batch kept 81718 2 = true := by decide +kernel
theorem tested81718 : Done 81718 81720 := lane at81718
theorem at81720 : job kept 81720 = true := by decide +kernel
theorem tested81720 : Done 81720 81721 := one at81720
theorem at81721 : job kept 81721 = true := by decide +kernel
theorem tested81721 : Done 81721 81722 := one at81721
theorem at81722 : batch kept 81722 2 = true := by decide +kernel
theorem tested81722 : Done 81722 81724 := lane at81722
theorem at81724p0 : part 81724 0 = true := by decide +kernel
theorem at81724p1 : part 81724 1 = true := by decide +kernel
theorem at81724p2 : part 81724 2 = true := by decide +kernel
theorem at81724p3 : part 81724 3 = true := by decide +kernel
theorem tested81724 : Done 81724 81725 := one (join at81724p0 at81724p1 at81724p2 at81724p3)
theorem at81725 : job kept 81725 = true := by decide +kernel
theorem tested81725 : Done 81725 81726 := one at81725
theorem at81726 : job kept 81726 = true := by decide +kernel
theorem tested81726 : Done 81726 81727 := one at81726
theorem at81727 : batch kept 81727 2 = true := by decide +kernel
theorem tested81727 : Done 81727 81729 := lane at81727
theorem at81729 : job kept 81729 = true := by decide +kernel
theorem tested81729 : Done 81729 81730 := one at81729
theorem at81730 : batch kept 81730 2 = true := by decide +kernel
theorem tested81730 : Done 81730 81732 := lane at81730
theorem at81732 : batch kept 81732 2 = true := by decide +kernel
theorem tested81732 : Done 81732 81734 := lane at81732
theorem at81734 : batch kept 81734 2 = true := by decide +kernel
theorem tested81734 : Done 81734 81736 := lane at81734
theorem at81736 : job kept 81736 = true := by decide +kernel
theorem tested81736 : Done 81736 81737 := one at81736
theorem at81737 : batch kept 81737 2 = true := by decide +kernel
theorem tested81737 : Done 81737 81739 := lane at81737
theorem at81739 : batch kept 81739 2 = true := by decide +kernel
theorem tested81739 : Done 81739 81741 := lane at81739
theorem at81741 : batch kept 81741 3 = true := by decide +kernel
theorem tested81741 : Done 81741 81744 := lane at81741
theorem at81744 : job kept 81744 = true := by decide +kernel
theorem tested81744 : Done 81744 81745 := one at81744
theorem at81745p0 : part 81745 0 = true := by decide +kernel
theorem at81745p1 : part 81745 1 = true := by decide +kernel
theorem at81745p2 : part 81745 2 = true := by decide +kernel
theorem at81745p3 : part 81745 3 = true := by decide +kernel
theorem tested81745 : Done 81745 81746 := one (join at81745p0 at81745p1 at81745p2 at81745p3)
theorem at81746 : batch kept 81746 2 = true := by decide +kernel
theorem tested81746 : Done 81746 81748 := lane at81746
theorem at81748 : job kept 81748 = true := by decide +kernel
theorem tested81748 : Done 81748 81749 := one at81748
theorem at81749 : batch kept 81749 3 = true := by decide +kernel
theorem tested81749 : Done 81749 81752 := lane at81749
theorem at81752 : batch kept 81752 2 = true := by decide +kernel
theorem tested81752 : Done 81752 81754 := lane at81752
theorem at81754 : job kept 81754 = true := by decide +kernel
theorem tested81754 : Done 81754 81755 := one at81754
theorem at81755 : batch kept 81755 2 = true := by decide +kernel
theorem tested81755 : Done 81755 81757 := lane at81755
theorem at81757 : batch kept 81757 3 = true := by decide +kernel
theorem tested81757 : Done 81757 81760 := lane at81757
theorem at81760 : job kept 81760 = true := by decide +kernel
theorem tested81760 : Done 81760 81761 := one at81760
theorem at81761 : job kept 81761 = true := by decide +kernel
theorem tested81761 : Done 81761 81762 := one at81761
theorem at81762 : batch kept 81762 2 = true := by decide +kernel
theorem tested81762 : Done 81762 81764 := lane at81762
theorem at81764 : batch kept 81764 2 = true := by decide +kernel
theorem tested81764 : Done 81764 81766 := lane at81764
theorem at81766 : job kept 81766 = true := by decide +kernel
theorem tested81766 : Done 81766 81767 := one at81766
theorem at81767 : batch kept 81767 2 = true := by decide +kernel
theorem tested81767 : Done 81767 81769 := lane at81767
theorem at81769p0 : part 81769 0 = true := by decide +kernel
theorem at81769p1 : part 81769 1 = true := by decide +kernel
theorem at81769p2 : part 81769 2 = true := by decide +kernel
theorem at81769p3 : part 81769 3 = true := by decide +kernel
theorem tested81769 : Done 81769 81770 := one (join at81769p0 at81769p1 at81769p2 at81769p3)
theorem at81770 : batch kept 81770 2 = true := by decide +kernel
theorem tested81770 : Done 81770 81772 := lane at81770
theorem at81772 : batch kept 81772 2 = true := by decide +kernel
theorem tested81772 : Done 81772 81774 := lane at81772
theorem at81774 : job kept 81774 = true := by decide +kernel
theorem tested81774 : Done 81774 81775 := one at81774
theorem at81775 : batch kept 81775 2 = true := by decide +kernel
theorem tested81775 : Done 81775 81777 := lane at81775
theorem at81777 : batch kept 81777 2 = true := by decide +kernel
theorem tested81777 : Done 81777 81779 := lane at81777
theorem at81779 : job kept 81779 = true := by decide +kernel
theorem tested81779 : Done 81779 81780 := one at81779
theorem at81780 : job kept 81780 = true := by decide +kernel
theorem tested81780 : Done 81780 81781 := one at81780
theorem at81781 : batch kept 81781 3 = true := by decide +kernel
theorem tested81781 : Done 81781 81784 := lane at81781
theorem at81784 : job kept 81784 = true := by decide +kernel
theorem tested81784 : Done 81784 81785 := one at81784
theorem at81785 : batch kept 81785 2 = true := by decide +kernel
theorem tested81785 : Done 81785 81787 := lane at81785
theorem at81787 : batch kept 81787 2 = true := by decide +kernel
theorem tested81787 : Done 81787 81789 := lane at81787
theorem at81789 : job kept 81789 = true := by decide +kernel
theorem tested81789 : Done 81789 81790 := one at81789
theorem at81790 : job kept 81790 = true := by decide +kernel
theorem tested81790 : Done 81790 81791 := one at81790
theorem at81791 : batch kept 81791 2 = true := by decide +kernel
theorem tested81791 : Done 81791 81793 := lane at81791
theorem at81793 : job kept 81793 = true := by decide +kernel
theorem tested81793 : Done 81793 81794 := one at81793
theorem at81794 : batch kept 81794 2 = true := by decide +kernel
theorem tested81794 : Done 81794 81796 := lane at81794
theorem at81796p0 : part 81796 0 = true := by decide +kernel
theorem at81796p1 : part 81796 1 = true := by decide +kernel
theorem at81796p2 : part 81796 2 = true := by decide +kernel
theorem at81796p3 : part 81796 3 = true := by decide +kernel
theorem tested81796 : Done 81796 81797 := one (join at81796p0 at81796p1 at81796p2 at81796p3)
theorem at81797 : batch kept 81797 3 = true := by decide +kernel
theorem tested81797 : Done 81797 81800 := lane at81797
theorem at81800 : job kept 81800 = true := by decide +kernel
theorem tested81800 : Done 81800 81801 := one at81800
theorem at81801 : job kept 81801 = true := by decide +kernel
theorem tested81801 : Done 81801 81802 := one at81801
theorem at81802 : batch kept 81802 2 = true := by decide +kernel
theorem tested81802 : Done 81802 81804 := lane at81802
theorem at81804 : job kept 81804 = true := by decide +kernel
theorem tested81804 : Done 81804 81805 := one at81804
theorem at81805 : batch kept 81805 3 = true := by decide +kernel
theorem tested81805 : Done 81805 81808 := lane at81805
theorem at81808 : job kept 81808 = true := by decide +kernel
theorem tested81808 : Done 81808 81809 := one at81808
theorem at81809 : batch kept 81809 2 = true := by decide +kernel
theorem tested81809 : Done 81809 81811 := lane at81809
theorem at81811 : batch kept 81811 2 = true := by decide +kernel
theorem tested81811 : Done 81811 81813 := lane at81811
theorem at81813 : job kept 81813 = true := by decide +kernel
theorem tested81813 : Done 81813 81814 := one at81813
theorem at81814 : job kept 81814 = true := by decide +kernel
theorem tested81814 : Done 81814 81815 := one at81814
theorem at81815 : job kept 81815 = true := by decide +kernel
theorem tested81815 : Done 81815 81816 := one at81815
theorem at81816 : job kept 81816 = true := by decide +kernel
theorem tested81816 : Done 81816 81817 := one at81816
theorem at81817 : job kept 81817 = true := by decide +kernel
theorem tested81817 : Done 81817 81818 := one at81817
theorem at81818 : batch kept 81818 2 = true := by decide +kernel
theorem tested81818 : Done 81818 81820 := lane at81818
theorem at81820 : job kept 81820 = true := by decide +kernel
theorem tested81820 : Done 81820 81821 := one at81820
theorem at81821 : batch kept 81821 3 = true := by decide +kernel
theorem tested81821 : Done 81821 81824 := lane at81821
theorem at81824 : job kept 81824 = true := by decide +kernel
theorem tested81824 : Done 81824 81825 := one at81824
theorem at81825 : job kept 81825 = true := by decide +kernel
theorem tested81825 : Done 81825 81826 := one at81825
theorem at81826 : batch kept 81826 2 = true := by decide +kernel
theorem tested81826 : Done 81826 81828 := lane at81826
theorem at81828 : job kept 81828 = true := by decide +kernel
theorem tested81828 : Done 81828 81829 := one at81828
theorem at81829 : batch kept 81829 2 = true := by decide +kernel
theorem tested81829 : Done 81829 81831 := lane at81829
theorem at81831 : job kept 81831 = true := by decide +kernel
theorem tested81831 : Done 81831 81832 := one at81831
theorem at81832 : job kept 81832 = true := by decide +kernel
theorem tested81832 : Done 81832 81833 := one at81832
theorem at81833 : batch kept 81833 2 = true := by decide +kernel
theorem tested81833 : Done 81833 81835 := lane at81833
theorem at81835 : batch kept 81835 3 = true := by decide +kernel
theorem tested81835 : Done 81835 81838 := lane at81835
theorem at81838 : batch kept 81838 2 = true := by decide +kernel
theorem tested81838 : Done 81838 81840 := lane at81838
theorem at81840 : job kept 81840 = true := by decide +kernel
theorem tested81840 : Done 81840 81841 := one at81840
theorem at81841 : job kept 81841 = true := by decide +kernel
theorem tested81841 : Done 81841 81842 := one at81841
theorem at81842 : batch kept 81842 2 = true := by decide +kernel
theorem tested81842 : Done 81842 81844 := lane at81842
theorem at81844 : job kept 81844 = true := by decide +kernel
theorem tested81844 : Done 81844 81845 := one at81844
theorem at81845 : batch kept 81845 2 = true := by decide +kernel
theorem tested81845 : Done 81845 81847 := lane at81845
theorem at81847 : batch kept 81847 2 = true := by decide +kernel
theorem tested81847 : Done 81847 81849 := lane at81847
theorem at81849 : job kept 81849 = true := by decide +kernel
theorem tested81849 : Done 81849 81850 := one at81849
theorem at81850 : job kept 81850 = true := by decide +kernel
theorem tested81850 : Done 81850 81851 := one at81850
theorem at81851 : batch kept 81851 2 = true := by decide +kernel
theorem tested81851 : Done 81851 81853 := lane at81851
theorem at81853 : batch kept 81853 3 = true := by decide +kernel
theorem tested81853 : Done 81853 81856 := lane at81853
theorem at81856 : job kept 81856 = true := by decide +kernel
theorem tested81856 : Done 81856 81857 := one at81856
theorem at81857 : batch kept 81857 2 = true := by decide +kernel
theorem tested81857 : Done 81857 81859 := lane at81857
theorem at81859 : job kept 81859 = true := by decide +kernel
theorem tested81859 : Done 81859 81860 := one at81859
theorem at81860 : batch kept 81860 2 = true := by decide +kernel
theorem tested81860 : Done 81860 81862 := lane at81860
theorem at81862 : batch kept 81862 2 = true := by decide +kernel
theorem tested81862 : Done 81862 81864 := lane at81862
theorem at81864 : job kept 81864 = true := by decide +kernel
theorem tested81864 : Done 81864 81865 := one at81864
theorem at81865 : job kept 81865 = true := by decide +kernel
theorem tested81865 : Done 81865 81866 := one at81865
theorem at81866 : batch kept 81866 2 = true := by decide +kernel
theorem tested81866 : Done 81866 81868 := lane at81866
theorem at81868 : batch kept 81868 2 = true := by decide +kernel
theorem tested81868 : Done 81868 81870 := lane at81868
theorem at81870 : job kept 81870 = true := by decide +kernel
theorem tested81870 : Done 81870 81871 := one at81870
theorem at81871 : batch kept 81871 2 = true := by decide +kernel
theorem tested81871 : Done 81871 81873 := lane at81871
theorem at81873 : job kept 81873 = true := by decide +kernel
theorem tested81873 : Done 81873 81874 := one at81873
theorem at81874 : job kept 81874 = true := by decide +kernel
theorem tested81874 : Done 81874 81875 := one at81874
theorem at81875 : batch kept 81875 2 = true := by decide +kernel
theorem tested81875 : Done 81875 81877 := lane at81875
theorem at81877 : batch kept 81877 3 = true := by decide +kernel
theorem tested81877 : Done 81877 81880 := lane at81877
theorem at81880 : job kept 81880 = true := by decide +kernel
theorem tested81880 : Done 81880 81881 := one at81880
theorem at81881 : batch kept 81881 2 = true := by decide +kernel
theorem tested81881 : Done 81881 81883 := lane at81881
theorem at81883 : batch kept 81883 3 = true := by decide +kernel
theorem tested81883 : Done 81883 81886 := lane at81883
theorem at81886 : job kept 81886 = true := by decide +kernel
theorem tested81886 : Done 81886 81887 := one at81886
theorem at81887 : batch kept 81887 2 = true := by decide +kernel
theorem tested81887 : Done 81887 81889 := lane at81887
theorem at81889 : job kept 81889 = true := by decide +kernel
theorem tested81889 : Done 81889 81890 := one at81889
theorem at81890 : batch kept 81890 2 = true := by decide +kernel
theorem tested81890 : Done 81890 81892 := lane at81890
theorem at81892 : job kept 81892 = true := by decide +kernel
theorem tested81892 : Done 81892 81893 := one at81892
theorem at81893 : batch kept 81893 2 = true := by decide +kernel
theorem tested81893 : Done 81893 81895 := lane at81893
theorem at81895 : batch kept 81895 2 = true := by decide +kernel
theorem tested81895 : Done 81895 81897 := lane at81895
theorem at81897 : job kept 81897 = true := by decide +kernel
theorem tested81897 : Done 81897 81898 := one at81897
theorem at81898 : batch kept 81898 2 = true := by decide +kernel
theorem tested81898 : Done 81898 81900 := lane at81898
theorem at81900 : job kept 81900 = true := by decide +kernel
theorem tested81900 : Done 81900 81901 := one at81900
theorem at81901 : batch kept 81901 2 = true := by decide +kernel
theorem tested81901 : Done 81901 81903 := lane at81901
theorem at81903 : job kept 81903 = true := by decide +kernel
theorem tested81903 : Done 81903 81904 := one at81903
theorem at81904 : job kept 81904 = true := by decide +kernel
theorem tested81904 : Done 81904 81905 := one at81904
theorem at81905 : job kept 81905 = true := by decide +kernel
theorem tested81905 : Done 81905 81906 := one at81905
theorem at81906 : job kept 81906 = true := by decide +kernel
theorem tested81906 : Done 81906 81907 := one at81906
theorem at81907 : batch kept 81907 3 = true := by decide +kernel
theorem tested81907 : Done 81907 81910 := lane at81907
theorem at81910 : batch kept 81910 2 = true := by decide +kernel
theorem tested81910 : Done 81910 81912 := lane at81910
theorem at81912 : job kept 81912 = true := by decide +kernel
theorem tested81912 : Done 81912 81913 := one at81912
theorem at81913 : job kept 81913 = true := by decide +kernel
theorem tested81913 : Done 81913 81914 := one at81913
theorem at81914 : batch kept 81914 2 = true := by decide +kernel
theorem tested81914 : Done 81914 81916 := lane at81914
theorem at81916p0 : part 81916 0 = true := by decide +kernel
theorem at81916p1 : part 81916 1 = true := by decide +kernel
theorem at81916p2 : part 81916 2 = true := by decide +kernel
theorem at81916p3 : part 81916 3 = true := by decide +kernel
theorem tested81916 : Done 81916 81917 := one (join at81916p0 at81916p1 at81916p2 at81916p3)
theorem at81917 : batch kept 81917 3 = true := by decide +kernel
theorem tested81917 : Done 81917 81920 := lane at81917
theorem at81920 : job kept 81920 = true := by decide +kernel
theorem tested81920 : Done 81920 81921 := one at81920
theorem at81921 : job kept 81921 = true := by decide +kernel
theorem tested81921 : Done 81921 81922 := one at81921
theorem at81922 : batch kept 81922 2 = true := by decide +kernel
theorem tested81922 : Done 81922 81924 := lane at81922
theorem at81924 : job kept 81924 = true := by decide +kernel
theorem tested81924 : Done 81924 81925 := one at81924
theorem at81925 : batch kept 81925 3 = true := by decide +kernel
theorem tested81925 : Done 81925 81928 := lane at81925
theorem at81928 : job kept 81928 = true := by decide +kernel
theorem tested81928 : Done 81928 81929 := one at81928
theorem at81929 : job kept 81929 = true := by decide +kernel
theorem tested81929 : Done 81929 81930 := one at81929
theorem at81930 : job kept 81930 = true := by decide +kernel
theorem tested81930 : Done 81930 81931 := one at81930
theorem at81931 : batch kept 81931 3 = true := by decide +kernel
theorem tested81931 : Done 81931 81934 := lane at81931
theorem at81934 : job kept 81934 = true := by decide +kernel
theorem tested81934 : Done 81934 81935 := one at81934
theorem at81935 : job kept 81935 = true := by decide +kernel
theorem tested81935 : Done 81935 81936 := one at81935
theorem at81936 : job kept 81936 = true := by decide +kernel
theorem tested81936 : Done 81936 81937 := one at81936
theorem at81937 : job kept 81937 = true := by decide +kernel
theorem tested81937 : Done 81937 81938 := one at81937
theorem at81938 : batch kept 81938 2 = true := by decide +kernel
theorem tested81938 : Done 81938 81940 := lane at81938
theorem at81940 : job kept 81940 = true := by decide +kernel
theorem tested81940 : Done 81940 81941 := one at81940
theorem at81941 : batch kept 81941 3 = true := by decide +kernel
theorem tested81941 : Done 81941 81944 := lane at81941
theorem at81944 : job kept 81944 = true := by decide +kernel
theorem tested81944 : Done 81944 81945 := one at81944
theorem at81945 : job kept 81945 = true := by decide +kernel
theorem tested81945 : Done 81945 81946 := one at81945
theorem at81946 : batch kept 81946 2 = true := by decide +kernel
theorem tested81946 : Done 81946 81948 := lane at81946
theorem at81948 : job kept 81948 = true := by decide +kernel
theorem tested81948 : Done 81948 81949 := one at81948
theorem at81949 : batch kept 81949 2 = true := by decide +kernel
theorem tested81949 : Done 81949 81951 := lane at81949
theorem at81951 : job kept 81951 = true := by decide +kernel
theorem tested81951 : Done 81951 81952 := one at81951
theorem at81952 : batch kept 81952 2 = true := by decide +kernel
theorem tested81952 : Done 81952 81954 := lane at81952
theorem at81954 : job kept 81954 = true := by decide +kernel
theorem tested81954 : Done 81954 81955 := one at81954
theorem at81955 : batch kept 81955 2 = true := by decide +kernel
theorem tested81955 : Done 81955 81957 := lane at81955
theorem at81957 : batch kept 81957 2 = true := by decide +kernel
theorem tested81957 : Done 81957 81959 := lane at81957
theorem at81959 : batch kept 81959 2 = true := by decide +kernel
theorem tested81959 : Done 81959 81961 := lane at81959
theorem at81961 : job kept 81961 = true := by decide +kernel
theorem tested81961 : Done 81961 81962 := one at81961
theorem at81962 : batch kept 81962 2 = true := by decide +kernel
theorem tested81962 : Done 81962 81964 := lane at81962
theorem at81964p0 : part 81964 0 = true := by decide +kernel
theorem at81964p1 : part 81964 1 = true := by decide +kernel
theorem at81964p2 : part 81964 2 = true := by decide +kernel
theorem at81964p3 : part 81964 3 = true := by decide +kernel
theorem tested81964 : Done 81964 81965 := one (join at81964p0 at81964p1 at81964p2 at81964p3)
theorem at81965 : batch kept 81965 4 = true := by decide +kernel
theorem tested81965 : Done 81965 81969 := lane at81965
theorem at81969p0 : part 81969 0 = true := by decide +kernel
theorem at81969p1 : part 81969 1 = true := by decide +kernel
theorem at81969p2 : part 81969 2 = true := by decide +kernel
theorem at81969p3 : part 81969 3 = true := by decide +kernel
theorem tested81969 : Done 81969 81970 := one (join at81969p0 at81969p1 at81969p2 at81969p3)
theorem at81970 : batch kept 81970 2 = true := by decide +kernel
theorem tested81970 : Done 81970 81972 := lane at81970
theorem at81972 : batch kept 81972 2 = true := by decide +kernel
theorem tested81972 : Done 81972 81974 := lane at81972
theorem at81974 : batch kept 81974 2 = true := by decide +kernel
theorem tested81974 : Done 81974 81976 := lane at81974
theorem at81976p0 : part 81976 0 = true := by decide +kernel
theorem at81976p1 : part 81976 1 = true := by decide +kernel
theorem at81976p2 : part 81976 2 = true := by decide +kernel
theorem at81976p3 : part 81976 3 = true := by decide +kernel
theorem tested81976 : Done 81976 81977 := one (join at81976p0 at81976p1 at81976p2 at81976p3)
theorem at81977 : batch kept 81977 2 = true := by decide +kernel
theorem tested81977 : Done 81977 81979 := lane at81977
theorem at81979 : batch kept 81979 2 = true := by decide +kernel
theorem tested81979 : Done 81979 81981 := lane at81979
theorem at81981 : batch kept 81981 3 = true := by decide +kernel
theorem tested81981 : Done 81981 81984 := lane at81981
theorem at81984 : job kept 81984 = true := by decide +kernel
theorem tested81984 : Done 81984 81985 := one at81984
theorem at81985p0 : part 81985 0 = true := by decide +kernel
theorem at81985p1 : part 81985 1 = true := by decide +kernel
theorem at81985p2 : part 81985 2 = true := by decide +kernel
theorem at81985p3 : part 81985 3 = true := by decide +kernel
theorem tested81985 : Done 81985 81986 := one (join at81985p0 at81985p1 at81985p2 at81985p3)
theorem at81986 : batch kept 81986 2 = true := by decide +kernel
theorem tested81986 : Done 81986 81988 := lane at81986
theorem at81988 : batch kept 81988 2 = true := by decide +kernel
theorem tested81988 : Done 81988 81990 := lane at81988
theorem at81990 : job kept 81990 = true := by decide +kernel
theorem tested81990 : Done 81990 81991 := one at81990
theorem at81991 : batch kept 81991 2 = true := by decide +kernel
theorem tested81991 : Done 81991 81993 := lane at81991
theorem at81993 : job kept 81993 = true := by decide +kernel
theorem tested81993 : Done 81993 81994 := one at81993
theorem at81994 : batch kept 81994 2 = true := by decide +kernel
theorem tested81994 : Done 81994 81996 := lane at81994
theorem at81996 : job kept 81996 = true := by decide +kernel
theorem tested81996 : Done 81996 81997 := one at81996
theorem at81997 : batch kept 81997 3 = true := by decide +kernel
theorem tested81997 : Done 81997 82000 := lane at81997
theorem at82000 : job kept 82000 = true := by decide +kernel
theorem tested82000 : Done 82000 82001 := one at82000
theorem at82001 : batch kept 82001 3 = true := by decide +kernel
theorem tested82001 : Done 82001 82004 := lane at82001
theorem at82004 : batch kept 82004 2 = true := by decide +kernel
theorem tested82004 : Done 82004 82006 := lane at82004
theorem at82006 : job kept 82006 = true := by decide +kernel
theorem tested82006 : Done 82006 82007 := one at82006
theorem at82007 : batch kept 82007 2 = true := by decide +kernel
theorem tested82007 : Done 82007 82009 := lane at82007
theorem at82009 : job kept 82009 = true := by decide +kernel
theorem tested82009 : Done 82009 82010 := one at82009
theorem at82010 : batch kept 82010 2 = true := by decide +kernel
theorem tested82010 : Done 82010 82012 := lane at82010
theorem at82012 : batch kept 82012 2 = true := by decide +kernel
theorem tested82012 : Done 82012 82014 := lane at82012
theorem at82014 : job kept 82014 = true := by decide +kernel
theorem tested82014 : Done 82014 82015 := one at82014
theorem at82015 : batch kept 82015 2 = true := by decide +kernel
theorem tested82015 : Done 82015 82017 := lane at82015
theorem at82017 : job kept 82017 = true := by decide +kernel
theorem tested82017 : Done 82017 82018 := one at82017
theorem at82018 : batch kept 82018 2 = true := by decide +kernel
theorem tested82018 : Done 82018 82020 := lane at82018
theorem at82020 : job kept 82020 = true := by decide +kernel
theorem tested82020 : Done 82020 82021 := one at82020
theorem at82021 : batch kept 82021 2 = true := by decide +kernel
theorem tested82021 : Done 82021 82023 := lane at82021
theorem at82023 : job kept 82023 = true := by decide +kernel
theorem tested82023 : Done 82023 82024 := one at82023
theorem at82024 : job kept 82024 = true := by decide +kernel
theorem tested82024 : Done 82024 82025 := one at82024
theorem at82025 : batch kept 82025 2 = true := by decide +kernel
theorem tested82025 : Done 82025 82027 := lane at82025
theorem at82027 : batch kept 82027 3 = true := by decide +kernel
theorem tested82027 : Done 82027 82030 := lane at82027
theorem at82030 : batch kept 82030 2 = true := by decide +kernel
theorem tested82030 : Done 82030 82032 := lane at82030
theorem at82032 : job kept 82032 = true := by decide +kernel
theorem tested82032 : Done 82032 82033 := one at82032
theorem at82033 : job kept 82033 = true := by decide +kernel
theorem tested82033 : Done 82033 82034 := one at82033
theorem at82034 : batch kept 82034 2 = true := by decide +kernel
theorem tested82034 : Done 82034 82036 := lane at82034
theorem at82036 : job kept 82036 = true := by decide +kernel
theorem tested82036 : Done 82036 82037 := one at82036
theorem at82037 : batch kept 82037 2 = true := by decide +kernel
theorem tested82037 : Done 82037 82039 := lane at82037
theorem at82039 : batch kept 82039 2 = true := by decide +kernel
theorem tested82039 : Done 82039 82041 := lane at82039
theorem at82041p0 : part 82041 0 = true := by decide +kernel
theorem at82041p1 : part 82041 1 = true := by decide +kernel
theorem at82041p2 : part 82041 2 = true := by decide +kernel
theorem at82041p3 : part 82041 3 = true := by decide +kernel
theorem tested82041 : Done 82041 82042 := one (join at82041p0 at82041p1 at82041p2 at82041p3)
theorem at82042 : batch kept 82042 2 = true := by decide +kernel
theorem tested82042 : Done 82042 82044 := lane at82042
theorem at82044 : job kept 82044 = true := by decide +kernel
theorem tested82044 : Done 82044 82045 := one at82044
theorem at82045 : batch kept 82045 3 = true := by decide +kernel
theorem tested82045 : Done 82045 82048 := lane at82045
theorem at82048 : job kept 82048 = true := by decide +kernel
theorem tested82048 : Done 82048 82049 := one at82048
theorem at82049 : job kept 82049 = true := by decide +kernel
theorem tested82049 : Done 82049 82050 := one at82049
theorem at82050 : batch kept 82050 2 = true := by decide +kernel
theorem tested82050 : Done 82050 82052 := lane at82050
theorem at82052 : batch kept 82052 2 = true := by decide +kernel
theorem tested82052 : Done 82052 82054 := lane at82052
theorem at82054 : job kept 82054 = true := by decide +kernel
theorem tested82054 : Done 82054 82055 := one at82054
theorem at82055 : job kept 82055 = true := by decide +kernel
theorem tested82055 : Done 82055 82056 := one at82055
theorem at82056 : job kept 82056 = true := by decide +kernel
theorem tested82056 : Done 82056 82057 := one at82056
theorem at82057 : job kept 82057 = true := by decide +kernel
theorem tested82057 : Done 82057 82058 := one at82057
theorem at82058 : batch kept 82058 2 = true := by decide +kernel
theorem tested82058 : Done 82058 82060 := lane at82058
theorem at82060 : job kept 82060 = true := by decide +kernel
theorem tested82060 : Done 82060 82061 := one at82060
theorem at82061 : batch kept 82061 3 = true := by decide +kernel
theorem tested82061 : Done 82061 82064 := lane at82061
theorem at82064 : batch kept 82064 2 = true := by decide +kernel
theorem tested82064 : Done 82064 82066 := lane at82064
theorem at82066 : job kept 82066 = true := by decide +kernel
theorem tested82066 : Done 82066 82067 := one at82066
theorem at82067 : batch kept 82067 2 = true := by decide +kernel
theorem tested82067 : Done 82067 82069 := lane at82067
theorem at82069 : batch kept 82069 2 = true := by decide +kernel
theorem tested82069 : Done 82069 82071 := lane at82069
theorem at82071 : batch kept 82071 2 = true := by decide +kernel
theorem tested82071 : Done 82071 82073 := lane at82071
theorem at82073 : batch kept 82073 2 = true := by decide +kernel
theorem tested82073 : Done 82073 82075 := lane at82073
theorem at82075 : batch kept 82075 2 = true := by decide +kernel
theorem tested82075 : Done 82075 82077 := lane at82075
theorem at82077 : batch kept 82077 3 = true := by decide +kernel
theorem tested82077 : Done 82077 82080 := lane at82077
theorem at82080 : job kept 82080 = true := by decide +kernel
theorem tested82080 : Done 82080 82081 := one at82080
theorem at82081p0 : part 82081 0 = true := by decide +kernel
theorem at82081p1 : part 82081 1 = true := by decide +kernel
theorem at82081p2 : part 82081 2 = true := by decide +kernel
theorem at82081p3 : part 82081 3 = true := by decide +kernel
theorem tested82081 : Done 82081 82082 := one (join at82081p0 at82081p1 at82081p2 at82081p3)
theorem at82082 : batch kept 82082 2 = true := by decide +kernel
theorem tested82082 : Done 82082 82084 := lane at82082
theorem at82084p0 : part 82084 0 = true := by decide +kernel
theorem at82084p1 : part 82084 1 = true := by decide +kernel
theorem at82084p2 : part 82084 2 = true := by decide +kernel
theorem at82084p3 : part 82084 3 = true := by decide +kernel
theorem tested82084 : Done 82084 82085 := one (join at82084p0 at82084p1 at82084p2 at82084p3)
theorem at82085 : batch kept 82085 3 = true := by decide +kernel
theorem tested82085 : Done 82085 82088 := lane at82085
theorem at82088 : job kept 82088 = true := by decide +kernel
theorem tested82088 : Done 82088 82089 := one at82088
theorem at82089 : job kept 82089 = true := by decide +kernel
theorem tested82089 : Done 82089 82090 := one at82089
theorem at82090 : job kept 82090 = true := by decide +kernel
theorem tested82090 : Done 82090 82091 := one at82090
theorem at82091 : batch kept 82091 4 = true := by decide +kernel
theorem tested82091 : Done 82091 82095 := lane at82091
theorem at82095 : job kept 82095 = true := by decide +kernel
theorem tested82095 : Done 82095 82096 := one at82095
theorem at82096 : job kept 82096 = true := by decide +kernel
theorem tested82096 : Done 82096 82097 := one at82096
theorem at82097 : batch kept 82097 2 = true := by decide +kernel
theorem tested82097 : Done 82097 82099 := lane at82097
theorem at82099 : batch kept 82099 3 = true := by decide +kernel
theorem tested82099 : Done 82099 82102 := lane at82099
theorem at82102 : batch kept 82102 2 = true := by decide +kernel
theorem tested82102 : Done 82102 82104 := lane at82102
theorem at82104 : job kept 82104 = true := by decide +kernel
theorem tested82104 : Done 82104 82105 := one at82104
theorem at82105p0 : part 82105 0 = true := by decide +kernel
theorem at82105p1 : part 82105 1 = true := by decide +kernel
theorem at82105p2 : part 82105 2 = true := by decide +kernel
theorem at82105p3 : part 82105 3 = true := by decide +kernel
theorem tested82105 : Done 82105 82106 := one (join at82105p0 at82105p1 at82105p2 at82105p3)
theorem at82106 : batch kept 82106 3 = true := by decide +kernel
theorem tested82106 : Done 82106 82109 := lane at82106
theorem at82109 : batch kept 82109 2 = true := by decide +kernel
theorem tested82109 : Done 82109 82111 := lane at82109
theorem at82111 : batch kept 82111 2 = true := by decide +kernel
theorem tested82111 : Done 82111 82113 := lane at82111
theorem at82113 : job kept 82113 = true := by decide +kernel
theorem tested82113 : Done 82113 82114 := one at82113
theorem at82114 : batch kept 82114 2 = true := by decide +kernel
theorem tested82114 : Done 82114 82116 := lane at82114
theorem at82116 : job kept 82116 = true := by decide +kernel
theorem tested82116 : Done 82116 82117 := one at82116
theorem at82117 : batch kept 82117 3 = true := by decide +kernel
theorem tested82117 : Done 82117 82120 := lane at82117
theorem at82120 : job kept 82120 = true := by decide +kernel
theorem tested82120 : Done 82120 82121 := one at82120
theorem at82121 : batch kept 82121 2 = true := by decide +kernel
theorem tested82121 : Done 82121 82123 := lane at82121
theorem at82123 : batch kept 82123 3 = true := by decide +kernel
theorem tested82123 : Done 82123 82126 := lane at82123
theorem at82126 : job kept 82126 = true := by decide +kernel
theorem tested82126 : Done 82126 82127 := one at82126
theorem at82127 : batch kept 82127 2 = true := by decide +kernel
theorem tested82127 : Done 82127 82129 := lane at82127
theorem at82129 : job kept 82129 = true := by decide +kernel
theorem tested82129 : Done 82129 82130 := one at82129
theorem at82130 : batch kept 82130 2 = true := by decide +kernel
theorem tested82130 : Done 82130 82132 := lane at82130
theorem at82132 : job kept 82132 = true := by decide +kernel
theorem tested82132 : Done 82132 82133 := one at82132
theorem at82133 : batch kept 82133 3 = true := by decide +kernel
theorem tested82133 : Done 82133 82136 := lane at82133
theorem at82136 : job kept 82136 = true := by decide +kernel
theorem tested82136 : Done 82136 82137 := one at82136
theorem at82137 : job kept 82137 = true := by decide +kernel
theorem tested82137 : Done 82137 82138 := one at82137
theorem at82138 : batch kept 82138 2 = true := by decide +kernel
theorem tested82138 : Done 82138 82140 := lane at82138
theorem at82140 : job kept 82140 = true := by decide +kernel
theorem tested82140 : Done 82140 82141 := one at82140
theorem at82141 : batch kept 82141 3 = true := by decide +kernel
theorem tested82141 : Done 82141 82144 := lane at82141
theorem at82144p0 : part 82144 0 = true := by decide +kernel
theorem at82144p1 : part 82144 1 = true := by decide +kernel
theorem at82144p2 : part 82144 2 = true := by decide +kernel
theorem at82144p3 : part 82144 3 = true := by decide +kernel
theorem tested82144 : Done 82144 82145 := one (join at82144p0 at82144p1 at82144p2 at82144p3)
theorem at82145 : job kept 82145 = true := by decide +kernel
theorem tested82145 : Done 82145 82146 := one at82145
theorem at82146 : job kept 82146 = true := by decide +kernel
theorem tested82146 : Done 82146 82147 := one at82146
theorem at82147 : batch kept 82147 3 = true := by decide +kernel
theorem tested82147 : Done 82147 82150 := lane at82147
theorem at82150 : batch kept 82150 2 = true := by decide +kernel
theorem tested82150 : Done 82150 82152 := lane at82150
theorem at82152 : job kept 82152 = true := by decide +kernel
theorem tested82152 : Done 82152 82153 := one at82152
theorem at82153 : job kept 82153 = true := by decide +kernel
theorem tested82153 : Done 82153 82154 := one at82153

theorem page81713 : Done 81713 82154 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested81713 tested81715) (pair tested81718 tested81720)) (pair (pair tested81721 tested81722) (pair tested81724 tested81725))) (pair (pair (pair tested81726 tested81727) (pair tested81729 tested81730)) (pair (pair tested81732 tested81734) (pair tested81736 tested81737)))) (pair (pair (pair (pair tested81739 tested81741) (pair tested81744 tested81745)) (pair (pair tested81746 tested81748) (pair tested81749 tested81752))) (pair (pair (pair tested81754 tested81755) (pair tested81757 tested81760)) (pair (pair tested81761 tested81762) (pair tested81764 (pair tested81766 tested81767)))))) (pair (pair (pair (pair (pair tested81769 tested81770) (pair tested81772 tested81774)) (pair (pair tested81775 tested81777) (pair tested81779 tested81780))) (pair (pair (pair tested81781 tested81784) (pair tested81785 tested81787)) (pair (pair tested81789 tested81790) (pair tested81791 (pair tested81793 tested81794))))) (pair (pair (pair (pair tested81796 tested81797) (pair tested81800 tested81801)) (pair (pair tested81802 tested81804) (pair tested81805 tested81808))) (pair (pair (pair tested81809 tested81811) (pair tested81813 tested81814)) (pair (pair tested81815 tested81816) (pair tested81817 (pair tested81818 tested81820))))))) (pair (pair (pair (pair (pair (pair tested81821 tested81824) (pair tested81825 tested81826)) (pair (pair tested81828 tested81829) (pair tested81831 tested81832))) (pair (pair (pair tested81833 tested81835) (pair tested81838 tested81840)) (pair (pair tested81841 tested81842) (pair tested81844 tested81845)))) (pair (pair (pair (pair tested81847 tested81849) (pair tested81850 tested81851)) (pair (pair tested81853 tested81856) (pair tested81857 tested81859))) (pair (pair (pair tested81860 tested81862) (pair tested81864 tested81865)) (pair (pair tested81866 tested81868) (pair tested81870 (pair tested81871 tested81873)))))) (pair (pair (pair (pair (pair tested81874 tested81875) (pair tested81877 tested81880)) (pair (pair tested81881 tested81883) (pair tested81886 tested81887))) (pair (pair (pair tested81889 tested81890) (pair tested81892 tested81893)) (pair (pair tested81895 tested81897) (pair tested81898 (pair tested81900 tested81901))))) (pair (pair (pair (pair tested81903 tested81904) (pair tested81905 tested81906)) (pair (pair tested81907 tested81910) (pair tested81912 tested81913))) (pair (pair (pair tested81914 tested81916) (pair tested81917 tested81920)) (pair (pair tested81921 tested81922) (pair tested81924 (pair tested81925 tested81928)))))))) (pair (pair (pair (pair (pair (pair (pair tested81929 tested81930) (pair tested81931 tested81934)) (pair (pair tested81935 tested81936) (pair tested81937 tested81938))) (pair (pair (pair tested81940 tested81941) (pair tested81944 tested81945)) (pair (pair tested81946 tested81948) (pair tested81949 tested81951)))) (pair (pair (pair (pair tested81952 tested81954) (pair tested81955 tested81957)) (pair (pair tested81959 tested81961) (pair tested81962 tested81964))) (pair (pair (pair tested81965 tested81969) (pair tested81970 tested81972)) (pair (pair tested81974 tested81976) (pair tested81977 (pair tested81979 tested81981)))))) (pair (pair (pair (pair (pair tested81984 tested81985) (pair tested81986 tested81988)) (pair (pair tested81990 tested81991) (pair tested81993 tested81994))) (pair (pair (pair tested81996 tested81997) (pair tested82000 tested82001)) (pair (pair tested82004 tested82006) (pair tested82007 (pair tested82009 tested82010))))) (pair (pair (pair (pair tested82012 tested82014) (pair tested82015 tested82017)) (pair (pair tested82018 tested82020) (pair tested82021 tested82023))) (pair (pair (pair tested82024 tested82025) (pair tested82027 tested82030)) (pair (pair tested82032 tested82033) (pair tested82034 (pair tested82036 tested82037))))))) (pair (pair (pair (pair (pair (pair tested82039 tested82041) (pair tested82042 tested82044)) (pair (pair tested82045 tested82048) (pair tested82049 tested82050))) (pair (pair (pair tested82052 tested82054) (pair tested82055 tested82056)) (pair (pair tested82057 tested82058) (pair tested82060 (pair tested82061 tested82064))))) (pair (pair (pair (pair tested82066 tested82067) (pair tested82069 tested82071)) (pair (pair tested82073 tested82075) (pair tested82077 tested82080))) (pair (pair (pair tested82081 tested82082) (pair tested82084 tested82085)) (pair (pair tested82088 tested82089) (pair tested82090 (pair tested82091 tested82095)))))) (pair (pair (pair (pair (pair tested82096 tested82097) (pair tested82099 tested82102)) (pair (pair tested82104 tested82105) (pair tested82106 tested82109))) (pair (pair (pair tested82111 tested82113) (pair tested82114 tested82116)) (pair (pair tested82117 tested82120) (pair tested82121 (pair tested82123 tested82126))))) (pair (pair (pair (pair tested82127 tested82129) (pair tested82130 tested82132)) (pair (pair tested82133 tested82136) (pair tested82137 tested82138))) (pair (pair (pair tested82140 tested82141) (pair tested82144 tested82145)) (pair (pair tested82146 tested82147) (pair tested82150 (pair tested82152 tested82153)))))))))

end A366724.Junco
#print axioms A366724.Junco.page81713
