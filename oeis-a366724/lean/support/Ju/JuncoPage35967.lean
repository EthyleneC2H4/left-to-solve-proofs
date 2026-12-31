import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at35967 : job kept 35967 = true := by decide +kernel
theorem tested35967 : Done 35967 35968 := one at35967
theorem at35968p0 : part 35968 0 = true := by decide +kernel
theorem at35968p1 : part 35968 1 = true := by decide +kernel
theorem at35968p2 : part 35968 2 = true := by decide +kernel
theorem at35968p3 : part 35968 3 = true := by decide +kernel
theorem tested35968 : Done 35968 35969 := one (join at35968p0 at35968p1 at35968p2 at35968p3)
theorem at35969 : job kept 35969 = true := by decide +kernel
theorem tested35969 : Done 35969 35970 := one at35969
theorem at35970 : job kept 35970 = true := by decide +kernel
theorem tested35970 : Done 35970 35971 := one at35970
theorem at35971 : job kept 35971 = true := by decide +kernel
theorem tested35971 : Done 35971 35972 := one at35971
theorem at35972 : batch kept 35972 2 = true := by decide +kernel
theorem tested35972 : Done 35972 35974 := lane at35972
theorem at35974p0 : part 35974 0 = true := by decide +kernel
theorem at35974p1 : part 35974 1 = true := by decide +kernel
theorem at35974p2 : part 35974 2 = true := by decide +kernel
theorem at35974p3 : part 35974 3 = true := by decide +kernel
theorem tested35974 : Done 35974 35975 := one (join at35974p0 at35974p1 at35974p2 at35974p3)
theorem at35975 : job kept 35975 = true := by decide +kernel
theorem tested35975 : Done 35975 35976 := one at35975
theorem at35976 : job kept 35976 = true := by decide +kernel
theorem tested35976 : Done 35976 35977 := one at35976
theorem at35977p0 : part 35977 0 = true := by decide +kernel
theorem at35977p1 : part 35977 1 = true := by decide +kernel
theorem at35977p2 : part 35977 2 = true := by decide +kernel
theorem at35977p3 : part 35977 3 = true := by decide +kernel
theorem tested35977 : Done 35977 35978 := one (join at35977p0 at35977p1 at35977p2 at35977p3)
theorem at35978 : job kept 35978 = true := by decide +kernel
theorem tested35978 : Done 35978 35979 := one at35978
theorem at35979 : job kept 35979 = true := by decide +kernel
theorem tested35979 : Done 35979 35980 := one at35979
theorem at35980p0 : part 35980 0 = true := by decide +kernel
theorem at35980p1 : part 35980 1 = true := by decide +kernel
theorem at35980p2 : part 35980 2 = true := by decide +kernel
theorem at35980p3 : part 35980 3 = true := by decide +kernel
theorem tested35980 : Done 35980 35981 := one (join at35980p0 at35980p1 at35980p2 at35980p3)
theorem at35981 : job kept 35981 = true := by decide +kernel
theorem tested35981 : Done 35981 35982 := one at35981
theorem at35982 : job kept 35982 = true := by decide +kernel
theorem tested35982 : Done 35982 35983 := one at35982
theorem at35983 : job kept 35983 = true := by decide +kernel
theorem tested35983 : Done 35983 35984 := one at35983
theorem at35984 : job kept 35984 = true := by decide +kernel
theorem tested35984 : Done 35984 35985 := one at35984
theorem at35985 : job kept 35985 = true := by decide +kernel
theorem tested35985 : Done 35985 35986 := one at35985
theorem at35986p0 : part 35986 0 = true := by decide +kernel
theorem at35986p1 : part 35986 1 = true := by decide +kernel
theorem at35986p2 : part 35986 2 = true := by decide +kernel
theorem at35986p3 : part 35986 3 = true := by decide +kernel
theorem tested35986 : Done 35986 35987 := one (join at35986p0 at35986p1 at35986p2 at35986p3)
theorem at35987 : job kept 35987 = true := by decide +kernel
theorem tested35987 : Done 35987 35988 := one at35987
theorem at35988p0 : part 35988 0 = true := by decide +kernel
theorem at35988p1 : part 35988 1 = true := by decide +kernel
theorem at35988p2 : part 35988 2 = true := by decide +kernel
theorem at35988p3 : part 35988 3 = true := by decide +kernel
theorem tested35988 : Done 35988 35989 := one (join at35988p0 at35988p1 at35988p2 at35988p3)
theorem at35989 : job kept 35989 = true := by decide +kernel
theorem tested35989 : Done 35989 35990 := one at35989
theorem at35990 : batch kept 35990 2 = true := by decide +kernel
theorem tested35990 : Done 35990 35992 := lane at35990
theorem at35992 : job kept 35992 = true := by decide +kernel
theorem tested35992 : Done 35992 35993 := one at35992
theorem at35993 : job kept 35993 = true := by decide +kernel
theorem tested35993 : Done 35993 35994 := one at35993
theorem at35994 : job kept 35994 = true := by decide +kernel
theorem tested35994 : Done 35994 35995 := one at35994
theorem at35995 : job kept 35995 = true := by decide +kernel
theorem tested35995 : Done 35995 35996 := one at35995
theorem at35996 : job kept 35996 = true := by decide +kernel
theorem tested35996 : Done 35996 35997 := one at35996
theorem at35997 : job kept 35997 = true := by decide +kernel
theorem tested35997 : Done 35997 35998 := one at35997
theorem at35998 : job kept 35998 = true := by decide +kernel
theorem tested35998 : Done 35998 35999 := one at35998
theorem at35999 : job kept 35999 = true := by decide +kernel
theorem tested35999 : Done 35999 36000 := one at35999
theorem at36000 : job kept 36000 = true := by decide +kernel
theorem tested36000 : Done 36000 36001 := one at36000
theorem at36001p0 : part 36001 0 = true := by decide +kernel
theorem at36001p1 : part 36001 1 = true := by decide +kernel
theorem at36001p2 : part 36001 2 = true := by decide +kernel
theorem at36001p3 : part 36001 3 = true := by decide +kernel
theorem tested36001 : Done 36001 36002 := one (join at36001p0 at36001p1 at36001p2 at36001p3)
theorem at36002 : batch kept 36002 2 = true := by decide +kernel
theorem tested36002 : Done 36002 36004 := lane at36002
theorem at36004p0 : part 36004 0 = true := by decide +kernel
theorem at36004p1 : part 36004 1 = true := by decide +kernel
theorem at36004p2 : part 36004 2 = true := by decide +kernel
theorem at36004p3 : part 36004 3 = true := by decide +kernel
theorem tested36004 : Done 36004 36005 := one (join at36004p0 at36004p1 at36004p2 at36004p3)
theorem at36005 : job kept 36005 = true := by decide +kernel
theorem tested36005 : Done 36005 36006 := one at36005
theorem at36006 : job kept 36006 = true := by decide +kernel
theorem tested36006 : Done 36006 36007 := one at36006
theorem at36007 : job kept 36007 = true := by decide +kernel
theorem tested36007 : Done 36007 36008 := one at36007
theorem at36008 : job kept 36008 = true := by decide +kernel
theorem tested36008 : Done 36008 36009 := one at36008
theorem at36009p0 : part 36009 0 = true := by decide +kernel
theorem at36009p1 : part 36009 1 = true := by decide +kernel
theorem at36009p2 : part 36009 2 = true := by decide +kernel
theorem at36009p3 : part 36009 3 = true := by decide +kernel
theorem tested36009 : Done 36009 36010 := one (join at36009p0 at36009p1 at36009p2 at36009p3)
theorem at36010p0 : part 36010 0 = true := by decide +kernel
theorem at36010p1 : part 36010 1 = true := by decide +kernel
theorem at36010p2 : part 36010 2 = true := by decide +kernel
theorem at36010p3 : part 36010 3 = true := by decide +kernel
theorem tested36010 : Done 36010 36011 := one (join at36010p0 at36010p1 at36010p2 at36010p3)
theorem at36011 : job kept 36011 = true := by decide +kernel
theorem tested36011 : Done 36011 36012 := one at36011
theorem at36012 : job kept 36012 = true := by decide +kernel
theorem tested36012 : Done 36012 36013 := one at36012
theorem at36013 : job kept 36013 = true := by decide +kernel
theorem tested36013 : Done 36013 36014 := one at36013
theorem at36014 : job kept 36014 = true := by decide +kernel
theorem tested36014 : Done 36014 36015 := one at36014
theorem at36015 : job kept 36015 = true := by decide +kernel
theorem tested36015 : Done 36015 36016 := one at36015
theorem at36016p0 : part 36016 0 = true := by decide +kernel
theorem at36016p1 : part 36016 1 = true := by decide +kernel
theorem at36016p2 : part 36016 2 = true := by decide +kernel
theorem at36016p3 : part 36016 3 = true := by decide +kernel
theorem tested36016 : Done 36016 36017 := one (join at36016p0 at36016p1 at36016p2 at36016p3)
theorem at36017 : job kept 36017 = true := by decide +kernel
theorem tested36017 : Done 36017 36018 := one at36017
theorem at36018 : job kept 36018 = true := by decide +kernel
theorem tested36018 : Done 36018 36019 := one at36018
theorem at36019 : job kept 36019 = true := by decide +kernel
theorem tested36019 : Done 36019 36020 := one at36019
theorem at36020 : job kept 36020 = true := by decide +kernel
theorem tested36020 : Done 36020 36021 := one at36020
theorem at36021 : job kept 36021 = true := by decide +kernel
theorem tested36021 : Done 36021 36022 := one at36021
theorem at36022 : job kept 36022 = true := by decide +kernel
theorem tested36022 : Done 36022 36023 := one at36022
theorem at36023 : job kept 36023 = true := by decide +kernel
theorem tested36023 : Done 36023 36024 := one at36023
theorem at36024p0 : part 36024 0 = true := by decide +kernel
theorem at36024p1 : part 36024 1 = true := by decide +kernel
theorem at36024p2 : part 36024 2 = true := by decide +kernel
theorem at36024p3 : part 36024 3 = true := by decide +kernel
theorem tested36024 : Done 36024 36025 := one (join at36024p0 at36024p1 at36024p2 at36024p3)
theorem at36025p0 : part 36025 0 = true := by decide +kernel
theorem at36025p1 : part 36025 1 = true := by decide +kernel
theorem at36025p2 : part 36025 2 = true := by decide +kernel
theorem at36025p3 : part 36025 3 = true := by decide +kernel
theorem tested36025 : Done 36025 36026 := one (join at36025p0 at36025p1 at36025p2 at36025p3)
theorem at36026 : batch kept 36026 2 = true := by decide +kernel
theorem tested36026 : Done 36026 36028 := lane at36026
theorem at36028p0 : part 36028 0 = true := by decide +kernel
theorem at36028p1 : part 36028 1 = true := by decide +kernel
theorem at36028p2 : part 36028 2 = true := by decide +kernel
theorem at36028p3 : part 36028 3 = true := by decide +kernel
theorem tested36028 : Done 36028 36029 := one (join at36028p0 at36028p1 at36028p2 at36028p3)
theorem at36029 : job kept 36029 = true := by decide +kernel
theorem tested36029 : Done 36029 36030 := one at36029
theorem at36030 : job kept 36030 = true := by decide +kernel
theorem tested36030 : Done 36030 36031 := one at36030
theorem at36031 : job kept 36031 = true := by decide +kernel
theorem tested36031 : Done 36031 36032 := one at36031
theorem at36032 : job kept 36032 = true := by decide +kernel
theorem tested36032 : Done 36032 36033 := one at36032
theorem at36033 : job kept 36033 = true := by decide +kernel
theorem tested36033 : Done 36033 36034 := one at36033
theorem at36034p0 : part 36034 0 = true := by decide +kernel
theorem at36034p1 : part 36034 1 = true := by decide +kernel
theorem at36034p2 : part 36034 2 = true := by decide +kernel
theorem at36034p3 : part 36034 3 = true := by decide +kernel
theorem tested36034 : Done 36034 36035 := one (join at36034p0 at36034p1 at36034p2 at36034p3)
theorem at36035 : job kept 36035 = true := by decide +kernel
theorem tested36035 : Done 36035 36036 := one at36035
theorem at36036 : job kept 36036 = true := by decide +kernel
theorem tested36036 : Done 36036 36037 := one at36036
theorem at36037 : job kept 36037 = true := by decide +kernel
theorem tested36037 : Done 36037 36038 := one at36037
theorem at36038 : batch kept 36038 2 = true := by decide +kernel
theorem tested36038 : Done 36038 36040 := lane at36038
theorem at36040p0 : part 36040 0 = true := by decide +kernel
theorem at36040p1 : part 36040 1 = true := by decide +kernel
theorem at36040p2 : part 36040 2 = true := by decide +kernel
theorem at36040p3 : part 36040 3 = true := by decide +kernel
theorem tested36040 : Done 36040 36041 := one (join at36040p0 at36040p1 at36040p2 at36040p3)
theorem at36041 : job kept 36041 = true := by decide +kernel
theorem tested36041 : Done 36041 36042 := one at36041
theorem at36042 : job kept 36042 = true := by decide +kernel
theorem tested36042 : Done 36042 36043 := one at36042
theorem at36043 : job kept 36043 = true := by decide +kernel
theorem tested36043 : Done 36043 36044 := one at36043
theorem at36044 : job kept 36044 = true := by decide +kernel
theorem tested36044 : Done 36044 36045 := one at36044
theorem at36045 : job kept 36045 = true := by decide +kernel
theorem tested36045 : Done 36045 36046 := one at36045
theorem at36046p0 : part 36046 0 = true := by decide +kernel
theorem at36046p1 : part 36046 1 = true := by decide +kernel
theorem at36046p2 : part 36046 2 = true := by decide +kernel
theorem at36046p3 : part 36046 3 = true := by decide +kernel
theorem tested36046 : Done 36046 36047 := one (join at36046p0 at36046p1 at36046p2 at36046p3)
theorem at36047 : batch kept 36047 2 = true := by decide +kernel
theorem tested36047 : Done 36047 36049 := lane at36047
theorem at36049p0 : part 36049 0 = true := by decide +kernel
theorem at36049p1 : part 36049 1 = true := by decide +kernel
theorem at36049p2 : part 36049 2 = true := by decide +kernel
theorem at36049p3 : part 36049 3 = true := by decide +kernel
theorem tested36049 : Done 36049 36050 := one (join at36049p0 at36049p1 at36049p2 at36049p3)
theorem at36050 : job kept 36050 = true := by decide +kernel
theorem tested36050 : Done 36050 36051 := one at36050
theorem at36051 : job kept 36051 = true := by decide +kernel
theorem tested36051 : Done 36051 36052 := one at36051
theorem at36052p0 : part 36052 0 = true := by decide +kernel
theorem at36052p1 : part 36052 1 = true := by decide +kernel
theorem at36052p2 : part 36052 2 = true := by decide +kernel
theorem at36052p3 : part 36052 3 = true := by decide +kernel
theorem tested36052 : Done 36052 36053 := one (join at36052p0 at36052p1 at36052p2 at36052p3)
theorem at36053 : job kept 36053 = true := by decide +kernel
theorem tested36053 : Done 36053 36054 := one at36053
theorem at36054 : job kept 36054 = true := by decide +kernel
theorem tested36054 : Done 36054 36055 := one at36054
theorem at36055 : job kept 36055 = true := by decide +kernel
theorem tested36055 : Done 36055 36056 := one at36055
theorem at36056 : job kept 36056 = true := by decide +kernel
theorem tested36056 : Done 36056 36057 := one at36056
theorem at36057 : job kept 36057 = true := by decide +kernel
theorem tested36057 : Done 36057 36058 := one at36057
theorem at36058 : job kept 36058 = true := by decide +kernel
theorem tested36058 : Done 36058 36059 := one at36058
theorem at36059 : job kept 36059 = true := by decide +kernel
theorem tested36059 : Done 36059 36060 := one at36059
theorem at36060 : job kept 36060 = true := by decide +kernel
theorem tested36060 : Done 36060 36061 := one at36060
theorem at36061 : job kept 36061 = true := by decide +kernel
theorem tested36061 : Done 36061 36062 := one at36061
theorem at36062 : batch kept 36062 2 = true := by decide +kernel
theorem tested36062 : Done 36062 36064 := lane at36062
theorem at36064p0 : part 36064 0 = true := by decide +kernel
theorem at36064p1 : part 36064 1 = true := by decide +kernel
theorem at36064p2 : part 36064 2 = true := by decide +kernel
theorem at36064p3 : part 36064 3 = true := by decide +kernel
theorem tested36064 : Done 36064 36065 := one (join at36064p0 at36064p1 at36064p2 at36064p3)
theorem at36065 : job kept 36065 = true := by decide +kernel
theorem tested36065 : Done 36065 36066 := one at36065
theorem at36066 : job kept 36066 = true := by decide +kernel
theorem tested36066 : Done 36066 36067 := one at36066
theorem at36067 : batch kept 36067 2 = true := by decide +kernel
theorem tested36067 : Done 36067 36069 := lane at36067
theorem at36069 : job kept 36069 = true := by decide +kernel
theorem tested36069 : Done 36069 36070 := one at36069
theorem at36070p0 : part 36070 0 = true := by decide +kernel
theorem at36070p1 : part 36070 1 = true := by decide +kernel
theorem at36070p2 : part 36070 2 = true := by decide +kernel
theorem at36070p3 : part 36070 3 = true := by decide +kernel
theorem tested36070 : Done 36070 36071 := one (join at36070p0 at36070p1 at36070p2 at36070p3)
theorem at36071 : job kept 36071 = true := by decide +kernel
theorem tested36071 : Done 36071 36072 := one at36071
theorem at36072 : job kept 36072 = true := by decide +kernel
theorem tested36072 : Done 36072 36073 := one at36072
theorem at36073p0 : part 36073 0 = true := by decide +kernel
theorem at36073p1 : part 36073 1 = true := by decide +kernel
theorem at36073p2 : part 36073 2 = true := by decide +kernel
theorem at36073p3 : part 36073 3 = true := by decide +kernel
theorem tested36073 : Done 36073 36074 := one (join at36073p0 at36073p1 at36073p2 at36073p3)
theorem at36074 : batch kept 36074 2 = true := by decide +kernel
theorem tested36074 : Done 36074 36076 := lane at36074
theorem at36076p0 : part 36076 0 = true := by decide +kernel
theorem at36076p1 : part 36076 1 = true := by decide +kernel
theorem at36076p2 : part 36076 2 = true := by decide +kernel
theorem at36076p3 : part 36076 3 = true := by decide +kernel
theorem tested36076 : Done 36076 36077 := one (join at36076p0 at36076p1 at36076p2 at36076p3)
theorem at36077 : batch kept 36077 2 = true := by decide +kernel
theorem tested36077 : Done 36077 36079 := lane at36077
theorem at36079 : job kept 36079 = true := by decide +kernel
theorem tested36079 : Done 36079 36080 := one at36079
theorem at36080 : job kept 36080 = true := by decide +kernel
theorem tested36080 : Done 36080 36081 := one at36080
theorem at36081p0 : part 36081 0 = true := by decide +kernel
theorem at36081p1 : part 36081 1 = true := by decide +kernel
theorem at36081p2 : part 36081 2 = true := by decide +kernel
theorem at36081p3 : part 36081 3 = true := by decide +kernel
theorem tested36081 : Done 36081 36082 := one (join at36081p0 at36081p1 at36081p2 at36081p3)
theorem at36082 : job kept 36082 = true := by decide +kernel
theorem tested36082 : Done 36082 36083 := one at36082
theorem at36083 : job kept 36083 = true := by decide +kernel
theorem tested36083 : Done 36083 36084 := one at36083
theorem at36084p0 : part 36084 0 = true := by decide +kernel
theorem at36084p1 : part 36084 1 = true := by decide +kernel
theorem at36084p2 : part 36084 2 = true := by decide +kernel
theorem at36084p3 : part 36084 3 = true := by decide +kernel
theorem tested36084 : Done 36084 36085 := one (join at36084p0 at36084p1 at36084p2 at36084p3)
theorem at36085 : job kept 36085 = true := by decide +kernel
theorem tested36085 : Done 36085 36086 := one at36085
theorem at36086 : job kept 36086 = true := by decide +kernel
theorem tested36086 : Done 36086 36087 := one at36086
theorem at36087 : job kept 36087 = true := by decide +kernel
theorem tested36087 : Done 36087 36088 := one at36087
theorem at36088 : job kept 36088 = true := by decide +kernel
theorem tested36088 : Done 36088 36089 := one at36088
theorem at36089 : job kept 36089 = true := by decide +kernel
theorem tested36089 : Done 36089 36090 := one at36089
theorem at36090 : job kept 36090 = true := by decide +kernel
theorem tested36090 : Done 36090 36091 := one at36090
theorem at36091 : job kept 36091 = true := by decide +kernel
theorem tested36091 : Done 36091 36092 := one at36091
theorem at36092 : batch kept 36092 2 = true := by decide +kernel
theorem tested36092 : Done 36092 36094 := lane at36092
theorem at36094p0 : part 36094 0 = true := by decide +kernel
theorem at36094p1 : part 36094 1 = true := by decide +kernel
theorem at36094p2 : part 36094 2 = true := by decide +kernel
theorem at36094p3 : part 36094 3 = true := by decide +kernel
theorem tested36094 : Done 36094 36095 := one (join at36094p0 at36094p1 at36094p2 at36094p3)
theorem at36095 : job kept 36095 = true := by decide +kernel
theorem tested36095 : Done 36095 36096 := one at36095
theorem at36096p0 : part 36096 0 = true := by decide +kernel
theorem at36096p1 : part 36096 1 = true := by decide +kernel
theorem at36096p2 : part 36096 2 = true := by decide +kernel
theorem at36096p3 : part 36096 3 = true := by decide +kernel
theorem tested36096 : Done 36096 36097 := one (join at36096p0 at36096p1 at36096p2 at36096p3)
theorem at36097p0 : part 36097 0 = true := by decide +kernel
theorem at36097p1 : part 36097 1 = true := by decide +kernel
theorem at36097p2 : part 36097 2 = true := by decide +kernel
theorem at36097p3 : part 36097 3 = true := by decide +kernel
theorem tested36097 : Done 36097 36098 := one (join at36097p0 at36097p1 at36097p2 at36097p3)
theorem at36098 : batch kept 36098 2 = true := by decide +kernel
theorem tested36098 : Done 36098 36100 := lane at36098
theorem at36100p0 : part 36100 0 = true := by decide +kernel
theorem at36100p1 : part 36100 1 = true := by decide +kernel
theorem at36100p2 : part 36100 2 = true := by decide +kernel
theorem at36100p3 : part 36100 3 = true := by decide +kernel
theorem tested36100 : Done 36100 36101 := one (join at36100p0 at36100p1 at36100p2 at36100p3)
theorem at36101 : batch kept 36101 2 = true := by decide +kernel
theorem tested36101 : Done 36101 36103 := lane at36101
theorem at36103 : job kept 36103 = true := by decide +kernel
theorem tested36103 : Done 36103 36104 := one at36103
theorem at36104 : job kept 36104 = true := by decide +kernel
theorem tested36104 : Done 36104 36105 := one at36104
theorem at36105p0 : part 36105 0 = true := by decide +kernel
theorem at36105p1 : part 36105 1 = true := by decide +kernel
theorem at36105p2 : part 36105 2 = true := by decide +kernel
theorem at36105p3 : part 36105 3 = true := by decide +kernel
theorem tested36105 : Done 36105 36106 := one (join at36105p0 at36105p1 at36105p2 at36105p3)
theorem at36106p0 : part 36106 0 = true := by decide +kernel
theorem at36106p1 : part 36106 1 = true := by decide +kernel
theorem at36106p2 : part 36106 2 = true := by decide +kernel
theorem at36106p3 : part 36106 3 = true := by decide +kernel
theorem tested36106 : Done 36106 36107 := one (join at36106p0 at36106p1 at36106p2 at36106p3)
theorem at36107 : job kept 36107 = true := by decide +kernel
theorem tested36107 : Done 36107 36108 := one at36107
theorem at36108 : job kept 36108 = true := by decide +kernel
theorem tested36108 : Done 36108 36109 := one at36108
theorem at36109 : job kept 36109 = true := by decide +kernel
theorem tested36109 : Done 36109 36110 := one at36109
theorem at36110 : batch kept 36110 2 = true := by decide +kernel
theorem tested36110 : Done 36110 36112 := lane at36110
theorem at36112p0 : part 36112 0 = true := by decide +kernel
theorem at36112p1 : part 36112 1 = true := by decide +kernel
theorem at36112p2 : part 36112 2 = true := by decide +kernel
theorem at36112p3 : part 36112 3 = true := by decide +kernel
theorem tested36112 : Done 36112 36113 := one (join at36112p0 at36112p1 at36112p2 at36112p3)
theorem at36113 : job kept 36113 = true := by decide +kernel
theorem tested36113 : Done 36113 36114 := one at36113
theorem at36114p0 : part 36114 0 = true := by decide +kernel
theorem at36114p1 : part 36114 1 = true := by decide +kernel
theorem at36114p2 : part 36114 2 = true := by decide +kernel
theorem at36114p3 : part 36114 3 = true := by decide +kernel
theorem tested36114 : Done 36114 36115 := one (join at36114p0 at36114p1 at36114p2 at36114p3)
theorem at36115 : job kept 36115 = true := by decide +kernel
theorem tested36115 : Done 36115 36116 := one at36115
theorem at36116 : batch kept 36116 2 = true := by decide +kernel
theorem tested36116 : Done 36116 36118 := lane at36116
theorem at36118 : job kept 36118 = true := by decide +kernel
theorem tested36118 : Done 36118 36119 := one at36118
theorem at36119 : job kept 36119 = true := by decide +kernel
theorem tested36119 : Done 36119 36120 := one at36119
theorem at36120 : job kept 36120 = true := by decide +kernel
theorem tested36120 : Done 36120 36121 := one at36120
theorem at36121p0 : part 36121 0 = true := by decide +kernel
theorem at36121p1 : part 36121 1 = true := by decide +kernel
theorem at36121p2 : part 36121 2 = true := by decide +kernel
theorem at36121p3 : part 36121 3 = true := by decide +kernel
theorem tested36121 : Done 36121 36122 := one (join at36121p0 at36121p1 at36121p2 at36121p3)
theorem at36122 : batch kept 36122 2 = true := by decide +kernel
theorem tested36122 : Done 36122 36124 := lane at36122
theorem at36124p0 : part 36124 0 = true := by decide +kernel
theorem at36124p1 : part 36124 1 = true := by decide +kernel
theorem at36124p2 : part 36124 2 = true := by decide +kernel
theorem at36124p3 : part 36124 3 = true := by decide +kernel
theorem tested36124 : Done 36124 36125 := one (join at36124p0 at36124p1 at36124p2 at36124p3)
theorem at36125 : job kept 36125 = true := by decide +kernel
theorem tested36125 : Done 36125 36126 := one at36125
theorem at36126 : job kept 36126 = true := by decide +kernel
theorem tested36126 : Done 36126 36127 := one at36126
theorem at36127 : job kept 36127 = true := by decide +kernel
theorem tested36127 : Done 36127 36128 := one at36127
theorem at36128 : job kept 36128 = true := by decide +kernel
theorem tested36128 : Done 36128 36129 := one at36128
theorem at36129p0 : part 36129 0 = true := by decide +kernel
theorem at36129p1 : part 36129 1 = true := by decide +kernel
theorem at36129p2 : part 36129 2 = true := by decide +kernel
theorem at36129p3 : part 36129 3 = true := by decide +kernel
theorem tested36129 : Done 36129 36130 := one (join at36129p0 at36129p1 at36129p2 at36129p3)
theorem at36130 : job kept 36130 = true := by decide +kernel
theorem tested36130 : Done 36130 36131 := one at36130
theorem at36131 : job kept 36131 = true := by decide +kernel
theorem tested36131 : Done 36131 36132 := one at36131
theorem at36132 : job kept 36132 = true := by decide +kernel
theorem tested36132 : Done 36132 36133 := one at36132
theorem at36133 : job kept 36133 = true := by decide +kernel
theorem tested36133 : Done 36133 36134 := one at36133
theorem at36134 : job kept 36134 = true := by decide +kernel
theorem tested36134 : Done 36134 36135 := one at36134
theorem at36135 : job kept 36135 = true := by decide +kernel
theorem tested36135 : Done 36135 36136 := one at36135
theorem at36136p0 : part 36136 0 = true := by decide +kernel
theorem at36136p1 : part 36136 1 = true := by decide +kernel
theorem at36136p2 : part 36136 2 = true := by decide +kernel
theorem at36136p3 : part 36136 3 = true := by decide +kernel
theorem tested36136 : Done 36136 36137 := one (join at36136p0 at36136p1 at36136p2 at36136p3)
theorem at36137 : batch kept 36137 2 = true := by decide +kernel
theorem tested36137 : Done 36137 36139 := lane at36137
theorem at36139 : job kept 36139 = true := by decide +kernel
theorem tested36139 : Done 36139 36140 := one at36139
theorem at36140 : job kept 36140 = true := by decide +kernel
theorem tested36140 : Done 36140 36141 := one at36140
theorem at36141 : job kept 36141 = true := by decide +kernel
theorem tested36141 : Done 36141 36142 := one at36141
theorem at36142 : job kept 36142 = true := by decide +kernel
theorem tested36142 : Done 36142 36143 := one at36142
theorem at36143 : job kept 36143 = true := by decide +kernel
theorem tested36143 : Done 36143 36144 := one at36143
theorem at36144 : job kept 36144 = true := by decide +kernel
theorem tested36144 : Done 36144 36145 := one at36144
theorem at36145p0 : part 36145 0 = true := by decide +kernel
theorem at36145p1 : part 36145 1 = true := by decide +kernel
theorem at36145p2 : part 36145 2 = true := by decide +kernel
theorem at36145p3 : part 36145 3 = true := by decide +kernel
theorem tested36145 : Done 36145 36146 := one (join at36145p0 at36145p1 at36145p2 at36145p3)
theorem at36146 : batch kept 36146 2 = true := by decide +kernel
theorem tested36146 : Done 36146 36148 := lane at36146
theorem at36148 : job kept 36148 = true := by decide +kernel
theorem tested36148 : Done 36148 36149 := one at36148
theorem at36149 : job kept 36149 = true := by decide +kernel
theorem tested36149 : Done 36149 36150 := one at36149
theorem at36150 : job kept 36150 = true := by decide +kernel
theorem tested36150 : Done 36150 36151 := one at36150
theorem at36151 : job kept 36151 = true := by decide +kernel
theorem tested36151 : Done 36151 36152 := one at36151
theorem at36152 : job kept 36152 = true := by decide +kernel
theorem tested36152 : Done 36152 36153 := one at36152
theorem at36153 : job kept 36153 = true := by decide +kernel
theorem tested36153 : Done 36153 36154 := one at36153
theorem at36154p0 : part 36154 0 = true := by decide +kernel
theorem at36154p1 : part 36154 1 = true := by decide +kernel
theorem at36154p2 : part 36154 2 = true := by decide +kernel
theorem at36154p3 : part 36154 3 = true := by decide +kernel
theorem tested36154 : Done 36154 36155 := one (join at36154p0 at36154p1 at36154p2 at36154p3)

