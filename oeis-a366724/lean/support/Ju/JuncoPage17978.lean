import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at17978 : job kept 17978 = true := by decide +kernel
theorem tested17978 : Done 17978 17979 := one at17978
theorem at17979 : job kept 17979 = true := by decide +kernel
theorem tested17979 : Done 17979 17980 := one at17979
theorem at17980p0 : part 17980 0 = true := by decide +kernel
theorem at17980p1 : part 17980 1 = true := by decide +kernel
theorem at17980p2 : part 17980 2 = true := by decide +kernel
theorem at17980p3 : part 17980 3 = true := by decide +kernel
theorem tested17980 : Done 17980 17981 := one (join at17980p0 at17980p1 at17980p2 at17980p3)
theorem at17981 : job kept 17981 = true := by decide +kernel
theorem tested17981 : Done 17981 17982 := one at17981
theorem at17982 : job kept 17982 = true := by decide +kernel
theorem tested17982 : Done 17982 17983 := one at17982
theorem at17983 : job kept 17983 = true := by decide +kernel
theorem tested17983 : Done 17983 17984 := one at17983
theorem at17984 : job kept 17984 = true := by decide +kernel
theorem tested17984 : Done 17984 17985 := one at17984
theorem at17985p0 : part 17985 0 = true := by decide +kernel
theorem at17985p1 : part 17985 1 = true := by decide +kernel
theorem at17985p2 : part 17985 2 = true := by decide +kernel
theorem at17985p3 : part 17985 3 = true := by decide +kernel
theorem tested17985 : Done 17985 17986 := one (join at17985p0 at17985p1 at17985p2 at17985p3)
theorem at17986p0 : part 17986 0 = true := by decide +kernel
theorem at17986p1 : part 17986 1 = true := by decide +kernel
theorem at17986p2 : part 17986 2 = true := by decide +kernel
theorem at17986p3 : part 17986 3 = true := by decide +kernel
theorem tested17986 : Done 17986 17987 := one (join at17986p0 at17986p1 at17986p2 at17986p3)
theorem at17987 : job kept 17987 = true := by decide +kernel
theorem tested17987 : Done 17987 17988 := one at17987
theorem at17988 : job kept 17988 = true := by decide +kernel
theorem tested17988 : Done 17988 17989 := one at17988
theorem at17989 : job kept 17989 = true := by decide +kernel
theorem tested17989 : Done 17989 17990 := one at17989
theorem at17990 : job kept 17990 = true := by decide +kernel
theorem tested17990 : Done 17990 17991 := one at17990
theorem at17991 : job kept 17991 = true := by decide +kernel
theorem tested17991 : Done 17991 17992 := one at17991
theorem at17992p0 : part 17992 0 = true := by decide +kernel
theorem at17992p1 : part 17992 1 = true := by decide +kernel
theorem at17992p2 : part 17992 2 = true := by decide +kernel
theorem at17992p3 : part 17992 3 = true := by decide +kernel
theorem tested17992 : Done 17992 17993 := one (join at17992p0 at17992p1 at17992p2 at17992p3)
theorem at17993 : job kept 17993 = true := by decide +kernel
theorem tested17993 : Done 17993 17994 := one at17993
theorem at17994 : job kept 17994 = true := by decide +kernel
theorem tested17994 : Done 17994 17995 := one at17994
theorem at17995 : job kept 17995 = true := by decide +kernel
theorem tested17995 : Done 17995 17996 := one at17995
theorem at17996 : job kept 17996 = true := by decide +kernel
theorem tested17996 : Done 17996 17997 := one at17996
theorem at17997 : job kept 17997 = true := by decide +kernel
theorem tested17997 : Done 17997 17998 := one at17997
theorem at17998 : job kept 17998 = true := by decide +kernel
theorem tested17998 : Done 17998 17999 := one at17998
theorem at17999 : job kept 17999 = true := by decide +kernel
theorem tested17999 : Done 17999 18000 := one at17999
theorem at18000 : job kept 18000 = true := by decide +kernel
theorem tested18000 : Done 18000 18001 := one at18000
theorem at18001p0 : part 18001 0 = true := by decide +kernel
theorem at18001p1 : part 18001 1 = true := by decide +kernel
theorem at18001p2 : part 18001 2 = true := by decide +kernel
theorem at18001p3 : part 18001 3 = true := by decide +kernel
theorem tested18001 : Done 18001 18002 := one (join at18001p0 at18001p1 at18001p2 at18001p3)
theorem at18002 : batch kept 18002 2 = true := by decide +kernel
theorem tested18002 : Done 18002 18004 := lane at18002
theorem at18004p0 : part 18004 0 = true := by decide +kernel
theorem at18004p1 : part 18004 1 = true := by decide +kernel
theorem at18004p2 : part 18004 2 = true := by decide +kernel
theorem at18004p3 : part 18004 3 = true := by decide +kernel
theorem tested18004 : Done 18004 18005 := one (join at18004p0 at18004p1 at18004p2 at18004p3)
theorem at18005 : job kept 18005 = true := by decide +kernel
theorem tested18005 : Done 18005 18006 := one at18005
theorem at18006p0 : part 18006 0 = true := by decide +kernel
theorem at18006p1 : part 18006 1 = true := by decide +kernel
theorem at18006p2 : part 18006 2 = true := by decide +kernel
theorem at18006p3 : part 18006 3 = true := by decide +kernel
theorem tested18006 : Done 18006 18007 := one (join at18006p0 at18006p1 at18006p2 at18006p3)
theorem at18007 : batch kept 18007 2 = true := by decide +kernel
theorem tested18007 : Done 18007 18009 := lane at18007
theorem at18009p0 : part 18009 0 = true := by decide +kernel
theorem at18009p1 : part 18009 1 = true := by decide +kernel
theorem at18009p2 : part 18009 2 = true := by decide +kernel
theorem at18009p3 : part 18009 3 = true := by decide +kernel
theorem tested18009 : Done 18009 18010 := one (join at18009p0 at18009p1 at18009p2 at18009p3)
theorem at18010p0 : part 18010 0 = true := by decide +kernel
theorem at18010p1 : part 18010 1 = true := by decide +kernel
theorem at18010p2 : part 18010 2 = true := by decide +kernel
theorem at18010p3 : part 18010 3 = true := by decide +kernel
theorem tested18010 : Done 18010 18011 := one (join at18010p0 at18010p1 at18010p2 at18010p3)
theorem at18011 : job kept 18011 = true := by decide +kernel
theorem tested18011 : Done 18011 18012 := one at18011
theorem at18012 : job kept 18012 = true := by decide +kernel
theorem tested18012 : Done 18012 18013 := one at18012
theorem at18013 : job kept 18013 = true := by decide +kernel
theorem tested18013 : Done 18013 18014 := one at18013
theorem at18014 : job kept 18014 = true := by decide +kernel
theorem tested18014 : Done 18014 18015 := one at18014
theorem at18015 : job kept 18015 = true := by decide +kernel
theorem tested18015 : Done 18015 18016 := one at18015
theorem at18016p0 : part 18016 0 = true := by decide +kernel
theorem at18016p1 : part 18016 1 = true := by decide +kernel
theorem at18016p2 : part 18016 2 = true := by decide +kernel
theorem at18016p3 : part 18016 3 = true := by decide +kernel
theorem tested18016 : Done 18016 18017 := one (join at18016p0 at18016p1 at18016p2 at18016p3)
theorem at18017 : job kept 18017 = true := by decide +kernel
theorem tested18017 : Done 18017 18018 := one at18017
theorem at18018 : job kept 18018 = true := by decide +kernel
theorem tested18018 : Done 18018 18019 := one at18018
theorem at18019 : job kept 18019 = true := by decide +kernel
theorem tested18019 : Done 18019 18020 := one at18019
theorem at18020 : job kept 18020 = true := by decide +kernel
theorem tested18020 : Done 18020 18021 := one at18020
theorem at18021 : job kept 18021 = true := by decide +kernel
theorem tested18021 : Done 18021 18022 := one at18021
theorem at18022 : job kept 18022 = true := by decide +kernel
theorem tested18022 : Done 18022 18023 := one at18022
theorem at18023 : job kept 18023 = true := by decide +kernel
theorem tested18023 : Done 18023 18024 := one at18023
theorem at18024p0 : part 18024 0 = true := by decide +kernel
theorem at18024p1 : part 18024 1 = true := by decide +kernel
theorem at18024p2 : part 18024 2 = true := by decide +kernel
theorem at18024p3 : part 18024 3 = true := by decide +kernel
theorem tested18024 : Done 18024 18025 := one (join at18024p0 at18024p1 at18024p2 at18024p3)
theorem at18025p0 : part 18025 0 = true := by decide +kernel
theorem at18025p1 : part 18025 1 = true := by decide +kernel
theorem at18025p2 : part 18025 2 = true := by decide +kernel
theorem at18025p3 : part 18025 3 = true := by decide +kernel
theorem tested18025 : Done 18025 18026 := one (join at18025p0 at18025p1 at18025p2 at18025p3)
theorem at18026 : job kept 18026 = true := by decide +kernel
theorem tested18026 : Done 18026 18027 := one at18026
theorem at18027 : job kept 18027 = true := by decide +kernel
theorem tested18027 : Done 18027 18028 := one at18027
theorem at18028 : job kept 18028 = true := by decide +kernel
theorem tested18028 : Done 18028 18029 := one at18028
theorem at18029 : job kept 18029 = true := by decide +kernel
theorem tested18029 : Done 18029 18030 := one at18029
theorem at18030 : job kept 18030 = true := by decide +kernel
theorem tested18030 : Done 18030 18031 := one at18030
theorem at18031 : job kept 18031 = true := by decide +kernel
theorem tested18031 : Done 18031 18032 := one at18031
theorem at18032 : job kept 18032 = true := by decide +kernel
theorem tested18032 : Done 18032 18033 := one at18032
theorem at18033p0 : part 18033 0 = true := by decide +kernel
theorem at18033p1 : part 18033 1 = true := by decide +kernel
theorem at18033p2 : part 18033 2 = true := by decide +kernel
theorem at18033p3 : part 18033 3 = true := by decide +kernel
theorem tested18033 : Done 18033 18034 := one (join at18033p0 at18033p1 at18033p2 at18033p3)
theorem at18034p0 : part 18034 0 = true := by decide +kernel
theorem at18034p1 : part 18034 1 = true := by decide +kernel
theorem at18034p2 : part 18034 2 = true := by decide +kernel
theorem at18034p3 : part 18034 3 = true := by decide +kernel
theorem tested18034 : Done 18034 18035 := one (join at18034p0 at18034p1 at18034p2 at18034p3)
theorem at18035 : job kept 18035 = true := by decide +kernel
theorem tested18035 : Done 18035 18036 := one at18035
theorem at18036p0 : part 18036 0 = true := by decide +kernel
theorem at18036p1 : part 18036 1 = true := by decide +kernel
theorem at18036p2 : part 18036 2 = true := by decide +kernel
theorem at18036p3 : part 18036 3 = true := by decide +kernel
theorem tested18036 : Done 18036 18037 := one (join at18036p0 at18036p1 at18036p2 at18036p3)
theorem at18037 : batch kept 18037 2 = true := by decide +kernel
theorem tested18037 : Done 18037 18039 := lane at18037
theorem at18039 : job kept 18039 = true := by decide +kernel
theorem tested18039 : Done 18039 18040 := one at18039
theorem at18040p0 : part 18040 0 = true := by decide +kernel
theorem at18040p1 : part 18040 1 = true := by decide +kernel
theorem at18040p2 : part 18040 2 = true := by decide +kernel
theorem at18040p3 : part 18040 3 = true := by decide +kernel
theorem tested18040 : Done 18040 18041 := one (join at18040p0 at18040p1 at18040p2 at18040p3)
theorem at18041 : job kept 18041 = true := by decide +kernel
theorem tested18041 : Done 18041 18042 := one at18041
theorem at18042 : job kept 18042 = true := by decide +kernel
theorem tested18042 : Done 18042 18043 := one at18042
theorem at18043 : job kept 18043 = true := by decide +kernel
theorem tested18043 : Done 18043 18044 := one at18043
theorem at18044 : job kept 18044 = true := by decide +kernel
theorem tested18044 : Done 18044 18045 := one at18044
theorem at18045 : job kept 18045 = true := by decide +kernel
theorem tested18045 : Done 18045 18046 := one at18045
theorem at18046p0 : part 18046 0 = true := by decide +kernel
theorem at18046p1 : part 18046 1 = true := by decide +kernel
theorem at18046p2 : part 18046 2 = true := by decide +kernel
theorem at18046p3 : part 18046 3 = true := by decide +kernel
theorem tested18046 : Done 18046 18047 := one (join at18046p0 at18046p1 at18046p2 at18046p3)
theorem at18047 : job kept 18047 = true := by decide +kernel
theorem tested18047 : Done 18047 18048 := one at18047
theorem at18048 : job kept 18048 = true := by decide +kernel
theorem tested18048 : Done 18048 18049 := one at18048
theorem at18049p0 : part 18049 0 = true := by decide +kernel
theorem at18049p1 : part 18049 1 = true := by decide +kernel
theorem at18049p2 : part 18049 2 = true := by decide +kernel
theorem at18049p3 : part 18049 3 = true := by decide +kernel
theorem tested18049 : Done 18049 18050 := one (join at18049p0 at18049p1 at18049p2 at18049p3)
theorem at18050 : job kept 18050 = true := by decide +kernel
theorem tested18050 : Done 18050 18051 := one at18050
theorem at18051 : job kept 18051 = true := by decide +kernel
theorem tested18051 : Done 18051 18052 := one at18051
theorem at18052p0 : part 18052 0 = true := by decide +kernel
theorem at18052p1 : part 18052 1 = true := by decide +kernel
theorem at18052p2 : part 18052 2 = true := by decide +kernel
theorem at18052p3 : part 18052 3 = true := by decide +kernel
theorem tested18052 : Done 18052 18053 := one (join at18052p0 at18052p1 at18052p2 at18052p3)
theorem at18053 : job kept 18053 = true := by decide +kernel
theorem tested18053 : Done 18053 18054 := one at18053
theorem at18054 : job kept 18054 = true := by decide +kernel
theorem tested18054 : Done 18054 18055 := one at18054
theorem at18055 : job kept 18055 = true := by decide +kernel
theorem tested18055 : Done 18055 18056 := one at18055
theorem at18056 : job kept 18056 = true := by decide +kernel
theorem tested18056 : Done 18056 18057 := one at18056
theorem at18057 : job kept 18057 = true := by decide +kernel
theorem tested18057 : Done 18057 18058 := one at18057
theorem at18058 : job kept 18058 = true := by decide +kernel
theorem tested18058 : Done 18058 18059 := one at18058
theorem at18059 : job kept 18059 = true := by decide +kernel
theorem tested18059 : Done 18059 18060 := one at18059
theorem at18060 : job kept 18060 = true := by decide +kernel
theorem tested18060 : Done 18060 18061 := one at18060
theorem at18061 : job kept 18061 = true := by decide +kernel
theorem tested18061 : Done 18061 18062 := one at18061
theorem at18062 : batch kept 18062 2 = true := by decide +kernel
theorem tested18062 : Done 18062 18064 := lane at18062
theorem at18064p0 : part 18064 0 = true := by decide +kernel
theorem at18064p1 : part 18064 1 = true := by decide +kernel
theorem at18064p2 : part 18064 2 = true := by decide +kernel
theorem at18064p3 : part 18064 3 = true := by decide +kernel
theorem tested18064 : Done 18064 18065 := one (join at18064p0 at18064p1 at18064p2 at18064p3)
theorem at18065 : job kept 18065 = true := by decide +kernel
theorem tested18065 : Done 18065 18066 := one at18065
theorem at18066 : job kept 18066 = true := by decide +kernel
theorem tested18066 : Done 18066 18067 := one at18066
theorem at18067 : job kept 18067 = true := by decide +kernel
theorem tested18067 : Done 18067 18068 := one at18067
theorem at18068 : job kept 18068 = true := by decide +kernel
theorem tested18068 : Done 18068 18069 := one at18068
theorem at18069 : job kept 18069 = true := by decide +kernel
theorem tested18069 : Done 18069 18070 := one at18069
theorem at18070 : job kept 18070 = true := by decide +kernel
theorem tested18070 : Done 18070 18071 := one at18070
theorem at18071 : job kept 18071 = true := by decide +kernel
theorem tested18071 : Done 18071 18072 := one at18071
theorem at18072 : job kept 18072 = true := by decide +kernel
theorem tested18072 : Done 18072 18073 := one at18072
theorem at18073p0 : part 18073 0 = true := by decide +kernel
theorem at18073p1 : part 18073 1 = true := by decide +kernel
theorem at18073p2 : part 18073 2 = true := by decide +kernel
theorem at18073p3 : part 18073 3 = true := by decide +kernel
theorem tested18073 : Done 18073 18074 := one (join at18073p0 at18073p1 at18073p2 at18073p3)
theorem at18074 : job kept 18074 = true := by decide +kernel
theorem tested18074 : Done 18074 18075 := one at18074
theorem at18075 : job kept 18075 = true := by decide +kernel
theorem tested18075 : Done 18075 18076 := one at18075
theorem at18076p0 : part 18076 0 = true := by decide +kernel
theorem at18076p1 : part 18076 1 = true := by decide +kernel
theorem at18076p2 : part 18076 2 = true := by decide +kernel
theorem at18076p3 : part 18076 3 = true := by decide +kernel
theorem tested18076 : Done 18076 18077 := one (join at18076p0 at18076p1 at18076p2 at18076p3)
theorem at18077 : batch kept 18077 2 = true := by decide +kernel
theorem tested18077 : Done 18077 18079 := lane at18077
theorem at18079 : job kept 18079 = true := by decide +kernel
theorem tested18079 : Done 18079 18080 := one at18079
theorem at18080 : job kept 18080 = true := by decide +kernel
theorem tested18080 : Done 18080 18081 := one at18080
theorem at18081p0 : part 18081 0 = true := by decide +kernel
theorem at18081p1 : part 18081 1 = true := by decide +kernel
theorem at18081p2 : part 18081 2 = true := by decide +kernel
theorem at18081p3 : part 18081 3 = true := by decide +kernel
theorem tested18081 : Done 18081 18082 := one (join at18081p0 at18081p1 at18081p2 at18081p3)
theorem at18082 : job kept 18082 = true := by decide +kernel
theorem tested18082 : Done 18082 18083 := one at18082
theorem at18083 : job kept 18083 = true := by decide +kernel
theorem tested18083 : Done 18083 18084 := one at18083
theorem at18084p0 : part 18084 0 = true := by decide +kernel
theorem at18084p1 : part 18084 1 = true := by decide +kernel
theorem at18084p2 : part 18084 2 = true := by decide +kernel
theorem at18084p3 : part 18084 3 = true := by decide +kernel
theorem tested18084 : Done 18084 18085 := one (join at18084p0 at18084p1 at18084p2 at18084p3)
theorem at18085 : job kept 18085 = true := by decide +kernel
theorem tested18085 : Done 18085 18086 := one at18085
theorem at18086 : job kept 18086 = true := by decide +kernel
theorem tested18086 : Done 18086 18087 := one at18086
theorem at18087 : job kept 18087 = true := by decide +kernel
theorem tested18087 : Done 18087 18088 := one at18087
theorem at18088 : job kept 18088 = true := by decide +kernel
theorem tested18088 : Done 18088 18089 := one at18088
theorem at18089 : job kept 18089 = true := by decide +kernel
theorem tested18089 : Done 18089 18090 := one at18089
theorem at18090 : job kept 18090 = true := by decide +kernel
theorem tested18090 : Done 18090 18091 := one at18090
theorem at18091 : job kept 18091 = true := by decide +kernel
theorem tested18091 : Done 18091 18092 := one at18091
theorem at18092 : batch kept 18092 2 = true := by decide +kernel
theorem tested18092 : Done 18092 18094 := lane at18092
theorem at18094p0 : part 18094 0 = true := by decide +kernel
theorem at18094p1 : part 18094 1 = true := by decide +kernel
theorem at18094p2 : part 18094 2 = true := by decide +kernel
theorem at18094p3 : part 18094 3 = true := by decide +kernel
theorem tested18094 : Done 18094 18095 := one (join at18094p0 at18094p1 at18094p2 at18094p3)
theorem at18095 : job kept 18095 = true := by decide +kernel
theorem tested18095 : Done 18095 18096 := one at18095
theorem at18096p0 : part 18096 0 = true := by decide +kernel
theorem at18096p1 : part 18096 1 = true := by decide +kernel
theorem at18096p2 : part 18096 2 = true := by decide +kernel
theorem at18096p3 : part 18096 3 = true := by decide +kernel
theorem tested18096 : Done 18096 18097 := one (join at18096p0 at18096p1 at18096p2 at18096p3)
theorem at18097p0 : part 18097 0 = true := by decide +kernel
theorem at18097p1 : part 18097 1 = true := by decide +kernel
theorem at18097p2 : part 18097 2 = true := by decide +kernel
theorem at18097p3 : part 18097 3 = true := by decide +kernel
theorem tested18097 : Done 18097 18098 := one (join at18097p0 at18097p1 at18097p2 at18097p3)
theorem at18098 : batch kept 18098 2 = true := by decide +kernel
theorem tested18098 : Done 18098 18100 := lane at18098
theorem at18100p0 : part 18100 0 = true := by decide +kernel
theorem at18100p1 : part 18100 1 = true := by decide +kernel
theorem at18100p2 : part 18100 2 = true := by decide +kernel
theorem at18100p3 : part 18100 3 = true := by decide +kernel
theorem tested18100 : Done 18100 18101 := one (join at18100p0 at18100p1 at18100p2 at18100p3)
theorem at18101 : batch kept 18101 2 = true := by decide +kernel
theorem tested18101 : Done 18101 18103 := lane at18101
theorem at18103 : job kept 18103 = true := by decide +kernel
theorem tested18103 : Done 18103 18104 := one at18103
theorem at18104 : job kept 18104 = true := by decide +kernel
theorem tested18104 : Done 18104 18105 := one at18104
theorem at18105p0 : part 18105 0 = true := by decide +kernel
theorem at18105p1 : part 18105 1 = true := by decide +kernel
theorem at18105p2 : part 18105 2 = true := by decide +kernel
theorem at18105p3 : part 18105 3 = true := by decide +kernel
theorem tested18105 : Done 18105 18106 := one (join at18105p0 at18105p1 at18105p2 at18105p3)
theorem at18106p0 : part 18106 0 = true := by decide +kernel
theorem at18106p1 : part 18106 1 = true := by decide +kernel
theorem at18106p2 : part 18106 2 = true := by decide +kernel
theorem at18106p3 : part 18106 3 = true := by decide +kernel
theorem tested18106 : Done 18106 18107 := one (join at18106p0 at18106p1 at18106p2 at18106p3)
theorem at18107 : job kept 18107 = true := by decide +kernel
theorem tested18107 : Done 18107 18108 := one at18107
theorem at18108 : job kept 18108 = true := by decide +kernel
theorem tested18108 : Done 18108 18109 := one at18108
theorem at18109 : job kept 18109 = true := by decide +kernel
theorem tested18109 : Done 18109 18110 := one at18109
theorem at18110 : job kept 18110 = true := by decide +kernel
theorem tested18110 : Done 18110 18111 := one at18110
theorem at18111 : job kept 18111 = true := by decide +kernel
theorem tested18111 : Done 18111 18112 := one at18111
theorem at18112 : job kept 18112 = true := by decide +kernel
theorem tested18112 : Done 18112 18113 := one at18112
theorem at18113 : job kept 18113 = true := by decide +kernel
theorem tested18113 : Done 18113 18114 := one at18113
theorem at18114 : job kept 18114 = true := by decide +kernel
theorem tested18114 : Done 18114 18115 := one at18114
theorem at18115 : job kept 18115 = true := by decide +kernel
theorem tested18115 : Done 18115 18116 := one at18115
theorem at18116 : job kept 18116 = true := by decide +kernel
theorem tested18116 : Done 18116 18117 := one at18116
theorem at18117 : job kept 18117 = true := by decide +kernel
theorem tested18117 : Done 18117 18118 := one at18117
theorem at18118 : job kept 18118 = true := by decide +kernel
theorem tested18118 : Done 18118 18119 := one at18118
theorem at18119 : job kept 18119 = true := by decide +kernel
theorem tested18119 : Done 18119 18120 := one at18119
theorem at18120 : job kept 18120 = true := by decide +kernel
theorem tested18120 : Done 18120 18121 := one at18120
theorem at18121p0 : part 18121 0 = true := by decide +kernel
theorem at18121p1 : part 18121 1 = true := by decide +kernel
theorem at18121p2 : part 18121 2 = true := by decide +kernel
theorem at18121p3 : part 18121 3 = true := by decide +kernel
theorem tested18121 : Done 18121 18122 := one (join at18121p0 at18121p1 at18121p2 at18121p3)
theorem at18122 : batch kept 18122 2 = true := by decide +kernel
theorem tested18122 : Done 18122 18124 := lane at18122
theorem at18124p0 : part 18124 0 = true := by decide +kernel
theorem at18124p1 : part 18124 1 = true := by decide +kernel
theorem at18124p2 : part 18124 2 = true := by decide +kernel
theorem at18124p3 : part 18124 3 = true := by decide +kernel
theorem tested18124 : Done 18124 18125 := one (join at18124p0 at18124p1 at18124p2 at18124p3)
theorem at18125 : job kept 18125 = true := by decide +kernel
theorem tested18125 : Done 18125 18126 := one at18125
theorem at18126 : job kept 18126 = true := by decide +kernel
theorem tested18126 : Done 18126 18127 := one at18126
theorem at18127 : batch kept 18127 2 = true := by decide +kernel
theorem tested18127 : Done 18127 18129 := lane at18127
theorem at18129p0 : part 18129 0 = true := by decide +kernel
theorem at18129p1 : part 18129 1 = true := by decide +kernel
theorem at18129p2 : part 18129 2 = true := by decide +kernel
theorem at18129p3 : part 18129 3 = true := by decide +kernel
theorem tested18129 : Done 18129 18130 := one (join at18129p0 at18129p1 at18129p2 at18129p3)
theorem at18130 : job kept 18130 = true := by decide +kernel
theorem tested18130 : Done 18130 18131 := one at18130
theorem at18131 : job kept 18131 = true := by decide +kernel
theorem tested18131 : Done 18131 18132 := one at18131
theorem at18132p0 : part 18132 0 = true := by decide +kernel
theorem at18132p1 : part 18132 1 = true := by decide +kernel
theorem at18132p2 : part 18132 2 = true := by decide +kernel
theorem at18132p3 : part 18132 3 = true := by decide +kernel
theorem tested18132 : Done 18132 18133 := one (join at18132p0 at18132p1 at18132p2 at18132p3)
theorem at18133 : job kept 18133 = true := by decide +kernel
theorem tested18133 : Done 18133 18134 := one at18133
theorem at18134 : batch kept 18134 2 = true := by decide +kernel
theorem tested18134 : Done 18134 18136 := lane at18134
theorem at18136p0 : part 18136 0 = true := by decide +kernel
theorem at18136p1 : part 18136 1 = true := by decide +kernel
theorem at18136p2 : part 18136 2 = true := by decide +kernel
theorem at18136p3 : part 18136 3 = true := by decide +kernel
theorem tested18136 : Done 18136 18137 := one (join at18136p0 at18136p1 at18136p2 at18136p3)
theorem at18137 : job kept 18137 = true := by decide +kernel
theorem tested18137 : Done 18137 18138 := one at18137
theorem at18138 : job kept 18138 = true := by decide +kernel
theorem tested18138 : Done 18138 18139 := one at18138
theorem at18139 : job kept 18139 = true := by decide +kernel
theorem tested18139 : Done 18139 18140 := one at18139
theorem at18140 : job kept 18140 = true := by decide +kernel
theorem tested18140 : Done 18140 18141 := one at18140
theorem at18141 : job kept 18141 = true := by decide +kernel
theorem tested18141 : Done 18141 18142 := one at18141
theorem at18142 : job kept 18142 = true := by decide +kernel
theorem tested18142 : Done 18142 18143 := one at18142
theorem at18143 : job kept 18143 = true := by decide +kernel
theorem tested18143 : Done 18143 18144 := one at18143
theorem at18144 : job kept 18144 = true := by decide +kernel
theorem tested18144 : Done 18144 18145 := one at18144
theorem at18145p0 : part 18145 0 = true := by decide +kernel
theorem at18145p1 : part 18145 1 = true := by decide +kernel
theorem at18145p2 : part 18145 2 = true := by decide +kernel
theorem at18145p3 : part 18145 3 = true := by decide +kernel
theorem tested18145 : Done 18145 18146 := one (join at18145p0 at18145p1 at18145p2 at18145p3)

