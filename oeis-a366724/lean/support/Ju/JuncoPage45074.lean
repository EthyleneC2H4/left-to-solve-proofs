import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at45074 : job kept 45074 = true := by decide +kernel
theorem tested45074 : Done 45074 45075 := one at45074
theorem at45075 : job kept 45075 = true := by decide +kernel
theorem tested45075 : Done 45075 45076 := one at45075
theorem at45076p0 : part 45076 0 = true := by decide +kernel
theorem at45076p1 : part 45076 1 = true := by decide +kernel
theorem at45076p2 : part 45076 2 = true := by decide +kernel
theorem at45076p3 : part 45076 3 = true := by decide +kernel
theorem tested45076 : Done 45076 45077 := one (join at45076p0 at45076p1 at45076p2 at45076p3)
theorem at45077 : batch kept 45077 2 = true := by decide +kernel
theorem tested45077 : Done 45077 45079 := lane at45077
theorem at45079 : job kept 45079 = true := by decide +kernel
theorem tested45079 : Done 45079 45080 := one at45079
theorem at45080 : job kept 45080 = true := by decide +kernel
theorem tested45080 : Done 45080 45081 := one at45080
theorem at45081p0 : part 45081 0 = true := by decide +kernel
theorem at45081p1 : part 45081 1 = true := by decide +kernel
theorem at45081p2 : part 45081 2 = true := by decide +kernel
theorem at45081p3 : part 45081 3 = true := by decide +kernel
theorem tested45081 : Done 45081 45082 := one (join at45081p0 at45081p1 at45081p2 at45081p3)
theorem at45082 : job kept 45082 = true := by decide +kernel
theorem tested45082 : Done 45082 45083 := one at45082
theorem at45083 : job kept 45083 = true := by decide +kernel
theorem tested45083 : Done 45083 45084 := one at45083
theorem at45084 : job kept 45084 = true := by decide +kernel
theorem tested45084 : Done 45084 45085 := one at45084
theorem at45085 : job kept 45085 = true := by decide +kernel
theorem tested45085 : Done 45085 45086 := one at45085
theorem at45086 : batch kept 45086 2 = true := by decide +kernel
theorem tested45086 : Done 45086 45088 := lane at45086
theorem at45088p0 : part 45088 0 = true := by decide +kernel
theorem at45088p1 : part 45088 1 = true := by decide +kernel
theorem at45088p2 : part 45088 2 = true := by decide +kernel
theorem at45088p3 : part 45088 3 = true := by decide +kernel
theorem tested45088 : Done 45088 45089 := one (join at45088p0 at45088p1 at45088p2 at45088p3)
theorem at45089 : job kept 45089 = true := by decide +kernel
theorem tested45089 : Done 45089 45090 := one at45089
theorem at45090 : job kept 45090 = true := by decide +kernel
theorem tested45090 : Done 45090 45091 := one at45090
theorem at45091 : job kept 45091 = true := by decide +kernel
theorem tested45091 : Done 45091 45092 := one at45091
theorem at45092 : batch kept 45092 2 = true := by decide +kernel
theorem tested45092 : Done 45092 45094 := lane at45092
theorem at45094 : job kept 45094 = true := by decide +kernel
theorem tested45094 : Done 45094 45095 := one at45094
theorem at45095 : job kept 45095 = true := by decide +kernel
theorem tested45095 : Done 45095 45096 := one at45095
theorem at45096p0 : part 45096 0 = true := by decide +kernel
theorem at45096p1 : part 45096 1 = true := by decide +kernel
theorem at45096p2 : part 45096 2 = true := by decide +kernel
theorem at45096p3 : part 45096 3 = true := by decide +kernel
theorem tested45096 : Done 45096 45097 := one (join at45096p0 at45096p1 at45096p2 at45096p3)
theorem at45097p0 : part 45097 0 = true := by decide +kernel
theorem at45097p1 : part 45097 1 = true := by decide +kernel
theorem at45097p2 : part 45097 2 = true := by decide +kernel
theorem at45097p3 : part 45097 3 = true := by decide +kernel
theorem tested45097 : Done 45097 45098 := one (join at45097p0 at45097p1 at45097p2 at45097p3)
theorem at45098 : batch kept 45098 2 = true := by decide +kernel
theorem tested45098 : Done 45098 45100 := lane at45098
theorem at45100p0 : part 45100 0 = true := by decide +kernel
theorem at45100p1 : part 45100 1 = true := by decide +kernel
theorem at45100p2 : part 45100 2 = true := by decide +kernel
theorem at45100p3 : part 45100 3 = true := by decide +kernel
theorem tested45100 : Done 45100 45101 := one (join at45100p0 at45100p1 at45100p2 at45100p3)
theorem at45101 : batch kept 45101 2 = true := by decide +kernel
theorem tested45101 : Done 45101 45103 := lane at45101
theorem at45103 : job kept 45103 = true := by decide +kernel
theorem tested45103 : Done 45103 45104 := one at45103
theorem at45104 : job kept 45104 = true := by decide +kernel
theorem tested45104 : Done 45104 45105 := one at45104
theorem at45105p0 : part 45105 0 = true := by decide +kernel
theorem at45105p1 : part 45105 1 = true := by decide +kernel
theorem at45105p2 : part 45105 2 = true := by decide +kernel
theorem at45105p3 : part 45105 3 = true := by decide +kernel
theorem tested45105 : Done 45105 45106 := one (join at45105p0 at45105p1 at45105p2 at45105p3)
theorem at45106 : job kept 45106 = true := by decide +kernel
theorem tested45106 : Done 45106 45107 := one at45106
theorem at45107 : job kept 45107 = true := by decide +kernel
theorem tested45107 : Done 45107 45108 := one at45107
theorem at45108 : job kept 45108 = true := by decide +kernel
theorem tested45108 : Done 45108 45109 := one at45108
theorem at45109 : job kept 45109 = true := by decide +kernel
theorem tested45109 : Done 45109 45110 := one at45109
theorem at45110 : batch kept 45110 2 = true := by decide +kernel
theorem tested45110 : Done 45110 45112 := lane at45110
theorem at45112 : job kept 45112 = true := by decide +kernel
theorem tested45112 : Done 45112 45113 := one at45112
theorem at45113 : job kept 45113 = true := by decide +kernel
theorem tested45113 : Done 45113 45114 := one at45113
theorem at45114p0 : part 45114 0 = true := by decide +kernel
theorem at45114p1 : part 45114 1 = true := by decide +kernel
theorem at45114p2 : part 45114 2 = true := by decide +kernel
theorem at45114p3 : part 45114 3 = true := by decide +kernel
theorem tested45114 : Done 45114 45115 := one (join at45114p0 at45114p1 at45114p2 at45114p3)
theorem at45115 : job kept 45115 = true := by decide +kernel
theorem tested45115 : Done 45115 45116 := one at45115
theorem at45116 : job kept 45116 = true := by decide +kernel
theorem tested45116 : Done 45116 45117 := one at45116
theorem at45117 : job kept 45117 = true := by decide +kernel
theorem tested45117 : Done 45117 45118 := one at45117
theorem at45118 : job kept 45118 = true := by decide +kernel
theorem tested45118 : Done 45118 45119 := one at45118
theorem at45119 : job kept 45119 = true := by decide +kernel
theorem tested45119 : Done 45119 45120 := one at45119
theorem at45120 : job kept 45120 = true := by decide +kernel
theorem tested45120 : Done 45120 45121 := one at45120
theorem at45121p0 : part 45121 0 = true := by decide +kernel
theorem at45121p1 : part 45121 1 = true := by decide +kernel
theorem at45121p2 : part 45121 2 = true := by decide +kernel
theorem at45121p3 : part 45121 3 = true := by decide +kernel
theorem tested45121 : Done 45121 45122 := one (join at45121p0 at45121p1 at45121p2 at45121p3)
theorem at45122 : batch kept 45122 2 = true := by decide +kernel
theorem tested45122 : Done 45122 45124 := lane at45122
theorem at45124p0 : part 45124 0 = true := by decide +kernel
theorem at45124p1 : part 45124 1 = true := by decide +kernel
theorem at45124p2 : part 45124 2 = true := by decide +kernel
theorem at45124p3 : part 45124 3 = true := by decide +kernel
theorem tested45124 : Done 45124 45125 := one (join at45124p0 at45124p1 at45124p2 at45124p3)
theorem at45125 : job kept 45125 = true := by decide +kernel
theorem tested45125 : Done 45125 45126 := one at45125
theorem at45126 : job kept 45126 = true := by decide +kernel
theorem tested45126 : Done 45126 45127 := one at45126
theorem at45127 : batch kept 45127 2 = true := by decide +kernel
theorem tested45127 : Done 45127 45129 := lane at45127
theorem at45129p0 : part 45129 0 = true := by decide +kernel
theorem at45129p1 : part 45129 1 = true := by decide +kernel
theorem at45129p2 : part 45129 2 = true := by decide +kernel
theorem at45129p3 : part 45129 3 = true := by decide +kernel
theorem tested45129 : Done 45129 45130 := one (join at45129p0 at45129p1 at45129p2 at45129p3)
theorem at45130p0 : part 45130 0 = true := by decide +kernel
theorem at45130p1 : part 45130 1 = true := by decide +kernel
theorem at45130p2 : part 45130 2 = true := by decide +kernel
theorem at45130p3 : part 45130 3 = true := by decide +kernel
theorem tested45130 : Done 45130 45131 := one (join at45130p0 at45130p1 at45130p2 at45130p3)
theorem at45131 : job kept 45131 = true := by decide +kernel
theorem tested45131 : Done 45131 45132 := one at45131
theorem at45132 : job kept 45132 = true := by decide +kernel
theorem tested45132 : Done 45132 45133 := one at45132
theorem at45133 : batch kept 45133 2 = true := by decide +kernel
theorem tested45133 : Done 45133 45135 := lane at45133
theorem at45135 : job kept 45135 = true := by decide +kernel
theorem tested45135 : Done 45135 45136 := one at45135
theorem at45136p0 : part 45136 0 = true := by decide +kernel
theorem at45136p1 : part 45136 1 = true := by decide +kernel
theorem at45136p2 : part 45136 2 = true := by decide +kernel
theorem at45136p3 : part 45136 3 = true := by decide +kernel
theorem tested45136 : Done 45136 45137 := one (join at45136p0 at45136p1 at45136p2 at45136p3)
theorem at45137 : job kept 45137 = true := by decide +kernel
theorem tested45137 : Done 45137 45138 := one at45137
theorem at45138 : job kept 45138 = true := by decide +kernel
theorem tested45138 : Done 45138 45139 := one at45138
theorem at45139 : job kept 45139 = true := by decide +kernel
theorem tested45139 : Done 45139 45140 := one at45139
theorem at45140 : job kept 45140 = true := by decide +kernel
theorem tested45140 : Done 45140 45141 := one at45140
theorem at45141 : job kept 45141 = true := by decide +kernel
theorem tested45141 : Done 45141 45142 := one at45141
theorem at45142 : job kept 45142 = true := by decide +kernel
theorem tested45142 : Done 45142 45143 := one at45142
theorem at45143 : job kept 45143 = true := by decide +kernel
theorem tested45143 : Done 45143 45144 := one at45143
theorem at45144p0 : part 45144 0 = true := by decide +kernel
theorem at45144p1 : part 45144 1 = true := by decide +kernel
theorem at45144p2 : part 45144 2 = true := by decide +kernel
theorem at45144p3 : part 45144 3 = true := by decide +kernel
theorem tested45144 : Done 45144 45145 := one (join at45144p0 at45144p1 at45144p2 at45144p3)
theorem at45145p0 : part 45145 0 = true := by decide +kernel
theorem at45145p1 : part 45145 1 = true := by decide +kernel
theorem at45145p2 : part 45145 2 = true := by decide +kernel
theorem at45145p3 : part 45145 3 = true := by decide +kernel
theorem tested45145 : Done 45145 45146 := one (join at45145p0 at45145p1 at45145p2 at45145p3)
theorem at45146 : batch kept 45146 2 = true := by decide +kernel
theorem tested45146 : Done 45146 45148 := lane at45146
theorem at45148 : job kept 45148 = true := by decide +kernel
theorem tested45148 : Done 45148 45149 := one at45148
theorem at45149 : job kept 45149 = true := by decide +kernel
theorem tested45149 : Done 45149 45150 := one at45149
theorem at45150 : job kept 45150 = true := by decide +kernel
theorem tested45150 : Done 45150 45151 := one at45150
theorem at45151 : job kept 45151 = true := by decide +kernel
theorem tested45151 : Done 45151 45152 := one at45151
theorem at45152 : job kept 45152 = true := by decide +kernel
theorem tested45152 : Done 45152 45153 := one at45152
theorem at45153 : job kept 45153 = true := by decide +kernel
theorem tested45153 : Done 45153 45154 := one at45153
theorem at45154 : job kept 45154 = true := by decide +kernel
theorem tested45154 : Done 45154 45155 := one at45154
theorem at45155 : job kept 45155 = true := by decide +kernel
theorem tested45155 : Done 45155 45156 := one at45155
theorem at45156p0 : part 45156 0 = true := by decide +kernel
theorem at45156p1 : part 45156 1 = true := by decide +kernel
theorem at45156p2 : part 45156 2 = true := by decide +kernel
theorem at45156p3 : part 45156 3 = true := by decide +kernel
theorem tested45156 : Done 45156 45157 := one (join at45156p0 at45156p1 at45156p2 at45156p3)
theorem at45157 : batch kept 45157 2 = true := by decide +kernel
theorem tested45157 : Done 45157 45159 := lane at45157
theorem at45159 : job kept 45159 = true := by decide +kernel
theorem tested45159 : Done 45159 45160 := one at45159
theorem at45160p0 : part 45160 0 = true := by decide +kernel
theorem at45160p1 : part 45160 1 = true := by decide +kernel
theorem at45160p2 : part 45160 2 = true := by decide +kernel
theorem at45160p3 : part 45160 3 = true := by decide +kernel
theorem tested45160 : Done 45160 45161 := one (join at45160p0 at45160p1 at45160p2 at45160p3)
theorem at45161 : job kept 45161 = true := by decide +kernel
theorem tested45161 : Done 45161 45162 := one at45161
theorem at45162 : job kept 45162 = true := by decide +kernel
theorem tested45162 : Done 45162 45163 := one at45162
theorem at45163 : job kept 45163 = true := by decide +kernel
theorem tested45163 : Done 45163 45164 := one at45163
theorem at45164 : job kept 45164 = true := by decide +kernel
theorem tested45164 : Done 45164 45165 := one at45164
theorem at45165 : job kept 45165 = true := by decide +kernel
theorem tested45165 : Done 45165 45166 := one at45165
theorem at45166p0 : part 45166 0 = true := by decide +kernel
theorem at45166p1 : part 45166 1 = true := by decide +kernel
theorem at45166p2 : part 45166 2 = true := by decide +kernel
theorem at45166p3 : part 45166 3 = true := by decide +kernel
theorem tested45166 : Done 45166 45167 := one (join at45166p0 at45166p1 at45166p2 at45166p3)
theorem at45167 : job kept 45167 = true := by decide +kernel
theorem tested45167 : Done 45167 45168 := one at45167
theorem at45168 : job kept 45168 = true := by decide +kernel
theorem tested45168 : Done 45168 45169 := one at45168
theorem at45169p0 : part 45169 0 = true := by decide +kernel
theorem at45169p1 : part 45169 1 = true := by decide +kernel
theorem at45169p2 : part 45169 2 = true := by decide +kernel
theorem at45169p3 : part 45169 3 = true := by decide +kernel
theorem tested45169 : Done 45169 45170 := one (join at45169p0 at45169p1 at45169p2 at45169p3)
theorem at45170 : batch kept 45170 2 = true := by decide +kernel
theorem tested45170 : Done 45170 45172 := lane at45170
theorem at45172p0 : part 45172 0 = true := by decide +kernel
theorem at45172p1 : part 45172 1 = true := by decide +kernel
theorem at45172p2 : part 45172 2 = true := by decide +kernel
theorem at45172p3 : part 45172 3 = true := by decide +kernel
theorem tested45172 : Done 45172 45173 := one (join at45172p0 at45172p1 at45172p2 at45172p3)
theorem at45173 : job kept 45173 = true := by decide +kernel
theorem tested45173 : Done 45173 45174 := one at45173
theorem at45174 : job kept 45174 = true := by decide +kernel
theorem tested45174 : Done 45174 45175 := one at45174
theorem at45175 : job kept 45175 = true := by decide +kernel
theorem tested45175 : Done 45175 45176 := one at45175
theorem at45176 : job kept 45176 = true := by decide +kernel
theorem tested45176 : Done 45176 45177 := one at45176
theorem at45177p0 : part 45177 0 = true := by decide +kernel
theorem at45177p1 : part 45177 1 = true := by decide +kernel
theorem at45177p2 : part 45177 2 = true := by decide +kernel
theorem at45177p3 : part 45177 3 = true := by decide +kernel
theorem tested45177 : Done 45177 45178 := one (join at45177p0 at45177p1 at45177p2 at45177p3)
theorem at45178 : job kept 45178 = true := by decide +kernel
theorem tested45178 : Done 45178 45179 := one at45178
theorem at45179 : job kept 45179 = true := by decide +kernel
theorem tested45179 : Done 45179 45180 := one at45179
theorem at45180 : job kept 45180 = true := by decide +kernel
theorem tested45180 : Done 45180 45181 := one at45180
theorem at45181 : job kept 45181 = true := by decide +kernel
theorem tested45181 : Done 45181 45182 := one at45181
theorem at45182 : batch kept 45182 2 = true := by decide +kernel
theorem tested45182 : Done 45182 45184 := lane at45182
theorem at45184p0 : part 45184 0 = true := by decide +kernel
theorem at45184p1 : part 45184 1 = true := by decide +kernel
theorem at45184p2 : part 45184 2 = true := by decide +kernel
theorem at45184p3 : part 45184 3 = true := by decide +kernel
theorem tested45184 : Done 45184 45185 := one (join at45184p0 at45184p1 at45184p2 at45184p3)
theorem at45185 : job kept 45185 = true := by decide +kernel
theorem tested45185 : Done 45185 45186 := one at45185
theorem at45186p0 : part 45186 0 = true := by decide +kernel
theorem at45186p1 : part 45186 1 = true := by decide +kernel
theorem at45186p2 : part 45186 2 = true := by decide +kernel
theorem at45186p3 : part 45186 3 = true := by decide +kernel
theorem tested45186 : Done 45186 45187 := one (join at45186p0 at45186p1 at45186p2 at45186p3)
theorem at45187 : job kept 45187 = true := by decide +kernel
theorem tested45187 : Done 45187 45188 := one at45187
theorem at45188 : batch kept 45188 2 = true := by decide +kernel
theorem tested45188 : Done 45188 45190 := lane at45188
theorem at45190 : job kept 45190 = true := by decide +kernel
theorem tested45190 : Done 45190 45191 := one at45190
theorem at45191 : job kept 45191 = true := by decide +kernel
theorem tested45191 : Done 45191 45192 := one at45191
theorem at45192 : job kept 45192 = true := by decide +kernel
theorem tested45192 : Done 45192 45193 := one at45192
theorem at45193p0 : part 45193 0 = true := by decide +kernel
theorem at45193p1 : part 45193 1 = true := by decide +kernel
theorem at45193p2 : part 45193 2 = true := by decide +kernel
theorem at45193p3 : part 45193 3 = true := by decide +kernel
theorem tested45193 : Done 45193 45194 := one (join at45193p0 at45193p1 at45193p2 at45193p3)
theorem at45194 : job kept 45194 = true := by decide +kernel
theorem tested45194 : Done 45194 45195 := one at45194
theorem at45195 : job kept 45195 = true := by decide +kernel
theorem tested45195 : Done 45195 45196 := one at45195
theorem at45196p0 : part 45196 0 = true := by decide +kernel
theorem at45196p1 : part 45196 1 = true := by decide +kernel
theorem at45196p2 : part 45196 2 = true := by decide +kernel
theorem at45196p3 : part 45196 3 = true := by decide +kernel
theorem tested45196 : Done 45196 45197 := one (join at45196p0 at45196p1 at45196p2 at45196p3)
theorem at45197 : batch kept 45197 2 = true := by decide +kernel
theorem tested45197 : Done 45197 45199 := lane at45197
theorem at45199 : job kept 45199 = true := by decide +kernel
theorem tested45199 : Done 45199 45200 := one at45199
theorem at45200 : job kept 45200 = true := by decide +kernel
theorem tested45200 : Done 45200 45201 := one at45200
theorem at45201p0 : part 45201 0 = true := by decide +kernel
theorem at45201p1 : part 45201 1 = true := by decide +kernel
theorem at45201p2 : part 45201 2 = true := by decide +kernel
theorem at45201p3 : part 45201 3 = true := by decide +kernel
theorem tested45201 : Done 45201 45202 := one (join at45201p0 at45201p1 at45201p2 at45201p3)
theorem at45202 : job kept 45202 = true := by decide +kernel
theorem tested45202 : Done 45202 45203 := one at45202
theorem at45203 : job kept 45203 = true := by decide +kernel
theorem tested45203 : Done 45203 45204 := one at45203
theorem at45204p0 : part 45204 0 = true := by decide +kernel
theorem at45204p1 : part 45204 1 = true := by decide +kernel
theorem at45204p2 : part 45204 2 = true := by decide +kernel
theorem at45204p3 : part 45204 3 = true := by decide +kernel
theorem tested45204 : Done 45204 45205 := one (join at45204p0 at45204p1 at45204p2 at45204p3)
theorem at45205 : job kept 45205 = true := by decide +kernel
theorem tested45205 : Done 45205 45206 := one at45205
theorem at45206 : batch kept 45206 2 = true := by decide +kernel
theorem tested45206 : Done 45206 45208 := lane at45206
theorem at45208p0 : part 45208 0 = true := by decide +kernel
theorem at45208p1 : part 45208 1 = true := by decide +kernel
theorem at45208p2 : part 45208 2 = true := by decide +kernel
theorem at45208p3 : part 45208 3 = true := by decide +kernel
theorem tested45208 : Done 45208 45209 := one (join at45208p0 at45208p1 at45208p2 at45208p3)
theorem at45209 : job kept 45209 = true := by decide +kernel
theorem tested45209 : Done 45209 45210 := one at45209
theorem at45210 : job kept 45210 = true := by decide +kernel
theorem tested45210 : Done 45210 45211 := one at45210
theorem at45211 : job kept 45211 = true := by decide +kernel
theorem tested45211 : Done 45211 45212 := one at45211
theorem at45212 : batch kept 45212 2 = true := by decide +kernel
theorem tested45212 : Done 45212 45214 := lane at45212
theorem at45214p0 : part 45214 0 = true := by decide +kernel
theorem at45214p1 : part 45214 1 = true := by decide +kernel
theorem at45214p2 : part 45214 2 = true := by decide +kernel
theorem at45214p3 : part 45214 3 = true := by decide +kernel
theorem tested45214 : Done 45214 45215 := one (join at45214p0 at45214p1 at45214p2 at45214p3)
theorem at45215 : job kept 45215 = true := by decide +kernel
theorem tested45215 : Done 45215 45216 := one at45215
theorem at45216 : job kept 45216 = true := by decide +kernel
theorem tested45216 : Done 45216 45217 := one at45216
theorem at45217p0 : part 45217 0 = true := by decide +kernel
theorem at45217p1 : part 45217 1 = true := by decide +kernel
theorem at45217p2 : part 45217 2 = true := by decide +kernel
theorem at45217p3 : part 45217 3 = true := by decide +kernel
theorem tested45217 : Done 45217 45218 := one (join at45217p0 at45217p1 at45217p2 at45217p3)
theorem at45218 : batch kept 45218 2 = true := by decide +kernel
theorem tested45218 : Done 45218 45220 := lane at45218
theorem at45220p0 : part 45220 0 = true := by decide +kernel
theorem at45220p1 : part 45220 1 = true := by decide +kernel
theorem at45220p2 : part 45220 2 = true := by decide +kernel
theorem at45220p3 : part 45220 3 = true := by decide +kernel
theorem tested45220 : Done 45220 45221 := one (join at45220p0 at45220p1 at45220p2 at45220p3)
theorem at45221 : job kept 45221 = true := by decide +kernel
theorem tested45221 : Done 45221 45222 := one at45221
theorem at45222 : job kept 45222 = true := by decide +kernel
theorem tested45222 : Done 45222 45223 := one at45222
theorem at45223 : batch kept 45223 2 = true := by decide +kernel
theorem tested45223 : Done 45223 45225 := lane at45223
theorem at45225 : job kept 45225 = true := by decide +kernel
theorem tested45225 : Done 45225 45226 := one at45225
theorem at45226p0 : part 45226 0 = true := by decide +kernel
theorem at45226p1 : part 45226 1 = true := by decide +kernel
theorem at45226p2 : part 45226 2 = true := by decide +kernel
theorem at45226p3 : part 45226 3 = true := by decide +kernel
theorem tested45226 : Done 45226 45227 := one (join at45226p0 at45226p1 at45226p2 at45226p3)
theorem at45227 : job kept 45227 = true := by decide +kernel
theorem tested45227 : Done 45227 45228 := one at45227
theorem at45228 : job kept 45228 = true := by decide +kernel
theorem tested45228 : Done 45228 45229 := one at45228
theorem at45229 : job kept 45229 = true := by decide +kernel
theorem tested45229 : Done 45229 45230 := one at45229
theorem at45230 : batch kept 45230 2 = true := by decide +kernel
theorem tested45230 : Done 45230 45232 := lane at45230
theorem at45232 : job kept 45232 = true := by decide +kernel
theorem tested45232 : Done 45232 45233 := one at45232
theorem at45233 : job kept 45233 = true := by decide +kernel
theorem tested45233 : Done 45233 45234 := one at45233
theorem at45234 : job kept 45234 = true := by decide +kernel
theorem tested45234 : Done 45234 45235 := one at45234
theorem at45235 : job kept 45235 = true := by decide +kernel
theorem tested45235 : Done 45235 45236 := one at45235
theorem at45236 : job kept 45236 = true := by decide +kernel
theorem tested45236 : Done 45236 45237 := one at45236
theorem at45237 : job kept 45237 = true := by decide +kernel
theorem tested45237 : Done 45237 45238 := one at45237
theorem at45238 : job kept 45238 = true := by decide +kernel
theorem tested45238 : Done 45238 45239 := one at45238
theorem at45239 : job kept 45239 = true := by decide +kernel
theorem tested45239 : Done 45239 45240 := one at45239
theorem at45240p0 : part 45240 0 = true := by decide +kernel
theorem at45240p1 : part 45240 1 = true := by decide +kernel
theorem at45240p2 : part 45240 2 = true := by decide +kernel
theorem at45240p3 : part 45240 3 = true := by decide +kernel
theorem tested45240 : Done 45240 45241 := one (join at45240p0 at45240p1 at45240p2 at45240p3)
theorem at45241p0 : part 45241 0 = true := by decide +kernel
theorem at45241p1 : part 45241 1 = true := by decide +kernel
theorem at45241p2 : part 45241 2 = true := by decide +kernel
theorem at45241p3 : part 45241 3 = true := by decide +kernel
theorem tested45241 : Done 45241 45242 := one (join at45241p0 at45241p1 at45241p2 at45241p3)
theorem at45242 : batch kept 45242 2 = true := by decide +kernel
theorem tested45242 : Done 45242 45244 := lane at45242
theorem at45244p0 : part 45244 0 = true := by decide +kernel
theorem at45244p1 : part 45244 1 = true := by decide +kernel
theorem at45244p2 : part 45244 2 = true := by decide +kernel
theorem at45244p3 : part 45244 3 = true := by decide +kernel
theorem tested45244 : Done 45244 45245 := one (join at45244p0 at45244p1 at45244p2 at45244p3)
theorem at45245 : job kept 45245 = true := by decide +kernel
theorem tested45245 : Done 45245 45246 := one at45245
theorem at45246 : job kept 45246 = true := by decide +kernel
theorem tested45246 : Done 45246 45247 := one at45246
theorem at45247 : job kept 45247 = true := by decide +kernel
theorem tested45247 : Done 45247 45248 := one at45247
theorem at45248 : job kept 45248 = true := by decide +kernel
theorem tested45248 : Done 45248 45249 := one at45248
theorem at45249p0 : part 45249 0 = true := by decide +kernel
theorem at45249p1 : part 45249 1 = true := by decide +kernel
theorem at45249p2 : part 45249 2 = true := by decide +kernel
theorem at45249p3 : part 45249 3 = true := by decide +kernel
theorem tested45249 : Done 45249 45250 := one (join at45249p0 at45249p1 at45249p2 at45249p3)
theorem at45250p0 : part 45250 0 = true := by decide +kernel
theorem at45250p1 : part 45250 1 = true := by decide +kernel
theorem at45250p2 : part 45250 2 = true := by decide +kernel
theorem at45250p3 : part 45250 3 = true := by decide +kernel
theorem tested45250 : Done 45250 45251 := one (join at45250p0 at45250p1 at45250p2 at45250p3)
theorem at45251 : job kept 45251 = true := by decide +kernel
theorem tested45251 : Done 45251 45252 := one at45251
theorem at45252 : job kept 45252 = true := by decide +kernel
theorem tested45252 : Done 45252 45253 := one at45252
theorem at45253 : job kept 45253 = true := by decide +kernel
theorem tested45253 : Done 45253 45254 := one at45253
theorem at45254 : batch kept 45254 2 = true := by decide +kernel
theorem tested45254 : Done 45254 45256 := lane at45254
theorem at45256p0 : part 45256 0 = true := by decide +kernel
theorem at45256p1 : part 45256 1 = true := by decide +kernel
theorem at45256p2 : part 45256 2 = true := by decide +kernel
theorem at45256p3 : part 45256 3 = true := by decide +kernel
theorem tested45256 : Done 45256 45257 := one (join at45256p0 at45256p1 at45256p2 at45256p3)
theorem at45257 : job kept 45257 = true := by decide +kernel
theorem tested45257 : Done 45257 45258 := one at45257
theorem at45258 : job kept 45258 = true := by decide +kernel
theorem tested45258 : Done 45258 45259 := one at45258
theorem at45259 : job kept 45259 = true := by decide +kernel
theorem tested45259 : Done 45259 45260 := one at45259
theorem at45260 : job kept 45260 = true := by decide +kernel
theorem tested45260 : Done 45260 45261 := one at45260
theorem at45261 : job kept 45261 = true := by decide +kernel
theorem tested45261 : Done 45261 45262 := one at45261
theorem at45262 : job kept 45262 = true := by decide +kernel
theorem tested45262 : Done 45262 45263 := one at45262
theorem at45263 : job kept 45263 = true := by decide +kernel
theorem tested45263 : Done 45263 45264 := one at45263
theorem at45264p0 : part 45264 0 = true := by decide +kernel
theorem at45264p1 : part 45264 1 = true := by decide +kernel
theorem at45264p2 : part 45264 2 = true := by decide +kernel
theorem at45264p3 : part 45264 3 = true := by decide +kernel
theorem tested45264 : Done 45264 45265 := one (join at45264p0 at45264p1 at45264p2 at45264p3)
theorem at45265p0 : part 45265 0 = true := by decide +kernel
theorem at45265p1 : part 45265 1 = true := by decide +kernel
theorem at45265p2 : part 45265 2 = true := by decide +kernel
theorem at45265p3 : part 45265 3 = true := by decide +kernel
theorem tested45265 : Done 45265 45266 := one (join at45265p0 at45265p1 at45265p2 at45265p3)
theorem at45266 : batch kept 45266 2 = true := by decide +kernel
theorem tested45266 : Done 45266 45268 := lane at45266
theorem at45268p0 : part 45268 0 = true := by decide +kernel
theorem at45268p1 : part 45268 1 = true := by decide +kernel
theorem at45268p2 : part 45268 2 = true := by decide +kernel
theorem at45268p3 : part 45268 3 = true := by decide +kernel
theorem tested45268 : Done 45268 45269 := one (join at45268p0 at45268p1 at45268p2 at45268p3)
theorem at45269 : job kept 45269 = true := by decide +kernel
theorem tested45269 : Done 45269 45270 := one at45269
theorem at45270 : job kept 45270 = true := by decide +kernel
theorem tested45270 : Done 45270 45271 := one at45270
theorem at45271 : job kept 45271 = true := by decide +kernel
theorem tested45271 : Done 45271 45272 := one at45271
theorem at45272 : job kept 45272 = true := by decide +kernel
theorem tested45272 : Done 45272 45273 := one at45272
theorem at45273 : job kept 45273 = true := by decide +kernel
theorem tested45273 : Done 45273 45274 := one at45273
theorem at45274 : job kept 45274 = true := by decide +kernel
theorem tested45274 : Done 45274 45275 := one at45274
theorem at45275 : job kept 45275 = true := by decide +kernel
theorem tested45275 : Done 45275 45276 := one at45275
theorem at45276 : job kept 45276 = true := by decide +kernel
theorem tested45276 : Done 45276 45277 := one at45276
theorem at45277 : job kept 45277 = true := by decide +kernel
theorem tested45277 : Done 45277 45278 := one at45277
theorem at45278 : batch kept 45278 2 = true := by decide +kernel
theorem tested45278 : Done 45278 45280 := lane at45278
theorem at45280p0 : part 45280 0 = true := by decide +kernel
theorem at45280p1 : part 45280 1 = true := by decide +kernel
theorem at45280p2 : part 45280 2 = true := by decide +kernel
theorem at45280p3 : part 45280 3 = true := by decide +kernel
theorem tested45280 : Done 45280 45281 := one (join at45280p0 at45280p1 at45280p2 at45280p3)

