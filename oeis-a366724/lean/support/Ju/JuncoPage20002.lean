import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at20002 : job kept 20002 = true := by decide +kernel
theorem tested20002 : Done 20002 20003 := one at20002
theorem at20003 : job kept 20003 = true := by decide +kernel
theorem tested20003 : Done 20003 20004 := one at20003
theorem at20004p0 : part 20004 0 = true := by decide +kernel
theorem at20004p1 : part 20004 1 = true := by decide +kernel
theorem at20004p2 : part 20004 2 = true := by decide +kernel
theorem at20004p3 : part 20004 3 = true := by decide +kernel
theorem tested20004 : Done 20004 20005 := one (join at20004p0 at20004p1 at20004p2 at20004p3)
theorem at20005 : job kept 20005 = true := by decide +kernel
theorem tested20005 : Done 20005 20006 := one at20005
theorem at20006 : batch kept 20006 2 = true := by decide +kernel
theorem tested20006 : Done 20006 20008 := lane at20006
theorem at20008p0 : part 20008 0 = true := by decide +kernel
theorem at20008p1 : part 20008 1 = true := by decide +kernel
theorem at20008p2 : part 20008 2 = true := by decide +kernel
theorem at20008p3 : part 20008 3 = true := by decide +kernel
theorem tested20008 : Done 20008 20009 := one (join at20008p0 at20008p1 at20008p2 at20008p3)
theorem at20009 : job kept 20009 = true := by decide +kernel
theorem tested20009 : Done 20009 20010 := one at20009
theorem at20010 : job kept 20010 = true := by decide +kernel
theorem tested20010 : Done 20010 20011 := one at20010
theorem at20011 : job kept 20011 = true := by decide +kernel
theorem tested20011 : Done 20011 20012 := one at20011
theorem at20012 : batch kept 20012 2 = true := by decide +kernel
theorem tested20012 : Done 20012 20014 := lane at20012
theorem at20014p0 : part 20014 0 = true := by decide +kernel
theorem at20014p1 : part 20014 1 = true := by decide +kernel
theorem at20014p2 : part 20014 2 = true := by decide +kernel
theorem at20014p3 : part 20014 3 = true := by decide +kernel
theorem tested20014 : Done 20014 20015 := one (join at20014p0 at20014p1 at20014p2 at20014p3)
theorem at20015 : job kept 20015 = true := by decide +kernel
theorem tested20015 : Done 20015 20016 := one at20015
theorem at20016 : job kept 20016 = true := by decide +kernel
theorem tested20016 : Done 20016 20017 := one at20016
theorem at20017p0 : part 20017 0 = true := by decide +kernel
theorem at20017p1 : part 20017 1 = true := by decide +kernel
theorem at20017p2 : part 20017 2 = true := by decide +kernel
theorem at20017p3 : part 20017 3 = true := by decide +kernel
theorem tested20017 : Done 20017 20018 := one (join at20017p0 at20017p1 at20017p2 at20017p3)
theorem at20018 : job kept 20018 = true := by decide +kernel
theorem tested20018 : Done 20018 20019 := one at20018
theorem at20019 : job kept 20019 = true := by decide +kernel
theorem tested20019 : Done 20019 20020 := one at20019
theorem at20020p0 : part 20020 0 = true := by decide +kernel
theorem at20020p1 : part 20020 1 = true := by decide +kernel
theorem at20020p2 : part 20020 2 = true := by decide +kernel
theorem at20020p3 : part 20020 3 = true := by decide +kernel
theorem tested20020 : Done 20020 20021 := one (join at20020p0 at20020p1 at20020p2 at20020p3)
theorem at20021 : job kept 20021 = true := by decide +kernel
theorem tested20021 : Done 20021 20022 := one at20021
theorem at20022 : job kept 20022 = true := by decide +kernel
theorem tested20022 : Done 20022 20023 := one at20022
theorem at20023 : job kept 20023 = true := by decide +kernel
theorem tested20023 : Done 20023 20024 := one at20023
theorem at20024 : job kept 20024 = true := by decide +kernel
theorem tested20024 : Done 20024 20025 := one at20024
theorem at20025 : job kept 20025 = true := by decide +kernel
theorem tested20025 : Done 20025 20026 := one at20025
theorem at20026p0 : part 20026 0 = true := by decide +kernel
theorem at20026p1 : part 20026 1 = true := by decide +kernel
theorem at20026p2 : part 20026 2 = true := by decide +kernel
theorem at20026p3 : part 20026 3 = true := by decide +kernel
theorem tested20026 : Done 20026 20027 := one (join at20026p0 at20026p1 at20026p2 at20026p3)
theorem at20027 : job kept 20027 = true := by decide +kernel
theorem tested20027 : Done 20027 20028 := one at20027
theorem at20028 : job kept 20028 = true := by decide +kernel
theorem tested20028 : Done 20028 20029 := one at20028
theorem at20029 : job kept 20029 = true := by decide +kernel
theorem tested20029 : Done 20029 20030 := one at20029
theorem at20030 : job kept 20030 = true := by decide +kernel
theorem tested20030 : Done 20030 20031 := one at20030
theorem at20031 : job kept 20031 = true := by decide +kernel
theorem tested20031 : Done 20031 20032 := one at20031
theorem at20032 : job kept 20032 = true := by decide +kernel
theorem tested20032 : Done 20032 20033 := one at20032
theorem at20033 : job kept 20033 = true := by decide +kernel
theorem tested20033 : Done 20033 20034 := one at20033
theorem at20034 : job kept 20034 = true := by decide +kernel
theorem tested20034 : Done 20034 20035 := one at20034
theorem at20035 : job kept 20035 = true := by decide +kernel
theorem tested20035 : Done 20035 20036 := one at20035
theorem at20036 : job kept 20036 = true := by decide +kernel
theorem tested20036 : Done 20036 20037 := one at20036
theorem at20037 : job kept 20037 = true := by decide +kernel
theorem tested20037 : Done 20037 20038 := one at20037
theorem at20038 : job kept 20038 = true := by decide +kernel
theorem tested20038 : Done 20038 20039 := one at20038
theorem at20039 : job kept 20039 = true := by decide +kernel
theorem tested20039 : Done 20039 20040 := one at20039
theorem at20040p0 : part 20040 0 = true := by decide +kernel
theorem at20040p1 : part 20040 1 = true := by decide +kernel
theorem at20040p2 : part 20040 2 = true := by decide +kernel
theorem at20040p3 : part 20040 3 = true := by decide +kernel
theorem tested20040 : Done 20040 20041 := one (join at20040p0 at20040p1 at20040p2 at20040p3)
theorem at20041p0 : part 20041 0 = true := by decide +kernel
theorem at20041p1 : part 20041 1 = true := by decide +kernel
theorem at20041p2 : part 20041 2 = true := by decide +kernel
theorem at20041p3 : part 20041 3 = true := by decide +kernel
theorem tested20041 : Done 20041 20042 := one (join at20041p0 at20041p1 at20041p2 at20041p3)
theorem at20042 : batch kept 20042 2 = true := by decide +kernel
theorem tested20042 : Done 20042 20044 := lane at20042
theorem at20044p0 : part 20044 0 = true := by decide +kernel
theorem at20044p1 : part 20044 1 = true := by decide +kernel
theorem at20044p2 : part 20044 2 = true := by decide +kernel
theorem at20044p3 : part 20044 3 = true := by decide +kernel
theorem tested20044 : Done 20044 20045 := one (join at20044p0 at20044p1 at20044p2 at20044p3)
theorem at20045 : job kept 20045 = true := by decide +kernel
theorem tested20045 : Done 20045 20046 := one at20045
theorem at20046 : job kept 20046 = true := by decide +kernel
theorem tested20046 : Done 20046 20047 := one at20046
theorem at20047 : job kept 20047 = true := by decide +kernel
theorem tested20047 : Done 20047 20048 := one at20047
theorem at20048 : job kept 20048 = true := by decide +kernel
theorem tested20048 : Done 20048 20049 := one at20048
theorem at20049p0 : part 20049 0 = true := by decide +kernel
theorem at20049p1 : part 20049 1 = true := by decide +kernel
theorem at20049p2 : part 20049 2 = true := by decide +kernel
theorem at20049p3 : part 20049 3 = true := by decide +kernel
theorem tested20049 : Done 20049 20050 := one (join at20049p0 at20049p1 at20049p2 at20049p3)
theorem at20050p0 : part 20050 0 = true := by decide +kernel
theorem at20050p1 : part 20050 1 = true := by decide +kernel
theorem at20050p2 : part 20050 2 = true := by decide +kernel
theorem at20050p3 : part 20050 3 = true := by decide +kernel
theorem tested20050 : Done 20050 20051 := one (join at20050p0 at20050p1 at20050p2 at20050p3)
theorem at20051 : job kept 20051 = true := by decide +kernel
theorem tested20051 : Done 20051 20052 := one at20051
theorem at20052 : job kept 20052 = true := by decide +kernel
theorem tested20052 : Done 20052 20053 := one at20052
theorem at20053 : job kept 20053 = true := by decide +kernel
theorem tested20053 : Done 20053 20054 := one at20053
theorem at20054 : job kept 20054 = true := by decide +kernel
theorem tested20054 : Done 20054 20055 := one at20054
theorem at20055 : job kept 20055 = true := by decide +kernel
theorem tested20055 : Done 20055 20056 := one at20055
theorem at20056p0 : part 20056 0 = true := by decide +kernel
theorem at20056p1 : part 20056 1 = true := by decide +kernel
theorem at20056p2 : part 20056 2 = true := by decide +kernel
theorem at20056p3 : part 20056 3 = true := by decide +kernel
theorem tested20056 : Done 20056 20057 := one (join at20056p0 at20056p1 at20056p2 at20056p3)
theorem at20057 : job kept 20057 = true := by decide +kernel
theorem tested20057 : Done 20057 20058 := one at20057
theorem at20058 : job kept 20058 = true := by decide +kernel
theorem tested20058 : Done 20058 20059 := one at20058
theorem at20059 : job kept 20059 = true := by decide +kernel
theorem tested20059 : Done 20059 20060 := one at20059
theorem at20060 : job kept 20060 = true := by decide +kernel
theorem tested20060 : Done 20060 20061 := one at20060
theorem at20061 : job kept 20061 = true := by decide +kernel
theorem tested20061 : Done 20061 20062 := one at20061
theorem at20062 : job kept 20062 = true := by decide +kernel
theorem tested20062 : Done 20062 20063 := one at20062
theorem at20063 : job kept 20063 = true := by decide +kernel
theorem tested20063 : Done 20063 20064 := one at20063
theorem at20064p0 : part 20064 0 = true := by decide +kernel
theorem at20064p1 : part 20064 1 = true := by decide +kernel
theorem at20064p2 : part 20064 2 = true := by decide +kernel
theorem at20064p3 : part 20064 3 = true := by decide +kernel
theorem tested20064 : Done 20064 20065 := one (join at20064p0 at20064p1 at20064p2 at20064p3)
theorem at20065p0 : part 20065 0 = true := by decide +kernel
theorem at20065p1 : part 20065 1 = true := by decide +kernel
theorem at20065p2 : part 20065 2 = true := by decide +kernel
theorem at20065p3 : part 20065 3 = true := by decide +kernel
theorem tested20065 : Done 20065 20066 := one (join at20065p0 at20065p1 at20065p2 at20065p3)
theorem at20066 : batch kept 20066 2 = true := by decide +kernel
theorem tested20066 : Done 20066 20068 := lane at20066
theorem at20068p0 : part 20068 0 = true := by decide +kernel
theorem at20068p1 : part 20068 1 = true := by decide +kernel
theorem at20068p2 : part 20068 2 = true := by decide +kernel
theorem at20068p3 : part 20068 3 = true := by decide +kernel
theorem tested20068 : Done 20068 20069 := one (join at20068p0 at20068p1 at20068p2 at20068p3)
theorem at20069 : job kept 20069 = true := by decide +kernel
theorem tested20069 : Done 20069 20070 := one at20069
theorem at20070 : job kept 20070 = true := by decide +kernel
theorem tested20070 : Done 20070 20071 := one at20070
theorem at20071 : job kept 20071 = true := by decide +kernel
theorem tested20071 : Done 20071 20072 := one at20071
theorem at20072 : job kept 20072 = true := by decide +kernel
theorem tested20072 : Done 20072 20073 := one at20072
theorem at20073 : job kept 20073 = true := by decide +kernel
theorem tested20073 : Done 20073 20074 := one at20073
theorem at20074p0 : part 20074 0 = true := by decide +kernel
theorem at20074p1 : part 20074 1 = true := by decide +kernel
theorem at20074p2 : part 20074 2 = true := by decide +kernel
theorem at20074p3 : part 20074 3 = true := by decide +kernel
theorem tested20074 : Done 20074 20075 := one (join at20074p0 at20074p1 at20074p2 at20074p3)
theorem at20075 : job kept 20075 = true := by decide +kernel
theorem tested20075 : Done 20075 20076 := one at20075
theorem at20076p0 : part 20076 0 = true := by decide +kernel
theorem at20076p1 : part 20076 1 = true := by decide +kernel
theorem at20076p2 : part 20076 2 = true := by decide +kernel
theorem at20076p3 : part 20076 3 = true := by decide +kernel
theorem tested20076 : Done 20076 20077 := one (join at20076p0 at20076p1 at20076p2 at20076p3)
theorem at20077 : job kept 20077 = true := by decide +kernel
theorem tested20077 : Done 20077 20078 := one at20077
theorem at20078 : batch kept 20078 2 = true := by decide +kernel
theorem tested20078 : Done 20078 20080 := lane at20078
theorem at20080p0 : part 20080 0 = true := by decide +kernel
theorem at20080p1 : part 20080 1 = true := by decide +kernel
theorem at20080p2 : part 20080 2 = true := by decide +kernel
theorem at20080p3 : part 20080 3 = true := by decide +kernel
theorem tested20080 : Done 20080 20081 := one (join at20080p0 at20080p1 at20080p2 at20080p3)
theorem at20081 : job kept 20081 = true := by decide +kernel
theorem tested20081 : Done 20081 20082 := one at20081
theorem at20082 : job kept 20082 = true := by decide +kernel
theorem tested20082 : Done 20082 20083 := one at20082
theorem at20083 : job kept 20083 = true := by decide +kernel
theorem tested20083 : Done 20083 20084 := one at20083
theorem at20084 : job kept 20084 = true := by decide +kernel
theorem tested20084 : Done 20084 20085 := one at20084
theorem at20085 : job kept 20085 = true := by decide +kernel
theorem tested20085 : Done 20085 20086 := one at20085
theorem at20086p0 : part 20086 0 = true := by decide +kernel
theorem at20086p1 : part 20086 1 = true := by decide +kernel
theorem at20086p2 : part 20086 2 = true := by decide +kernel
theorem at20086p3 : part 20086 3 = true := by decide +kernel
theorem tested20086 : Done 20086 20087 := one (join at20086p0 at20086p1 at20086p2 at20086p3)
theorem at20087 : job kept 20087 = true := by decide +kernel
theorem tested20087 : Done 20087 20088 := one at20087
theorem at20088 : job kept 20088 = true := by decide +kernel
theorem tested20088 : Done 20088 20089 := one at20088
theorem at20089p0 : part 20089 0 = true := by decide +kernel
theorem at20089p1 : part 20089 1 = true := by decide +kernel
theorem at20089p2 : part 20089 2 = true := by decide +kernel
theorem at20089p3 : part 20089 3 = true := by decide +kernel
theorem tested20089 : Done 20089 20090 := one (join at20089p0 at20089p1 at20089p2 at20089p3)
theorem at20090 : job kept 20090 = true := by decide +kernel
theorem tested20090 : Done 20090 20091 := one at20090
theorem at20091 : job kept 20091 = true := by decide +kernel
theorem tested20091 : Done 20091 20092 := one at20091
theorem at20092p0 : part 20092 0 = true := by decide +kernel
theorem at20092p1 : part 20092 1 = true := by decide +kernel
theorem at20092p2 : part 20092 2 = true := by decide +kernel
theorem at20092p3 : part 20092 3 = true := by decide +kernel
theorem tested20092 : Done 20092 20093 := one (join at20092p0 at20092p1 at20092p2 at20092p3)
theorem at20093 : job kept 20093 = true := by decide +kernel
theorem tested20093 : Done 20093 20094 := one at20093
theorem at20094 : job kept 20094 = true := by decide +kernel
theorem tested20094 : Done 20094 20095 := one at20094
theorem at20095 : job kept 20095 = true := by decide +kernel
theorem tested20095 : Done 20095 20096 := one at20095
theorem at20096 : job kept 20096 = true := by decide +kernel
theorem tested20096 : Done 20096 20097 := one at20096
theorem at20097 : job kept 20097 = true := by decide +kernel
theorem tested20097 : Done 20097 20098 := one at20097
theorem at20098 : job kept 20098 = true := by decide +kernel
theorem tested20098 : Done 20098 20099 := one at20098
theorem at20099 : job kept 20099 = true := by decide +kernel
theorem tested20099 : Done 20099 20100 := one at20099
theorem at20100 : job kept 20100 = true := by decide +kernel
theorem tested20100 : Done 20100 20101 := one at20100
theorem at20101 : job kept 20101 = true := by decide +kernel
theorem tested20101 : Done 20101 20102 := one at20101
theorem at20102 : batch kept 20102 2 = true := by decide +kernel
theorem tested20102 : Done 20102 20104 := lane at20102
theorem at20104p0 : part 20104 0 = true := by decide +kernel
theorem at20104p1 : part 20104 1 = true := by decide +kernel
theorem at20104p2 : part 20104 2 = true := by decide +kernel
theorem at20104p3 : part 20104 3 = true := by decide +kernel
theorem tested20104 : Done 20104 20105 := one (join at20104p0 at20104p1 at20104p2 at20104p3)
theorem at20105 : job kept 20105 = true := by decide +kernel
theorem tested20105 : Done 20105 20106 := one at20105
theorem at20106 : job kept 20106 = true := by decide +kernel
theorem tested20106 : Done 20106 20107 := one at20106
theorem at20107 : batch kept 20107 2 = true := by decide +kernel
theorem tested20107 : Done 20107 20109 := lane at20107
theorem at20109 : job kept 20109 = true := by decide +kernel
theorem tested20109 : Done 20109 20110 := one at20109
theorem at20110p0 : part 20110 0 = true := by decide +kernel
theorem at20110p1 : part 20110 1 = true := by decide +kernel
theorem at20110p2 : part 20110 2 = true := by decide +kernel
theorem at20110p3 : part 20110 3 = true := by decide +kernel
theorem tested20110 : Done 20110 20111 := one (join at20110p0 at20110p1 at20110p2 at20110p3)
theorem at20111 : job kept 20111 = true := by decide +kernel
theorem tested20111 : Done 20111 20112 := one at20111
theorem at20112 : job kept 20112 = true := by decide +kernel
theorem tested20112 : Done 20112 20113 := one at20112
theorem at20113p0 : part 20113 0 = true := by decide +kernel
theorem at20113p1 : part 20113 1 = true := by decide +kernel
theorem at20113p2 : part 20113 2 = true := by decide +kernel
theorem at20113p3 : part 20113 3 = true := by decide +kernel
theorem tested20113 : Done 20113 20114 := one (join at20113p0 at20113p1 at20113p2 at20113p3)
theorem at20114 : batch kept 20114 2 = true := by decide +kernel
theorem tested20114 : Done 20114 20116 := lane at20114
theorem at20116p0 : part 20116 0 = true := by decide +kernel
theorem at20116p1 : part 20116 1 = true := by decide +kernel
theorem at20116p2 : part 20116 2 = true := by decide +kernel
theorem at20116p3 : part 20116 3 = true := by decide +kernel
theorem tested20116 : Done 20116 20117 := one (join at20116p0 at20116p1 at20116p2 at20116p3)
theorem at20117 : batch kept 20117 2 = true := by decide +kernel
theorem tested20117 : Done 20117 20119 := lane at20117
theorem at20119 : job kept 20119 = true := by decide +kernel
theorem tested20119 : Done 20119 20120 := one at20119
theorem at20120 : job kept 20120 = true := by decide +kernel
theorem tested20120 : Done 20120 20121 := one at20120
theorem at20121p0 : part 20121 0 = true := by decide +kernel
theorem at20121p1 : part 20121 1 = true := by decide +kernel
theorem at20121p2 : part 20121 2 = true := by decide +kernel
theorem at20121p3 : part 20121 3 = true := by decide +kernel
theorem tested20121 : Done 20121 20122 := one (join at20121p0 at20121p1 at20121p2 at20121p3)
theorem at20122 : job kept 20122 = true := by decide +kernel
theorem tested20122 : Done 20122 20123 := one at20122
theorem at20123 : job kept 20123 = true := by decide +kernel
theorem tested20123 : Done 20123 20124 := one at20123
theorem at20124p0 : part 20124 0 = true := by decide +kernel
theorem at20124p1 : part 20124 1 = true := by decide +kernel
theorem at20124p2 : part 20124 2 = true := by decide +kernel
theorem at20124p3 : part 20124 3 = true := by decide +kernel
theorem tested20124 : Done 20124 20125 := one (join at20124p0 at20124p1 at20124p2 at20124p3)
theorem at20125 : job kept 20125 = true := by decide +kernel
theorem tested20125 : Done 20125 20126 := one at20125
theorem at20126 : job kept 20126 = true := by decide +kernel
theorem tested20126 : Done 20126 20127 := one at20126
theorem at20127 : job kept 20127 = true := by decide +kernel
theorem tested20127 : Done 20127 20128 := one at20127
theorem at20128 : job kept 20128 = true := by decide +kernel
theorem tested20128 : Done 20128 20129 := one at20128
theorem at20129 : job kept 20129 = true := by decide +kernel
theorem tested20129 : Done 20129 20130 := one at20129
theorem at20130 : job kept 20130 = true := by decide +kernel
theorem tested20130 : Done 20130 20131 := one at20130
theorem at20131 : job kept 20131 = true := by decide +kernel
theorem tested20131 : Done 20131 20132 := one at20131
theorem at20132 : batch kept 20132 2 = true := by decide +kernel
theorem tested20132 : Done 20132 20134 := lane at20132
theorem at20134p0 : part 20134 0 = true := by decide +kernel
theorem at20134p1 : part 20134 1 = true := by decide +kernel
theorem at20134p2 : part 20134 2 = true := by decide +kernel
theorem at20134p3 : part 20134 3 = true := by decide +kernel
theorem tested20134 : Done 20134 20135 := one (join at20134p0 at20134p1 at20134p2 at20134p3)
theorem at20135 : job kept 20135 = true := by decide +kernel
theorem tested20135 : Done 20135 20136 := one at20135
theorem at20136 : job kept 20136 = true := by decide +kernel
theorem tested20136 : Done 20136 20137 := one at20136
theorem at20137p0 : part 20137 0 = true := by decide +kernel
theorem at20137p1 : part 20137 1 = true := by decide +kernel
theorem at20137p2 : part 20137 2 = true := by decide +kernel
theorem at20137p3 : part 20137 3 = true := by decide +kernel
theorem tested20137 : Done 20137 20138 := one (join at20137p0 at20137p1 at20137p2 at20137p3)
theorem at20138 : job kept 20138 = true := by decide +kernel
theorem tested20138 : Done 20138 20139 := one at20138
theorem at20139 : job kept 20139 = true := by decide +kernel
theorem tested20139 : Done 20139 20140 := one at20139
theorem at20140p0 : part 20140 0 = true := by decide +kernel
theorem at20140p1 : part 20140 1 = true := by decide +kernel
theorem at20140p2 : part 20140 2 = true := by decide +kernel
theorem at20140p3 : part 20140 3 = true := by decide +kernel
theorem tested20140 : Done 20140 20141 := one (join at20140p0 at20140p1 at20140p2 at20140p3)
theorem at20141 : batch kept 20141 2 = true := by decide +kernel
theorem tested20141 : Done 20141 20143 := lane at20141
theorem at20143 : job kept 20143 = true := by decide +kernel
theorem tested20143 : Done 20143 20144 := one at20143
theorem at20144 : job kept 20144 = true := by decide +kernel
theorem tested20144 : Done 20144 20145 := one at20144
theorem at20145p0 : part 20145 0 = true := by decide +kernel
theorem at20145p1 : part 20145 1 = true := by decide +kernel
theorem at20145p2 : part 20145 2 = true := by decide +kernel
theorem at20145p3 : part 20145 3 = true := by decide +kernel
theorem tested20145 : Done 20145 20146 := one (join at20145p0 at20145p1 at20145p2 at20145p3)
theorem at20146p0 : part 20146 0 = true := by decide +kernel
theorem at20146p1 : part 20146 1 = true := by decide +kernel
theorem at20146p2 : part 20146 2 = true := by decide +kernel
theorem at20146p3 : part 20146 3 = true := by decide +kernel
theorem tested20146 : Done 20146 20147 := one (join at20146p0 at20146p1 at20146p2 at20146p3)
theorem at20147 : job kept 20147 = true := by decide +kernel
theorem tested20147 : Done 20147 20148 := one at20147
theorem at20148p0 : part 20148 0 = true := by decide +kernel
theorem at20148p1 : part 20148 1 = true := by decide +kernel
theorem at20148p2 : part 20148 2 = true := by decide +kernel
theorem at20148p3 : part 20148 3 = true := by decide +kernel
theorem tested20148 : Done 20148 20149 := one (join at20148p0 at20148p1 at20148p2 at20148p3)
theorem at20149 : job kept 20149 = true := by decide +kernel
theorem tested20149 : Done 20149 20150 := one at20149
theorem at20150 : batch kept 20150 2 = true := by decide +kernel
theorem tested20150 : Done 20150 20152 := lane at20150
theorem at20152p0 : part 20152 0 = true := by decide +kernel
theorem at20152p1 : part 20152 1 = true := by decide +kernel
theorem at20152p2 : part 20152 2 = true := by decide +kernel
theorem at20152p3 : part 20152 3 = true := by decide +kernel
theorem tested20152 : Done 20152 20153 := one (join at20152p0 at20152p1 at20152p2 at20152p3)
theorem at20153 : job kept 20153 = true := by decide +kernel
theorem tested20153 : Done 20153 20154 := one at20153
theorem at20154 : job kept 20154 = true := by decide +kernel
theorem tested20154 : Done 20154 20155 := one at20154
theorem at20155 : job kept 20155 = true := by decide +kernel
theorem tested20155 : Done 20155 20156 := one at20155
theorem at20156 : job kept 20156 = true := by decide +kernel
theorem tested20156 : Done 20156 20157 := one at20156
theorem at20157 : job kept 20157 = true := by decide +kernel
theorem tested20157 : Done 20157 20158 := one at20157
theorem at20158 : job kept 20158 = true := by decide +kernel
theorem tested20158 : Done 20158 20159 := one at20158
theorem at20159 : job kept 20159 = true := by decide +kernel
theorem tested20159 : Done 20159 20160 := one at20159
theorem at20160 : job kept 20160 = true := by decide +kernel
theorem tested20160 : Done 20160 20161 := one at20160
theorem at20161p0 : part 20161 0 = true := by decide +kernel
theorem at20161p1 : part 20161 1 = true := by decide +kernel
theorem at20161p2 : part 20161 2 = true := by decide +kernel
theorem at20161p3 : part 20161 3 = true := by decide +kernel
theorem tested20161 : Done 20161 20162 := one (join at20161p0 at20161p1 at20161p2 at20161p3)
theorem at20162 : batch kept 20162 2 = true := by decide +kernel
theorem tested20162 : Done 20162 20164 := lane at20162
theorem at20164p0 : part 20164 0 = true := by decide +kernel
theorem at20164p1 : part 20164 1 = true := by decide +kernel
theorem at20164p2 : part 20164 2 = true := by decide +kernel
theorem at20164p3 : part 20164 3 = true := by decide +kernel
theorem tested20164 : Done 20164 20165 := one (join at20164p0 at20164p1 at20164p2 at20164p3)
theorem at20165 : job kept 20165 = true := by decide +kernel
theorem tested20165 : Done 20165 20166 := one at20165
theorem at20166p0 : part 20166 0 = true := by decide +kernel
theorem at20166p1 : part 20166 1 = true := by decide +kernel
theorem at20166p2 : part 20166 2 = true := by decide +kernel
theorem at20166p3 : part 20166 3 = true := by decide +kernel
theorem tested20166 : Done 20166 20167 := one (join at20166p0 at20166p1 at20166p2 at20166p3)
theorem at20167 : job kept 20167 = true := by decide +kernel
theorem tested20167 : Done 20167 20168 := one at20167
theorem at20168 : job kept 20168 = true := by decide +kernel
theorem tested20168 : Done 20168 20169 := one at20168
theorem at20169p0 : part 20169 0 = true := by decide +kernel
theorem at20169p1 : part 20169 1 = true := by decide +kernel
theorem at20169p2 : part 20169 2 = true := by decide +kernel
theorem at20169p3 : part 20169 3 = true := by decide +kernel
theorem tested20169 : Done 20169 20170 := one (join at20169p0 at20169p1 at20169p2 at20169p3)

