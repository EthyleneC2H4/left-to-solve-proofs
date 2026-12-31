import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at50901 : job kept 50901 = true := by decide +kernel
theorem tested50901 : Done 50901 50902 := one at50901
theorem at50902 : job kept 50902 = true := by decide +kernel
theorem tested50902 : Done 50902 50903 := one at50902
theorem at50903 : job kept 50903 = true := by decide +kernel
theorem tested50903 : Done 50903 50904 := one at50903
theorem at50904 : job kept 50904 = true := by decide +kernel
theorem tested50904 : Done 50904 50905 := one at50904
theorem at50905p0 : part 50905 0 = true := by decide +kernel
theorem at50905p1 : part 50905 1 = true := by decide +kernel
theorem at50905p2 : part 50905 2 = true := by decide +kernel
theorem at50905p3 : part 50905 3 = true := by decide +kernel
theorem tested50905 : Done 50905 50906 := one (join at50905p0 at50905p1 at50905p2 at50905p3)
theorem at50906 : batch kept 50906 2 = true := by decide +kernel
theorem tested50906 : Done 50906 50908 := lane at50906
theorem at50908 : job kept 50908 = true := by decide +kernel
theorem tested50908 : Done 50908 50909 := one at50908
theorem at50909 : job kept 50909 = true := by decide +kernel
theorem tested50909 : Done 50909 50910 := one at50909
theorem at50910 : job kept 50910 = true := by decide +kernel
theorem tested50910 : Done 50910 50911 := one at50910
theorem at50911 : job kept 50911 = true := by decide +kernel
theorem tested50911 : Done 50911 50912 := one at50911
theorem at50912 : job kept 50912 = true := by decide +kernel
theorem tested50912 : Done 50912 50913 := one at50912
theorem at50913 : job kept 50913 = true := by decide +kernel
theorem tested50913 : Done 50913 50914 := one at50913
theorem at50914 : job kept 50914 = true := by decide +kernel
theorem tested50914 : Done 50914 50915 := one at50914
theorem at50915 : job kept 50915 = true := by decide +kernel
theorem tested50915 : Done 50915 50916 := one at50915
theorem at50916 : job kept 50916 = true := by decide +kernel
theorem tested50916 : Done 50916 50917 := one at50916
theorem at50917 : batch kept 50917 2 = true := by decide +kernel
theorem tested50917 : Done 50917 50919 := lane at50917
theorem at50919 : job kept 50919 = true := by decide +kernel
theorem tested50919 : Done 50919 50920 := one at50919
theorem at50920p0 : part 50920 0 = true := by decide +kernel
theorem at50920p1 : part 50920 1 = true := by decide +kernel
theorem at50920p2 : part 50920 2 = true := by decide +kernel
theorem at50920p3 : part 50920 3 = true := by decide +kernel
theorem tested50920 : Done 50920 50921 := one (join at50920p0 at50920p1 at50920p2 at50920p3)
theorem at50921 : job kept 50921 = true := by decide +kernel
theorem tested50921 : Done 50921 50922 := one at50921
theorem at50922 : batch kept 50922 2 = true := by decide +kernel
theorem tested50922 : Done 50922 50924 := lane at50922
theorem at50924 : job kept 50924 = true := by decide +kernel
theorem tested50924 : Done 50924 50925 := one at50924
theorem at50925 : job kept 50925 = true := by decide +kernel
theorem tested50925 : Done 50925 50926 := one at50925
theorem at50926p0 : part 50926 0 = true := by decide +kernel
theorem at50926p1 : part 50926 1 = true := by decide +kernel
theorem at50926p2 : part 50926 2 = true := by decide +kernel
theorem at50926p3 : part 50926 3 = true := by decide +kernel
theorem tested50926 : Done 50926 50927 := one (join at50926p0 at50926p1 at50926p2 at50926p3)
theorem at50927 : job kept 50927 = true := by decide +kernel
theorem tested50927 : Done 50927 50928 := one at50927
theorem at50928 : job kept 50928 = true := by decide +kernel
theorem tested50928 : Done 50928 50929 := one at50928
theorem at50929p0 : part 50929 0 = true := by decide +kernel
theorem at50929p1 : part 50929 1 = true := by decide +kernel
theorem at50929p2 : part 50929 2 = true := by decide +kernel
theorem at50929p3 : part 50929 3 = true := by decide +kernel
theorem tested50929 : Done 50929 50930 := one (join at50929p0 at50929p1 at50929p2 at50929p3)
theorem at50930 : batch kept 50930 2 = true := by decide +kernel
theorem tested50930 : Done 50930 50932 := lane at50930
theorem at50932 : job kept 50932 = true := by decide +kernel
theorem tested50932 : Done 50932 50933 := one at50932
theorem at50933 : job kept 50933 = true := by decide +kernel
theorem tested50933 : Done 50933 50934 := one at50933
theorem at50934 : job kept 50934 = true := by decide +kernel
theorem tested50934 : Done 50934 50935 := one at50934
theorem at50935 : job kept 50935 = true := by decide +kernel
theorem tested50935 : Done 50935 50936 := one at50935
theorem at50936 : job kept 50936 = true := by decide +kernel
theorem tested50936 : Done 50936 50937 := one at50936
theorem at50937 : job kept 50937 = true := by decide +kernel
theorem tested50937 : Done 50937 50938 := one at50937
theorem at50938 : job kept 50938 = true := by decide +kernel
theorem tested50938 : Done 50938 50939 := one at50938
theorem at50939 : job kept 50939 = true := by decide +kernel
theorem tested50939 : Done 50939 50940 := one at50939
theorem at50940 : job kept 50940 = true := by decide +kernel
theorem tested50940 : Done 50940 50941 := one at50940
theorem at50941 : job kept 50941 = true := by decide +kernel
theorem tested50941 : Done 50941 50942 := one at50941
theorem at50942 : batch kept 50942 2 = true := by decide +kernel
theorem tested50942 : Done 50942 50944 := lane at50942
theorem at50944p0 : part 50944 0 = true := by decide +kernel
theorem at50944p1 : part 50944 1 = true := by decide +kernel
theorem at50944p2 : part 50944 2 = true := by decide +kernel
theorem at50944p3 : part 50944 3 = true := by decide +kernel
theorem tested50944 : Done 50944 50945 := one (join at50944p0 at50944p1 at50944p2 at50944p3)
theorem at50945 : job kept 50945 = true := by decide +kernel
theorem tested50945 : Done 50945 50946 := one at50945
theorem at50946 : job kept 50946 = true := by decide +kernel
theorem tested50946 : Done 50946 50947 := one at50946
theorem at50947 : job kept 50947 = true := by decide +kernel
theorem tested50947 : Done 50947 50948 := one at50947
theorem at50948 : batch kept 50948 2 = true := by decide +kernel
theorem tested50948 : Done 50948 50950 := lane at50948
theorem at50950 : job kept 50950 = true := by decide +kernel
theorem tested50950 : Done 50950 50951 := one at50950
theorem at50951 : job kept 50951 = true := by decide +kernel
theorem tested50951 : Done 50951 50952 := one at50951
theorem at50952 : job kept 50952 = true := by decide +kernel
theorem tested50952 : Done 50952 50953 := one at50952
theorem at50953 : job kept 50953 = true := by decide +kernel
theorem tested50953 : Done 50953 50954 := one at50953
theorem at50954 : job kept 50954 = true := by decide +kernel
theorem tested50954 : Done 50954 50955 := one at50954
theorem at50955 : job kept 50955 = true := by decide +kernel
theorem tested50955 : Done 50955 50956 := one at50955
theorem at50956p0 : part 50956 0 = true := by decide +kernel
theorem at50956p1 : part 50956 1 = true := by decide +kernel
theorem at50956p2 : part 50956 2 = true := by decide +kernel
theorem at50956p3 : part 50956 3 = true := by decide +kernel
theorem tested50956 : Done 50956 50957 := one (join at50956p0 at50956p1 at50956p2 at50956p3)
theorem at50957 : batch kept 50957 2 = true := by decide +kernel
theorem tested50957 : Done 50957 50959 := lane at50957
theorem at50959 : job kept 50959 = true := by decide +kernel
theorem tested50959 : Done 50959 50960 := one at50959
theorem at50960 : job kept 50960 = true := by decide +kernel
theorem tested50960 : Done 50960 50961 := one at50960
theorem at50961p0 : part 50961 0 = true := by decide +kernel
theorem at50961p1 : part 50961 1 = true := by decide +kernel
theorem at50961p2 : part 50961 2 = true := by decide +kernel
theorem at50961p3 : part 50961 3 = true := by decide +kernel
theorem tested50961 : Done 50961 50962 := one (join at50961p0 at50961p1 at50961p2 at50961p3)
theorem at50962 : job kept 50962 = true := by decide +kernel
theorem tested50962 : Done 50962 50963 := one at50962
theorem at50963 : job kept 50963 = true := by decide +kernel
theorem tested50963 : Done 50963 50964 := one at50963
theorem at50964p0 : part 50964 0 = true := by decide +kernel
theorem at50964p1 : part 50964 1 = true := by decide +kernel
theorem at50964p2 : part 50964 2 = true := by decide +kernel
theorem at50964p3 : part 50964 3 = true := by decide +kernel
theorem tested50964 : Done 50964 50965 := one (join at50964p0 at50964p1 at50964p2 at50964p3)
theorem at50965 : job kept 50965 = true := by decide +kernel
theorem tested50965 : Done 50965 50966 := one at50965
theorem at50966 : batch kept 50966 2 = true := by decide +kernel
theorem tested50966 : Done 50966 50968 := lane at50966
theorem at50968p0 : part 50968 0 = true := by decide +kernel
theorem at50968p1 : part 50968 1 = true := by decide +kernel
theorem at50968p2 : part 50968 2 = true := by decide +kernel
theorem at50968p3 : part 50968 3 = true := by decide +kernel
theorem tested50968 : Done 50968 50969 := one (join at50968p0 at50968p1 at50968p2 at50968p3)
theorem at50969 : job kept 50969 = true := by decide +kernel
theorem tested50969 : Done 50969 50970 := one at50969
theorem at50970 : job kept 50970 = true := by decide +kernel
theorem tested50970 : Done 50970 50971 := one at50970
theorem at50971 : job kept 50971 = true := by decide +kernel
theorem tested50971 : Done 50971 50972 := one at50971
theorem at50972 : batch kept 50972 2 = true := by decide +kernel
theorem tested50972 : Done 50972 50974 := lane at50972
theorem at50974 : job kept 50974 = true := by decide +kernel
theorem tested50974 : Done 50974 50975 := one at50974
theorem at50975 : job kept 50975 = true := by decide +kernel
theorem tested50975 : Done 50975 50976 := one at50975
theorem at50976p0 : part 50976 0 = true := by decide +kernel
theorem at50976p1 : part 50976 1 = true := by decide +kernel
theorem at50976p2 : part 50976 2 = true := by decide +kernel
theorem at50976p3 : part 50976 3 = true := by decide +kernel
theorem tested50976 : Done 50976 50977 := one (join at50976p0 at50976p1 at50976p2 at50976p3)
theorem at50977 : job kept 50977 = true := by decide +kernel
theorem tested50977 : Done 50977 50978 := one at50977
theorem at50978 : batch kept 50978 2 = true := by decide +kernel
theorem tested50978 : Done 50978 50980 := lane at50978
theorem at50980p0 : part 50980 0 = true := by decide +kernel
theorem at50980p1 : part 50980 1 = true := by decide +kernel
theorem at50980p2 : part 50980 2 = true := by decide +kernel
theorem at50980p3 : part 50980 3 = true := by decide +kernel
theorem tested50980 : Done 50980 50981 := one (join at50980p0 at50980p1 at50980p2 at50980p3)
theorem at50981 : job kept 50981 = true := by decide +kernel
theorem tested50981 : Done 50981 50982 := one at50981
theorem at50982 : job kept 50982 = true := by decide +kernel
theorem tested50982 : Done 50982 50983 := one at50982
theorem at50983 : job kept 50983 = true := by decide +kernel
theorem tested50983 : Done 50983 50984 := one at50983
theorem at50984 : job kept 50984 = true := by decide +kernel
theorem tested50984 : Done 50984 50985 := one at50984
theorem at50985 : job kept 50985 = true := by decide +kernel
theorem tested50985 : Done 50985 50986 := one at50985
theorem at50986 : job kept 50986 = true := by decide +kernel
theorem tested50986 : Done 50986 50987 := one at50986
theorem at50987 : batch kept 50987 2 = true := by decide +kernel
theorem tested50987 : Done 50987 50989 := lane at50987
theorem at50989 : job kept 50989 = true := by decide +kernel
theorem tested50989 : Done 50989 50990 := one at50989
theorem at50990 : batch kept 50990 2 = true := by decide +kernel
theorem tested50990 : Done 50990 50992 := lane at50990
theorem at50992 : job kept 50992 = true := by decide +kernel
theorem tested50992 : Done 50992 50993 := one at50992
theorem at50993 : job kept 50993 = true := by decide +kernel
theorem tested50993 : Done 50993 50994 := one at50993
theorem at50994 : job kept 50994 = true := by decide +kernel
theorem tested50994 : Done 50994 50995 := one at50994
theorem at50995 : job kept 50995 = true := by decide +kernel
theorem tested50995 : Done 50995 50996 := one at50995
theorem at50996 : job kept 50996 = true := by decide +kernel
theorem tested50996 : Done 50996 50997 := one at50996
theorem at50997 : job kept 50997 = true := by decide +kernel
theorem tested50997 : Done 50997 50998 := one at50997
theorem at50998 : job kept 50998 = true := by decide +kernel
theorem tested50998 : Done 50998 50999 := one at50998
theorem at50999 : job kept 50999 = true := by decide +kernel
theorem tested50999 : Done 50999 51000 := one at50999
theorem at51000 : job kept 51000 = true := by decide +kernel
theorem tested51000 : Done 51000 51001 := one at51000
theorem at51001p0 : part 51001 0 = true := by decide +kernel
theorem at51001p1 : part 51001 1 = true := by decide +kernel
theorem at51001p2 : part 51001 2 = true := by decide +kernel
theorem at51001p3 : part 51001 3 = true := by decide +kernel
theorem tested51001 : Done 51001 51002 := one (join at51001p0 at51001p1 at51001p2 at51001p3)
theorem at51002 : batch kept 51002 2 = true := by decide +kernel
theorem tested51002 : Done 51002 51004 := lane at51002
theorem at51004p0 : part 51004 0 = true := by decide +kernel
theorem at51004p1 : part 51004 1 = true := by decide +kernel
theorem at51004p2 : part 51004 2 = true := by decide +kernel
theorem at51004p3 : part 51004 3 = true := by decide +kernel
theorem tested51004 : Done 51004 51005 := one (join at51004p0 at51004p1 at51004p2 at51004p3)
theorem at51005 : job kept 51005 = true := by decide +kernel
theorem tested51005 : Done 51005 51006 := one at51005
theorem at51006 : job kept 51006 = true := by decide +kernel
theorem tested51006 : Done 51006 51007 := one at51006
theorem at51007 : batch kept 51007 2 = true := by decide +kernel
theorem tested51007 : Done 51007 51009 := lane at51007
theorem at51009p0 : part 51009 0 = true := by decide +kernel
theorem at51009p1 : part 51009 1 = true := by decide +kernel
theorem at51009p2 : part 51009 2 = true := by decide +kernel
theorem at51009p3 : part 51009 3 = true := by decide +kernel
theorem tested51009 : Done 51009 51010 := one (join at51009p0 at51009p1 at51009p2 at51009p3)
theorem at51010p0 : part 51010 0 = true := by decide +kernel
theorem at51010p1 : part 51010 1 = true := by decide +kernel
theorem at51010p2 : part 51010 2 = true := by decide +kernel
theorem at51010p3 : part 51010 3 = true := by decide +kernel
theorem tested51010 : Done 51010 51011 := one (join at51010p0 at51010p1 at51010p2 at51010p3)
theorem at51011 : job kept 51011 = true := by decide +kernel
theorem tested51011 : Done 51011 51012 := one at51011
theorem at51012 : job kept 51012 = true := by decide +kernel
theorem tested51012 : Done 51012 51013 := one at51012
theorem at51013 : batch kept 51013 2 = true := by decide +kernel
theorem tested51013 : Done 51013 51015 := lane at51013
theorem at51015 : job kept 51015 = true := by decide +kernel
theorem tested51015 : Done 51015 51016 := one at51015
theorem at51016p0 : part 51016 0 = true := by decide +kernel
theorem at51016p1 : part 51016 1 = true := by decide +kernel
theorem at51016p2 : part 51016 2 = true := by decide +kernel
theorem at51016p3 : part 51016 3 = true := by decide +kernel
theorem tested51016 : Done 51016 51017 := one (join at51016p0 at51016p1 at51016p2 at51016p3)
theorem at51017 : job kept 51017 = true := by decide +kernel
theorem tested51017 : Done 51017 51018 := one at51017
theorem at51018 : job kept 51018 = true := by decide +kernel
theorem tested51018 : Done 51018 51019 := one at51018
theorem at51019 : job kept 51019 = true := by decide +kernel
theorem tested51019 : Done 51019 51020 := one at51019
theorem at51020 : batch kept 51020 2 = true := by decide +kernel
theorem tested51020 : Done 51020 51022 := lane at51020
theorem at51022 : job kept 51022 = true := by decide +kernel
theorem tested51022 : Done 51022 51023 := one at51022
theorem at51023 : job kept 51023 = true := by decide +kernel
theorem tested51023 : Done 51023 51024 := one at51023
theorem at51024p0 : part 51024 0 = true := by decide +kernel
theorem at51024p1 : part 51024 1 = true := by decide +kernel
theorem at51024p2 : part 51024 2 = true := by decide +kernel
theorem at51024p3 : part 51024 3 = true := by decide +kernel
theorem tested51024 : Done 51024 51025 := one (join at51024p0 at51024p1 at51024p2 at51024p3)
theorem at51025p0 : part 51025 0 = true := by decide +kernel
theorem at51025p1 : part 51025 1 = true := by decide +kernel
theorem at51025p2 : part 51025 2 = true := by decide +kernel
theorem at51025p3 : part 51025 3 = true := by decide +kernel
theorem tested51025 : Done 51025 51026 := one (join at51025p0 at51025p1 at51025p2 at51025p3)
theorem at51026 : batch kept 51026 2 = true := by decide +kernel
theorem tested51026 : Done 51026 51028 := lane at51026
theorem at51028 : job kept 51028 = true := by decide +kernel
theorem tested51028 : Done 51028 51029 := one at51028
theorem at51029 : batch kept 51029 2 = true := by decide +kernel
theorem tested51029 : Done 51029 51031 := lane at51029
theorem at51031 : job kept 51031 = true := by decide +kernel
theorem tested51031 : Done 51031 51032 := one at51031
theorem at51032 : job kept 51032 = true := by decide +kernel
theorem tested51032 : Done 51032 51033 := one at51032
theorem at51033 : job kept 51033 = true := by decide +kernel
theorem tested51033 : Done 51033 51034 := one at51033
theorem at51034 : job kept 51034 = true := by decide +kernel
theorem tested51034 : Done 51034 51035 := one at51034
theorem at51035 : job kept 51035 = true := by decide +kernel
theorem tested51035 : Done 51035 51036 := one at51035
theorem at51036p0 : part 51036 0 = true := by decide +kernel
theorem at51036p1 : part 51036 1 = true := by decide +kernel
theorem at51036p2 : part 51036 2 = true := by decide +kernel
theorem at51036p3 : part 51036 3 = true := by decide +kernel
theorem tested51036 : Done 51036 51037 := one (join at51036p0 at51036p1 at51036p2 at51036p3)
theorem at51037 : batch kept 51037 2 = true := by decide +kernel
theorem tested51037 : Done 51037 51039 := lane at51037
theorem at51039 : job kept 51039 = true := by decide +kernel
theorem tested51039 : Done 51039 51040 := one at51039
theorem at51040 : job kept 51040 = true := by decide +kernel
theorem tested51040 : Done 51040 51041 := one at51040
theorem at51041 : job kept 51041 = true := by decide +kernel
theorem tested51041 : Done 51041 51042 := one at51041
theorem at51042 : job kept 51042 = true := by decide +kernel
theorem tested51042 : Done 51042 51043 := one at51042
theorem at51043 : job kept 51043 = true := by decide +kernel
theorem tested51043 : Done 51043 51044 := one at51043
theorem at51044 : job kept 51044 = true := by decide +kernel
theorem tested51044 : Done 51044 51045 := one at51044
theorem at51045 : job kept 51045 = true := by decide +kernel
theorem tested51045 : Done 51045 51046 := one at51045
theorem at51046p0 : part 51046 0 = true := by decide +kernel
theorem at51046p1 : part 51046 1 = true := by decide +kernel
theorem at51046p2 : part 51046 2 = true := by decide +kernel
theorem at51046p3 : part 51046 3 = true := by decide +kernel
theorem tested51046 : Done 51046 51047 := one (join at51046p0 at51046p1 at51046p2 at51046p3)
theorem at51047 : batch kept 51047 2 = true := by decide +kernel
theorem tested51047 : Done 51047 51049 := lane at51047
theorem at51049p0 : part 51049 0 = true := by decide +kernel
theorem at51049p1 : part 51049 1 = true := by decide +kernel
theorem at51049p2 : part 51049 2 = true := by decide +kernel
theorem at51049p3 : part 51049 3 = true := by decide +kernel
theorem tested51049 : Done 51049 51050 := one (join at51049p0 at51049p1 at51049p2 at51049p3)
theorem at51050 : batch kept 51050 2 = true := by decide +kernel
theorem tested51050 : Done 51050 51052 := lane at51050
theorem at51052p0 : part 51052 0 = true := by decide +kernel
theorem at51052p1 : part 51052 1 = true := by decide +kernel
theorem at51052p2 : part 51052 2 = true := by decide +kernel
theorem at51052p3 : part 51052 3 = true := by decide +kernel
theorem tested51052 : Done 51052 51053 := one (join at51052p0 at51052p1 at51052p2 at51052p3)
theorem at51053 : job kept 51053 = true := by decide +kernel
theorem tested51053 : Done 51053 51054 := one at51053
theorem at51054 : job kept 51054 = true := by decide +kernel
theorem tested51054 : Done 51054 51055 := one at51054
theorem at51055 : job kept 51055 = true := by decide +kernel
theorem tested51055 : Done 51055 51056 := one at51055
theorem at51056 : job kept 51056 = true := by decide +kernel
theorem tested51056 : Done 51056 51057 := one at51056
theorem at51057 : job kept 51057 = true := by decide +kernel
theorem tested51057 : Done 51057 51058 := one at51057
theorem at51058 : job kept 51058 = true := by decide +kernel
theorem tested51058 : Done 51058 51059 := one at51058
theorem at51059 : job kept 51059 = true := by decide +kernel
theorem tested51059 : Done 51059 51060 := one at51059
theorem at51060 : job kept 51060 = true := by decide +kernel
theorem tested51060 : Done 51060 51061 := one at51060
theorem at51061 : job kept 51061 = true := by decide +kernel
theorem tested51061 : Done 51061 51062 := one at51061
theorem at51062 : batch kept 51062 2 = true := by decide +kernel
theorem tested51062 : Done 51062 51064 := lane at51062
theorem at51064p0 : part 51064 0 = true := by decide +kernel
theorem at51064p1 : part 51064 1 = true := by decide +kernel
theorem at51064p2 : part 51064 2 = true := by decide +kernel
theorem at51064p3 : part 51064 3 = true := by decide +kernel
theorem tested51064 : Done 51064 51065 := one (join at51064p0 at51064p1 at51064p2 at51064p3)
theorem at51065 : job kept 51065 = true := by decide +kernel
theorem tested51065 : Done 51065 51066 := one at51065
theorem at51066 : job kept 51066 = true := by decide +kernel
theorem tested51066 : Done 51066 51067 := one at51066
theorem at51067 : batch kept 51067 2 = true := by decide +kernel
theorem tested51067 : Done 51067 51069 := lane at51067
theorem at51069 : job kept 51069 = true := by decide +kernel
theorem tested51069 : Done 51069 51070 := one at51069
theorem at51070 : job kept 51070 = true := by decide +kernel
theorem tested51070 : Done 51070 51071 := one at51070
theorem at51071 : job kept 51071 = true := by decide +kernel
theorem tested51071 : Done 51071 51072 := one at51071
theorem at51072 : job kept 51072 = true := by decide +kernel
theorem tested51072 : Done 51072 51073 := one at51072
theorem at51073p0 : part 51073 0 = true := by decide +kernel
theorem at51073p1 : part 51073 1 = true := by decide +kernel
theorem at51073p2 : part 51073 2 = true := by decide +kernel
theorem at51073p3 : part 51073 3 = true := by decide +kernel
theorem tested51073 : Done 51073 51074 := one (join at51073p0 at51073p1 at51073p2 at51073p3)
theorem at51074 : batch kept 51074 2 = true := by decide +kernel
theorem tested51074 : Done 51074 51076 := lane at51074
theorem at51076p0 : part 51076 0 = true := by decide +kernel
theorem at51076p1 : part 51076 1 = true := by decide +kernel
theorem at51076p2 : part 51076 2 = true := by decide +kernel
theorem at51076p3 : part 51076 3 = true := by decide +kernel
theorem tested51076 : Done 51076 51077 := one (join at51076p0 at51076p1 at51076p2 at51076p3)
theorem at51077 : batch kept 51077 2 = true := by decide +kernel
theorem tested51077 : Done 51077 51079 := lane at51077
theorem at51079 : job kept 51079 = true := by decide +kernel
theorem tested51079 : Done 51079 51080 := one at51079
theorem at51080 : job kept 51080 = true := by decide +kernel
theorem tested51080 : Done 51080 51081 := one at51080
theorem at51081p0 : part 51081 0 = true := by decide +kernel
theorem at51081p1 : part 51081 1 = true := by decide +kernel
theorem at51081p2 : part 51081 2 = true := by decide +kernel
theorem at51081p3 : part 51081 3 = true := by decide +kernel
theorem tested51081 : Done 51081 51082 := one (join at51081p0 at51081p1 at51081p2 at51081p3)
theorem at51082 : batch kept 51082 2 = true := by decide +kernel
theorem tested51082 : Done 51082 51084 := lane at51082
theorem at51084 : job kept 51084 = true := by decide +kernel
theorem tested51084 : Done 51084 51085 := one at51084
theorem at51085 : job kept 51085 = true := by decide +kernel
theorem tested51085 : Done 51085 51086 := one at51085
theorem at51086 : batch kept 51086 2 = true := by decide +kernel
theorem tested51086 : Done 51086 51088 := lane at51086
theorem at51088p0 : part 51088 0 = true := by decide +kernel
theorem at51088p1 : part 51088 1 = true := by decide +kernel
theorem at51088p2 : part 51088 2 = true := by decide +kernel
theorem at51088p3 : part 51088 3 = true := by decide +kernel
theorem tested51088 : Done 51088 51089 := one (join at51088p0 at51088p1 at51088p2 at51088p3)
theorem at51089 : job kept 51089 = true := by decide +kernel
theorem tested51089 : Done 51089 51090 := one at51089
theorem at51090 : job kept 51090 = true := by decide +kernel
theorem tested51090 : Done 51090 51091 := one at51090
theorem at51091 : job kept 51091 = true := by decide +kernel
theorem tested51091 : Done 51091 51092 := one at51091
theorem at51092 : batch kept 51092 2 = true := by decide +kernel
theorem tested51092 : Done 51092 51094 := lane at51092
theorem at51094p0 : part 51094 0 = true := by decide +kernel
theorem at51094p1 : part 51094 1 = true := by decide +kernel
theorem at51094p2 : part 51094 2 = true := by decide +kernel
theorem at51094p3 : part 51094 3 = true := by decide +kernel
theorem tested51094 : Done 51094 51095 := one (join at51094p0 at51094p1 at51094p2 at51094p3)
theorem at51095 : job kept 51095 = true := by decide +kernel
theorem tested51095 : Done 51095 51096 := one at51095
theorem at51096 : job kept 51096 = true := by decide +kernel
theorem tested51096 : Done 51096 51097 := one at51096
theorem at51097 : job kept 51097 = true := by decide +kernel
theorem tested51097 : Done 51097 51098 := one at51097
theorem at51098 : job kept 51098 = true := by decide +kernel
theorem tested51098 : Done 51098 51099 := one at51098
theorem at51099 : job kept 51099 = true := by decide +kernel
theorem tested51099 : Done 51099 51100 := one at51099
theorem at51100 : job kept 51100 = true := by decide +kernel
theorem tested51100 : Done 51100 51101 := one at51100
theorem at51101 : job kept 51101 = true := by decide +kernel
theorem tested51101 : Done 51101 51102 := one at51101
theorem at51102 : job kept 51102 = true := by decide +kernel
theorem tested51102 : Done 51102 51103 := one at51102
theorem at51103 : batch kept 51103 2 = true := by decide +kernel
theorem tested51103 : Done 51103 51105 := lane at51103
theorem at51105 : job kept 51105 = true := by decide +kernel
theorem tested51105 : Done 51105 51106 := one at51105
theorem at51106p0 : part 51106 0 = true := by decide +kernel
theorem at51106p1 : part 51106 1 = true := by decide +kernel
theorem at51106p2 : part 51106 2 = true := by decide +kernel
theorem at51106p3 : part 51106 3 = true := by decide +kernel
theorem tested51106 : Done 51106 51107 := one (join at51106p0 at51106p1 at51106p2 at51106p3)
theorem at51107 : job kept 51107 = true := by decide +kernel
theorem tested51107 : Done 51107 51108 := one at51107
theorem at51108 : job kept 51108 = true := by decide +kernel
theorem tested51108 : Done 51108 51109 := one at51108
theorem at51109 : job kept 51109 = true := by decide +kernel
theorem tested51109 : Done 51109 51110 := one at51109
theorem at51110 : batch kept 51110 2 = true := by decide +kernel
theorem tested51110 : Done 51110 51112 := lane at51110
theorem at51112 : job kept 51112 = true := by decide +kernel
theorem tested51112 : Done 51112 51113 := one at51112
theorem at51113 : job kept 51113 = true := by decide +kernel
theorem tested51113 : Done 51113 51114 := one at51113
theorem at51114 : job kept 51114 = true := by decide +kernel
theorem tested51114 : Done 51114 51115 := one at51114
theorem at51115 : job kept 51115 = true := by decide +kernel
theorem tested51115 : Done 51115 51116 := one at51115
theorem at51116 : job kept 51116 = true := by decide +kernel
theorem tested51116 : Done 51116 51117 := one at51116
theorem at51117 : job kept 51117 = true := by decide +kernel
theorem tested51117 : Done 51117 51118 := one at51117
theorem at51118 : job kept 51118 = true := by decide +kernel
theorem tested51118 : Done 51118 51119 := one at51118
theorem at51119 : job kept 51119 = true := by decide +kernel
theorem tested51119 : Done 51119 51120 := one at51119
theorem at51120 : job kept 51120 = true := by decide +kernel
theorem tested51120 : Done 51120 51121 := one at51120
theorem at51121p0 : part 51121 0 = true := by decide +kernel
theorem at51121p1 : part 51121 1 = true := by decide +kernel
theorem at51121p2 : part 51121 2 = true := by decide +kernel
theorem at51121p3 : part 51121 3 = true := by decide +kernel
theorem tested51121 : Done 51121 51122 := one (join at51121p0 at51121p1 at51121p2 at51121p3)
theorem at51122 : batch kept 51122 2 = true := by decide +kernel
theorem tested51122 : Done 51122 51124 := lane at51122
theorem at51124p0 : part 51124 0 = true := by decide +kernel
theorem at51124p1 : part 51124 1 = true := by decide +kernel
theorem at51124p2 : part 51124 2 = true := by decide +kernel
theorem at51124p3 : part 51124 3 = true := by decide +kernel
theorem tested51124 : Done 51124 51125 := one (join at51124p0 at51124p1 at51124p2 at51124p3)
theorem at51125 : job kept 51125 = true := by decide +kernel
theorem tested51125 : Done 51125 51126 := one at51125
theorem at51126 : job kept 51126 = true := by decide +kernel
theorem tested51126 : Done 51126 51127 := one at51126

