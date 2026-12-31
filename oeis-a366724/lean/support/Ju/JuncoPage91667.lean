import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at91667 : batch kept 91667 4 = true := by decide +kernel
theorem tested91667 : Done 91667 91671 := lane at91667
theorem at91671 : batch kept 91671 3 = true := by decide +kernel
theorem tested91671 : Done 91671 91674 := lane at91671
theorem at91674 : batch kept 91674 4 = true := by decide +kernel
theorem tested91674 : Done 91674 91678 := lane at91674
theorem at91678 : batch kept 91678 2 = true := by decide +kernel
theorem tested91678 : Done 91678 91680 := lane at91678
theorem at91680 : job kept 91680 = true := by decide +kernel
theorem tested91680 : Done 91680 91681 := one at91680
theorem at91681p0 : part 91681 0 = true := by decide +kernel
theorem at91681p1 : part 91681 1 = true := by decide +kernel
theorem at91681p2 : part 91681 2 = true := by decide +kernel
theorem at91681p3 : part 91681 3 = true := by decide +kernel
theorem tested91681 : Done 91681 91682 := one (join at91681p0 at91681p1 at91681p2 at91681p3)
theorem at91682 : batch kept 91682 2 = true := by decide +kernel
theorem tested91682 : Done 91682 91684 := lane at91682
theorem at91684 : job kept 91684 = true := by decide +kernel
theorem tested91684 : Done 91684 91685 := one at91684
theorem at91685 : batch kept 91685 4 = true := by decide +kernel
theorem tested91685 : Done 91685 91689 := lane at91685
theorem at91689 : job kept 91689 = true := by decide +kernel
theorem tested91689 : Done 91689 91690 := one at91689
theorem at91690 : batch kept 91690 3 = true := by decide +kernel
theorem tested91690 : Done 91690 91693 := lane at91690
theorem at91693 : batch kept 91693 3 = true := by decide +kernel
theorem tested91693 : Done 91693 91696 := lane at91693
theorem at91696 : job kept 91696 = true := by decide +kernel
theorem tested91696 : Done 91696 91697 := one at91696
theorem at91697 : batch kept 91697 4 = true := by decide +kernel
theorem tested91697 : Done 91697 91701 := lane at91697
theorem at91701 : batch kept 91701 3 = true := by decide +kernel
theorem tested91701 : Done 91701 91704 := lane at91701
theorem at91704 : job kept 91704 = true := by decide +kernel
theorem tested91704 : Done 91704 91705 := one at91704
theorem at91705 : job kept 91705 = true := by decide +kernel
theorem tested91705 : Done 91705 91706 := one at91705
theorem at91706 : batch kept 91706 2 = true := by decide +kernel
theorem tested91706 : Done 91706 91708 := lane at91706
theorem at91708 : batch kept 91708 2 = true := by decide +kernel
theorem tested91708 : Done 91708 91710 := lane at91708
theorem at91710 : batch kept 91710 3 = true := by decide +kernel
theorem tested91710 : Done 91710 91713 := lane at91710
theorem at91713 : job kept 91713 = true := by decide +kernel
theorem tested91713 : Done 91713 91714 := one at91713
theorem at91714 : batch kept 91714 2 = true := by decide +kernel
theorem tested91714 : Done 91714 91716 := lane at91714
theorem at91716 : job kept 91716 = true := by decide +kernel
theorem tested91716 : Done 91716 91717 := one at91716
theorem at91717 : batch kept 91717 3 = true := by decide +kernel
theorem tested91717 : Done 91717 91720 := lane at91717
theorem at91720 : job kept 91720 = true := by decide +kernel
theorem tested91720 : Done 91720 91721 := one at91720
theorem at91721 : batch kept 91721 4 = true := by decide +kernel
theorem tested91721 : Done 91721 91725 := lane at91721
theorem at91725 : batch kept 91725 3 = true := by decide +kernel
theorem tested91725 : Done 91725 91728 := lane at91725
theorem at91728 : job kept 91728 = true := by decide +kernel
theorem tested91728 : Done 91728 91729 := one at91728
theorem at91729p0 : part 91729 0 = true := by decide +kernel
theorem at91729p1 : part 91729 1 = true := by decide +kernel
theorem at91729p2 : part 91729 2 = true := by decide +kernel
theorem at91729p3 : part 91729 3 = true := by decide +kernel
theorem tested91729 : Done 91729 91730 := one (join at91729p0 at91729p1 at91729p2 at91729p3)
theorem at91730 : batch kept 91730 4 = true := by decide +kernel
theorem tested91730 : Done 91730 91734 := lane at91730
theorem at91734 : batch kept 91734 2 = true := by decide +kernel
theorem tested91734 : Done 91734 91736 := lane at91734
theorem at91736 : batch kept 91736 2 = true := by decide +kernel
theorem tested91736 : Done 91736 91738 := lane at91736
theorem at91738 : batch kept 91738 3 = true := by decide +kernel
theorem tested91738 : Done 91738 91741 := lane at91738
theorem at91741 : batch kept 91741 3 = true := by decide +kernel
theorem tested91741 : Done 91741 91744 := lane at91741
theorem at91744 : job kept 91744 = true := by decide +kernel
theorem tested91744 : Done 91744 91745 := one at91744
theorem at91745 : batch kept 91745 5 = true := by decide +kernel
theorem tested91745 : Done 91745 91750 := lane at91745
theorem at91750 : batch kept 91750 2 = true := by decide +kernel
theorem tested91750 : Done 91750 91752 := lane at91750
theorem at91752 : batch kept 91752 2 = true := by decide +kernel
theorem tested91752 : Done 91752 91754 := lane at91752
theorem at91754 : batch kept 91754 2 = true := by decide +kernel
theorem tested91754 : Done 91754 91756 := lane at91754
theorem at91756 : batch kept 91756 2 = true := by decide +kernel
theorem tested91756 : Done 91756 91758 := lane at91756
theorem at91758 : batch kept 91758 3 = true := by decide +kernel
theorem tested91758 : Done 91758 91761 := lane at91758
theorem at91761 : job kept 91761 = true := by decide +kernel
theorem tested91761 : Done 91761 91762 := one at91761
theorem at91762 : batch kept 91762 2 = true := by decide +kernel
theorem tested91762 : Done 91762 91764 := lane at91762
theorem at91764 : job kept 91764 = true := by decide +kernel
theorem tested91764 : Done 91764 91765 := one at91764
theorem at91765 : batch kept 91765 3 = true := by decide +kernel
theorem tested91765 : Done 91765 91768 := lane at91765
theorem at91768 : batch kept 91768 2 = true := by decide +kernel
theorem tested91768 : Done 91768 91770 := lane at91768
theorem at91770 : batch kept 91770 3 = true := by decide +kernel
theorem tested91770 : Done 91770 91773 := lane at91770
theorem at91773 : batch kept 91773 3 = true := by decide +kernel
theorem tested91773 : Done 91773 91776 := lane at91773
theorem at91776 : job kept 91776 = true := by decide +kernel
theorem tested91776 : Done 91776 91777 := one at91776
theorem at91777 : batch kept 91777 2 = true := by decide +kernel
theorem tested91777 : Done 91777 91779 := lane at91777
theorem at91779 : job kept 91779 = true := by decide +kernel
theorem tested91779 : Done 91779 91780 := one at91779
theorem at91780 : batch kept 91780 2 = true := by decide +kernel
theorem tested91780 : Done 91780 91782 := lane at91780
theorem at91782 : batch kept 91782 3 = true := by decide +kernel
theorem tested91782 : Done 91782 91785 := lane at91782
theorem at91785 : job kept 91785 = true := by decide +kernel
theorem tested91785 : Done 91785 91786 := one at91785
theorem at91786 : job kept 91786 = true := by decide +kernel
theorem tested91786 : Done 91786 91787 := one at91786
theorem at91787 : batch kept 91787 5 = true := by decide +kernel
theorem tested91787 : Done 91787 91792 := lane at91787
theorem at91792 : batch kept 91792 2 = true := by decide +kernel
theorem tested91792 : Done 91792 91794 := lane at91792
theorem at91794 : batch kept 91794 4 = true := by decide +kernel
theorem tested91794 : Done 91794 91798 := lane at91794
theorem at91798 : batch kept 91798 3 = true := by decide +kernel
theorem tested91798 : Done 91798 91801 := lane at91798
theorem at91801 : job kept 91801 = true := by decide +kernel
theorem tested91801 : Done 91801 91802 := one at91801
theorem at91802 : batch kept 91802 2 = true := by decide +kernel
theorem tested91802 : Done 91802 91804 := lane at91802
theorem at91804 : job kept 91804 = true := by decide +kernel
theorem tested91804 : Done 91804 91805 := one at91804
theorem at91805 : batch kept 91805 3 = true := by decide +kernel
theorem tested91805 : Done 91805 91808 := lane at91805
theorem at91808 : batch kept 91808 2 = true := by decide +kernel
theorem tested91808 : Done 91808 91810 := lane at91808
theorem at91810 : batch kept 91810 3 = true := by decide +kernel
theorem tested91810 : Done 91810 91813 := lane at91810
theorem at91813 : batch kept 91813 3 = true := by decide +kernel
theorem tested91813 : Done 91813 91816 := lane at91813
theorem at91816 : job kept 91816 = true := by decide +kernel
theorem tested91816 : Done 91816 91817 := one at91816
theorem at91817 : batch kept 91817 4 = true := by decide +kernel
theorem tested91817 : Done 91817 91821 := lane at91817
theorem at91821 : batch kept 91821 3 = true := by decide +kernel
theorem tested91821 : Done 91821 91824 := lane at91821
theorem at91824 : job kept 91824 = true := by decide +kernel
theorem tested91824 : Done 91824 91825 := one at91824
theorem at91825 : job kept 91825 = true := by decide +kernel
theorem tested91825 : Done 91825 91826 := one at91825
theorem at91826 : batch kept 91826 2 = true := by decide +kernel
theorem tested91826 : Done 91826 91828 := lane at91826
theorem at91828 : batch kept 91828 2 = true := by decide +kernel
theorem tested91828 : Done 91828 91830 := lane at91828
theorem at91830 : batch kept 91830 3 = true := by decide +kernel
theorem tested91830 : Done 91830 91833 := lane at91830
theorem at91833 : job kept 91833 = true := by decide +kernel
theorem tested91833 : Done 91833 91834 := one at91833
theorem at91834 : job kept 91834 = true := by decide +kernel
theorem tested91834 : Done 91834 91835 := one at91834
theorem at91835 : batch kept 91835 5 = true := by decide +kernel
theorem tested91835 : Done 91835 91840 := lane at91835
theorem at91840 : job kept 91840 = true := by decide +kernel
theorem tested91840 : Done 91840 91841 := one at91840
theorem at91841 : batch kept 91841 3 = true := by decide +kernel
theorem tested91841 : Done 91841 91844 := lane at91841
theorem at91844 : batch kept 91844 2 = true := by decide +kernel
theorem tested91844 : Done 91844 91846 := lane at91844
theorem at91846 : job kept 91846 = true := by decide +kernel
theorem tested91846 : Done 91846 91847 := one at91846
theorem at91847 : batch kept 91847 2 = true := by decide +kernel
theorem tested91847 : Done 91847 91849 := lane at91847
theorem at91849p0 : part 91849 0 = true := by decide +kernel
theorem at91849p1 : part 91849 1 = true := by decide +kernel
theorem at91849p2 : part 91849 2 = true := by decide +kernel
theorem at91849p3 : part 91849 3 = true := by decide +kernel
theorem tested91849 : Done 91849 91850 := one (join at91849p0 at91849p1 at91849p2 at91849p3)
theorem at91850 : batch kept 91850 4 = true := by decide +kernel
theorem tested91850 : Done 91850 91854 := lane at91850
theorem at91854 : batch kept 91854 3 = true := by decide +kernel
theorem tested91854 : Done 91854 91857 := lane at91854
theorem at91857 : batch kept 91857 3 = true := by decide +kernel
theorem tested91857 : Done 91857 91860 := lane at91857
theorem at91860 : job kept 91860 = true := by decide +kernel
theorem tested91860 : Done 91860 91861 := one at91860
theorem at91861 : batch kept 91861 3 = true := by decide +kernel
theorem tested91861 : Done 91861 91864 := lane at91861
theorem at91864 : job kept 91864 = true := by decide +kernel
theorem tested91864 : Done 91864 91865 := one at91864
theorem at91865 : batch kept 91865 4 = true := by decide +kernel
theorem tested91865 : Done 91865 91869 := lane at91865
theorem at91869 : job kept 91869 = true := by decide +kernel
theorem tested91869 : Done 91869 91870 := one at91869
theorem at91870 : batch kept 91870 2 = true := by decide +kernel
theorem tested91870 : Done 91870 91872 := lane at91870
theorem at91872 : batch kept 91872 2 = true := by decide +kernel
theorem tested91872 : Done 91872 91874 := lane at91872
theorem at91874 : batch kept 91874 2 = true := by decide +kernel
theorem tested91874 : Done 91874 91876 := lane at91874
theorem at91876 : job kept 91876 = true := by decide +kernel
theorem tested91876 : Done 91876 91877 := one at91876
theorem at91877 : batch kept 91877 4 = true := by decide +kernel
theorem tested91877 : Done 91877 91881 := lane at91877
theorem at91881 : job kept 91881 = true := by decide +kernel
theorem tested91881 : Done 91881 91882 := one at91881
theorem at91882 : batch kept 91882 2 = true := by decide +kernel
theorem tested91882 : Done 91882 91884 := lane at91882
theorem at91884 : job kept 91884 = true := by decide +kernel
theorem tested91884 : Done 91884 91885 := one at91884
theorem at91885 : batch kept 91885 3 = true := by decide +kernel
theorem tested91885 : Done 91885 91888 := lane at91885
theorem at91888 : batch kept 91888 2 = true := by decide +kernel
theorem tested91888 : Done 91888 91890 := lane at91888
theorem at91890 : batch kept 91890 3 = true := by decide +kernel
theorem tested91890 : Done 91890 91893 := lane at91890
theorem at91893 : batch kept 91893 3 = true := by decide +kernel
theorem tested91893 : Done 91893 91896 := lane at91893
theorem at91896 : job kept 91896 = true := by decide +kernel
theorem tested91896 : Done 91896 91897 := one at91896
theorem at91897 : job kept 91897 = true := by decide +kernel
theorem tested91897 : Done 91897 91898 := one at91897
theorem at91898 : batch kept 91898 4 = true := by decide +kernel
theorem tested91898 : Done 91898 91902 := lane at91898
theorem at91902 : batch kept 91902 3 = true := by decide +kernel
theorem tested91902 : Done 91902 91905 := lane at91902
theorem at91905 : job kept 91905 = true := by decide +kernel
theorem tested91905 : Done 91905 91906 := one at91905
theorem at91906 : batch kept 91906 3 = true := by decide +kernel
theorem tested91906 : Done 91906 91909 := lane at91906
theorem at91909 : batch kept 91909 3 = true := by decide +kernel
theorem tested91909 : Done 91909 91912 := lane at91909
theorem at91912 : batch kept 91912 2 = true := by decide +kernel
theorem tested91912 : Done 91912 91914 := lane at91912
theorem at91914 : batch kept 91914 4 = true := by decide +kernel
theorem tested91914 : Done 91914 91918 := lane at91914
theorem at91918 : batch kept 91918 3 = true := by decide +kernel
theorem tested91918 : Done 91918 91921 := lane at91918
theorem at91921 : job kept 91921 = true := by decide +kernel
theorem tested91921 : Done 91921 91922 := one at91921
theorem at91922 : batch kept 91922 2 = true := by decide +kernel
theorem tested91922 : Done 91922 91924 := lane at91922
theorem at91924 : job kept 91924 = true := by decide +kernel
theorem tested91924 : Done 91924 91925 := one at91924
theorem at91925 : batch kept 91925 4 = true := by decide +kernel
theorem tested91925 : Done 91925 91929 := lane at91925
theorem at91929 : job kept 91929 = true := by decide +kernel
theorem tested91929 : Done 91929 91930 := one at91929
theorem at91930 : batch kept 91930 2 = true := by decide +kernel
theorem tested91930 : Done 91930 91932 := lane at91930
theorem at91932 : batch kept 91932 4 = true := by decide +kernel
theorem tested91932 : Done 91932 91936 := lane at91932
theorem at91936 : job kept 91936 = true := by decide +kernel
theorem tested91936 : Done 91936 91937 := one at91936
theorem at91937 : batch kept 91937 3 = true := by decide +kernel
theorem tested91937 : Done 91937 91940 := lane at91937
theorem at91940 : batch kept 91940 4 = true := by decide +kernel
theorem tested91940 : Done 91940 91944 := lane at91940
theorem at91944 : job kept 91944 = true := by decide +kernel
theorem tested91944 : Done 91944 91945 := one at91944
theorem at91945 : job kept 91945 = true := by decide +kernel
theorem tested91945 : Done 91945 91946 := one at91945
theorem at91946 : batch kept 91946 4 = true := by decide +kernel
theorem tested91946 : Done 91946 91950 := lane at91946
theorem at91950 : batch kept 91950 3 = true := by decide +kernel
theorem tested91950 : Done 91950 91953 := lane at91950
theorem at91953 : job kept 91953 = true := by decide +kernel
theorem tested91953 : Done 91953 91954 := one at91953
theorem at91954 : job kept 91954 = true := by decide +kernel
theorem tested91954 : Done 91954 91955 := one at91954
theorem at91955 : batch kept 91955 4 = true := by decide +kernel
theorem tested91955 : Done 91955 91959 := lane at91955
theorem at91959 : job kept 91959 = true := by decide +kernel
theorem tested91959 : Done 91959 91960 := one at91959
theorem at91960 : job kept 91960 = true := by decide +kernel
theorem tested91960 : Done 91960 91961 := one at91960
theorem at91961 : batch kept 91961 4 = true := by decide +kernel
theorem tested91961 : Done 91961 91965 := lane at91961
theorem at91965 : batch kept 91965 3 = true := by decide +kernel
theorem tested91965 : Done 91965 91968 := lane at91965
theorem at91968 : job kept 91968 = true := by decide +kernel
theorem tested91968 : Done 91968 91969 := one at91968
theorem at91969 : job kept 91969 = true := by decide +kernel
theorem tested91969 : Done 91969 91970 := one at91969
theorem at91970 : batch kept 91970 2 = true := by decide +kernel
theorem tested91970 : Done 91970 91972 := lane at91970
theorem at91972 : batch kept 91972 2 = true := by decide +kernel
theorem tested91972 : Done 91972 91974 := lane at91972
theorem at91974 : batch kept 91974 2 = true := by decide +kernel
theorem tested91974 : Done 91974 91976 := lane at91974
theorem at91976 : batch kept 91976 4 = true := by decide +kernel
theorem tested91976 : Done 91976 91980 := lane at91976
theorem at91980 : batch kept 91980 3 = true := by decide +kernel
theorem tested91980 : Done 91980 91983 := lane at91980
theorem at91983 : batch kept 91983 2 = true := by decide +kernel
theorem tested91983 : Done 91983 91985 := lane at91983
theorem at91985 : batch kept 91985 3 = true := by decide +kernel
theorem tested91985 : Done 91985 91988 := lane at91985
theorem at91988 : batch kept 91988 4 = true := by decide +kernel
theorem tested91988 : Done 91988 91992 := lane at91988
theorem at91992 : job kept 91992 = true := by decide +kernel
theorem tested91992 : Done 91992 91993 := one at91992
theorem at91993 : job kept 91993 = true := by decide +kernel
theorem tested91993 : Done 91993 91994 := one at91993
theorem at91994 : batch kept 91994 2 = true := by decide +kernel
theorem tested91994 : Done 91994 91996 := lane at91994
theorem at91996 : job kept 91996 = true := by decide +kernel
theorem tested91996 : Done 91996 91997 := one at91996
theorem at91997 : batch kept 91997 4 = true := by decide +kernel
theorem tested91997 : Done 91997 92001 := lane at91997
theorem at92001 : job kept 92001 = true := by decide +kernel
theorem tested92001 : Done 92001 92002 := one at92001
theorem at92002 : batch kept 92002 2 = true := by decide +kernel
theorem tested92002 : Done 92002 92004 := lane at92002
theorem at92004 : batch kept 92004 2 = true := by decide +kernel
theorem tested92004 : Done 92004 92006 := lane at92004
theorem at92006 : batch kept 92006 3 = true := by decide +kernel
theorem tested92006 : Done 92006 92009 := lane at92006
theorem at92009 : batch kept 92009 2 = true := by decide +kernel
theorem tested92009 : Done 92009 92011 := lane at92009
theorem at92011 : batch kept 92011 3 = true := by decide +kernel
theorem tested92011 : Done 92011 92014 := lane at92011
theorem at92014 : job kept 92014 = true := by decide +kernel
theorem tested92014 : Done 92014 92015 := one at92014
theorem at92015 : batch kept 92015 2 = true := by decide +kernel
theorem tested92015 : Done 92015 92017 := lane at92015
theorem at92017 : job kept 92017 = true := by decide +kernel
theorem tested92017 : Done 92017 92018 := one at92017
theorem at92018 : batch kept 92018 2 = true := by decide +kernel
theorem tested92018 : Done 92018 92020 := lane at92018
theorem at92020 : batch kept 92020 2 = true := by decide +kernel
theorem tested92020 : Done 92020 92022 := lane at92020
theorem at92022 : batch kept 92022 3 = true := by decide +kernel
theorem tested92022 : Done 92022 92025 := lane at92022
theorem at92025 : job kept 92025 = true := by decide +kernel
theorem tested92025 : Done 92025 92026 := one at92025
theorem at92026 : batch kept 92026 2 = true := by decide +kernel
theorem tested92026 : Done 92026 92028 := lane at92026
theorem at92028 : batch kept 92028 3 = true := by decide +kernel
theorem tested92028 : Done 92028 92031 := lane at92028
theorem at92031 : batch kept 92031 3 = true := by decide +kernel
theorem tested92031 : Done 92031 92034 := lane at92031
theorem at92034 : batch kept 92034 4 = true := by decide +kernel
theorem tested92034 : Done 92034 92038 := lane at92034
theorem at92038 : batch kept 92038 2 = true := by decide +kernel
theorem tested92038 : Done 92038 92040 := lane at92038
theorem at92040 : job kept 92040 = true := by decide +kernel
theorem tested92040 : Done 92040 92041 := one at92040
theorem at92041 : job kept 92041 = true := by decide +kernel
theorem tested92041 : Done 92041 92042 := one at92041
theorem at92042 : batch kept 92042 2 = true := by decide +kernel
theorem tested92042 : Done 92042 92044 := lane at92042
theorem at92044 : job kept 92044 = true := by decide +kernel
theorem tested92044 : Done 92044 92045 := one at92044
theorem at92045 : batch kept 92045 4 = true := by decide +kernel
theorem tested92045 : Done 92045 92049 := lane at92045
theorem at92049 : job kept 92049 = true := by decide +kernel
theorem tested92049 : Done 92049 92050 := one at92049
theorem at92050 : batch kept 92050 3 = true := by decide +kernel
theorem tested92050 : Done 92050 92053 := lane at92050
theorem at92053 : batch kept 92053 3 = true := by decide +kernel
theorem tested92053 : Done 92053 92056 := lane at92053
theorem at92056 : job kept 92056 = true := by decide +kernel
theorem tested92056 : Done 92056 92057 := one at92056
theorem at92057 : batch kept 92057 3 = true := by decide +kernel
theorem tested92057 : Done 92057 92060 := lane at92057
theorem at92060 : batch kept 92060 4 = true := by decide +kernel
theorem tested92060 : Done 92060 92064 := lane at92060
theorem at92064 : job kept 92064 = true := by decide +kernel
theorem tested92064 : Done 92064 92065 := one at92064
theorem at92065 : job kept 92065 = true := by decide +kernel
theorem tested92065 : Done 92065 92066 := one at92065
theorem at92066 : batch kept 92066 4 = true := by decide +kernel
theorem tested92066 : Done 92066 92070 := lane at92066
theorem at92070 : batch kept 92070 3 = true := by decide +kernel
theorem tested92070 : Done 92070 92073 := lane at92070
theorem at92073 : job kept 92073 = true := by decide +kernel
theorem tested92073 : Done 92073 92074 := one at92073
theorem at92074 : batch kept 92074 2 = true := by decide +kernel
theorem tested92074 : Done 92074 92076 := lane at92074
theorem at92076 : batch kept 92076 3 = true := by decide +kernel
theorem tested92076 : Done 92076 92079 := lane at92076
theorem at92079 : job kept 92079 = true := by decide +kernel
theorem tested92079 : Done 92079 92080 := one at92079
theorem at92080 : job kept 92080 = true := by decide +kernel
theorem tested92080 : Done 92080 92081 := one at92080
theorem at92081 : batch kept 92081 5 = true := by decide +kernel
theorem tested92081 : Done 92081 92086 := lane at92081
theorem at92086 : job kept 92086 = true := by decide +kernel
theorem tested92086 : Done 92086 92087 := one at92086
theorem at92087 : batch kept 92087 2 = true := by decide +kernel
theorem tested92087 : Done 92087 92089 := lane at92087
theorem at92089 : job kept 92089 = true := by decide +kernel
theorem tested92089 : Done 92089 92090 := one at92089
theorem at92090 : batch kept 92090 4 = true := by decide +kernel
theorem tested92090 : Done 92090 92094 := lane at92090
theorem at92094 : batch kept 92094 2 = true := by decide +kernel
theorem tested92094 : Done 92094 92096 := lane at92094
theorem at92096 : batch kept 92096 3 = true := by decide +kernel
theorem tested92096 : Done 92096 92099 := lane at92096
theorem at92099 : batch kept 92099 2 = true := by decide +kernel
theorem tested92099 : Done 92099 92101 := lane at92099
theorem at92101 : batch kept 92101 3 = true := by decide +kernel
theorem tested92101 : Done 92101 92104 := lane at92101
theorem at92104 : job kept 92104 = true := by decide +kernel
theorem tested92104 : Done 92104 92105 := one at92104
theorem at92105 : batch kept 92105 4 = true := by decide +kernel
theorem tested92105 : Done 92105 92109 := lane at92105
theorem at92109 : batch kept 92109 3 = true := by decide +kernel
theorem tested92109 : Done 92109 92112 := lane at92109
theorem at92112 : job kept 92112 = true := by decide +kernel
theorem tested92112 : Done 92112 92113 := one at92112
theorem at92113 : batch kept 92113 2 = true := by decide +kernel
theorem tested92113 : Done 92113 92115 := lane at92113
theorem at92115 : job kept 92115 = true := by decide +kernel
theorem tested92115 : Done 92115 92116 := one at92115
theorem at92116 : job kept 92116 = true := by decide +kernel
theorem tested92116 : Done 92116 92117 := one at92116
theorem at92117 : batch kept 92117 4 = true := by decide +kernel
theorem tested92117 : Done 92117 92121 := lane at92117
theorem at92121 : job kept 92121 = true := by decide +kernel
theorem tested92121 : Done 92121 92122 := one at92121
theorem at92122 : batch kept 92122 3 = true := by decide +kernel
theorem tested92122 : Done 92122 92125 := lane at92122
theorem at92125 : batch kept 92125 3 = true := by decide +kernel
theorem tested92125 : Done 92125 92128 := lane at92125
theorem at92128 : job kept 92128 = true := by decide +kernel
theorem tested92128 : Done 92128 92129 := one at92128
theorem at92129 : batch kept 92129 3 = true := by decide +kernel
theorem tested92129 : Done 92129 92132 := lane at92129
theorem at92132 : batch kept 92132 4 = true := by decide +kernel
theorem tested92132 : Done 92132 92136 := lane at92132
theorem at92136 : job kept 92136 = true := by decide +kernel
theorem tested92136 : Done 92136 92137 := one at92136
theorem at92137 : batch kept 92137 3 = true := by decide +kernel
theorem tested92137 : Done 92137 92140 := lane at92137
theorem at92140 : job kept 92140 = true := by decide +kernel
theorem tested92140 : Done 92140 92141 := one at92140
theorem at92141 : batch kept 92141 4 = true := by decide +kernel
theorem tested92141 : Done 92141 92145 := lane at92141
theorem at92145 : job kept 92145 = true := by decide +kernel
theorem tested92145 : Done 92145 92146 := one at92145
theorem at92146 : job kept 92146 = true := by decide +kernel
theorem tested92146 : Done 92146 92147 := one at92146

