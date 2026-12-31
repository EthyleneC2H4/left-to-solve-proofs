import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at88787 : batch kept 88787 3 = true := by decide +kernel
theorem tested88787 : Done 88787 88790 := lane at88787
theorem at88790 : batch kept 88790 3 = true := by decide +kernel
theorem tested88790 : Done 88790 88793 := lane at88790
theorem at88793 : batch kept 88793 3 = true := by decide +kernel
theorem tested88793 : Done 88793 88796 := lane at88793
theorem at88796 : batch kept 88796 4 = true := by decide +kernel
theorem tested88796 : Done 88796 88800 := lane at88796
theorem at88800 : job kept 88800 = true := by decide +kernel
theorem tested88800 : Done 88800 88801 := one at88800
theorem at88801p0 : part 88801 0 = true := by decide +kernel
theorem at88801p1 : part 88801 1 = true := by decide +kernel
theorem at88801p2 : part 88801 2 = true := by decide +kernel
theorem at88801p3 : part 88801 3 = true := by decide +kernel
theorem tested88801 : Done 88801 88802 := one (join at88801p0 at88801p1 at88801p2 at88801p3)
theorem at88802 : batch kept 88802 2 = true := by decide +kernel
theorem tested88802 : Done 88802 88804 := lane at88802
theorem at88804p0 : part 88804 0 = true := by decide +kernel
theorem at88804p1 : part 88804 1 = true := by decide +kernel
theorem at88804p2 : part 88804 2 = true := by decide +kernel
theorem at88804p3 : part 88804 3 = true := by decide +kernel
theorem tested88804 : Done 88804 88805 := one (join at88804p0 at88804p1 at88804p2 at88804p3)
theorem at88805 : batch kept 88805 4 = true := by decide +kernel
theorem tested88805 : Done 88805 88809 := lane at88805
theorem at88809 : job kept 88809 = true := by decide +kernel
theorem tested88809 : Done 88809 88810 := one at88809
theorem at88810 : batch kept 88810 2 = true := by decide +kernel
theorem tested88810 : Done 88810 88812 := lane at88810
theorem at88812 : batch kept 88812 4 = true := by decide +kernel
theorem tested88812 : Done 88812 88816 := lane at88812
theorem at88816 : job kept 88816 = true := by decide +kernel
theorem tested88816 : Done 88816 88817 := one at88816
theorem at88817 : batch kept 88817 3 = true := by decide +kernel
theorem tested88817 : Done 88817 88820 := lane at88817
theorem at88820 : batch kept 88820 4 = true := by decide +kernel
theorem tested88820 : Done 88820 88824 := lane at88820
theorem at88824 : job kept 88824 = true := by decide +kernel
theorem tested88824 : Done 88824 88825 := one at88824
theorem at88825 : job kept 88825 = true := by decide +kernel
theorem tested88825 : Done 88825 88826 := one at88825
theorem at88826 : batch kept 88826 4 = true := by decide +kernel
theorem tested88826 : Done 88826 88830 := lane at88826
theorem at88830 : batch kept 88830 2 = true := by decide +kernel
theorem tested88830 : Done 88830 88832 := lane at88830
theorem at88832 : batch kept 88832 2 = true := by decide +kernel
theorem tested88832 : Done 88832 88834 := lane at88832
theorem at88834 : batch kept 88834 2 = true := by decide +kernel
theorem tested88834 : Done 88834 88836 := lane at88834
theorem at88836 : job kept 88836 = true := by decide +kernel
theorem tested88836 : Done 88836 88837 := one at88836
theorem at88837 : batch kept 88837 3 = true := by decide +kernel
theorem tested88837 : Done 88837 88840 := lane at88837
theorem at88840 : job kept 88840 = true := by decide +kernel
theorem tested88840 : Done 88840 88841 := one at88840
theorem at88841 : batch kept 88841 4 = true := by decide +kernel
theorem tested88841 : Done 88841 88845 := lane at88841
theorem at88845 : job kept 88845 = true := by decide +kernel
theorem tested88845 : Done 88845 88846 := one at88845
theorem at88846 : job kept 88846 = true := by decide +kernel
theorem tested88846 : Done 88846 88847 := one at88846
theorem at88847 : batch kept 88847 2 = true := by decide +kernel
theorem tested88847 : Done 88847 88849 := lane at88847
theorem at88849 : job kept 88849 = true := by decide +kernel
theorem tested88849 : Done 88849 88850 := one at88849
theorem at88850 : batch kept 88850 2 = true := by decide +kernel
theorem tested88850 : Done 88850 88852 := lane at88850
theorem at88852 : job kept 88852 = true := by decide +kernel
theorem tested88852 : Done 88852 88853 := one at88852
theorem at88853 : batch kept 88853 4 = true := by decide +kernel
theorem tested88853 : Done 88853 88857 := lane at88853
theorem at88857 : batch kept 88857 2 = true := by decide +kernel
theorem tested88857 : Done 88857 88859 := lane at88857
theorem at88859 : batch kept 88859 2 = true := by decide +kernel
theorem tested88859 : Done 88859 88861 := lane at88859
theorem at88861 : batch kept 88861 3 = true := by decide +kernel
theorem tested88861 : Done 88861 88864 := lane at88861
theorem at88864 : job kept 88864 = true := by decide +kernel
theorem tested88864 : Done 88864 88865 := one at88864
theorem at88865 : batch kept 88865 2 = true := by decide +kernel
theorem tested88865 : Done 88865 88867 := lane at88865
theorem at88867 : batch kept 88867 3 = true := by decide +kernel
theorem tested88867 : Done 88867 88870 := lane at88867
theorem at88870 : batch kept 88870 3 = true := by decide +kernel
theorem tested88870 : Done 88870 88873 := lane at88870
theorem at88873 : job kept 88873 = true := by decide +kernel
theorem tested88873 : Done 88873 88874 := one at88873
theorem at88874 : batch kept 88874 2 = true := by decide +kernel
theorem tested88874 : Done 88874 88876 := lane at88874
theorem at88876 : job kept 88876 = true := by decide +kernel
theorem tested88876 : Done 88876 88877 := one at88876
theorem at88877 : batch kept 88877 4 = true := by decide +kernel
theorem tested88877 : Done 88877 88881 := lane at88877
theorem at88881 : job kept 88881 = true := by decide +kernel
theorem tested88881 : Done 88881 88882 := one at88881
theorem at88882 : batch kept 88882 2 = true := by decide +kernel
theorem tested88882 : Done 88882 88884 := lane at88882
theorem at88884 : job kept 88884 = true := by decide +kernel
theorem tested88884 : Done 88884 88885 := one at88884
theorem at88885 : batch kept 88885 3 = true := by decide +kernel
theorem tested88885 : Done 88885 88888 := lane at88885
theorem at88888 : job kept 88888 = true := by decide +kernel
theorem tested88888 : Done 88888 88889 := one at88888
theorem at88889 : batch kept 88889 3 = true := by decide +kernel
theorem tested88889 : Done 88889 88892 := lane at88889
theorem at88892 : batch kept 88892 2 = true := by decide +kernel
theorem tested88892 : Done 88892 88894 := lane at88892
theorem at88894 : job kept 88894 = true := by decide +kernel
theorem tested88894 : Done 88894 88895 := one at88894
theorem at88895 : batch kept 88895 2 = true := by decide +kernel
theorem tested88895 : Done 88895 88897 := lane at88895
theorem at88897 : batch kept 88897 2 = true := by decide +kernel
theorem tested88897 : Done 88897 88899 := lane at88897
theorem at88899 : job kept 88899 = true := by decide +kernel
theorem tested88899 : Done 88899 88900 := one at88899
theorem at88900 : job kept 88900 = true := by decide +kernel
theorem tested88900 : Done 88900 88901 := one at88900
theorem at88901 : batch kept 88901 4 = true := by decide +kernel
theorem tested88901 : Done 88901 88905 := lane at88901
theorem at88905 : job kept 88905 = true := by decide +kernel
theorem tested88905 : Done 88905 88906 := one at88905
theorem at88906 : job kept 88906 = true := by decide +kernel
theorem tested88906 : Done 88906 88907 := one at88906
theorem at88907 : batch kept 88907 2 = true := by decide +kernel
theorem tested88907 : Done 88907 88909 := lane at88907
theorem at88909 : batch kept 88909 3 = true := by decide +kernel
theorem tested88909 : Done 88909 88912 := lane at88909
theorem at88912 : batch kept 88912 2 = true := by decide +kernel
theorem tested88912 : Done 88912 88914 := lane at88912
theorem at88914 : batch kept 88914 2 = true := by decide +kernel
theorem tested88914 : Done 88914 88916 := lane at88914
theorem at88916 : batch kept 88916 4 = true := by decide +kernel
theorem tested88916 : Done 88916 88920 := lane at88916
theorem at88920 : job kept 88920 = true := by decide +kernel
theorem tested88920 : Done 88920 88921 := one at88920
theorem at88921 : job kept 88921 = true := by decide +kernel
theorem tested88921 : Done 88921 88922 := one at88921
theorem at88922 : batch kept 88922 2 = true := by decide +kernel
theorem tested88922 : Done 88922 88924 := lane at88922
theorem at88924 : job kept 88924 = true := by decide +kernel
theorem tested88924 : Done 88924 88925 := one at88924
theorem at88925 : batch kept 88925 4 = true := by decide +kernel
theorem tested88925 : Done 88925 88929 := lane at88925
theorem at88929 : job kept 88929 = true := by decide +kernel
theorem tested88929 : Done 88929 88930 := one at88929
theorem at88930 : batch kept 88930 2 = true := by decide +kernel
theorem tested88930 : Done 88930 88932 := lane at88930
theorem at88932 : batch kept 88932 4 = true := by decide +kernel
theorem tested88932 : Done 88932 88936 := lane at88932
theorem at88936 : job kept 88936 = true := by decide +kernel
theorem tested88936 : Done 88936 88937 := one at88936
theorem at88937 : batch kept 88937 4 = true := by decide +kernel
theorem tested88937 : Done 88937 88941 := lane at88937
theorem at88941 : batch kept 88941 3 = true := by decide +kernel
theorem tested88941 : Done 88941 88944 := lane at88941
theorem at88944 : job kept 88944 = true := by decide +kernel
theorem tested88944 : Done 88944 88945 := one at88944
theorem at88945 : job kept 88945 = true := by decide +kernel
theorem tested88945 : Done 88945 88946 := one at88945
theorem at88946 : batch kept 88946 2 = true := by decide +kernel
theorem tested88946 : Done 88946 88948 := lane at88946
theorem at88948 : job kept 88948 = true := by decide +kernel
theorem tested88948 : Done 88948 88949 := one at88948
theorem at88949 : batch kept 88949 2 = true := by decide +kernel
theorem tested88949 : Done 88949 88951 := lane at88949
theorem at88951 : batch kept 88951 2 = true := by decide +kernel
theorem tested88951 : Done 88951 88953 := lane at88951
theorem at88953 : job kept 88953 = true := by decide +kernel
theorem tested88953 : Done 88953 88954 := one at88953
theorem at88954 : batch kept 88954 2 = true := by decide +kernel
theorem tested88954 : Done 88954 88956 := lane at88954
theorem at88956 : batch kept 88956 3 = true := by decide +kernel
theorem tested88956 : Done 88956 88959 := lane at88956
theorem at88959 : batch kept 88959 2 = true := by decide +kernel
theorem tested88959 : Done 88959 88961 := lane at88959
theorem at88961 : batch kept 88961 3 = true := by decide +kernel
theorem tested88961 : Done 88961 88964 := lane at88961
theorem at88964 : batch kept 88964 2 = true := by decide +kernel
theorem tested88964 : Done 88964 88966 := lane at88964
theorem at88966 : batch kept 88966 2 = true := by decide +kernel
theorem tested88966 : Done 88966 88968 := lane at88966
theorem at88968 : job kept 88968 = true := by decide +kernel
theorem tested88968 : Done 88968 88969 := one at88968
theorem at88969p0 : part 88969 0 = true := by decide +kernel
theorem at88969p1 : part 88969 1 = true := by decide +kernel
theorem at88969p2 : part 88969 2 = true := by decide +kernel
theorem at88969p3 : part 88969 3 = true := by decide +kernel
theorem tested88969 : Done 88969 88970 := one (join at88969p0 at88969p1 at88969p2 at88969p3)
theorem at88970 : batch kept 88970 2 = true := by decide +kernel
theorem tested88970 : Done 88970 88972 := lane at88970
theorem at88972 : batch kept 88972 2 = true := by decide +kernel
theorem tested88972 : Done 88972 88974 := lane at88972
theorem at88974 : batch kept 88974 3 = true := by decide +kernel
theorem tested88974 : Done 88974 88977 := lane at88974
theorem at88977 : batch kept 88977 2 = true := by decide +kernel
theorem tested88977 : Done 88977 88979 := lane at88977
theorem at88979 : batch kept 88979 2 = true := by decide +kernel
theorem tested88979 : Done 88979 88981 := lane at88979
theorem at88981 : batch kept 88981 3 = true := by decide +kernel
theorem tested88981 : Done 88981 88984 := lane at88981
theorem at88984 : job kept 88984 = true := by decide +kernel
theorem tested88984 : Done 88984 88985 := one at88984
theorem at88985 : batch kept 88985 2 = true := by decide +kernel
theorem tested88985 : Done 88985 88987 := lane at88985
theorem at88987 : batch kept 88987 3 = true := by decide +kernel
theorem tested88987 : Done 88987 88990 := lane at88987
theorem at88990 : batch kept 88990 2 = true := by decide +kernel
theorem tested88990 : Done 88990 88992 := lane at88990
theorem at88992 : job kept 88992 = true := by decide +kernel
theorem tested88992 : Done 88992 88993 := one at88992
theorem at88993 : job kept 88993 = true := by decide +kernel
theorem tested88993 : Done 88993 88994 := one at88993
theorem at88994 : batch kept 88994 2 = true := by decide +kernel
theorem tested88994 : Done 88994 88996 := lane at88994
theorem at88996 : job kept 88996 = true := by decide +kernel
theorem tested88996 : Done 88996 88997 := one at88996
theorem at88997 : batch kept 88997 3 = true := by decide +kernel
theorem tested88997 : Done 88997 89000 := lane at88997
theorem at89000 : batch kept 89000 2 = true := by decide +kernel
theorem tested89000 : Done 89000 89002 := lane at89000
theorem at89002 : batch kept 89002 2 = true := by decide +kernel
theorem tested89002 : Done 89002 89004 := lane at89002
theorem at89004 : job kept 89004 = true := by decide +kernel
theorem tested89004 : Done 89004 89005 := one at89004
theorem at89005 : batch kept 89005 3 = true := by decide +kernel
theorem tested89005 : Done 89005 89008 := lane at89005
theorem at89008 : batch kept 89008 2 = true := by decide +kernel
theorem tested89008 : Done 89008 89010 := lane at89008
theorem at89010 : batch kept 89010 3 = true := by decide +kernel
theorem tested89010 : Done 89010 89013 := lane at89010
theorem at89013 : job kept 89013 = true := by decide +kernel
theorem tested89013 : Done 89013 89014 := one at89013
theorem at89014 : job kept 89014 = true := by decide +kernel
theorem tested89014 : Done 89014 89015 := one at89014
theorem at89015 : batch kept 89015 2 = true := by decide +kernel
theorem tested89015 : Done 89015 89017 := lane at89015
theorem at89017 : batch kept 89017 2 = true := by decide +kernel
theorem tested89017 : Done 89017 89019 := lane at89017
theorem at89019 : job kept 89019 = true := by decide +kernel
theorem tested89019 : Done 89019 89020 := one at89019
theorem at89020 : job kept 89020 = true := by decide +kernel
theorem tested89020 : Done 89020 89021 := one at89020
theorem at89021 : batch kept 89021 4 = true := by decide +kernel
theorem tested89021 : Done 89021 89025 := lane at89021
theorem at89025 : job kept 89025 = true := by decide +kernel
theorem tested89025 : Done 89025 89026 := one at89025
theorem at89026 : batch kept 89026 2 = true := by decide +kernel
theorem tested89026 : Done 89026 89028 := lane at89026
theorem at89028 : batch kept 89028 3 = true := by decide +kernel
theorem tested89028 : Done 89028 89031 := lane at89028
theorem at89031 : job kept 89031 = true := by decide +kernel
theorem tested89031 : Done 89031 89032 := one at89031
theorem at89032 : job kept 89032 = true := by decide +kernel
theorem tested89032 : Done 89032 89033 := one at89032
theorem at89033 : batch kept 89033 2 = true := by decide +kernel
theorem tested89033 : Done 89033 89035 := lane at89033
theorem at89035 : batch kept 89035 3 = true := by decide +kernel
theorem tested89035 : Done 89035 89038 := lane at89035
theorem at89038 : batch kept 89038 3 = true := by decide +kernel
theorem tested89038 : Done 89038 89041 := lane at89038
theorem at89041p0 : part 89041 0 = true := by decide +kernel
theorem at89041p1 : part 89041 1 = true := by decide +kernel
theorem at89041p2 : part 89041 2 = true := by decide +kernel
theorem at89041p3 : part 89041 3 = true := by decide +kernel
theorem tested89041 : Done 89041 89042 := one (join at89041p0 at89041p1 at89041p2 at89041p3)
theorem at89042 : batch kept 89042 2 = true := by decide +kernel
theorem tested89042 : Done 89042 89044 := lane at89042
theorem at89044 : job kept 89044 = true := by decide +kernel
theorem tested89044 : Done 89044 89045 := one at89044
theorem at89045 : batch kept 89045 4 = true := by decide +kernel
theorem tested89045 : Done 89045 89049 := lane at89045
theorem at89049 : job kept 89049 = true := by decide +kernel
theorem tested89049 : Done 89049 89050 := one at89049
theorem at89050 : batch kept 89050 3 = true := by decide +kernel
theorem tested89050 : Done 89050 89053 := lane at89050
theorem at89053 : batch kept 89053 3 = true := by decide +kernel
theorem tested89053 : Done 89053 89056 := lane at89053
theorem at89056 : job kept 89056 = true := by decide +kernel
theorem tested89056 : Done 89056 89057 := one at89056
theorem at89057 : batch kept 89057 4 = true := by decide +kernel
theorem tested89057 : Done 89057 89061 := lane at89057
theorem at89061 : batch kept 89061 3 = true := by decide +kernel
theorem tested89061 : Done 89061 89064 := lane at89061
theorem at89064 : job kept 89064 = true := by decide +kernel
theorem tested89064 : Done 89064 89065 := one at89064
theorem at89065 : job kept 89065 = true := by decide +kernel
theorem tested89065 : Done 89065 89066 := one at89065
theorem at89066 : batch kept 89066 4 = true := by decide +kernel
theorem tested89066 : Done 89066 89070 := lane at89066
theorem at89070 : batch kept 89070 2 = true := by decide +kernel
theorem tested89070 : Done 89070 89072 := lane at89070
theorem at89072 : batch kept 89072 2 = true := by decide +kernel
theorem tested89072 : Done 89072 89074 := lane at89072
theorem at89074 : job kept 89074 = true := by decide +kernel
theorem tested89074 : Done 89074 89075 := one at89074
theorem at89075 : job kept 89075 = true := by decide +kernel
theorem tested89075 : Done 89075 89076 := one at89075
theorem at89076 : job kept 89076 = true := by decide +kernel
theorem tested89076 : Done 89076 89077 := one at89076
theorem at89077 : batch kept 89077 3 = true := by decide +kernel
theorem tested89077 : Done 89077 89080 := lane at89077
theorem at89080 : job kept 89080 = true := by decide +kernel
theorem tested89080 : Done 89080 89081 := one at89080
theorem at89081 : batch kept 89081 3 = true := by decide +kernel
theorem tested89081 : Done 89081 89084 := lane at89081
theorem at89084 : batch kept 89084 2 = true := by decide +kernel
theorem tested89084 : Done 89084 89086 := lane at89084
theorem at89086 : batch kept 89086 2 = true := by decide +kernel
theorem tested89086 : Done 89086 89088 := lane at89086
theorem at89088 : job kept 89088 = true := by decide +kernel
theorem tested89088 : Done 89088 89089 := one at89088
theorem at89089 : job kept 89089 = true := by decide +kernel
theorem tested89089 : Done 89089 89090 := one at89089
theorem at89090 : batch kept 89090 2 = true := by decide +kernel
theorem tested89090 : Done 89090 89092 := lane at89090
theorem at89092 : batch kept 89092 2 = true := by decide +kernel
theorem tested89092 : Done 89092 89094 := lane at89092
theorem at89094 : batch kept 89094 3 = true := by decide +kernel
theorem tested89094 : Done 89094 89097 := lane at89094
theorem at89097 : job kept 89097 = true := by decide +kernel
theorem tested89097 : Done 89097 89098 := one at89097
theorem at89098 : batch kept 89098 2 = true := by decide +kernel
theorem tested89098 : Done 89098 89100 := lane at89098
theorem at89100 : batch kept 89100 4 = true := by decide +kernel
theorem tested89100 : Done 89100 89104 := lane at89100
theorem at89104 : job kept 89104 = true := by decide +kernel
theorem tested89104 : Done 89104 89105 := one at89104
theorem at89105 : batch kept 89105 3 = true := by decide +kernel
theorem tested89105 : Done 89105 89108 := lane at89105
theorem at89108 : batch kept 89108 3 = true := by decide +kernel
theorem tested89108 : Done 89108 89111 := lane at89108
theorem at89111 : batch kept 89111 2 = true := by decide +kernel
theorem tested89111 : Done 89111 89113 := lane at89111
theorem at89113 : batch kept 89113 2 = true := by decide +kernel
theorem tested89113 : Done 89113 89115 := lane at89113
theorem at89115 : job kept 89115 = true := by decide +kernel
theorem tested89115 : Done 89115 89116 := one at89115
theorem at89116 : job kept 89116 = true := by decide +kernel
theorem tested89116 : Done 89116 89117 := one at89116
theorem at89117 : batch kept 89117 3 = true := by decide +kernel
theorem tested89117 : Done 89117 89120 := lane at89117
theorem at89120 : batch kept 89120 2 = true := by decide +kernel
theorem tested89120 : Done 89120 89122 := lane at89120
theorem at89122 : batch kept 89122 2 = true := by decide +kernel
theorem tested89122 : Done 89122 89124 := lane at89122
theorem at89124 : job kept 89124 = true := by decide +kernel
theorem tested89124 : Done 89124 89125 := one at89124
theorem at89125 : batch kept 89125 3 = true := by decide +kernel
theorem tested89125 : Done 89125 89128 := lane at89125
theorem at89128 : batch kept 89128 2 = true := by decide +kernel
theorem tested89128 : Done 89128 89130 := lane at89128
theorem at89130 : batch kept 89130 3 = true := by decide +kernel
theorem tested89130 : Done 89130 89133 := lane at89130
theorem at89133 : batch kept 89133 3 = true := by decide +kernel
theorem tested89133 : Done 89133 89136 := lane at89133
theorem at89136 : job kept 89136 = true := by decide +kernel
theorem tested89136 : Done 89136 89137 := one at89136
theorem at89137 : job kept 89137 = true := by decide +kernel
theorem tested89137 : Done 89137 89138 := one at89137
theorem at89138 : batch kept 89138 2 = true := by decide +kernel
theorem tested89138 : Done 89138 89140 := lane at89138
theorem at89140 : job kept 89140 = true := by decide +kernel
theorem tested89140 : Done 89140 89141 := one at89140
theorem at89141 : batch kept 89141 4 = true := by decide +kernel
theorem tested89141 : Done 89141 89145 := lane at89141
theorem at89145 : job kept 89145 = true := by decide +kernel
theorem tested89145 : Done 89145 89146 := one at89145
theorem at89146 : job kept 89146 = true := by decide +kernel
theorem tested89146 : Done 89146 89147 := one at89146
theorem at89147 : batch kept 89147 4 = true := by decide +kernel
theorem tested89147 : Done 89147 89151 := lane at89147
theorem at89151 : batch kept 89151 2 = true := by decide +kernel
theorem tested89151 : Done 89151 89153 := lane at89151
theorem at89153 : batch kept 89153 2 = true := by decide +kernel
theorem tested89153 : Done 89153 89155 := lane at89153
theorem at89155 : batch kept 89155 3 = true := by decide +kernel
theorem tested89155 : Done 89155 89158 := lane at89155
theorem at89158 : batch kept 89158 2 = true := by decide +kernel
theorem tested89158 : Done 89158 89160 := lane at89158
theorem at89160 : job kept 89160 = true := by decide +kernel
theorem tested89160 : Done 89160 89161 := one at89160
theorem at89161p0 : part 89161 0 = true := by decide +kernel
theorem at89161p1 : part 89161 1 = true := by decide +kernel
theorem at89161p2 : part 89161 2 = true := by decide +kernel
theorem at89161p3 : part 89161 3 = true := by decide +kernel
theorem tested89161 : Done 89161 89162 := one (join at89161p0 at89161p1 at89161p2 at89161p3)
theorem at89162 : batch kept 89162 2 = true := by decide +kernel
theorem tested89162 : Done 89162 89164 := lane at89162
theorem at89164 : job kept 89164 = true := by decide +kernel
theorem tested89164 : Done 89164 89165 := one at89164
theorem at89165 : batch kept 89165 4 = true := by decide +kernel
theorem tested89165 : Done 89165 89169 := lane at89165
theorem at89169 : job kept 89169 = true := by decide +kernel
theorem tested89169 : Done 89169 89170 := one at89169
theorem at89170 : batch kept 89170 2 = true := by decide +kernel
theorem tested89170 : Done 89170 89172 := lane at89170
theorem at89172 : batch kept 89172 3 = true := by decide +kernel
theorem tested89172 : Done 89172 89175 := lane at89172
theorem at89175 : job kept 89175 = true := by decide +kernel
theorem tested89175 : Done 89175 89176 := one at89175
theorem at89176 : job kept 89176 = true := by decide +kernel
theorem tested89176 : Done 89176 89177 := one at89176
theorem at89177 : batch kept 89177 3 = true := by decide +kernel
theorem tested89177 : Done 89177 89180 := lane at89177
theorem at89180 : batch kept 89180 2 = true := by decide +kernel
theorem tested89180 : Done 89180 89182 := lane at89180
theorem at89182 : batch kept 89182 2 = true := by decide +kernel
theorem tested89182 : Done 89182 89184 := lane at89182
theorem at89184 : job kept 89184 = true := by decide +kernel
theorem tested89184 : Done 89184 89185 := one at89184
theorem at89185 : job kept 89185 = true := by decide +kernel
theorem tested89185 : Done 89185 89186 := one at89185
theorem at89186 : batch kept 89186 2 = true := by decide +kernel
theorem tested89186 : Done 89186 89188 := lane at89186
theorem at89188 : job kept 89188 = true := by decide +kernel
theorem tested89188 : Done 89188 89189 := one at89188
theorem at89189 : batch kept 89189 4 = true := by decide +kernel
theorem tested89189 : Done 89189 89193 := lane at89189
theorem at89193 : job kept 89193 = true := by decide +kernel
theorem tested89193 : Done 89193 89194 := one at89193
theorem at89194 : batch kept 89194 2 = true := by decide +kernel
theorem tested89194 : Done 89194 89196 := lane at89194
theorem at89196 : job kept 89196 = true := by decide +kernel
theorem tested89196 : Done 89196 89197 := one at89196
theorem at89197 : batch kept 89197 3 = true := by decide +kernel
theorem tested89197 : Done 89197 89200 := lane at89197
theorem at89200 : job kept 89200 = true := by decide +kernel
theorem tested89200 : Done 89200 89201 := one at89200
theorem at89201 : batch kept 89201 3 = true := by decide +kernel
theorem tested89201 : Done 89201 89204 := lane at89201
theorem at89204 : batch kept 89204 2 = true := by decide +kernel
theorem tested89204 : Done 89204 89206 := lane at89204
theorem at89206 : batch kept 89206 2 = true := by decide +kernel
theorem tested89206 : Done 89206 89208 := lane at89206
theorem at89208 : job kept 89208 = true := by decide +kernel
theorem tested89208 : Done 89208 89209 := one at89208
theorem at89209p0 : part 89209 0 = true := by decide +kernel
theorem at89209p1 : part 89209 1 = true := by decide +kernel
theorem at89209p2 : part 89209 2 = true := by decide +kernel
theorem at89209p3 : part 89209 3 = true := by decide +kernel
theorem tested89209 : Done 89209 89210 := one (join at89209p0 at89209p1 at89209p2 at89209p3)
theorem at89210 : batch kept 89210 4 = true := by decide +kernel
theorem tested89210 : Done 89210 89214 := lane at89210
theorem at89214 : job kept 89214 = true := by decide +kernel
theorem tested89214 : Done 89214 89215 := one at89214
theorem at89215 : batch kept 89215 2 = true := by decide +kernel
theorem tested89215 : Done 89215 89217 := lane at89215
theorem at89217 : batch kept 89217 2 = true := by decide +kernel
theorem tested89217 : Done 89217 89219 := lane at89217
theorem at89219 : batch kept 89219 2 = true := by decide +kernel
theorem tested89219 : Done 89219 89221 := lane at89219
theorem at89221 : batch kept 89221 3 = true := by decide +kernel
theorem tested89221 : Done 89221 89224 := lane at89221
theorem at89224 : job kept 89224 = true := by decide +kernel
theorem tested89224 : Done 89224 89225 := one at89224
theorem at89225 : batch kept 89225 4 = true := by decide +kernel
theorem tested89225 : Done 89225 89229 := lane at89225
theorem at89229 : job kept 89229 = true := by decide +kernel
theorem tested89229 : Done 89229 89230 := one at89229
theorem at89230 : batch kept 89230 2 = true := by decide +kernel
theorem tested89230 : Done 89230 89232 := lane at89230
theorem at89232 : job kept 89232 = true := by decide +kernel
theorem tested89232 : Done 89232 89233 := one at89232
theorem at89233 : batch kept 89233 2 = true := by decide +kernel
theorem tested89233 : Done 89233 89235 := lane at89233
theorem at89235 : job kept 89235 = true := by decide +kernel
theorem tested89235 : Done 89235 89236 := one at89235
theorem at89236 : job kept 89236 = true := by decide +kernel
theorem tested89236 : Done 89236 89237 := one at89236
theorem at89237 : batch kept 89237 4 = true := by decide +kernel
theorem tested89237 : Done 89237 89241 := lane at89237
theorem at89241 : job kept 89241 = true := by decide +kernel
theorem tested89241 : Done 89241 89242 := one at89241
theorem at89242 : batch kept 89242 2 = true := by decide +kernel
theorem tested89242 : Done 89242 89244 := lane at89242
theorem at89244 : job kept 89244 = true := by decide +kernel
theorem tested89244 : Done 89244 89245 := one at89244
theorem at89245 : batch kept 89245 3 = true := by decide +kernel
theorem tested89245 : Done 89245 89248 := lane at89245
theorem at89248 : batch kept 89248 2 = true := by decide +kernel
theorem tested89248 : Done 89248 89250 := lane at89248
theorem at89250 : batch kept 89250 2 = true := by decide +kernel
theorem tested89250 : Done 89250 89252 := lane at89250
theorem at89252 : batch kept 89252 3 = true := by decide +kernel
theorem tested89252 : Done 89252 89255 := lane at89252
theorem at89255 : batch kept 89255 2 = true := by decide +kernel
theorem tested89255 : Done 89255 89257 := lane at89255
theorem at89257 : batch kept 89257 2 = true := by decide +kernel
theorem tested89257 : Done 89257 89259 := lane at89257
theorem at89259 : job kept 89259 = true := by decide +kernel
theorem tested89259 : Done 89259 89260 := one at89259
theorem at89260 : batch kept 89260 2 = true := by decide +kernel
theorem tested89260 : Done 89260 89262 := lane at89260
theorem at89262 : batch kept 89262 3 = true := by decide +kernel
theorem tested89262 : Done 89262 89265 := lane at89262
theorem at89265 : job kept 89265 = true := by decide +kernel
theorem tested89265 : Done 89265 89266 := one at89265
theorem at89266 : job kept 89266 = true := by decide +kernel
theorem tested89266 : Done 89266 89267 := one at89266

