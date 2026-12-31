import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at32069 : job kept 32069 = true := by decide +kernel
theorem tested32069 : Done 32069 32070 := one at32069
theorem at32070 : job kept 32070 = true := by decide +kernel
theorem tested32070 : Done 32070 32071 := one at32070
theorem at32071 : job kept 32071 = true := by decide +kernel
theorem tested32071 : Done 32071 32072 := one at32071
theorem at32072 : job kept 32072 = true := by decide +kernel
theorem tested32072 : Done 32072 32073 := one at32072
theorem at32073p0 : part 32073 0 = true := by decide +kernel
theorem at32073p1 : part 32073 1 = true := by decide +kernel
theorem at32073p2 : part 32073 2 = true := by decide +kernel
theorem at32073p3 : part 32073 3 = true := by decide +kernel
theorem tested32073 : Done 32073 32074 := one (join at32073p0 at32073p1 at32073p2 at32073p3)
theorem at32074p0 : part 32074 0 = true := by decide +kernel
theorem at32074p1 : part 32074 1 = true := by decide +kernel
theorem at32074p2 : part 32074 2 = true := by decide +kernel
theorem at32074p3 : part 32074 3 = true := by decide +kernel
theorem tested32074 : Done 32074 32075 := one (join at32074p0 at32074p1 at32074p2 at32074p3)
theorem at32075 : job kept 32075 = true := by decide +kernel
theorem tested32075 : Done 32075 32076 := one at32075
theorem at32076p0 : part 32076 0 = true := by decide +kernel
theorem at32076p1 : part 32076 1 = true := by decide +kernel
theorem at32076p2 : part 32076 2 = true := by decide +kernel
theorem at32076p3 : part 32076 3 = true := by decide +kernel
theorem tested32076 : Done 32076 32077 := one (join at32076p0 at32076p1 at32076p2 at32076p3)
theorem at32077 : batch kept 32077 2 = true := by decide +kernel
theorem tested32077 : Done 32077 32079 := lane at32077
theorem at32079 : job kept 32079 = true := by decide +kernel
theorem tested32079 : Done 32079 32080 := one at32079
theorem at32080p0 : part 32080 0 = true := by decide +kernel
theorem at32080p1 : part 32080 1 = true := by decide +kernel
theorem at32080p2 : part 32080 2 = true := by decide +kernel
theorem at32080p3 : part 32080 3 = true := by decide +kernel
theorem tested32080 : Done 32080 32081 := one (join at32080p0 at32080p1 at32080p2 at32080p3)
theorem at32081 : job kept 32081 = true := by decide +kernel
theorem tested32081 : Done 32081 32082 := one at32081
theorem at32082 : job kept 32082 = true := by decide +kernel
theorem tested32082 : Done 32082 32083 := one at32082
theorem at32083 : job kept 32083 = true := by decide +kernel
theorem tested32083 : Done 32083 32084 := one at32083
theorem at32084 : job kept 32084 = true := by decide +kernel
theorem tested32084 : Done 32084 32085 := one at32084
theorem at32085 : job kept 32085 = true := by decide +kernel
theorem tested32085 : Done 32085 32086 := one at32085
theorem at32086p0 : part 32086 0 = true := by decide +kernel
theorem at32086p1 : part 32086 1 = true := by decide +kernel
theorem at32086p2 : part 32086 2 = true := by decide +kernel
theorem at32086p3 : part 32086 3 = true := by decide +kernel
theorem tested32086 : Done 32086 32087 := one (join at32086p0 at32086p1 at32086p2 at32086p3)
theorem at32087 : job kept 32087 = true := by decide +kernel
theorem tested32087 : Done 32087 32088 := one at32087
theorem at32088 : job kept 32088 = true := by decide +kernel
theorem tested32088 : Done 32088 32089 := one at32088
theorem at32089p0 : part 32089 0 = true := by decide +kernel
theorem at32089p1 : part 32089 1 = true := by decide +kernel
theorem at32089p2 : part 32089 2 = true := by decide +kernel
theorem at32089p3 : part 32089 3 = true := by decide +kernel
theorem tested32089 : Done 32089 32090 := one (join at32089p0 at32089p1 at32089p2 at32089p3)
theorem at32090 : job kept 32090 = true := by decide +kernel
theorem tested32090 : Done 32090 32091 := one at32090
theorem at32091 : job kept 32091 = true := by decide +kernel
theorem tested32091 : Done 32091 32092 := one at32091
theorem at32092 : job kept 32092 = true := by decide +kernel
theorem tested32092 : Done 32092 32093 := one at32092
theorem at32093 : job kept 32093 = true := by decide +kernel
theorem tested32093 : Done 32093 32094 := one at32093
theorem at32094 : job kept 32094 = true := by decide +kernel
theorem tested32094 : Done 32094 32095 := one at32094
theorem at32095 : job kept 32095 = true := by decide +kernel
theorem tested32095 : Done 32095 32096 := one at32095
theorem at32096 : job kept 32096 = true := by decide +kernel
theorem tested32096 : Done 32096 32097 := one at32096
theorem at32097 : job kept 32097 = true := by decide +kernel
theorem tested32097 : Done 32097 32098 := one at32097
theorem at32098 : job kept 32098 = true := by decide +kernel
theorem tested32098 : Done 32098 32099 := one at32098
theorem at32099 : job kept 32099 = true := by decide +kernel
theorem tested32099 : Done 32099 32100 := one at32099
theorem at32100 : job kept 32100 = true := by decide +kernel
theorem tested32100 : Done 32100 32101 := one at32100
theorem at32101 : job kept 32101 = true := by decide +kernel
theorem tested32101 : Done 32101 32102 := one at32101
theorem at32102 : batch kept 32102 2 = true := by decide +kernel
theorem tested32102 : Done 32102 32104 := lane at32102
theorem at32104p0 : part 32104 0 = true := by decide +kernel
theorem at32104p1 : part 32104 1 = true := by decide +kernel
theorem at32104p2 : part 32104 2 = true := by decide +kernel
theorem at32104p3 : part 32104 3 = true := by decide +kernel
theorem tested32104 : Done 32104 32105 := one (join at32104p0 at32104p1 at32104p2 at32104p3)
theorem at32105 : job kept 32105 = true := by decide +kernel
theorem tested32105 : Done 32105 32106 := one at32105
theorem at32106 : job kept 32106 = true := by decide +kernel
theorem tested32106 : Done 32106 32107 := one at32106
theorem at32107 : job kept 32107 = true := by decide +kernel
theorem tested32107 : Done 32107 32108 := one at32107
theorem at32108 : job kept 32108 = true := by decide +kernel
theorem tested32108 : Done 32108 32109 := one at32108
theorem at32109 : job kept 32109 = true := by decide +kernel
theorem tested32109 : Done 32109 32110 := one at32109
theorem at32110p0 : part 32110 0 = true := by decide +kernel
theorem at32110p1 : part 32110 1 = true := by decide +kernel
theorem at32110p2 : part 32110 2 = true := by decide +kernel
theorem at32110p3 : part 32110 3 = true := by decide +kernel
theorem tested32110 : Done 32110 32111 := one (join at32110p0 at32110p1 at32110p2 at32110p3)
theorem at32111 : job kept 32111 = true := by decide +kernel
theorem tested32111 : Done 32111 32112 := one at32111
theorem at32112 : job kept 32112 = true := by decide +kernel
theorem tested32112 : Done 32112 32113 := one at32112
theorem at32113p0 : part 32113 0 = true := by decide +kernel
theorem at32113p1 : part 32113 1 = true := by decide +kernel
theorem at32113p2 : part 32113 2 = true := by decide +kernel
theorem at32113p3 : part 32113 3 = true := by decide +kernel
theorem tested32113 : Done 32113 32114 := one (join at32113p0 at32113p1 at32113p2 at32113p3)
theorem at32114 : job kept 32114 = true := by decide +kernel
theorem tested32114 : Done 32114 32115 := one at32114
theorem at32115 : job kept 32115 = true := by decide +kernel
theorem tested32115 : Done 32115 32116 := one at32115
theorem at32116p0 : part 32116 0 = true := by decide +kernel
theorem at32116p1 : part 32116 1 = true := by decide +kernel
theorem at32116p2 : part 32116 2 = true := by decide +kernel
theorem at32116p3 : part 32116 3 = true := by decide +kernel
theorem tested32116 : Done 32116 32117 := one (join at32116p0 at32116p1 at32116p2 at32116p3)
theorem at32117 : job kept 32117 = true := by decide +kernel
theorem tested32117 : Done 32117 32118 := one at32117
theorem at32118 : job kept 32118 = true := by decide +kernel
theorem tested32118 : Done 32118 32119 := one at32118
theorem at32119 : job kept 32119 = true := by decide +kernel
theorem tested32119 : Done 32119 32120 := one at32119
theorem at32120 : job kept 32120 = true := by decide +kernel
theorem tested32120 : Done 32120 32121 := one at32120
theorem at32121p0 : part 32121 0 = true := by decide +kernel
theorem at32121p1 : part 32121 1 = true := by decide +kernel
theorem at32121p2 : part 32121 2 = true := by decide +kernel
theorem at32121p3 : part 32121 3 = true := by decide +kernel
theorem tested32121 : Done 32121 32122 := one (join at32121p0 at32121p1 at32121p2 at32121p3)
theorem at32122 : job kept 32122 = true := by decide +kernel
theorem tested32122 : Done 32122 32123 := one at32122
theorem at32123 : job kept 32123 = true := by decide +kernel
theorem tested32123 : Done 32123 32124 := one at32123
theorem at32124p0 : part 32124 0 = true := by decide +kernel
theorem at32124p1 : part 32124 1 = true := by decide +kernel
theorem at32124p2 : part 32124 2 = true := by decide +kernel
theorem at32124p3 : part 32124 3 = true := by decide +kernel
theorem tested32124 : Done 32124 32125 := one (join at32124p0 at32124p1 at32124p2 at32124p3)
theorem at32125 : job kept 32125 = true := by decide +kernel
theorem tested32125 : Done 32125 32126 := one at32125
theorem at32126 : batch kept 32126 2 = true := by decide +kernel
theorem tested32126 : Done 32126 32128 := lane at32126
theorem at32128 : job kept 32128 = true := by decide +kernel
theorem tested32128 : Done 32128 32129 := one at32128
theorem at32129 : job kept 32129 = true := by decide +kernel
theorem tested32129 : Done 32129 32130 := one at32129
theorem at32130 : job kept 32130 = true := by decide +kernel
theorem tested32130 : Done 32130 32131 := one at32130
theorem at32131 : job kept 32131 = true := by decide +kernel
theorem tested32131 : Done 32131 32132 := one at32131
theorem at32132 : batch kept 32132 2 = true := by decide +kernel
theorem tested32132 : Done 32132 32134 := lane at32132
theorem at32134p0 : part 32134 0 = true := by decide +kernel
theorem at32134p1 : part 32134 1 = true := by decide +kernel
theorem at32134p2 : part 32134 2 = true := by decide +kernel
theorem at32134p3 : part 32134 3 = true := by decide +kernel
theorem tested32134 : Done 32134 32135 := one (join at32134p0 at32134p1 at32134p2 at32134p3)
theorem at32135 : job kept 32135 = true := by decide +kernel
theorem tested32135 : Done 32135 32136 := one at32135
theorem at32136p0 : part 32136 0 = true := by decide +kernel
theorem at32136p1 : part 32136 1 = true := by decide +kernel
theorem at32136p2 : part 32136 2 = true := by decide +kernel
theorem at32136p3 : part 32136 3 = true := by decide +kernel
theorem tested32136 : Done 32136 32137 := one (join at32136p0 at32136p1 at32136p2 at32136p3)
theorem at32137p0 : part 32137 0 = true := by decide +kernel
theorem at32137p1 : part 32137 1 = true := by decide +kernel
theorem at32137p2 : part 32137 2 = true := by decide +kernel
theorem at32137p3 : part 32137 3 = true := by decide +kernel
theorem tested32137 : Done 32137 32138 := one (join at32137p0 at32137p1 at32137p2 at32137p3)
theorem at32138 : job kept 32138 = true := by decide +kernel
theorem tested32138 : Done 32138 32139 := one at32138
theorem at32139 : job kept 32139 = true := by decide +kernel
theorem tested32139 : Done 32139 32140 := one at32139
theorem at32140p0 : part 32140 0 = true := by decide +kernel
theorem at32140p1 : part 32140 1 = true := by decide +kernel
theorem at32140p2 : part 32140 2 = true := by decide +kernel
theorem at32140p3 : part 32140 3 = true := by decide +kernel
theorem tested32140 : Done 32140 32141 := one (join at32140p0 at32140p1 at32140p2 at32140p3)
theorem at32141 : batch kept 32141 2 = true := by decide +kernel
theorem tested32141 : Done 32141 32143 := lane at32141
theorem at32143 : job kept 32143 = true := by decide +kernel
theorem tested32143 : Done 32143 32144 := one at32143
theorem at32144 : job kept 32144 = true := by decide +kernel
theorem tested32144 : Done 32144 32145 := one at32144
theorem at32145p0 : part 32145 0 = true := by decide +kernel
theorem at32145p1 : part 32145 1 = true := by decide +kernel
theorem at32145p2 : part 32145 2 = true := by decide +kernel
theorem at32145p3 : part 32145 3 = true := by decide +kernel
theorem tested32145 : Done 32145 32146 := one (join at32145p0 at32145p1 at32145p2 at32145p3)
theorem at32146p0 : part 32146 0 = true := by decide +kernel
theorem at32146p1 : part 32146 1 = true := by decide +kernel
theorem at32146p2 : part 32146 2 = true := by decide +kernel
theorem at32146p3 : part 32146 3 = true := by decide +kernel
theorem tested32146 : Done 32146 32147 := one (join at32146p0 at32146p1 at32146p2 at32146p3)
theorem at32147 : job kept 32147 = true := by decide +kernel
theorem tested32147 : Done 32147 32148 := one at32147
theorem at32148 : job kept 32148 = true := by decide +kernel
theorem tested32148 : Done 32148 32149 := one at32148
theorem at32149 : job kept 32149 = true := by decide +kernel
theorem tested32149 : Done 32149 32150 := one at32149
theorem at32150 : job kept 32150 = true := by decide +kernel
theorem tested32150 : Done 32150 32151 := one at32150
theorem at32151 : job kept 32151 = true := by decide +kernel
theorem tested32151 : Done 32151 32152 := one at32151
theorem at32152p0 : part 32152 0 = true := by decide +kernel
theorem at32152p1 : part 32152 1 = true := by decide +kernel
theorem at32152p2 : part 32152 2 = true := by decide +kernel
theorem at32152p3 : part 32152 3 = true := by decide +kernel
theorem tested32152 : Done 32152 32153 := one (join at32152p0 at32152p1 at32152p2 at32152p3)
theorem at32153 : job kept 32153 = true := by decide +kernel
theorem tested32153 : Done 32153 32154 := one at32153
theorem at32154 : job kept 32154 = true := by decide +kernel
theorem tested32154 : Done 32154 32155 := one at32154
theorem at32155 : job kept 32155 = true := by decide +kernel
theorem tested32155 : Done 32155 32156 := one at32155
theorem at32156 : job kept 32156 = true := by decide +kernel
theorem tested32156 : Done 32156 32157 := one at32156
theorem at32157 : job kept 32157 = true := by decide +kernel
theorem tested32157 : Done 32157 32158 := one at32157
theorem at32158 : job kept 32158 = true := by decide +kernel
theorem tested32158 : Done 32158 32159 := one at32158
theorem at32159 : job kept 32159 = true := by decide +kernel
theorem tested32159 : Done 32159 32160 := one at32159
theorem at32160p0 : part 32160 0 = true := by decide +kernel
theorem at32160p1 : part 32160 1 = true := by decide +kernel
theorem at32160p2 : part 32160 2 = true := by decide +kernel
theorem at32160p3 : part 32160 3 = true := by decide +kernel
theorem tested32160 : Done 32160 32161 := one (join at32160p0 at32160p1 at32160p2 at32160p3)
theorem at32161p0 : part 32161 0 = true := by decide +kernel
theorem at32161p1 : part 32161 1 = true := by decide +kernel
theorem at32161p2 : part 32161 2 = true := by decide +kernel
theorem at32161p3 : part 32161 3 = true := by decide +kernel
theorem tested32161 : Done 32161 32162 := one (join at32161p0 at32161p1 at32161p2 at32161p3)
theorem at32162 : batch kept 32162 2 = true := by decide +kernel
theorem tested32162 : Done 32162 32164 := lane at32162
theorem at32164p0 : part 32164 0 = true := by decide +kernel
theorem at32164p1 : part 32164 1 = true := by decide +kernel
theorem at32164p2 : part 32164 2 = true := by decide +kernel
theorem at32164p3 : part 32164 3 = true := by decide +kernel
theorem tested32164 : Done 32164 32165 := one (join at32164p0 at32164p1 at32164p2 at32164p3)
theorem at32165 : job kept 32165 = true := by decide +kernel
theorem tested32165 : Done 32165 32166 := one at32165
theorem at32166 : job kept 32166 = true := by decide +kernel
theorem tested32166 : Done 32166 32167 := one at32166
theorem at32167 : job kept 32167 = true := by decide +kernel
theorem tested32167 : Done 32167 32168 := one at32167
theorem at32168 : job kept 32168 = true := by decide +kernel
theorem tested32168 : Done 32168 32169 := one at32168
theorem at32169p0 : part 32169 0 = true := by decide +kernel
theorem at32169p1 : part 32169 1 = true := by decide +kernel
theorem at32169p2 : part 32169 2 = true := by decide +kernel
theorem at32169p3 : part 32169 3 = true := by decide +kernel
theorem tested32169 : Done 32169 32170 := one (join at32169p0 at32169p1 at32169p2 at32169p3)
theorem at32170 : job kept 32170 = true := by decide +kernel
theorem tested32170 : Done 32170 32171 := one at32170
theorem at32171 : job kept 32171 = true := by decide +kernel
theorem tested32171 : Done 32171 32172 := one at32171
theorem at32172 : job kept 32172 = true := by decide +kernel
theorem tested32172 : Done 32172 32173 := one at32172
theorem at32173 : job kept 32173 = true := by decide +kernel
theorem tested32173 : Done 32173 32174 := one at32173
theorem at32174 : job kept 32174 = true := by decide +kernel
theorem tested32174 : Done 32174 32175 := one at32174
theorem at32175 : job kept 32175 = true := by decide +kernel
theorem tested32175 : Done 32175 32176 := one at32175
theorem at32176p0 : part 32176 0 = true := by decide +kernel
theorem at32176p1 : part 32176 1 = true := by decide +kernel
theorem at32176p2 : part 32176 2 = true := by decide +kernel
theorem at32176p3 : part 32176 3 = true := by decide +kernel
theorem tested32176 : Done 32176 32177 := one (join at32176p0 at32176p1 at32176p2 at32176p3)
theorem at32177 : job kept 32177 = true := by decide +kernel
theorem tested32177 : Done 32177 32178 := one at32177
theorem at32178 : job kept 32178 = true := by decide +kernel
theorem tested32178 : Done 32178 32179 := one at32178
theorem at32179 : job kept 32179 = true := by decide +kernel
theorem tested32179 : Done 32179 32180 := one at32179
theorem at32180 : job kept 32180 = true := by decide +kernel
theorem tested32180 : Done 32180 32181 := one at32180
theorem at32181 : job kept 32181 = true := by decide +kernel
theorem tested32181 : Done 32181 32182 := one at32181
theorem at32182 : job kept 32182 = true := by decide +kernel
theorem tested32182 : Done 32182 32183 := one at32182
theorem at32183 : job kept 32183 = true := by decide +kernel
theorem tested32183 : Done 32183 32184 := one at32183
theorem at32184 : job kept 32184 = true := by decide +kernel
theorem tested32184 : Done 32184 32185 := one at32184
theorem at32185p0 : part 32185 0 = true := by decide +kernel
theorem at32185p1 : part 32185 1 = true := by decide +kernel
theorem at32185p2 : part 32185 2 = true := by decide +kernel
theorem at32185p3 : part 32185 3 = true := by decide +kernel
theorem tested32185 : Done 32185 32186 := one (join at32185p0 at32185p1 at32185p2 at32185p3)
theorem at32186 : batch kept 32186 2 = true := by decide +kernel
theorem tested32186 : Done 32186 32188 := lane at32186
theorem at32188p0 : part 32188 0 = true := by decide +kernel
theorem at32188p1 : part 32188 1 = true := by decide +kernel
theorem at32188p2 : part 32188 2 = true := by decide +kernel
theorem at32188p3 : part 32188 3 = true := by decide +kernel
theorem tested32188 : Done 32188 32189 := one (join at32188p0 at32188p1 at32188p2 at32188p3)
theorem at32189 : job kept 32189 = true := by decide +kernel
theorem tested32189 : Done 32189 32190 := one at32189
theorem at32190 : job kept 32190 = true := by decide +kernel
theorem tested32190 : Done 32190 32191 := one at32190
theorem at32191 : job kept 32191 = true := by decide +kernel
theorem tested32191 : Done 32191 32192 := one at32191
theorem at32192 : job kept 32192 = true := by decide +kernel
theorem tested32192 : Done 32192 32193 := one at32192
theorem at32193 : job kept 32193 = true := by decide +kernel
theorem tested32193 : Done 32193 32194 := one at32193
theorem at32194p0 : part 32194 0 = true := by decide +kernel
theorem at32194p1 : part 32194 1 = true := by decide +kernel
theorem at32194p2 : part 32194 2 = true := by decide +kernel
theorem at32194p3 : part 32194 3 = true := by decide +kernel
theorem tested32194 : Done 32194 32195 := one (join at32194p0 at32194p1 at32194p2 at32194p3)
theorem at32195 : job kept 32195 = true := by decide +kernel
theorem tested32195 : Done 32195 32196 := one at32195
theorem at32196 : job kept 32196 = true := by decide +kernel
theorem tested32196 : Done 32196 32197 := one at32196
theorem at32197 : batch kept 32197 2 = true := by decide +kernel
theorem tested32197 : Done 32197 32199 := lane at32197
theorem at32199 : job kept 32199 = true := by decide +kernel
theorem tested32199 : Done 32199 32200 := one at32199
theorem at32200p0 : part 32200 0 = true := by decide +kernel
theorem at32200p1 : part 32200 1 = true := by decide +kernel
theorem at32200p2 : part 32200 2 = true := by decide +kernel
theorem at32200p3 : part 32200 3 = true := by decide +kernel
theorem tested32200 : Done 32200 32201 := one (join at32200p0 at32200p1 at32200p2 at32200p3)
theorem at32201 : job kept 32201 = true := by decide +kernel
theorem tested32201 : Done 32201 32202 := one at32201
theorem at32202 : job kept 32202 = true := by decide +kernel
theorem tested32202 : Done 32202 32203 := one at32202
theorem at32203 : job kept 32203 = true := by decide +kernel
theorem tested32203 : Done 32203 32204 := one at32203
theorem at32204 : batch kept 32204 2 = true := by decide +kernel
theorem tested32204 : Done 32204 32206 := lane at32204
theorem at32206p0 : part 32206 0 = true := by decide +kernel
theorem at32206p1 : part 32206 1 = true := by decide +kernel
theorem at32206p2 : part 32206 2 = true := by decide +kernel
theorem at32206p3 : part 32206 3 = true := by decide +kernel
theorem tested32206 : Done 32206 32207 := one (join at32206p0 at32206p1 at32206p2 at32206p3)
theorem at32207 : job kept 32207 = true := by decide +kernel
theorem tested32207 : Done 32207 32208 := one at32207
theorem at32208 : job kept 32208 = true := by decide +kernel
theorem tested32208 : Done 32208 32209 := one at32208
theorem at32209p0 : part 32209 0 = true := by decide +kernel
theorem at32209p1 : part 32209 1 = true := by decide +kernel
theorem at32209p2 : part 32209 2 = true := by decide +kernel
theorem at32209p3 : part 32209 3 = true := by decide +kernel
theorem tested32209 : Done 32209 32210 := one (join at32209p0 at32209p1 at32209p2 at32209p3)
theorem at32210 : batch kept 32210 2 = true := by decide +kernel
theorem tested32210 : Done 32210 32212 := lane at32210
theorem at32212 : job kept 32212 = true := by decide +kernel
theorem tested32212 : Done 32212 32213 := one at32212
theorem at32213 : job kept 32213 = true := by decide +kernel
theorem tested32213 : Done 32213 32214 := one at32213
theorem at32214 : job kept 32214 = true := by decide +kernel
theorem tested32214 : Done 32214 32215 := one at32214
theorem at32215 : job kept 32215 = true := by decide +kernel
theorem tested32215 : Done 32215 32216 := one at32215
theorem at32216 : job kept 32216 = true := by decide +kernel
theorem tested32216 : Done 32216 32217 := one at32216
theorem at32217 : job kept 32217 = true := by decide +kernel
theorem tested32217 : Done 32217 32218 := one at32217
theorem at32218 : job kept 32218 = true := by decide +kernel
theorem tested32218 : Done 32218 32219 := one at32218
theorem at32219 : job kept 32219 = true := by decide +kernel
theorem tested32219 : Done 32219 32220 := one at32219
theorem at32220p0 : part 32220 0 = true := by decide +kernel
theorem at32220p1 : part 32220 1 = true := by decide +kernel
theorem at32220p2 : part 32220 2 = true := by decide +kernel
theorem at32220p3 : part 32220 3 = true := by decide +kernel
theorem tested32220 : Done 32220 32221 := one (join at32220p0 at32220p1 at32220p2 at32220p3)
theorem at32221 : job kept 32221 = true := by decide +kernel
theorem tested32221 : Done 32221 32222 := one at32221
theorem at32222 : batch kept 32222 2 = true := by decide +kernel
theorem tested32222 : Done 32222 32224 := lane at32222
theorem at32224p0 : part 32224 0 = true := by decide +kernel
theorem at32224p1 : part 32224 1 = true := by decide +kernel
theorem at32224p2 : part 32224 2 = true := by decide +kernel
theorem at32224p3 : part 32224 3 = true := by decide +kernel
theorem tested32224 : Done 32224 32225 := one (join at32224p0 at32224p1 at32224p2 at32224p3)
theorem at32225 : job kept 32225 = true := by decide +kernel
theorem tested32225 : Done 32225 32226 := one at32225
theorem at32226 : job kept 32226 = true := by decide +kernel
theorem tested32226 : Done 32226 32227 := one at32226
theorem at32227 : job kept 32227 = true := by decide +kernel
theorem tested32227 : Done 32227 32228 := one at32227
theorem at32228 : job kept 32228 = true := by decide +kernel
theorem tested32228 : Done 32228 32229 := one at32228
theorem at32229 : job kept 32229 = true := by decide +kernel
theorem tested32229 : Done 32229 32230 := one at32229
theorem at32230p0 : part 32230 0 = true := by decide +kernel
theorem at32230p1 : part 32230 1 = true := by decide +kernel
theorem at32230p2 : part 32230 2 = true := by decide +kernel
theorem at32230p3 : part 32230 3 = true := by decide +kernel
theorem tested32230 : Done 32230 32231 := one (join at32230p0 at32230p1 at32230p2 at32230p3)
theorem at32231 : job kept 32231 = true := by decide +kernel
theorem tested32231 : Done 32231 32232 := one at32231
theorem at32232 : job kept 32232 = true := by decide +kernel
theorem tested32232 : Done 32232 32233 := one at32232
theorem at32233p0 : part 32233 0 = true := by decide +kernel
theorem at32233p1 : part 32233 1 = true := by decide +kernel
theorem at32233p2 : part 32233 2 = true := by decide +kernel
theorem at32233p3 : part 32233 3 = true := by decide +kernel
theorem tested32233 : Done 32233 32234 := one (join at32233p0 at32233p1 at32233p2 at32233p3)
theorem at32234 : job kept 32234 = true := by decide +kernel
theorem tested32234 : Done 32234 32235 := one at32234
theorem at32235 : job kept 32235 = true := by decide +kernel
theorem tested32235 : Done 32235 32236 := one at32235
theorem at32236p0 : part 32236 0 = true := by decide +kernel
theorem at32236p1 : part 32236 1 = true := by decide +kernel
theorem at32236p2 : part 32236 2 = true := by decide +kernel
theorem at32236p3 : part 32236 3 = true := by decide +kernel
theorem tested32236 : Done 32236 32237 := one (join at32236p0 at32236p1 at32236p2 at32236p3)
theorem at32237 : batch kept 32237 2 = true := by decide +kernel
theorem tested32237 : Done 32237 32239 := lane at32237
theorem at32239 : job kept 32239 = true := by decide +kernel
theorem tested32239 : Done 32239 32240 := one at32239
theorem at32240 : job kept 32240 = true := by decide +kernel
theorem tested32240 : Done 32240 32241 := one at32240
theorem at32241p0 : part 32241 0 = true := by decide +kernel
theorem at32241p1 : part 32241 1 = true := by decide +kernel
theorem at32241p2 : part 32241 2 = true := by decide +kernel
theorem at32241p3 : part 32241 3 = true := by decide +kernel
theorem tested32241 : Done 32241 32242 := one (join at32241p0 at32241p1 at32241p2 at32241p3)
theorem at32242 : job kept 32242 = true := by decide +kernel
theorem tested32242 : Done 32242 32243 := one at32242
theorem at32243 : job kept 32243 = true := by decide +kernel
theorem tested32243 : Done 32243 32244 := one at32243
theorem at32244p0 : part 32244 0 = true := by decide +kernel
theorem at32244p1 : part 32244 1 = true := by decide +kernel
theorem at32244p2 : part 32244 2 = true := by decide +kernel
theorem at32244p3 : part 32244 3 = true := by decide +kernel
theorem tested32244 : Done 32244 32245 := one (join at32244p0 at32244p1 at32244p2 at32244p3)
theorem at32245 : job kept 32245 = true := by decide +kernel
theorem tested32245 : Done 32245 32246 := one at32245
theorem at32246 : batch kept 32246 2 = true := by decide +kernel
theorem tested32246 : Done 32246 32248 := lane at32246
theorem at32248p0 : part 32248 0 = true := by decide +kernel
theorem at32248p1 : part 32248 1 = true := by decide +kernel
theorem at32248p2 : part 32248 2 = true := by decide +kernel
theorem at32248p3 : part 32248 3 = true := by decide +kernel
theorem tested32248 : Done 32248 32249 := one (join at32248p0 at32248p1 at32248p2 at32248p3)
theorem at32249 : job kept 32249 = true := by decide +kernel
theorem tested32249 : Done 32249 32250 := one at32249
theorem at32250 : job kept 32250 = true := by decide +kernel
theorem tested32250 : Done 32250 32251 := one at32250