theorem page45074 : Done 45074 45281 :=
  (pair (pair (pair (pair (pair (pair (pair tested45074 tested45075) (pair tested45076 (pair tested45077 tested45079))) (pair (pair tested45080 (pair tested45081 tested45082)) (pair tested45083 (pair tested45084 tested45085)))) (pair (pair (pair tested45086 tested45088) (pair tested45089 (pair tested45090 tested45091))) (pair (pair tested45092 (pair tested45094 tested45095)) (pair tested45096 (pair tested45097 tested45098))))) (pair (pair (pair (pair tested45100 tested45101) (pair tested45103 (pair tested45104 tested45105))) (pair (pair tested45106 (pair tested45107 tested45108)) (pair tested45109 (pair tested45110 tested45112)))) (pair (pair (pair tested45113 (pair tested45114 tested45115)) (pair tested45116 (pair tested45117 tested45118))) (pair (pair tested45119 (pair tested45120 tested45121)) (pair tested45122 (pair tested45124 tested45125)))))) (pair (pair (pair (pair (pair tested45126 tested45127) (pair tested45129 (pair tested45130 tested45131))) (pair (pair tested45132 (pair tested45133 tested45135)) (pair tested45136 (pair tested45137 tested45138)))) (pair (pair (pair tested45139 (pair tested45140 tested45141)) (pair tested45142 (pair tested45143 tested45144))) (pair (pair tested45145 (pair tested45146 tested45148)) (pair tested45149 (pair tested45150 tested45151))))) (pair (pair (pair (pair tested45152 tested45153) (pair tested45154 (pair tested45155 tested45156))) (pair (pair tested45157 (pair tested45159 tested45160)) (pair tested45161 (pair tested45162 tested45163)))) (pair (pair (pair tested45164 (pair tested45165 tested45166)) (pair tested45167 (pair tested45168 tested45169))) (pair (pair tested45170 (pair tested45172 tested45173)) (pair tested45174 (pair tested45175 tested45176))))))) (pair (pair (pair (pair (pair (pair tested45177 tested45178) (pair tested45179 (pair tested45180 tested45181))) (pair (pair tested45182 (pair tested45184 tested45185)) (pair tested45186 (pair tested45187 tested45188)))) (pair (pair (pair tested45190 (pair tested45191 tested45192)) (pair tested45193 (pair tested45194 tested45195))) (pair (pair tested45196 (pair tested45197 tested45199)) (pair tested45200 (pair tested45201 tested45202))))) (pair (pair (pair (pair tested45203 tested45204) (pair tested45205 (pair tested45206 tested45208))) (pair (pair tested45209 (pair tested45210 tested45211)) (pair tested45212 (pair tested45214 tested45215)))) (pair (pair (pair tested45216 (pair tested45217 tested45218)) (pair tested45220 (pair tested45221 tested45222))) (pair (pair tested45223 (pair tested45225 tested45226)) (pair tested45227 (pair tested45228 tested45229)))))) (pair (pair (pair (pair (pair tested45230 tested45232) (pair tested45233 (pair tested45234 tested45235))) (pair (pair tested45236 (pair tested45237 tested45238)) (pair tested45239 (pair tested45240 tested45241)))) (pair (pair (pair tested45242 (pair tested45244 tested45245)) (pair tested45246 (pair tested45247 tested45248))) (pair (pair tested45249 (pair tested45250 tested45251)) (pair tested45252 (pair tested45253 tested45254))))) (pair (pair (pair (pair tested45256 tested45257) (pair tested45258 (pair tested45259 tested45260))) (pair (pair tested45261 (pair tested45262 tested45263)) (pair tested45264 (pair tested45265 tested45266)))) (pair (pair (pair tested45268 (pair tested45269 tested45270)) (pair tested45271 (pair tested45272 tested45273))) (pair (pair tested45274 (pair tested45275 tested45276)) (pair tested45277 (pair tested45278 tested45280))))))))

end A366724.Junco
#print axioms A366724.Junco.page45074