theorem page35967 : Done 35967 36155 :=
  (pair (pair (pair (pair (pair (pair (pair tested35967 tested35968) (pair tested35969 (pair tested35970 tested35971))) (pair (pair tested35972 tested35974) (pair tested35975 (pair tested35976 tested35977)))) (pair (pair (pair tested35978 tested35979) (pair tested35980 (pair tested35981 tested35982))) (pair (pair tested35983 (pair tested35984 tested35985)) (pair tested35986 (pair tested35987 tested35988))))) (pair (pair (pair (pair tested35989 tested35990) (pair tested35992 (pair tested35993 tested35994))) (pair (pair tested35995 tested35996) (pair tested35997 (pair tested35998 tested35999)))) (pair (pair (pair tested36000 tested36001) (pair tested36002 (pair tested36004 tested36005))) (pair (pair tested36006 (pair tested36007 tested36008)) (pair tested36009 (pair tested36010 tested36011)))))) (pair (pair (pair (pair (pair tested36012 tested36013) (pair tested36014 (pair tested36015 tested36016))) (pair (pair tested36017 tested36018) (pair tested36019 (pair tested36020 tested36021)))) (pair (pair (pair tested36022 tested36023) (pair tested36024 (pair tested36025 tested36026))) (pair (pair tested36028 (pair tested36029 tested36030)) (pair tested36031 (pair tested36032 tested36033))))) (pair (pair (pair (pair tested36034 tested36035) (pair tested36036 (pair tested36037 tested36038))) (pair (pair tested36040 (pair tested36041 tested36042)) (pair tested36043 (pair tested36044 tested36045)))) (pair (pair (pair tested36046 tested36047) (pair tested36049 (pair tested36050 tested36051))) (pair (pair tested36052 (pair tested36053 tested36054)) (pair tested36055 (pair tested36056 tested36057))))))) (pair (pair (pair (pair (pair (pair tested36058 tested36059) (pair tested36060 (pair tested36061 tested36062))) (pair (pair tested36064 tested36065) (pair tested36066 (pair tested36067 tested36069)))) (pair (pair (pair tested36070 tested36071) (pair tested36072 (pair tested36073 tested36074))) (pair (pair tested36076 (pair tested36077 tested36079)) (pair tested36080 (pair tested36081 tested36082))))) (pair (pair (pair (pair tested36083 tested36084) (pair tested36085 (pair tested36086 tested36087))) (pair (pair tested36088 tested36089) (pair tested36090 (pair tested36091 tested36092)))) (pair (pair (pair tested36094 tested36095) (pair tested36096 (pair tested36097 tested36098))) (pair (pair tested36100 (pair tested36101 tested36103)) (pair tested36104 (pair tested36105 tested36106)))))) (pair (pair (pair (pair (pair tested36107 tested36108) (pair tested36109 (pair tested36110 tested36112))) (pair (pair tested36113 tested36114) (pair tested36115 (pair tested36116 tested36118)))) (pair (pair (pair tested36119 tested36120) (pair tested36121 (pair tested36122 tested36124))) (pair (pair tested36125 (pair tested36126 tested36127)) (pair tested36128 (pair tested36129 tested36130))))) (pair (pair (pair (pair tested36131 tested36132) (pair tested36133 (pair tested36134 tested36135))) (pair (pair tested36136 (pair tested36137 tested36139)) (pair tested36140 (pair tested36141 tested36142)))) (pair (pair (pair tested36143 tested36144) (pair tested36145 (pair tested36146 tested36148))) (pair (pair tested36149 (pair tested36150 tested36151)) (pair tested36152 (pair tested36153 tested36154))))))))

end A366724.Junco
#print axioms A366724.Junco.page35967