theorem page32069 : Done 32069 32251 :=
  (pair (pair (pair (pair (pair (pair (pair tested32069 tested32070) (pair tested32071 (pair tested32072 tested32073))) (pair (pair tested32074 tested32075) (pair tested32076 (pair tested32077 tested32079)))) (pair (pair (pair tested32080 tested32081) (pair tested32082 (pair tested32083 tested32084))) (pair (pair tested32085 (pair tested32086 tested32087)) (pair tested32088 (pair tested32089 tested32090))))) (pair (pair (pair (pair tested32091 tested32092) (pair tested32093 (pair tested32094 tested32095))) (pair (pair tested32096 tested32097) (pair tested32098 (pair tested32099 tested32100)))) (pair (pair (pair tested32101 tested32102) (pair tested32104 (pair tested32105 tested32106))) (pair (pair tested32107 (pair tested32108 tested32109)) (pair tested32110 (pair tested32111 tested32112)))))) (pair (pair (pair (pair (pair tested32113 tested32114) (pair tested32115 (pair tested32116 tested32117))) (pair (pair tested32118 tested32119) (pair tested32120 (pair tested32121 tested32122)))) (pair (pair (pair tested32123 tested32124) (pair tested32125 (pair tested32126 tested32128))) (pair (pair tested32129 (pair tested32130 tested32131)) (pair tested32132 (pair tested32134 tested32135))))) (pair (pair (pair (pair tested32136 tested32137) (pair tested32138 (pair tested32139 tested32140))) (pair (pair tested32141 tested32143) (pair tested32144 (pair tested32145 tested32146)))) (pair (pair (pair tested32147 tested32148) (pair tested32149 (pair tested32150 tested32151))) (pair (pair tested32152 (pair tested32153 tested32154)) (pair tested32155 (pair tested32156 tested32157))))))) (pair (pair (pair (pair (pair (pair tested32158 tested32159) (pair tested32160 (pair tested32161 tested32162))) (pair (pair tested32164 tested32165) (pair tested32166 (pair tested32167 tested32168)))) (pair (pair (pair tested32169 tested32170) (pair tested32171 (pair tested32172 tested32173))) (pair (pair tested32174 (pair tested32175 tested32176)) (pair tested32177 (pair tested32178 tested32179))))) (pair (pair (pair (pair tested32180 tested32181) (pair tested32182 (pair tested32183 tested32184))) (pair (pair tested32185 tested32186) (pair tested32188 (pair tested32189 tested32190)))) (pair (pair (pair tested32191 tested32192) (pair tested32193 (pair tested32194 tested32195))) (pair (pair tested32196 (pair tested32197 tested32199)) (pair tested32200 (pair tested32201 tested32202)))))) (pair (pair (pair (pair (pair tested32203 tested32204) (pair tested32206 (pair tested32207 tested32208))) (pair (pair tested32209 tested32210) (pair tested32212 (pair tested32213 tested32214)))) (pair (pair (pair tested32215 tested32216) (pair tested32217 (pair tested32218 tested32219))) (pair (pair tested32220 (pair tested32221 tested32222)) (pair tested32224 (pair tested32225 tested32226))))) (pair (pair (pair (pair tested32227 tested32228) (pair tested32229 (pair tested32230 tested32231))) (pair (pair tested32232 (pair tested32233 tested32234)) (pair tested32235 (pair tested32236 tested32237)))) (pair (pair (pair tested32239 tested32240) (pair tested32241 (pair tested32242 tested32243))) (pair (pair tested32244 (pair tested32245 tested32246)) (pair tested32248 (pair tested32249 tested32250))))))))

end A366724.Junco
#print axioms A366724.Junco.page32069