theorem page17978 : Done 17978 18146 :=
  (pair (pair (pair (pair (pair (pair (pair tested17978 tested17979) (pair tested17980 tested17981)) (pair (pair tested17982 tested17983) (pair tested17984 (pair tested17985 tested17986)))) (pair (pair (pair tested17987 tested17988) (pair tested17989 (pair tested17990 tested17991))) (pair (pair tested17992 tested17993) (pair tested17994 (pair tested17995 tested17996))))) (pair (pair (pair (pair tested17997 tested17998) (pair tested17999 (pair tested18000 tested18001))) (pair (pair tested18002 tested18004) (pair tested18005 (pair tested18006 tested18007)))) (pair (pair (pair tested18009 tested18010) (pair tested18011 (pair tested18012 tested18013))) (pair (pair tested18014 tested18015) (pair tested18016 (pair tested18017 tested18018)))))) (pair (pair (pair (pair (pair tested18019 tested18020) (pair tested18021 tested18022)) (pair (pair tested18023 tested18024) (pair tested18025 (pair tested18026 tested18027)))) (pair (pair (pair tested18028 tested18029) (pair tested18030 (pair tested18031 tested18032))) (pair (pair tested18033 tested18034) (pair tested18035 (pair tested18036 tested18037))))) (pair (pair (pair (pair tested18039 tested18040) (pair tested18041 (pair tested18042 tested18043))) (pair (pair tested18044 tested18045) (pair tested18046 (pair tested18047 tested18048)))) (pair (pair (pair tested18049 tested18050) (pair tested18051 (pair tested18052 tested18053))) (pair (pair tested18054 tested18055) (pair tested18056 (pair tested18057 tested18058))))))) (pair (pair (pair (pair (pair (pair tested18059 tested18060) (pair tested18061 tested18062)) (pair (pair tested18064 tested18065) (pair tested18066 (pair tested18067 tested18068)))) (pair (pair (pair tested18069 tested18070) (pair tested18071 (pair tested18072 tested18073))) (pair (pair tested18074 tested18075) (pair tested18076 (pair tested18077 tested18079))))) (pair (pair (pair (pair tested18080 tested18081) (pair tested18082 (pair tested18083 tested18084))) (pair (pair tested18085 tested18086) (pair tested18087 (pair tested18088 tested18089)))) (pair (pair (pair tested18090 tested18091) (pair tested18092 (pair tested18094 tested18095))) (pair (pair tested18096 tested18097) (pair tested18098 (pair tested18100 tested18101)))))) (pair (pair (pair (pair (pair tested18103 tested18104) (pair tested18105 (pair tested18106 tested18107))) (pair (pair tested18108 tested18109) (pair tested18110 (pair tested18111 tested18112)))) (pair (pair (pair tested18113 tested18114) (pair tested18115 (pair tested18116 tested18117))) (pair (pair tested18118 tested18119) (pair tested18120 (pair tested18121 tested18122))))) (pair (pair (pair (pair tested18124 tested18125) (pair tested18126 (pair tested18127 tested18129))) (pair (pair tested18130 tested18131) (pair tested18132 (pair tested18133 tested18134)))) (pair (pair (pair tested18136 tested18137) (pair tested18138 (pair tested18139 tested18140))) (pair (pair tested18141 tested18142) (pair tested18143 (pair tested18144 tested18145))))))))

end A366724.Junco
#print axioms A366724.Junco.page17978