theorem page20002 : Done 20002 20170 :=
  (pair (pair (pair (pair (pair (pair (pair tested20002 tested20003) (pair tested20004 tested20005)) (pair (pair tested20006 tested20008) (pair tested20009 (pair tested20010 tested20011)))) (pair (pair (pair tested20012 tested20014) (pair tested20015 (pair tested20016 tested20017))) (pair (pair tested20018 tested20019) (pair tested20020 (pair tested20021 tested20022))))) (pair (pair (pair (pair tested20023 tested20024) (pair tested20025 tested20026)) (pair (pair tested20027 tested20028) (pair tested20029 (pair tested20030 tested20031)))) (pair (pair (pair tested20032 tested20033) (pair tested20034 (pair tested20035 tested20036))) (pair (pair tested20037 tested20038) (pair tested20039 (pair tested20040 tested20041)))))) (pair (pair (pair (pair (pair tested20042 tested20044) (pair tested20045 tested20046)) (pair (pair tested20047 tested20048) (pair tested20049 (pair tested20050 tested20051)))) (pair (pair (pair tested20052 tested20053) (pair tested20054 (pair tested20055 tested20056))) (pair (pair tested20057 tested20058) (pair tested20059 (pair tested20060 tested20061))))) (pair (pair (pair (pair tested20062 tested20063) (pair tested20064 (pair tested20065 tested20066))) (pair (pair tested20068 tested20069) (pair tested20070 (pair tested20071 tested20072)))) (pair (pair (pair tested20073 tested20074) (pair tested20075 (pair tested20076 tested20077))) (pair (pair tested20078 tested20080) (pair tested20081 (pair tested20082 tested20083))))))) (pair (pair (pair (pair (pair (pair tested20084 tested20085) (pair tested20086 tested20087)) (pair (pair tested20088 tested20089) (pair tested20090 (pair tested20091 tested20092)))) (pair (pair (pair tested20093 tested20094) (pair tested20095 (pair tested20096 tested20097))) (pair (pair tested20098 tested20099) (pair tested20100 (pair tested20101 tested20102))))) (pair (pair (pair (pair tested20104 tested20105) (pair tested20106 (pair tested20107 tested20109))) (pair (pair tested20110 tested20111) (pair tested20112 (pair tested20113 tested20114)))) (pair (pair (pair tested20116 tested20117) (pair tested20119 (pair tested20120 tested20121))) (pair (pair tested20122 tested20123) (pair tested20124 (pair tested20125 tested20126)))))) (pair (pair (pair (pair (pair tested20127 tested20128) (pair tested20129 tested20130)) (pair (pair tested20131 tested20132) (pair tested20134 (pair tested20135 tested20136)))) (pair (pair (pair tested20137 tested20138) (pair tested20139 (pair tested20140 tested20141))) (pair (pair tested20143 tested20144) (pair tested20145 (pair tested20146 tested20147))))) (pair (pair (pair (pair tested20148 tested20149) (pair tested20150 (pair tested20152 tested20153))) (pair (pair tested20154 tested20155) (pair tested20156 (pair tested20157 tested20158)))) (pair (pair (pair tested20159 tested20160) (pair tested20161 (pair tested20162 tested20164))) (pair (pair tested20165 tested20166) (pair tested20167 (pair tested20168 tested20169))))))))

end A366724.Junco
#print axioms A366724.Junco.page20002