theorem page91667 : Done 91667 92147 :=
  (pair (pair (pair (pair (pair (pair (pair tested91667 (pair tested91671 tested91674)) (pair tested91678 (pair tested91680 tested91681))) (pair (pair tested91682 (pair tested91684 tested91685)) (pair (pair tested91689 tested91690) (pair tested91693 tested91696)))) (pair (pair (pair tested91697 (pair tested91701 tested91704)) (pair (pair tested91705 tested91706) (pair tested91708 tested91710))) (pair (pair tested91713 (pair tested91714 tested91716)) (pair (pair tested91717 tested91720) (pair tested91721 tested91725))))) (pair (pair (pair (pair tested91728 (pair tested91729 tested91730)) (pair tested91734 (pair tested91736 tested91738))) (pair (pair tested91741 (pair tested91744 tested91745)) (pair (pair tested91750 tested91752) (pair tested91754 tested91756)))) (pair (pair (pair tested91758 (pair tested91761 tested91762)) (pair (pair tested91764 tested91765) (pair tested91768 tested91770))) (pair (pair tested91773 (pair tested91776 tested91777)) (pair (pair tested91779 tested91780) (pair tested91782 tested91785)))))) (pair (pair (pair (pair (pair tested91786 (pair tested91787 tested91792)) (pair tested91794 (pair tested91798 tested91801))) (pair (pair tested91802 (pair tested91804 tested91805)) (pair (pair tested91808 tested91810) (pair tested91813 tested91816)))) (pair (pair (pair tested91817 (pair tested91821 tested91824)) (pair (pair tested91825 tested91826) (pair tested91828 tested91830))) (pair (pair tested91833 (pair tested91834 tested91835)) (pair (pair tested91840 tested91841) (pair tested91844 tested91846))))) (pair (pair (pair (pair tested91847 (pair tested91849 tested91850)) (pair tested91854 (pair tested91857 tested91860))) (pair (pair tested91861 (pair tested91864 tested91865)) (pair (pair tested91869 tested91870) (pair tested91872 tested91874)))) (pair (pair (pair tested91876 (pair tested91877 tested91881)) (pair (pair tested91882 tested91884) (pair tested91885 tested91888))) (pair (pair tested91890 (pair tested91893 tested91896)) (pair (pair tested91897 tested91898) (pair tested91902 tested91905))))))) (pair (pair (pair (pair (pair (pair tested91906 (pair tested91909 tested91912)) (pair tested91914 (pair tested91918 tested91921))) (pair (pair tested91922 (pair tested91924 tested91925)) (pair (pair tested91929 tested91930) (pair tested91932 tested91936)))) (pair (pair (pair tested91937 (pair tested91940 tested91944)) (pair (pair tested91945 tested91946) (pair tested91950 tested91953))) (pair (pair tested91954 (pair tested91955 tested91959)) (pair (pair tested91960 tested91961) (pair tested91965 tested91968))))) (pair (pair (pair (pair tested91969 (pair tested91970 tested91972)) (pair tested91974 (pair tested91976 tested91980))) (pair (pair tested91983 (pair tested91985 tested91988)) (pair (pair tested91992 tested91993) (pair tested91994 tested91996)))) (pair (pair (pair tested91997 (pair tested92001 tested92002)) (pair (pair tested92004 tested92006) (pair tested92009 tested92011))) (pair (pair tested92014 (pair tested92015 tested92017)) (pair (pair tested92018 tested92020) (pair tested92022 tested92025)))))) (pair (pair (pair (pair (pair tested92026 (pair tested92028 tested92031)) (pair tested92034 (pair tested92038 tested92040))) (pair (pair tested92041 (pair tested92042 tested92044)) (pair (pair tested92045 tested92049) (pair tested92050 tested92053)))) (pair (pair (pair tested92056 (pair tested92057 tested92060)) (pair (pair tested92064 tested92065) (pair tested92066 tested92070))) (pair (pair tested92073 (pair tested92074 tested92076)) (pair (pair tested92079 tested92080) (pair tested92081 tested92086))))) (pair (pair (pair (pair tested92087 (pair tested92089 tested92090)) (pair tested92094 (pair tested92096 tested92099))) (pair (pair tested92101 (pair tested92104 tested92105)) (pair (pair tested92109 tested92112) (pair tested92113 tested92115)))) (pair (pair (pair tested92116 (pair tested92117 tested92121)) (pair (pair tested92122 tested92125) (pair tested92128 tested92129))) (pair (pair tested92132 (pair tested92136 tested92137)) (pair (pair tested92140 tested92141) (pair tested92145 tested92146))))))))

end A366724.Junco
#print axioms A366724.Junco.page91667
