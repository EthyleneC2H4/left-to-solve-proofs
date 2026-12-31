import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at60026 : batch kept 60026 2 = true := by decide +kernel
theorem tested60026 : Done 60026 60028 := lane at60026
theorem at60028 : job kept 60028 = true := by decide +kernel
theorem tested60028 : Done 60028 60029 := one at60028
theorem at60029 : batch kept 60029 2 = true := by decide +kernel
theorem tested60029 : Done 60029 60031 := lane at60029
theorem at60031 : job kept 60031 = true := by decide +kernel
theorem tested60031 : Done 60031 60032 := one at60031
theorem at60032 : job kept 60032 = true := by decide +kernel
theorem tested60032 : Done 60032 60033 := one at60032
theorem at60033 : job kept 60033 = true := by decide +kernel
theorem tested60033 : Done 60033 60034 := one at60033
theorem at60034p0 : part 60034 0 = true := by decide +kernel
theorem at60034p1 : part 60034 1 = true := by decide +kernel
theorem at60034p2 : part 60034 2 = true := by decide +kernel
theorem at60034p3 : part 60034 3 = true := by decide +kernel
theorem tested60034 : Done 60034 60035 := one (join at60034p0 at60034p1 at60034p2 at60034p3)
theorem at60035 : job kept 60035 = true := by decide +kernel
theorem tested60035 : Done 60035 60036 := one at60035
theorem at60036 : job kept 60036 = true := by decide +kernel
theorem tested60036 : Done 60036 60037 := one at60036
theorem at60037 : batch kept 60037 2 = true := by decide +kernel
theorem tested60037 : Done 60037 60039 := lane at60037
theorem at60039 : job kept 60039 = true := by decide +kernel
theorem tested60039 : Done 60039 60040 := one at60039
theorem at60040p0 : part 60040 0 = true := by decide +kernel
theorem at60040p1 : part 60040 1 = true := by decide +kernel
theorem at60040p2 : part 60040 2 = true := by decide +kernel
theorem at60040p3 : part 60040 3 = true := by decide +kernel
theorem tested60040 : Done 60040 60041 := one (join at60040p0 at60040p1 at60040p2 at60040p3)
theorem at60041 : job kept 60041 = true := by decide +kernel
theorem tested60041 : Done 60041 60042 := one at60041
theorem at60042 : batch kept 60042 2 = true := by decide +kernel
theorem tested60042 : Done 60042 60044 := lane at60042
theorem at60044 : job kept 60044 = true := by decide +kernel
theorem tested60044 : Done 60044 60045 := one at60044
theorem at60045 : job kept 60045 = true := by decide +kernel
theorem tested60045 : Done 60045 60046 := one at60045
theorem at60046 : job kept 60046 = true := by decide +kernel
theorem tested60046 : Done 60046 60047 := one at60046
theorem at60047 : job kept 60047 = true := by decide +kernel
theorem tested60047 : Done 60047 60048 := one at60047
theorem at60048 : job kept 60048 = true := by decide +kernel
theorem tested60048 : Done 60048 60049 := one at60048
theorem at60049p0 : part 60049 0 = true := by decide +kernel
theorem at60049p1 : part 60049 1 = true := by decide +kernel
theorem at60049p2 : part 60049 2 = true := by decide +kernel
theorem at60049p3 : part 60049 3 = true := by decide +kernel
theorem tested60049 : Done 60049 60050 := one (join at60049p0 at60049p1 at60049p2 at60049p3)
theorem at60050 : batch kept 60050 2 = true := by decide +kernel
theorem tested60050 : Done 60050 60052 := lane at60050
theorem at60052p0 : part 60052 0 = true := by decide +kernel
theorem at60052p1 : part 60052 1 = true := by decide +kernel
theorem at60052p2 : part 60052 2 = true := by decide +kernel
theorem at60052p3 : part 60052 3 = true := by decide +kernel
theorem tested60052 : Done 60052 60053 := one (join at60052p0 at60052p1 at60052p2 at60052p3)
theorem at60053 : job kept 60053 = true := by decide +kernel
theorem tested60053 : Done 60053 60054 := one at60053
theorem at60054 : job kept 60054 = true := by decide +kernel
theorem tested60054 : Done 60054 60055 := one at60054
theorem at60055 : job kept 60055 = true := by decide +kernel
theorem tested60055 : Done 60055 60056 := one at60055
theorem at60056 : job kept 60056 = true := by decide +kernel
theorem tested60056 : Done 60056 60057 := one at60056
theorem at60057 : job kept 60057 = true := by decide +kernel
theorem tested60057 : Done 60057 60058 := one at60057
theorem at60058 : job kept 60058 = true := by decide +kernel
theorem tested60058 : Done 60058 60059 := one at60058
theorem at60059 : job kept 60059 = true := by decide +kernel
theorem tested60059 : Done 60059 60060 := one at60059
theorem at60060 : job kept 60060 = true := by decide +kernel
theorem tested60060 : Done 60060 60061 := one at60060
theorem at60061 : job kept 60061 = true := by decide +kernel
theorem tested60061 : Done 60061 60062 := one at60061
theorem at60062 : batch kept 60062 2 = true := by decide +kernel
theorem tested60062 : Done 60062 60064 := lane at60062
theorem at60064p0 : part 60064 0 = true := by decide +kernel
theorem at60064p1 : part 60064 1 = true := by decide +kernel
theorem at60064p2 : part 60064 2 = true := by decide +kernel
theorem at60064p3 : part 60064 3 = true := by decide +kernel
theorem tested60064 : Done 60064 60065 := one (join at60064p0 at60064p1 at60064p2 at60064p3)
theorem at60065 : job kept 60065 = true := by decide +kernel
theorem tested60065 : Done 60065 60066 := one at60065
theorem at60066 : job kept 60066 = true := by decide +kernel
theorem tested60066 : Done 60066 60067 := one at60066
theorem at60067 : batch kept 60067 2 = true := by decide +kernel
theorem tested60067 : Done 60067 60069 := lane at60067
theorem at60069 : job kept 60069 = true := by decide +kernel
theorem tested60069 : Done 60069 60070 := one at60069
theorem at60070 : job kept 60070 = true := by decide +kernel
theorem tested60070 : Done 60070 60071 := one at60070
theorem at60071 : batch kept 60071 2 = true := by decide +kernel
theorem tested60071 : Done 60071 60073 := lane at60071
theorem at60073p0 : part 60073 0 = true := by decide +kernel
theorem at60073p1 : part 60073 1 = true := by decide +kernel
theorem at60073p2 : part 60073 2 = true := by decide +kernel
theorem at60073p3 : part 60073 3 = true := by decide +kernel
theorem tested60073 : Done 60073 60074 := one (join at60073p0 at60073p1 at60073p2 at60073p3)
theorem at60074 : batch kept 60074 2 = true := by decide +kernel
theorem tested60074 : Done 60074 60076 := lane at60074
theorem at60076p0 : part 60076 0 = true := by decide +kernel
theorem at60076p1 : part 60076 1 = true := by decide +kernel
theorem at60076p2 : part 60076 2 = true := by decide +kernel
theorem at60076p3 : part 60076 3 = true := by decide +kernel
theorem tested60076 : Done 60076 60077 := one (join at60076p0 at60076p1 at60076p2 at60076p3)
theorem at60077 : batch kept 60077 2 = true := by decide +kernel
theorem tested60077 : Done 60077 60079 := lane at60077
theorem at60079 : job kept 60079 = true := by decide +kernel
theorem tested60079 : Done 60079 60080 := one at60079
theorem at60080 : job kept 60080 = true := by decide +kernel
theorem tested60080 : Done 60080 60081 := one at60080
theorem at60081p0 : part 60081 0 = true := by decide +kernel
theorem at60081p1 : part 60081 1 = true := by decide +kernel
theorem at60081p2 : part 60081 2 = true := by decide +kernel
theorem at60081p3 : part 60081 3 = true := by decide +kernel
theorem tested60081 : Done 60081 60082 := one (join at60081p0 at60081p1 at60081p2 at60081p3)
theorem at60082 : job kept 60082 = true := by decide +kernel
theorem tested60082 : Done 60082 60083 := one at60082
theorem at60083 : job kept 60083 = true := by decide +kernel
theorem tested60083 : Done 60083 60084 := one at60083
theorem at60084 : job kept 60084 = true := by decide +kernel
theorem tested60084 : Done 60084 60085 := one at60084
theorem at60085 : batch kept 60085 2 = true := by decide +kernel
theorem tested60085 : Done 60085 60087 := lane at60085
theorem at60087 : job kept 60087 = true := by decide +kernel
theorem tested60087 : Done 60087 60088 := one at60087
theorem at60088 : job kept 60088 = true := by decide +kernel
theorem tested60088 : Done 60088 60089 := one at60088
theorem at60089 : job kept 60089 = true := by decide +kernel
theorem tested60089 : Done 60089 60090 := one at60089
theorem at60090 : job kept 60090 = true := by decide +kernel
theorem tested60090 : Done 60090 60091 := one at60090
theorem at60091 : batch kept 60091 2 = true := by decide +kernel
theorem tested60091 : Done 60091 60093 := lane at60091
theorem at60093 : job kept 60093 = true := by decide +kernel
theorem tested60093 : Done 60093 60094 := one at60093
theorem at60094p0 : part 60094 0 = true := by decide +kernel
theorem at60094p1 : part 60094 1 = true := by decide +kernel
theorem at60094p2 : part 60094 2 = true := by decide +kernel
theorem at60094p3 : part 60094 3 = true := by decide +kernel
theorem tested60094 : Done 60094 60095 := one (join at60094p0 at60094p1 at60094p2 at60094p3)
theorem at60095 : job kept 60095 = true := by decide +kernel
theorem tested60095 : Done 60095 60096 := one at60095
theorem at60096 : job kept 60096 = true := by decide +kernel
theorem tested60096 : Done 60096 60097 := one at60096
theorem at60097p0 : part 60097 0 = true := by decide +kernel
theorem at60097p1 : part 60097 1 = true := by decide +kernel
theorem at60097p2 : part 60097 2 = true := by decide +kernel
theorem at60097p3 : part 60097 3 = true := by decide +kernel
theorem tested60097 : Done 60097 60098 := one (join at60097p0 at60097p1 at60097p2 at60097p3)
theorem at60098 : batch kept 60098 2 = true := by decide +kernel
theorem tested60098 : Done 60098 60100 := lane at60098
theorem at60100p0 : part 60100 0 = true := by decide +kernel
theorem at60100p1 : part 60100 1 = true := by decide +kernel
theorem at60100p2 : part 60100 2 = true := by decide +kernel
theorem at60100p3 : part 60100 3 = true := by decide +kernel
theorem tested60100 : Done 60100 60101 := one (join at60100p0 at60100p1 at60100p2 at60100p3)
theorem at60101 : batch kept 60101 2 = true := by decide +kernel
theorem tested60101 : Done 60101 60103 := lane at60101
theorem at60103 : job kept 60103 = true := by decide +kernel
theorem tested60103 : Done 60103 60104 := one at60103
theorem at60104 : job kept 60104 = true := by decide +kernel
theorem tested60104 : Done 60104 60105 := one at60104
theorem at60105 : job kept 60105 = true := by decide +kernel
theorem tested60105 : Done 60105 60106 := one at60105
theorem at60106 : job kept 60106 = true := by decide +kernel
theorem tested60106 : Done 60106 60107 := one at60106
theorem at60107 : job kept 60107 = true := by decide +kernel
theorem tested60107 : Done 60107 60108 := one at60107
theorem at60108 : job kept 60108 = true := by decide +kernel
theorem tested60108 : Done 60108 60109 := one at60108
theorem at60109 : job kept 60109 = true := by decide +kernel
theorem tested60109 : Done 60109 60110 := one at60109
theorem at60110 : batch kept 60110 2 = true := by decide +kernel
theorem tested60110 : Done 60110 60112 := lane at60110
theorem at60112 : job kept 60112 = true := by decide +kernel
theorem tested60112 : Done 60112 60113 := one at60112
theorem at60113 : job kept 60113 = true := by decide +kernel
theorem tested60113 : Done 60113 60114 := one at60113
theorem at60114 : job kept 60114 = true := by decide +kernel
theorem tested60114 : Done 60114 60115 := one at60114
theorem at60115 : job kept 60115 = true := by decide +kernel
theorem tested60115 : Done 60115 60116 := one at60115
theorem at60116 : batch kept 60116 2 = true := by decide +kernel
theorem tested60116 : Done 60116 60118 := lane at60116
theorem at60118 : job kept 60118 = true := by decide +kernel
theorem tested60118 : Done 60118 60119 := one at60118
theorem at60119 : job kept 60119 = true := by decide +kernel
theorem tested60119 : Done 60119 60120 := one at60119
theorem at60120 : job kept 60120 = true := by decide +kernel
theorem tested60120 : Done 60120 60121 := one at60120
theorem at60121p0 : part 60121 0 = true := by decide +kernel
theorem at60121p1 : part 60121 1 = true := by decide +kernel
theorem at60121p2 : part 60121 2 = true := by decide +kernel
theorem at60121p3 : part 60121 3 = true := by decide +kernel
theorem tested60121 : Done 60121 60122 := one (join at60121p0 at60121p1 at60121p2 at60121p3)
theorem at60122 : batch kept 60122 2 = true := by decide +kernel
theorem tested60122 : Done 60122 60124 := lane at60122
theorem at60124p0 : part 60124 0 = true := by decide +kernel
theorem at60124p1 : part 60124 1 = true := by decide +kernel
theorem at60124p2 : part 60124 2 = true := by decide +kernel
theorem at60124p3 : part 60124 3 = true := by decide +kernel
theorem tested60124 : Done 60124 60125 := one (join at60124p0 at60124p1 at60124p2 at60124p3)
theorem at60125 : job kept 60125 = true := by decide +kernel
theorem tested60125 : Done 60125 60126 := one at60125
theorem at60126 : job kept 60126 = true := by decide +kernel
theorem tested60126 : Done 60126 60127 := one at60126
theorem at60127 : batch kept 60127 2 = true := by decide +kernel
theorem tested60127 : Done 60127 60129 := lane at60127
theorem at60129p0 : part 60129 0 = true := by decide +kernel
theorem at60129p1 : part 60129 1 = true := by decide +kernel
theorem at60129p2 : part 60129 2 = true := by decide +kernel
theorem at60129p3 : part 60129 3 = true := by decide +kernel
theorem tested60129 : Done 60129 60130 := one (join at60129p0 at60129p1 at60129p2 at60129p3)
theorem at60130 : job kept 60130 = true := by decide +kernel
theorem tested60130 : Done 60130 60131 := one at60130
theorem at60131 : job kept 60131 = true := by decide +kernel
theorem tested60131 : Done 60131 60132 := one at60131
theorem at60132 : job kept 60132 = true := by decide +kernel
theorem tested60132 : Done 60132 60133 := one at60132
theorem at60133 : batch kept 60133 2 = true := by decide +kernel
theorem tested60133 : Done 60133 60135 := lane at60133
theorem at60135 : job kept 60135 = true := by decide +kernel
theorem tested60135 : Done 60135 60136 := one at60135
theorem at60136p0 : part 60136 0 = true := by decide +kernel
theorem at60136p1 : part 60136 1 = true := by decide +kernel
theorem at60136p2 : part 60136 2 = true := by decide +kernel
theorem at60136p3 : part 60136 3 = true := by decide +kernel
theorem tested60136 : Done 60136 60137 := one (join at60136p0 at60136p1 at60136p2 at60136p3)
theorem at60137 : batch kept 60137 2 = true := by decide +kernel
theorem tested60137 : Done 60137 60139 := lane at60137
theorem at60139 : job kept 60139 = true := by decide +kernel
theorem tested60139 : Done 60139 60140 := one at60139
theorem at60140 : batch kept 60140 2 = true := by decide +kernel
theorem tested60140 : Done 60140 60142 := lane at60140
theorem at60142 : batch kept 60142 2 = true := by decide +kernel
theorem tested60142 : Done 60142 60144 := lane at60142
theorem at60144 : job kept 60144 = true := by decide +kernel
theorem tested60144 : Done 60144 60145 := one at60144
theorem at60145p0 : part 60145 0 = true := by decide +kernel
theorem at60145p1 : part 60145 1 = true := by decide +kernel
theorem at60145p2 : part 60145 2 = true := by decide +kernel
theorem at60145p3 : part 60145 3 = true := by decide +kernel
theorem tested60145 : Done 60145 60146 := one (join at60145p0 at60145p1 at60145p2 at60145p3)
theorem at60146 : batch kept 60146 2 = true := by decide +kernel
theorem tested60146 : Done 60146 60148 := lane at60146
theorem at60148 : job kept 60148 = true := by decide +kernel
theorem tested60148 : Done 60148 60149 := one at60148
theorem at60149 : job kept 60149 = true := by decide +kernel
theorem tested60149 : Done 60149 60150 := one at60149
theorem at60150 : job kept 60150 = true := by decide +kernel
theorem tested60150 : Done 60150 60151 := one at60150
theorem at60151 : job kept 60151 = true := by decide +kernel
theorem tested60151 : Done 60151 60152 := one at60151
theorem at60152 : job kept 60152 = true := by decide +kernel
theorem tested60152 : Done 60152 60153 := one at60152
theorem at60153 : job kept 60153 = true := by decide +kernel
theorem tested60153 : Done 60153 60154 := one at60153
theorem at60154 : job kept 60154 = true := by decide +kernel
theorem tested60154 : Done 60154 60155 := one at60154
theorem at60155 : job kept 60155 = true := by decide +kernel
theorem tested60155 : Done 60155 60156 := one at60155
theorem at60156 : job kept 60156 = true := by decide +kernel
theorem tested60156 : Done 60156 60157 := one at60156
theorem at60157 : batch kept 60157 2 = true := by decide +kernel
theorem tested60157 : Done 60157 60159 := lane at60157
theorem at60159 : job kept 60159 = true := by decide +kernel
theorem tested60159 : Done 60159 60160 := one at60159
theorem at60160p0 : part 60160 0 = true := by decide +kernel
theorem at60160p1 : part 60160 1 = true := by decide +kernel
theorem at60160p2 : part 60160 2 = true := by decide +kernel
theorem at60160p3 : part 60160 3 = true := by decide +kernel
theorem tested60160 : Done 60160 60161 := one (join at60160p0 at60160p1 at60160p2 at60160p3)
theorem at60161 : job kept 60161 = true := by decide +kernel
theorem tested60161 : Done 60161 60162 := one at60161
theorem at60162 : batch kept 60162 2 = true := by decide +kernel
theorem tested60162 : Done 60162 60164 := lane at60162
theorem at60164 : job kept 60164 = true := by decide +kernel
theorem tested60164 : Done 60164 60165 := one at60164
theorem at60165 : job kept 60165 = true := by decide +kernel
theorem tested60165 : Done 60165 60166 := one at60165
theorem at60166p0 : part 60166 0 = true := by decide +kernel
theorem at60166p1 : part 60166 1 = true := by decide +kernel
theorem at60166p2 : part 60166 2 = true := by decide +kernel
theorem at60166p3 : part 60166 3 = true := by decide +kernel
theorem tested60166 : Done 60166 60167 := one (join at60166p0 at60166p1 at60166p2 at60166p3)
theorem at60167 : batch kept 60167 2 = true := by decide +kernel
theorem tested60167 : Done 60167 60169 := lane at60167
theorem at60169p0 : part 60169 0 = true := by decide +kernel
theorem at60169p1 : part 60169 1 = true := by decide +kernel
theorem at60169p2 : part 60169 2 = true := by decide +kernel
theorem at60169p3 : part 60169 3 = true := by decide +kernel
theorem tested60169 : Done 60169 60170 := one (join at60169p0 at60169p1 at60169p2 at60169p3)
theorem at60170 : job kept 60170 = true := by decide +kernel
theorem tested60170 : Done 60170 60171 := one at60170
theorem at60171 : job kept 60171 = true := by decide +kernel
theorem tested60171 : Done 60171 60172 := one at60171
theorem at60172 : job kept 60172 = true := by decide +kernel
theorem tested60172 : Done 60172 60173 := one at60172
theorem at60173 : job kept 60173 = true := by decide +kernel
theorem tested60173 : Done 60173 60174 := one at60173
theorem at60174 : job kept 60174 = true := by decide +kernel
theorem tested60174 : Done 60174 60175 := one at60174
theorem at60175 : batch kept 60175 2 = true := by decide +kernel
theorem tested60175 : Done 60175 60177 := lane at60175
theorem at60177 : job kept 60177 = true := by decide +kernel
theorem tested60177 : Done 60177 60178 := one at60177
theorem at60178 : job kept 60178 = true := by decide +kernel
theorem tested60178 : Done 60178 60179 := one at60178
theorem at60179 : job kept 60179 = true := by decide +kernel
theorem tested60179 : Done 60179 60180 := one at60179
theorem at60180p0 : part 60180 0 = true := by decide +kernel
theorem at60180p1 : part 60180 1 = true := by decide +kernel
theorem at60180p2 : part 60180 2 = true := by decide +kernel
theorem at60180p3 : part 60180 3 = true := by decide +kernel
theorem tested60180 : Done 60180 60181 := one (join at60180p0 at60180p1 at60180p2 at60180p3)
theorem at60181 : job kept 60181 = true := by decide +kernel
theorem tested60181 : Done 60181 60182 := one at60181
theorem at60182 : batch kept 60182 2 = true := by decide +kernel
theorem tested60182 : Done 60182 60184 := lane at60182
theorem at60184p0 : part 60184 0 = true := by decide +kernel
theorem at60184p1 : part 60184 1 = true := by decide +kernel
theorem at60184p2 : part 60184 2 = true := by decide +kernel
theorem at60184p3 : part 60184 3 = true := by decide +kernel
theorem tested60184 : Done 60184 60185 := one (join at60184p0 at60184p1 at60184p2 at60184p3)
theorem at60185 : job kept 60185 = true := by decide +kernel
theorem tested60185 : Done 60185 60186 := one at60185
theorem at60186 : job kept 60186 = true := by decide +kernel
theorem tested60186 : Done 60186 60187 := one at60186
theorem at60187 : batch kept 60187 2 = true := by decide +kernel
theorem tested60187 : Done 60187 60189 := lane at60187
theorem at60189 : job kept 60189 = true := by decide +kernel
theorem tested60189 : Done 60189 60190 := one at60189
theorem at60190 : job kept 60190 = true := by decide +kernel
theorem tested60190 : Done 60190 60191 := one at60190
theorem at60191 : job kept 60191 = true := by decide +kernel
theorem tested60191 : Done 60191 60192 := one at60191
theorem at60192 : job kept 60192 = true := by decide +kernel
theorem tested60192 : Done 60192 60193 := one at60192
theorem at60193 : job kept 60193 = true := by decide +kernel
theorem tested60193 : Done 60193 60194 := one at60193
theorem at60194 : batch kept 60194 2 = true := by decide +kernel
theorem tested60194 : Done 60194 60196 := lane at60194
theorem at60196p0 : part 60196 0 = true := by decide +kernel
theorem at60196p1 : part 60196 1 = true := by decide +kernel
theorem at60196p2 : part 60196 2 = true := by decide +kernel
theorem at60196p3 : part 60196 3 = true := by decide +kernel
theorem tested60196 : Done 60196 60197 := one (join at60196p0 at60196p1 at60196p2 at60196p3)
theorem at60197 : batch kept 60197 2 = true := by decide +kernel
theorem tested60197 : Done 60197 60199 := lane at60197
theorem at60199 : job kept 60199 = true := by decide +kernel
theorem tested60199 : Done 60199 60200 := one at60199
theorem at60200 : job kept 60200 = true := by decide +kernel
theorem tested60200 : Done 60200 60201 := one at60200
theorem at60201p0 : part 60201 0 = true := by decide +kernel
theorem at60201p1 : part 60201 1 = true := by decide +kernel
theorem at60201p2 : part 60201 2 = true := by decide +kernel
theorem at60201p3 : part 60201 3 = true := by decide +kernel
theorem tested60201 : Done 60201 60202 := one (join at60201p0 at60201p1 at60201p2 at60201p3)
theorem at60202 : job kept 60202 = true := by decide +kernel
theorem tested60202 : Done 60202 60203 := one at60202
theorem at60203 : job kept 60203 = true := by decide +kernel
theorem tested60203 : Done 60203 60204 := one at60203
theorem at60204 : job kept 60204 = true := by decide +kernel
theorem tested60204 : Done 60204 60205 := one at60204
theorem at60205 : job kept 60205 = true := by decide +kernel
theorem tested60205 : Done 60205 60206 := one at60205
theorem at60206 : batch kept 60206 2 = true := by decide +kernel
theorem tested60206 : Done 60206 60208 := lane at60206
theorem at60208 : job kept 60208 = true := by decide +kernel
theorem tested60208 : Done 60208 60209 := one at60208
theorem at60209 : job kept 60209 = true := by decide +kernel
theorem tested60209 : Done 60209 60210 := one at60209
theorem at60210 : job kept 60210 = true := by decide +kernel
theorem tested60210 : Done 60210 60211 := one at60210
theorem at60211 : job kept 60211 = true := by decide +kernel
theorem tested60211 : Done 60211 60212 := one at60211
theorem at60212 : batch kept 60212 2 = true := by decide +kernel
theorem tested60212 : Done 60212 60214 := lane at60212
theorem at60214 : job kept 60214 = true := by decide +kernel
theorem tested60214 : Done 60214 60215 := one at60214
theorem at60215 : job kept 60215 = true := by decide +kernel
theorem tested60215 : Done 60215 60216 := one at60215
theorem at60216p0 : part 60216 0 = true := by decide +kernel
theorem at60216p1 : part 60216 1 = true := by decide +kernel
theorem at60216p2 : part 60216 2 = true := by decide +kernel
theorem at60216p3 : part 60216 3 = true := by decide +kernel
theorem tested60216 : Done 60216 60217 := one (join at60216p0 at60216p1 at60216p2 at60216p3)
theorem at60217 : job kept 60217 = true := by decide +kernel
theorem tested60217 : Done 60217 60218 := one at60217
theorem at60218 : batch kept 60218 2 = true := by decide +kernel
theorem tested60218 : Done 60218 60220 := lane at60218
theorem at60220p0 : part 60220 0 = true := by decide +kernel
theorem at60220p1 : part 60220 1 = true := by decide +kernel
theorem at60220p2 : part 60220 2 = true := by decide +kernel
theorem at60220p3 : part 60220 3 = true := by decide +kernel
theorem tested60220 : Done 60220 60221 := one (join at60220p0 at60220p1 at60220p2 at60220p3)
theorem at60221 : batch kept 60221 2 = true := by decide +kernel
theorem tested60221 : Done 60221 60223 := lane at60221
theorem at60223 : job kept 60223 = true := by decide +kernel
theorem tested60223 : Done 60223 60224 := one at60223
theorem at60224 : job kept 60224 = true := by decide +kernel
theorem tested60224 : Done 60224 60225 := one at60224
theorem at60225 : job kept 60225 = true := by decide +kernel
theorem tested60225 : Done 60225 60226 := one at60225
theorem at60226 : job kept 60226 = true := by decide +kernel
theorem tested60226 : Done 60226 60227 := one at60226
theorem at60227 : batch kept 60227 2 = true := by decide +kernel
theorem tested60227 : Done 60227 60229 := lane at60227
theorem at60229 : job kept 60229 = true := by decide +kernel
theorem tested60229 : Done 60229 60230 := one at60229
theorem at60230 : batch kept 60230 2 = true := by decide +kernel
theorem tested60230 : Done 60230 60232 := lane at60230
theorem at60232 : job kept 60232 = true := by decide +kernel
theorem tested60232 : Done 60232 60233 := one at60232
theorem at60233 : job kept 60233 = true := by decide +kernel
theorem tested60233 : Done 60233 60234 := one at60233
theorem at60234 : job kept 60234 = true := by decide +kernel
theorem tested60234 : Done 60234 60235 := one at60234
theorem at60235 : job kept 60235 = true := by decide +kernel
theorem tested60235 : Done 60235 60236 := one at60235
theorem at60236 : batch kept 60236 2 = true := by decide +kernel
theorem tested60236 : Done 60236 60238 := lane at60236
theorem at60238 : batch kept 60238 2 = true := by decide +kernel
theorem tested60238 : Done 60238 60240 := lane at60238
theorem at60240 : job kept 60240 = true := by decide +kernel
theorem tested60240 : Done 60240 60241 := one at60240
theorem at60241p0 : part 60241 0 = true := by decide +kernel
theorem at60241p1 : part 60241 1 = true := by decide +kernel
theorem at60241p2 : part 60241 2 = true := by decide +kernel
theorem at60241p3 : part 60241 3 = true := by decide +kernel
theorem tested60241 : Done 60241 60242 := one (join at60241p0 at60241p1 at60241p2 at60241p3)
theorem at60242 : batch kept 60242 2 = true := by decide +kernel
theorem tested60242 : Done 60242 60244 := lane at60242
theorem at60244p0 : part 60244 0 = true := by decide +kernel
theorem at60244p1 : part 60244 1 = true := by decide +kernel
theorem at60244p2 : part 60244 2 = true := by decide +kernel
theorem at60244p3 : part 60244 3 = true := by decide +kernel
theorem tested60244 : Done 60244 60245 := one (join at60244p0 at60244p1 at60244p2 at60244p3)
theorem at60245 : batch kept 60245 2 = true := by decide +kernel
theorem tested60245 : Done 60245 60247 := lane at60245
theorem at60247 : batch kept 60247 2 = true := by decide +kernel
theorem tested60247 : Done 60247 60249 := lane at60247
theorem at60249 : job kept 60249 = true := by decide +kernel
theorem tested60249 : Done 60249 60250 := one at60249
theorem at60250 : job kept 60250 = true := by decide +kernel
theorem tested60250 : Done 60250 60251 := one at60250
theorem at60251 : job kept 60251 = true := by decide +kernel
theorem tested60251 : Done 60251 60252 := one at60251
theorem at60252 : job kept 60252 = true := by decide +kernel
theorem tested60252 : Done 60252 60253 := one at60252
theorem at60253 : batch kept 60253 2 = true := by decide +kernel
theorem tested60253 : Done 60253 60255 := lane at60253
theorem at60255 : job kept 60255 = true := by decide +kernel
theorem tested60255 : Done 60255 60256 := one at60255
theorem at60256p0 : part 60256 0 = true := by decide +kernel
theorem at60256p1 : part 60256 1 = true := by decide +kernel
theorem at60256p2 : part 60256 2 = true := by decide +kernel
theorem at60256p3 : part 60256 3 = true := by decide +kernel
theorem tested60256 : Done 60256 60257 := one (join at60256p0 at60256p1 at60256p2 at60256p3)
theorem at60257 : job kept 60257 = true := by decide +kernel
theorem tested60257 : Done 60257 60258 := one at60257
theorem at60258 : job kept 60258 = true := by decide +kernel
theorem tested60258 : Done 60258 60259 := one at60258
theorem at60259 : job kept 60259 = true := by decide +kernel
theorem tested60259 : Done 60259 60260 := one at60259
theorem at60260 : batch kept 60260 2 = true := by decide +kernel
theorem tested60260 : Done 60260 60262 := lane at60260
theorem at60262 : job kept 60262 = true := by decide +kernel
theorem tested60262 : Done 60262 60263 := one at60262
theorem at60263 : job kept 60263 = true := by decide +kernel
theorem tested60263 : Done 60263 60264 := one at60263
theorem at60264 : job kept 60264 = true := by decide +kernel
theorem tested60264 : Done 60264 60265 := one at60264
theorem at60265p0 : part 60265 0 = true := by decide +kernel
theorem at60265p1 : part 60265 1 = true := by decide +kernel
theorem at60265p2 : part 60265 2 = true := by decide +kernel
theorem at60265p3 : part 60265 3 = true := by decide +kernel
theorem tested60265 : Done 60265 60266 := one (join at60265p0 at60265p1 at60265p2 at60265p3)
theorem at60266 : batch kept 60266 2 = true := by decide +kernel
theorem tested60266 : Done 60266 60268 := lane at60266
theorem at60268 : job kept 60268 = true := by decide +kernel
theorem tested60268 : Done 60268 60269 := one at60268
theorem at60269 : job kept 60269 = true := by decide +kernel
theorem tested60269 : Done 60269 60270 := one at60269
theorem at60270 : job kept 60270 = true := by decide +kernel
theorem tested60270 : Done 60270 60271 := one at60270
theorem at60271 : job kept 60271 = true := by decide +kernel
theorem tested60271 : Done 60271 60272 := one at60271
theorem at60272 : job kept 60272 = true := by decide +kernel
theorem tested60272 : Done 60272 60273 := one at60272
theorem at60273 : job kept 60273 = true := by decide +kernel
theorem tested60273 : Done 60273 60274 := one at60273
theorem at60274 : job kept 60274 = true := by decide +kernel
theorem tested60274 : Done 60274 60275 := one at60274
theorem at60275 : job kept 60275 = true := by decide +kernel
theorem tested60275 : Done 60275 60276 := one at60275
theorem at60276p0 : part 60276 0 = true := by decide +kernel
theorem at60276p1 : part 60276 1 = true := by decide +kernel
theorem at60276p2 : part 60276 2 = true := by decide +kernel
theorem at60276p3 : part 60276 3 = true := by decide +kernel
theorem tested60276 : Done 60276 60277 := one (join at60276p0 at60276p1 at60276p2 at60276p3)
theorem at60277 : batch kept 60277 2 = true := by decide +kernel
theorem tested60277 : Done 60277 60279 := lane at60277
theorem at60279 : job kept 60279 = true := by decide +kernel
theorem tested60279 : Done 60279 60280 := one at60279
theorem at60280 : job kept 60280 = true := by decide +kernel
theorem tested60280 : Done 60280 60281 := one at60280
theorem at60281 : batch kept 60281 2 = true := by decide +kernel
theorem tested60281 : Done 60281 60283 := lane at60281
theorem at60283 : job kept 60283 = true := by decide +kernel
theorem tested60283 : Done 60283 60284 := one at60283
theorem at60284 : batch kept 60284 2 = true := by decide +kernel
theorem tested60284 : Done 60284 60286 := lane at60284
theorem at60286p0 : part 60286 0 = true := by decide +kernel
theorem at60286p1 : part 60286 1 = true := by decide +kernel
theorem at60286p2 : part 60286 2 = true := by decide +kernel
theorem at60286p3 : part 60286 3 = true := by decide +kernel
theorem tested60286 : Done 60286 60287 := one (join at60286p0 at60286p1 at60286p2 at60286p3)

