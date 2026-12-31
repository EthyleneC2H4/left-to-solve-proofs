import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at26005 : job kept 26005 = true := by decide +kernel
theorem tested26005 : Done 26005 26006 := one at26005
theorem at26006 : job kept 26006 = true := by decide +kernel
theorem tested26006 : Done 26006 26007 := one at26006
theorem at26007 : job kept 26007 = true := by decide +kernel
theorem tested26007 : Done 26007 26008 := one at26007
theorem at26008 : job kept 26008 = true := by decide +kernel
theorem tested26008 : Done 26008 26009 := one at26008
theorem at26009 : job kept 26009 = true := by decide +kernel
theorem tested26009 : Done 26009 26010 := one at26009
theorem at26010 : job kept 26010 = true := by decide +kernel
theorem tested26010 : Done 26010 26011 := one at26010
theorem at26011 : job kept 26011 = true := by decide +kernel
theorem tested26011 : Done 26011 26012 := one at26011
theorem at26012 : batch kept 26012 2 = true := by decide +kernel
theorem tested26012 : Done 26012 26014 := lane at26012
theorem at26014p0 : part 26014 0 = true := by decide +kernel
theorem at26014p1 : part 26014 1 = true := by decide +kernel
theorem at26014p2 : part 26014 2 = true := by decide +kernel
theorem at26014p3 : part 26014 3 = true := by decide +kernel
theorem tested26014 : Done 26014 26015 := one (join at26014p0 at26014p1 at26014p2 at26014p3)
theorem at26015 : job kept 26015 = true := by decide +kernel
theorem tested26015 : Done 26015 26016 := one at26015
theorem at26016p0 : part 26016 0 = true := by decide +kernel
theorem at26016p1 : part 26016 1 = true := by decide +kernel
theorem at26016p2 : part 26016 2 = true := by decide +kernel
theorem at26016p3 : part 26016 3 = true := by decide +kernel
theorem tested26016 : Done 26016 26017 := one (join at26016p0 at26016p1 at26016p2 at26016p3)
theorem at26017p0 : part 26017 0 = true := by decide +kernel
theorem at26017p1 : part 26017 1 = true := by decide +kernel
theorem at26017p2 : part 26017 2 = true := by decide +kernel
theorem at26017p3 : part 26017 3 = true := by decide +kernel
theorem tested26017 : Done 26017 26018 := one (join at26017p0 at26017p1 at26017p2 at26017p3)
theorem at26018 : batch kept 26018 2 = true := by decide +kernel
theorem tested26018 : Done 26018 26020 := lane at26018
theorem at26020p0 : part 26020 0 = true := by decide +kernel
theorem at26020p1 : part 26020 1 = true := by decide +kernel
theorem at26020p2 : part 26020 2 = true := by decide +kernel
theorem at26020p3 : part 26020 3 = true := by decide +kernel
theorem tested26020 : Done 26020 26021 := one (join at26020p0 at26020p1 at26020p2 at26020p3)
theorem at26021 : batch kept 26021 2 = true := by decide +kernel
theorem tested26021 : Done 26021 26023 := lane at26021
theorem at26023 : job kept 26023 = true := by decide +kernel
theorem tested26023 : Done 26023 26024 := one at26023
theorem at26024 : job kept 26024 = true := by decide +kernel
theorem tested26024 : Done 26024 26025 := one at26024
theorem at26025p0 : part 26025 0 = true := by decide +kernel
theorem at26025p1 : part 26025 1 = true := by decide +kernel
theorem at26025p2 : part 26025 2 = true := by decide +kernel
theorem at26025p3 : part 26025 3 = true := by decide +kernel
theorem tested26025 : Done 26025 26026 := one (join at26025p0 at26025p1 at26025p2 at26025p3)
theorem at26026p0 : part 26026 0 = true := by decide +kernel
theorem at26026p1 : part 26026 1 = true := by decide +kernel
theorem at26026p2 : part 26026 2 = true := by decide +kernel
theorem at26026p3 : part 26026 3 = true := by decide +kernel
theorem tested26026 : Done 26026 26027 := one (join at26026p0 at26026p1 at26026p2 at26026p3)
theorem at26027 : job kept 26027 = true := by decide +kernel
theorem tested26027 : Done 26027 26028 := one at26027
theorem at26028 : job kept 26028 = true := by decide +kernel
theorem tested26028 : Done 26028 26029 := one at26028
theorem at26029 : job kept 26029 = true := by decide +kernel
theorem tested26029 : Done 26029 26030 := one at26029
theorem at26030 : batch kept 26030 2 = true := by decide +kernel
theorem tested26030 : Done 26030 26032 := lane at26030
theorem at26032p0 : part 26032 0 = true := by decide +kernel
theorem at26032p1 : part 26032 1 = true := by decide +kernel
theorem at26032p2 : part 26032 2 = true := by decide +kernel
theorem at26032p3 : part 26032 3 = true := by decide +kernel
theorem tested26032 : Done 26032 26033 := one (join at26032p0 at26032p1 at26032p2 at26032p3)
theorem at26033 : job kept 26033 = true := by decide +kernel
theorem tested26033 : Done 26033 26034 := one at26033
theorem at26034p0 : part 26034 0 = true := by decide +kernel
theorem at26034p1 : part 26034 1 = true := by decide +kernel
theorem at26034p2 : part 26034 2 = true := by decide +kernel
theorem at26034p3 : part 26034 3 = true := by decide +kernel
theorem tested26034 : Done 26034 26035 := one (join at26034p0 at26034p1 at26034p2 at26034p3)
theorem at26035 : job kept 26035 = true := by decide +kernel
theorem tested26035 : Done 26035 26036 := one at26035
theorem at26036 : batch kept 26036 2 = true := by decide +kernel
theorem tested26036 : Done 26036 26038 := lane at26036
theorem at26038 : job kept 26038 = true := by decide +kernel
theorem tested26038 : Done 26038 26039 := one at26038
theorem at26039 : job kept 26039 = true := by decide +kernel
theorem tested26039 : Done 26039 26040 := one at26039
theorem at26040 : job kept 26040 = true := by decide +kernel
theorem tested26040 : Done 26040 26041 := one at26040
theorem at26041p0 : part 26041 0 = true := by decide +kernel
theorem at26041p1 : part 26041 1 = true := by decide +kernel
theorem at26041p2 : part 26041 2 = true := by decide +kernel
theorem at26041p3 : part 26041 3 = true := by decide +kernel
theorem tested26041 : Done 26041 26042 := one (join at26041p0 at26041p1 at26041p2 at26041p3)
theorem at26042 : batch kept 26042 2 = true := by decide +kernel
theorem tested26042 : Done 26042 26044 := lane at26042
theorem at26044p0 : part 26044 0 = true := by decide +kernel
theorem at26044p1 : part 26044 1 = true := by decide +kernel
theorem at26044p2 : part 26044 2 = true := by decide +kernel
theorem at26044p3 : part 26044 3 = true := by decide +kernel
theorem tested26044 : Done 26044 26045 := one (join at26044p0 at26044p1 at26044p2 at26044p3)
theorem at26045 : job kept 26045 = true := by decide +kernel
theorem tested26045 : Done 26045 26046 := one at26045
theorem at26046 : job kept 26046 = true := by decide +kernel
theorem tested26046 : Done 26046 26047 := one at26046
theorem at26047 : job kept 26047 = true := by decide +kernel
theorem tested26047 : Done 26047 26048 := one at26047
theorem at26048 : job kept 26048 = true := by decide +kernel
theorem tested26048 : Done 26048 26049 := one at26048
theorem at26049p0 : part 26049 0 = true := by decide +kernel
theorem at26049p1 : part 26049 1 = true := by decide +kernel
theorem at26049p2 : part 26049 2 = true := by decide +kernel
theorem at26049p3 : part 26049 3 = true := by decide +kernel
theorem tested26049 : Done 26049 26050 := one (join at26049p0 at26049p1 at26049p2 at26049p3)
theorem at26050 : job kept 26050 = true := by decide +kernel
theorem tested26050 : Done 26050 26051 := one at26050
theorem at26051 : job kept 26051 = true := by decide +kernel
theorem tested26051 : Done 26051 26052 := one at26051
theorem at26052 : job kept 26052 = true := by decide +kernel
theorem tested26052 : Done 26052 26053 := one at26052
theorem at26053 : job kept 26053 = true := by decide +kernel
theorem tested26053 : Done 26053 26054 := one at26053
theorem at26054 : job kept 26054 = true := by decide +kernel
theorem tested26054 : Done 26054 26055 := one at26054
theorem at26055 : job kept 26055 = true := by decide +kernel
theorem tested26055 : Done 26055 26056 := one at26055
theorem at26056p0 : part 26056 0 = true := by decide +kernel
theorem at26056p1 : part 26056 1 = true := by decide +kernel
theorem at26056p2 : part 26056 2 = true := by decide +kernel
theorem at26056p3 : part 26056 3 = true := by decide +kernel
theorem tested26056 : Done 26056 26057 := one (join at26056p0 at26056p1 at26056p2 at26056p3)
theorem at26057 : job kept 26057 = true := by decide +kernel
theorem tested26057 : Done 26057 26058 := one at26057
theorem at26058 : job kept 26058 = true := by decide +kernel
theorem tested26058 : Done 26058 26059 := one at26058
theorem at26059 : job kept 26059 = true := by decide +kernel
theorem tested26059 : Done 26059 26060 := one at26059
theorem at26060 : job kept 26060 = true := by decide +kernel
theorem tested26060 : Done 26060 26061 := one at26060
theorem at26061 : job kept 26061 = true := by decide +kernel
theorem tested26061 : Done 26061 26062 := one at26061
theorem at26062 : job kept 26062 = true := by decide +kernel
theorem tested26062 : Done 26062 26063 := one at26062
theorem at26063 : job kept 26063 = true := by decide +kernel
theorem tested26063 : Done 26063 26064 := one at26063
theorem at26064 : job kept 26064 = true := by decide +kernel
theorem tested26064 : Done 26064 26065 := one at26064
theorem at26065p0 : part 26065 0 = true := by decide +kernel
theorem at26065p1 : part 26065 1 = true := by decide +kernel
theorem at26065p2 : part 26065 2 = true := by decide +kernel
theorem at26065p3 : part 26065 3 = true := by decide +kernel
theorem tested26065 : Done 26065 26066 := one (join at26065p0 at26065p1 at26065p2 at26065p3)
theorem at26066 : batch kept 26066 2 = true := by decide +kernel
theorem tested26066 : Done 26066 26068 := lane at26066
theorem at26068 : job kept 26068 = true := by decide +kernel
theorem tested26068 : Done 26068 26069 := one at26068
theorem at26069 : job kept 26069 = true := by decide +kernel
theorem tested26069 : Done 26069 26070 := one at26069
theorem at26070 : job kept 26070 = true := by decide +kernel
theorem tested26070 : Done 26070 26071 := one at26070
theorem at26071 : job kept 26071 = true := by decide +kernel
theorem tested26071 : Done 26071 26072 := one at26071
theorem at26072 : job kept 26072 = true := by decide +kernel
theorem tested26072 : Done 26072 26073 := one at26072
theorem at26073 : job kept 26073 = true := by decide +kernel
theorem tested26073 : Done 26073 26074 := one at26073
theorem at26074p0 : part 26074 0 = true := by decide +kernel
theorem at26074p1 : part 26074 1 = true := by decide +kernel
theorem at26074p2 : part 26074 2 = true := by decide +kernel
theorem at26074p3 : part 26074 3 = true := by decide +kernel
theorem tested26074 : Done 26074 26075 := one (join at26074p0 at26074p1 at26074p2 at26074p3)
theorem at26075 : job kept 26075 = true := by decide +kernel
theorem tested26075 : Done 26075 26076 := one at26075
theorem at26076p0 : part 26076 0 = true := by decide +kernel
theorem at26076p1 : part 26076 1 = true := by decide +kernel
theorem at26076p2 : part 26076 2 = true := by decide +kernel
theorem at26076p3 : part 26076 3 = true := by decide +kernel
theorem tested26076 : Done 26076 26077 := one (join at26076p0 at26076p1 at26076p2 at26076p3)
theorem at26077 : job kept 26077 = true := by decide +kernel
theorem tested26077 : Done 26077 26078 := one at26077
theorem at26078 : batch kept 26078 2 = true := by decide +kernel
theorem tested26078 : Done 26078 26080 := lane at26078
theorem at26080p0 : part 26080 0 = true := by decide +kernel
theorem at26080p1 : part 26080 1 = true := by decide +kernel
theorem at26080p2 : part 26080 2 = true := by decide +kernel
theorem at26080p3 : part 26080 3 = true := by decide +kernel
theorem tested26080 : Done 26080 26081 := one (join at26080p0 at26080p1 at26080p2 at26080p3)
theorem at26081 : job kept 26081 = true := by decide +kernel
theorem tested26081 : Done 26081 26082 := one at26081
theorem at26082 : job kept 26082 = true := by decide +kernel
theorem tested26082 : Done 26082 26083 := one at26082
theorem at26083 : job kept 26083 = true := by decide +kernel
theorem tested26083 : Done 26083 26084 := one at26083
theorem at26084 : job kept 26084 = true := by decide +kernel
theorem tested26084 : Done 26084 26085 := one at26084
theorem at26085 : job kept 26085 = true := by decide +kernel
theorem tested26085 : Done 26085 26086 := one at26085
theorem at26086p0 : part 26086 0 = true := by decide +kernel
theorem at26086p1 : part 26086 1 = true := by decide +kernel
theorem at26086p2 : part 26086 2 = true := by decide +kernel
theorem at26086p3 : part 26086 3 = true := by decide +kernel
theorem tested26086 : Done 26086 26087 := one (join at26086p0 at26086p1 at26086p2 at26086p3)
theorem at26087 : job kept 26087 = true := by decide +kernel
theorem tested26087 : Done 26087 26088 := one at26087
theorem at26088 : job kept 26088 = true := by decide +kernel
theorem tested26088 : Done 26088 26089 := one at26088
theorem at26089p0 : part 26089 0 = true := by decide +kernel
theorem at26089p1 : part 26089 1 = true := by decide +kernel
theorem at26089p2 : part 26089 2 = true := by decide +kernel
theorem at26089p3 : part 26089 3 = true := by decide +kernel
theorem tested26089 : Done 26089 26090 := one (join at26089p0 at26089p1 at26089p2 at26089p3)
theorem at26090 : job kept 26090 = true := by decide +kernel
theorem tested26090 : Done 26090 26091 := one at26090
theorem at26091 : job kept 26091 = true := by decide +kernel
theorem tested26091 : Done 26091 26092 := one at26091
theorem at26092 : job kept 26092 = true := by decide +kernel
theorem tested26092 : Done 26092 26093 := one at26092
theorem at26093 : job kept 26093 = true := by decide +kernel
theorem tested26093 : Done 26093 26094 := one at26093
theorem at26094 : job kept 26094 = true := by decide +kernel
theorem tested26094 : Done 26094 26095 := one at26094
theorem at26095 : job kept 26095 = true := by decide +kernel
theorem tested26095 : Done 26095 26096 := one at26095
theorem at26096 : job kept 26096 = true := by decide +kernel
theorem tested26096 : Done 26096 26097 := one at26096
theorem at26097p0 : part 26097 0 = true := by decide +kernel
theorem at26097p1 : part 26097 1 = true := by decide +kernel
theorem at26097p2 : part 26097 2 = true := by decide +kernel
theorem at26097p3 : part 26097 3 = true := by decide +kernel
theorem tested26097 : Done 26097 26098 := one (join at26097p0 at26097p1 at26097p2 at26097p3)
theorem at26098 : job kept 26098 = true := by decide +kernel
theorem tested26098 : Done 26098 26099 := one at26098
theorem at26099 : job kept 26099 = true := by decide +kernel
theorem tested26099 : Done 26099 26100 := one at26099
theorem at26100 : job kept 26100 = true := by decide +kernel
theorem tested26100 : Done 26100 26101 := one at26100
theorem at26101 : job kept 26101 = true := by decide +kernel
theorem tested26101 : Done 26101 26102 := one at26101
theorem at26102 : batch kept 26102 2 = true := by decide +kernel
theorem tested26102 : Done 26102 26104 := lane at26102
theorem at26104p0 : part 26104 0 = true := by decide +kernel
theorem at26104p1 : part 26104 1 = true := by decide +kernel
theorem at26104p2 : part 26104 2 = true := by decide +kernel
theorem at26104p3 : part 26104 3 = true := by decide +kernel
theorem tested26104 : Done 26104 26105 := one (join at26104p0 at26104p1 at26104p2 at26104p3)
theorem at26105 : job kept 26105 = true := by decide +kernel
theorem tested26105 : Done 26105 26106 := one at26105
theorem at26106 : job kept 26106 = true := by decide +kernel
theorem tested26106 : Done 26106 26107 := one at26106
theorem at26107 : batch kept 26107 2 = true := by decide +kernel
theorem tested26107 : Done 26107 26109 := lane at26107
theorem at26109 : job kept 26109 = true := by decide +kernel
theorem tested26109 : Done 26109 26110 := one at26109
theorem at26110 : job kept 26110 = true := by decide +kernel
theorem tested26110 : Done 26110 26111 := one at26110
theorem at26111 : job kept 26111 = true := by decide +kernel
theorem tested26111 : Done 26111 26112 := one at26111
theorem at26112 : job kept 26112 = true := by decide +kernel
theorem tested26112 : Done 26112 26113 := one at26112
theorem at26113p0 : part 26113 0 = true := by decide +kernel
theorem at26113p1 : part 26113 1 = true := by decide +kernel
theorem at26113p2 : part 26113 2 = true := by decide +kernel
theorem at26113p3 : part 26113 3 = true := by decide +kernel
theorem tested26113 : Done 26113 26114 := one (join at26113p0 at26113p1 at26113p2 at26113p3)
theorem at26114 : batch kept 26114 2 = true := by decide +kernel
theorem tested26114 : Done 26114 26116 := lane at26114
theorem at26116p0 : part 26116 0 = true := by decide +kernel
theorem at26116p1 : part 26116 1 = true := by decide +kernel
theorem at26116p2 : part 26116 2 = true := by decide +kernel
theorem at26116p3 : part 26116 3 = true := by decide +kernel
theorem tested26116 : Done 26116 26117 := one (join at26116p0 at26116p1 at26116p2 at26116p3)
theorem at26117 : job kept 26117 = true := by decide +kernel
theorem tested26117 : Done 26117 26118 := one at26117
theorem at26118 : job kept 26118 = true := by decide +kernel
theorem tested26118 : Done 26118 26119 := one at26118
theorem at26119 : job kept 26119 = true := by decide +kernel
theorem tested26119 : Done 26119 26120 := one at26119
theorem at26120 : job kept 26120 = true := by decide +kernel
theorem tested26120 : Done 26120 26121 := one at26120
theorem at26121p0 : part 26121 0 = true := by decide +kernel
theorem at26121p1 : part 26121 1 = true := by decide +kernel
theorem at26121p2 : part 26121 2 = true := by decide +kernel
theorem at26121p3 : part 26121 3 = true := by decide +kernel
theorem tested26121 : Done 26121 26122 := one (join at26121p0 at26121p1 at26121p2 at26121p3)
theorem at26122 : job kept 26122 = true := by decide +kernel
theorem tested26122 : Done 26122 26123 := one at26122
theorem at26123 : job kept 26123 = true := by decide +kernel
theorem tested26123 : Done 26123 26124 := one at26123
theorem at26124p0 : part 26124 0 = true := by decide +kernel
theorem at26124p1 : part 26124 1 = true := by decide +kernel
theorem at26124p2 : part 26124 2 = true := by decide +kernel
theorem at26124p3 : part 26124 3 = true := by decide +kernel
theorem tested26124 : Done 26124 26125 := one (join at26124p0 at26124p1 at26124p2 at26124p3)
theorem at26125 : job kept 26125 = true := by decide +kernel
theorem tested26125 : Done 26125 26126 := one at26125
theorem at26126 : batch kept 26126 2 = true := by decide +kernel
theorem tested26126 : Done 26126 26128 := lane at26126
theorem at26128 : job kept 26128 = true := by decide +kernel
theorem tested26128 : Done 26128 26129 := one at26128
theorem at26129 : job kept 26129 = true := by decide +kernel
theorem tested26129 : Done 26129 26130 := one at26129
theorem at26130 : job kept 26130 = true := by decide +kernel
theorem tested26130 : Done 26130 26131 := one at26130
theorem at26131 : job kept 26131 = true := by decide +kernel
theorem tested26131 : Done 26131 26132 := one at26131
theorem at26132 : job kept 26132 = true := by decide +kernel
theorem tested26132 : Done 26132 26133 := one at26132
theorem at26133 : job kept 26133 = true := by decide +kernel
theorem tested26133 : Done 26133 26134 := one at26133
theorem at26134p0 : part 26134 0 = true := by decide +kernel
theorem at26134p1 : part 26134 1 = true := by decide +kernel
theorem at26134p2 : part 26134 2 = true := by decide +kernel
theorem at26134p3 : part 26134 3 = true := by decide +kernel
theorem tested26134 : Done 26134 26135 := one (join at26134p0 at26134p1 at26134p2 at26134p3)
theorem at26135 : job kept 26135 = true := by decide +kernel
theorem tested26135 : Done 26135 26136 := one at26135
theorem at26136 : job kept 26136 = true := by decide +kernel
theorem tested26136 : Done 26136 26137 := one at26136
theorem at26137p0 : part 26137 0 = true := by decide +kernel
theorem at26137p1 : part 26137 1 = true := by decide +kernel
theorem at26137p2 : part 26137 2 = true := by decide +kernel
theorem at26137p3 : part 26137 3 = true := by decide +kernel
theorem tested26137 : Done 26137 26138 := one (join at26137p0 at26137p1 at26137p2 at26137p3)
theorem at26138 : job kept 26138 = true := by decide +kernel
theorem tested26138 : Done 26138 26139 := one at26138
theorem at26139 : job kept 26139 = true := by decide +kernel
theorem tested26139 : Done 26139 26140 := one at26139
theorem at26140p0 : part 26140 0 = true := by decide +kernel
theorem at26140p1 : part 26140 1 = true := by decide +kernel
theorem at26140p2 : part 26140 2 = true := by decide +kernel
theorem at26140p3 : part 26140 3 = true := by decide +kernel
theorem tested26140 : Done 26140 26141 := one (join at26140p0 at26140p1 at26140p2 at26140p3)
theorem at26141 : batch kept 26141 2 = true := by decide +kernel
theorem tested26141 : Done 26141 26143 := lane at26141
theorem at26143 : job kept 26143 = true := by decide +kernel
theorem tested26143 : Done 26143 26144 := one at26143
theorem at26144 : job kept 26144 = true := by decide +kernel
theorem tested26144 : Done 26144 26145 := one at26144
theorem at26145 : job kept 26145 = true := by decide +kernel
theorem tested26145 : Done 26145 26146 := one at26145
theorem at26146p0 : part 26146 0 = true := by decide +kernel
theorem at26146p1 : part 26146 1 = true := by decide +kernel
theorem at26146p2 : part 26146 2 = true := by decide +kernel
theorem at26146p3 : part 26146 3 = true := by decide +kernel
theorem tested26146 : Done 26146 26147 := one (join at26146p0 at26146p1 at26146p2 at26146p3)
theorem at26147 : job kept 26147 = true := by decide +kernel
theorem tested26147 : Done 26147 26148 := one at26147
theorem at26148 : job kept 26148 = true := by decide +kernel
theorem tested26148 : Done 26148 26149 := one at26148
theorem at26149 : job kept 26149 = true := by decide +kernel
theorem tested26149 : Done 26149 26150 := one at26149
theorem at26150 : job kept 26150 = true := by decide +kernel
theorem tested26150 : Done 26150 26151 := one at26150
theorem at26151 : job kept 26151 = true := by decide +kernel
theorem tested26151 : Done 26151 26152 := one at26151
theorem at26152 : job kept 26152 = true := by decide +kernel
theorem tested26152 : Done 26152 26153 := one at26152
theorem at26153 : job kept 26153 = true := by decide +kernel
theorem tested26153 : Done 26153 26154 := one at26153
theorem at26154 : job kept 26154 = true := by decide +kernel
theorem tested26154 : Done 26154 26155 := one at26154
theorem at26155 : job kept 26155 = true := by decide +kernel
theorem tested26155 : Done 26155 26156 := one at26155
theorem at26156 : batch kept 26156 2 = true := by decide +kernel
theorem tested26156 : Done 26156 26158 := lane at26156
theorem at26158 : job kept 26158 = true := by decide +kernel
theorem tested26158 : Done 26158 26159 := one at26158
theorem at26159 : job kept 26159 = true := by decide +kernel
theorem tested26159 : Done 26159 26160 := one at26159
theorem at26160p0 : part 26160 0 = true := by decide +kernel
theorem at26160p1 : part 26160 1 = true := by decide +kernel
theorem at26160p2 : part 26160 2 = true := by decide +kernel
theorem at26160p3 : part 26160 3 = true := by decide +kernel
theorem tested26160 : Done 26160 26161 := one (join at26160p0 at26160p1 at26160p2 at26160p3)
theorem at26161p0 : part 26161 0 = true := by decide +kernel
theorem at26161p1 : part 26161 1 = true := by decide +kernel
theorem at26161p2 : part 26161 2 = true := by decide +kernel
theorem at26161p3 : part 26161 3 = true := by decide +kernel
theorem tested26161 : Done 26161 26162 := one (join at26161p0 at26161p1 at26161p2 at26161p3)
theorem at26162 : batch kept 26162 2 = true := by decide +kernel
theorem tested26162 : Done 26162 26164 := lane at26162
theorem at26164p0 : part 26164 0 = true := by decide +kernel
theorem at26164p1 : part 26164 1 = true := by decide +kernel
theorem at26164p2 : part 26164 2 = true := by decide +kernel
theorem at26164p3 : part 26164 3 = true := by decide +kernel
theorem tested26164 : Done 26164 26165 := one (join at26164p0 at26164p1 at26164p2 at26164p3)
theorem at26165 : job kept 26165 = true := by decide +kernel
theorem tested26165 : Done 26165 26166 := one at26165
theorem at26166 : job kept 26166 = true := by decide +kernel
theorem tested26166 : Done 26166 26167 := one at26166
theorem at26167 : job kept 26167 = true := by decide +kernel
theorem tested26167 : Done 26167 26168 := one at26167
theorem at26168 : job kept 26168 = true := by decide +kernel
theorem tested26168 : Done 26168 26169 := one at26168
theorem at26169p0 : part 26169 0 = true := by decide +kernel
theorem at26169p1 : part 26169 1 = true := by decide +kernel
theorem at26169p2 : part 26169 2 = true := by decide +kernel
theorem at26169p3 : part 26169 3 = true := by decide +kernel
theorem tested26169 : Done 26169 26170 := one (join at26169p0 at26169p1 at26169p2 at26169p3)
theorem at26170 : job kept 26170 = true := by decide +kernel
theorem tested26170 : Done 26170 26171 := one at26170
theorem at26171 : job kept 26171 = true := by decide +kernel
theorem tested26171 : Done 26171 26172 := one at26171
theorem at26172 : job kept 26172 = true := by decide +kernel
theorem tested26172 : Done 26172 26173 := one at26172
theorem at26173 : job kept 26173 = true := by decide +kernel
theorem tested26173 : Done 26173 26174 := one at26173
theorem at26174 : job kept 26174 = true := by decide +kernel
theorem tested26174 : Done 26174 26175 := one at26174
theorem at26175 : job kept 26175 = true := by decide +kernel
theorem tested26175 : Done 26175 26176 := one at26175
theorem at26176p0 : part 26176 0 = true := by decide +kernel
theorem at26176p1 : part 26176 1 = true := by decide +kernel
theorem at26176p2 : part 26176 2 = true := by decide +kernel
theorem at26176p3 : part 26176 3 = true := by decide +kernel
theorem tested26176 : Done 26176 26177 := one (join at26176p0 at26176p1 at26176p2 at26176p3)
theorem at26177 : job kept 26177 = true := by decide +kernel
theorem tested26177 : Done 26177 26178 := one at26177
theorem at26178 : job kept 26178 = true := by decide +kernel
theorem tested26178 : Done 26178 26179 := one at26178