theorem page88787 : Done 88787 89267 :=
  (pair (pair (pair (pair (pair (pair (pair tested88787 (pair tested88790 tested88793)) (pair (pair tested88796 tested88800) (pair tested88801 tested88802))) (pair (pair (pair tested88804 tested88805) (pair tested88809 tested88810)) (pair (pair tested88812 tested88816) (pair tested88817 tested88820)))) (pair (pair (pair tested88824 (pair tested88825 tested88826)) (pair (pair tested88830 tested88832) (pair tested88834 tested88836))) (pair (pair (pair tested88837 tested88840) (pair tested88841 tested88845)) (pair (pair tested88846 tested88847) (pair tested88849 tested88850))))) (pair (pair (pair (pair tested88852 (pair tested88853 tested88857)) (pair (pair tested88859 tested88861) (pair tested88864 tested88865))) (pair (pair (pair tested88867 tested88870) (pair tested88873 tested88874)) (pair (pair tested88876 tested88877) (pair tested88881 tested88882)))) (pair (pair (pair tested88884 (pair tested88885 tested88888)) (pair (pair tested88889 tested88892) (pair tested88894 tested88895))) (pair (pair (pair tested88897 tested88899) (pair tested88900 tested88901)) (pair (pair tested88905 tested88906) (pair tested88907 tested88909)))))) (pair (pair (pair (pair (pair tested88912 (pair tested88914 tested88916)) (pair (pair tested88920 tested88921) (pair tested88922 tested88924))) (pair (pair (pair tested88925 tested88929) (pair tested88930 tested88932)) (pair (pair tested88936 tested88937) (pair tested88941 tested88944)))) (pair (pair (pair tested88945 (pair tested88946 tested88948)) (pair (pair tested88949 tested88951) (pair tested88953 tested88954))) (pair (pair (pair tested88956 tested88959) (pair tested88961 tested88964)) (pair (pair tested88966 tested88968) (pair tested88969 tested88970))))) (pair (pair (pair (pair tested88972 (pair tested88974 tested88977)) (pair (pair tested88979 tested88981) (pair tested88984 tested88985))) (pair (pair (pair tested88987 tested88990) (pair tested88992 tested88993)) (pair (pair tested88994 tested88996) (pair tested88997 tested89000)))) (pair (pair (pair tested89002 (pair tested89004 tested89005)) (pair (pair tested89008 tested89010) (pair tested89013 tested89014))) (pair (pair (pair tested89015 tested89017) (pair tested89019 tested89020)) (pair (pair tested89021 tested89025) (pair tested89026 tested89028))))))) (pair (pair (pair (pair (pair (pair tested89031 (pair tested89032 tested89033)) (pair (pair tested89035 tested89038) (pair tested89041 tested89042))) (pair (pair (pair tested89044 tested89045) (pair tested89049 tested89050)) (pair (pair tested89053 tested89056) (pair tested89057 tested89061)))) (pair (pair (pair tested89064 (pair tested89065 tested89066)) (pair (pair tested89070 tested89072) (pair tested89074 tested89075))) (pair (pair (pair tested89076 tested89077) (pair tested89080 tested89081)) (pair (pair tested89084 tested89086) (pair tested89088 tested89089))))) (pair (pair (pair (pair tested89090 (pair tested89092 tested89094)) (pair (pair tested89097 tested89098) (pair tested89100 tested89104))) (pair (pair (pair tested89105 tested89108) (pair tested89111 tested89113)) (pair (pair tested89115 tested89116) (pair tested89117 tested89120)))) (pair (pair (pair tested89122 (pair tested89124 tested89125)) (pair (pair tested89128 tested89130) (pair tested89133 tested89136))) (pair (pair (pair tested89137 tested89138) (pair tested89140 tested89141)) (pair (pair tested89145 tested89146) (pair tested89147 tested89151)))))) (pair (pair (pair (pair (pair tested89153 (pair tested89155 tested89158)) (pair (pair tested89160 tested89161) (pair tested89162 tested89164))) (pair (pair (pair tested89165 tested89169) (pair tested89170 tested89172)) (pair (pair tested89175 tested89176) (pair tested89177 tested89180)))) (pair (pair (pair tested89182 (pair tested89184 tested89185)) (pair (pair tested89186 tested89188) (pair tested89189 tested89193))) (pair (pair (pair tested89194 tested89196) (pair tested89197 tested89200)) (pair (pair tested89201 tested89204) (pair tested89206 tested89208))))) (pair (pair (pair (pair tested89209 (pair tested89210 tested89214)) (pair (pair tested89215 tested89217) (pair tested89219 tested89221))) (pair (pair (pair tested89224 tested89225) (pair tested89229 tested89230)) (pair (pair tested89232 tested89233) (pair tested89235 tested89236)))) (pair (pair (pair tested89237 (pair tested89241 tested89242)) (pair (pair tested89244 tested89245) (pair tested89248 tested89250))) (pair (pair (pair tested89252 tested89255) (pair tested89257 tested89259)) (pair (pair tested89260 tested89262) (pair tested89265 tested89266))))))))

end A366724.Junco
#print axioms A366724.Junco.page88787