theorem page60026 : Done 60026 60287 :=
  (pair (pair (pair (pair (pair (pair (pair tested60026 (pair tested60028 tested60029)) (pair tested60031 (pair tested60032 tested60033))) (pair (pair tested60034 (pair tested60035 tested60036)) (pair (pair tested60037 tested60039) (pair tested60040 tested60041)))) (pair (pair (pair tested60042 (pair tested60044 tested60045)) (pair tested60046 (pair tested60047 tested60048))) (pair (pair tested60049 (pair tested60050 tested60052)) (pair (pair tested60053 tested60054) (pair tested60055 tested60056))))) (pair (pair (pair (pair tested60057 (pair tested60058 tested60059)) (pair tested60060 (pair tested60061 tested60062))) (pair (pair tested60064 (pair tested60065 tested60066)) (pair (pair tested60067 tested60069) (pair tested60070 tested60071)))) (pair (pair (pair tested60073 (pair tested60074 tested60076)) (pair (pair tested60077 tested60079) (pair tested60080 tested60081))) (pair (pair tested60082 (pair tested60083 tested60084)) (pair (pair tested60085 tested60087) (pair tested60088 tested60089)))))) (pair (pair (pair (pair (pair tested60090 (pair tested60091 tested60093)) (pair tested60094 (pair tested60095 tested60096))) (pair (pair tested60097 (pair tested60098 tested60100)) (pair (pair tested60101 tested60103) (pair tested60104 tested60105)))) (pair (pair (pair tested60106 (pair tested60107 tested60108)) (pair tested60109 (pair tested60110 tested60112))) (pair (pair tested60113 (pair tested60114 tested60115)) (pair (pair tested60116 tested60118) (pair tested60119 tested60120))))) (pair (pair (pair (pair tested60121 (pair tested60122 tested60124)) (pair tested60125 (pair tested60126 tested60127))) (pair (pair tested60129 (pair tested60130 tested60131)) (pair (pair tested60132 tested60133) (pair tested60135 tested60136)))) (pair (pair (pair tested60137 (pair tested60139 tested60140)) (pair (pair tested60142 tested60144) (pair tested60145 tested60146))) (pair (pair tested60148 (pair tested60149 tested60150)) (pair (pair tested60151 tested60152) (pair tested60153 tested60154))))))) (pair (pair (pair (pair (pair (pair tested60155 (pair tested60156 tested60157)) (pair tested60159 (pair tested60160 tested60161))) (pair (pair tested60162 (pair tested60164 tested60165)) (pair (pair tested60166 tested60167) (pair tested60169 tested60170)))) (pair (pair (pair tested60171 (pair tested60172 tested60173)) (pair tested60174 (pair tested60175 tested60177))) (pair (pair tested60178 (pair tested60179 tested60180)) (pair (pair tested60181 tested60182) (pair tested60184 tested60185))))) (pair (pair (pair (pair tested60186 (pair tested60187 tested60189)) (pair tested60190 (pair tested60191 tested60192))) (pair (pair tested60193 (pair tested60194 tested60196)) (pair (pair tested60197 tested60199) (pair tested60200 tested60201)))) (pair (pair (pair tested60202 (pair tested60203 tested60204)) (pair (pair tested60205 tested60206) (pair tested60208 tested60209))) (pair (pair tested60210 (pair tested60211 tested60212)) (pair (pair tested60214 tested60215) (pair tested60216 tested60217)))))) (pair (pair (pair (pair (pair tested60218 (pair tested60220 tested60221)) (pair tested60223 (pair tested60224 tested60225))) (pair (pair tested60226 (pair tested60227 tested60229)) (pair (pair tested60230 tested60232) (pair tested60233 tested60234)))) (pair (pair (pair tested60235 (pair tested60236 tested60238)) (pair (pair tested60240 tested60241) (pair tested60242 tested60244))) (pair (pair tested60245 (pair tested60247 tested60249)) (pair (pair tested60250 tested60251) (pair tested60252 tested60253))))) (pair (pair (pair (pair tested60255 (pair tested60256 tested60257)) (pair tested60258 (pair tested60259 tested60260))) (pair (pair tested60262 (pair tested60263 tested60264)) (pair (pair tested60265 tested60266) (pair tested60268 tested60269)))) (pair (pair (pair tested60270 (pair tested60271 tested60272)) (pair (pair tested60273 tested60274) (pair tested60275 tested60276))) (pair (pair tested60277 (pair tested60279 tested60280)) (pair (pair tested60281 tested60283) (pair tested60284 tested60286))))))))

end A366724.Junco
#print axioms A366724.Junco.page60026