theorem page50901 : Done 50901 51127 :=
  (pair (pair (pair (pair (pair (pair (pair tested50901 (pair tested50902 tested50903)) (pair tested50904 (pair tested50905 tested50906))) (pair (pair tested50908 (pair tested50909 tested50910)) (pair tested50911 (pair tested50912 tested50913)))) (pair (pair (pair tested50914 (pair tested50915 tested50916)) (pair tested50917 (pair tested50919 tested50920))) (pair (pair tested50921 (pair tested50922 tested50924)) (pair tested50925 (pair tested50926 tested50927))))) (pair (pair (pair (pair tested50928 (pair tested50929 tested50930)) (pair tested50932 (pair tested50933 tested50934))) (pair (pair tested50935 (pair tested50936 tested50937)) (pair tested50938 (pair tested50939 tested50940)))) (pair (pair (pair tested50941 (pair tested50942 tested50944)) (pair tested50945 (pair tested50946 tested50947))) (pair (pair tested50948 (pair tested50950 tested50951)) (pair tested50952 (pair tested50953 tested50954)))))) (pair (pair (pair (pair (pair tested50955 (pair tested50956 tested50957)) (pair tested50959 (pair tested50960 tested50961))) (pair (pair tested50962 (pair tested50963 tested50964)) (pair tested50965 (pair tested50966 tested50968)))) (pair (pair (pair tested50969 (pair tested50970 tested50971)) (pair tested50972 (pair tested50974 tested50975))) (pair (pair tested50976 (pair tested50977 tested50978)) (pair tested50980 (pair tested50981 tested50982))))) (pair (pair (pair (pair tested50983 (pair tested50984 tested50985)) (pair tested50986 (pair tested50987 tested50989))) (pair (pair tested50990 (pair tested50992 tested50993)) (pair tested50994 (pair tested50995 tested50996)))) (pair (pair (pair tested50997 (pair tested50998 tested50999)) (pair tested51000 (pair tested51001 tested51002))) (pair (pair tested51004 (pair tested51005 tested51006)) (pair (pair tested51007 tested51009) (pair tested51010 tested51011))))))) (pair (pair (pair (pair (pair (pair tested51012 (pair tested51013 tested51015)) (pair tested51016 (pair tested51017 tested51018))) (pair (pair tested51019 (pair tested51020 tested51022)) (pair tested51023 (pair tested51024 tested51025)))) (pair (pair (pair tested51026 (pair tested51028 tested51029)) (pair tested51031 (pair tested51032 tested51033))) (pair (pair tested51034 (pair tested51035 tested51036)) (pair tested51037 (pair tested51039 tested51040))))) (pair (pair (pair (pair tested51041 (pair tested51042 tested51043)) (pair tested51044 (pair tested51045 tested51046))) (pair (pair tested51047 (pair tested51049 tested51050)) (pair tested51052 (pair tested51053 tested51054)))) (pair (pair (pair tested51055 (pair tested51056 tested51057)) (pair tested51058 (pair tested51059 tested51060))) (pair (pair tested51061 (pair tested51062 tested51064)) (pair (pair tested51065 tested51066) (pair tested51067 tested51069)))))) (pair (pair (pair (pair (pair tested51070 (pair tested51071 tested51072)) (pair tested51073 (pair tested51074 tested51076))) (pair (pair tested51077 (pair tested51079 tested51080)) (pair tested51081 (pair tested51082 tested51084)))) (pair (pair (pair tested51085 (pair tested51086 tested51088)) (pair tested51089 (pair tested51090 tested51091))) (pair (pair tested51092 (pair tested51094 tested51095)) (pair tested51096 (pair tested51097 tested51098))))) (pair (pair (pair (pair tested51099 (pair tested51100 tested51101)) (pair tested51102 (pair tested51103 tested51105))) (pair (pair tested51106 (pair tested51107 tested51108)) (pair tested51109 (pair tested51110 tested51112)))) (pair (pair (pair tested51113 (pair tested51114 tested51115)) (pair tested51116 (pair tested51117 tested51118))) (pair (pair tested51119 (pair tested51120 tested51121)) (pair (pair tested51122 tested51124) (pair tested51125 tested51126))))))))

end A366724.Junco
#print axioms A366724.Junco.page50901