theorem page26005 : Done 26005 26179 :=
  (pair (pair (pair (pair (pair (pair (pair tested26005 tested26006) (pair tested26007 tested26008)) (pair (pair tested26009 tested26010) (pair tested26011 (pair tested26012 tested26014)))) (pair (pair (pair tested26015 tested26016) (pair tested26017 (pair tested26018 tested26020))) (pair (pair tested26021 tested26023) (pair tested26024 (pair tested26025 tested26026))))) (pair (pair (pair (pair tested26027 tested26028) (pair tested26029 (pair tested26030 tested26032))) (pair (pair tested26033 tested26034) (pair tested26035 (pair tested26036 tested26038)))) (pair (pair (pair tested26039 tested26040) (pair tested26041 (pair tested26042 tested26044))) (pair (pair tested26045 tested26046) (pair tested26047 (pair tested26048 tested26049)))))) (pair (pair (pair (pair (pair tested26050 tested26051) (pair tested26052 (pair tested26053 tested26054))) (pair (pair tested26055 tested26056) (pair tested26057 (pair tested26058 tested26059)))) (pair (pair (pair tested26060 tested26061) (pair tested26062 (pair tested26063 tested26064))) (pair (pair tested26065 tested26066) (pair tested26068 (pair tested26069 tested26070))))) (pair (pair (pair (pair tested26071 tested26072) (pair tested26073 (pair tested26074 tested26075))) (pair (pair tested26076 tested26077) (pair tested26078 (pair tested26080 tested26081)))) (pair (pair (pair tested26082 tested26083) (pair tested26084 (pair tested26085 tested26086))) (pair (pair tested26087 tested26088) (pair tested26089 (pair tested26090 tested26091))))))) (pair (pair (pair (pair (pair (pair tested26092 tested26093) (pair tested26094 (pair tested26095 tested26096))) (pair (pair tested26097 tested26098) (pair tested26099 (pair tested26100 tested26101)))) (pair (pair (pair tested26102 tested26104) (pair tested26105 (pair tested26106 tested26107))) (pair (pair tested26109 tested26110) (pair tested26111 (pair tested26112 tested26113))))) (pair (pair (pair (pair tested26114 tested26116) (pair tested26117 (pair tested26118 tested26119))) (pair (pair tested26120 tested26121) (pair tested26122 (pair tested26123 tested26124)))) (pair (pair (pair tested26125 tested26126) (pair tested26128 (pair tested26129 tested26130))) (pair (pair tested26131 tested26132) (pair tested26133 (pair tested26134 tested26135)))))) (pair (pair (pair (pair (pair tested26136 tested26137) (pair tested26138 (pair tested26139 tested26140))) (pair (pair tested26141 tested26143) (pair tested26144 (pair tested26145 tested26146)))) (pair (pair (pair tested26147 tested26148) (pair tested26149 (pair tested26150 tested26151))) (pair (pair tested26152 tested26153) (pair tested26154 (pair tested26155 tested26156))))) (pair (pair (pair (pair tested26158 tested26159) (pair tested26160 (pair tested26161 tested26162))) (pair (pair tested26164 tested26165) (pair tested26166 (pair tested26167 tested26168)))) (pair (pair (pair tested26169 tested26170) (pair tested26171 (pair tested26172 tested26173))) (pair (pair tested26174 tested26175) (pair tested26176 (pair tested26177 tested26178))))))))

end A366724.Junco
#print axioms A366724.Junco.page26005
