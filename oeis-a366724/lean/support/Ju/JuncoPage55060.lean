import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at55060p0 : part 55060 0 = true := by decide +kernel
theorem at55060p1 : part 55060 1 = true := by decide +kernel
theorem at55060p2 : part 55060 2 = true := by decide +kernel
theorem at55060p3 : part 55060 3 = true := by decide +kernel
theorem tested55060 : Done 55060 55061 := one (join at55060p0 at55060p1 at55060p2 at55060p3)
theorem at55061 : batch kept 55061 2 = true := by decide +kernel
theorem tested55061 : Done 55061 55063 := lane at55061
theorem at55063 : job kept 55063 = true := by decide +kernel
theorem tested55063 : Done 55063 55064 := one at55063
theorem at55064 : job kept 55064 = true := by decide +kernel
theorem tested55064 : Done 55064 55065 := one at55064
theorem at55065 : job kept 55065 = true := by decide +kernel
theorem tested55065 : Done 55065 55066 := one at55065
theorem at55066 : job kept 55066 = true := by decide +kernel
theorem tested55066 : Done 55066 55067 := one at55066
theorem at55067 : job kept 55067 = true := by decide +kernel
theorem tested55067 : Done 55067 55068 := one at55067
theorem at55068 : job kept 55068 = true := by decide +kernel
theorem tested55068 : Done 55068 55069 := one at55068
theorem at55069 : job kept 55069 = true := by decide +kernel
theorem tested55069 : Done 55069 55070 := one at55069
theorem at55070 : job kept 55070 = true := by decide +kernel
theorem tested55070 : Done 55070 55071 := one at55070
theorem at55071 : job kept 55071 = true := by decide +kernel
theorem tested55071 : Done 55071 55072 := one at55071
theorem at55072 : job kept 55072 = true := by decide +kernel
theorem tested55072 : Done 55072 55073 := one at55072
theorem at55073 : job kept 55073 = true := by decide +kernel
theorem tested55073 : Done 55073 55074 := one at55073
theorem at55074 : job kept 55074 = true := by decide +kernel
theorem tested55074 : Done 55074 55075 := one at55074
theorem at55075 : job kept 55075 = true := by decide +kernel
theorem tested55075 : Done 55075 55076 := one at55075
theorem at55076 : batch kept 55076 2 = true := by decide +kernel
theorem tested55076 : Done 55076 55078 := lane at55076
theorem at55078 : job kept 55078 = true := by decide +kernel
theorem tested55078 : Done 55078 55079 := one at55078
theorem at55079 : job kept 55079 = true := by decide +kernel
theorem tested55079 : Done 55079 55080 := one at55079
theorem at55080 : job kept 55080 = true := by decide +kernel
theorem tested55080 : Done 55080 55081 := one at55080
theorem at55081p0 : part 55081 0 = true := by decide +kernel
theorem at55081p1 : part 55081 1 = true := by decide +kernel
theorem at55081p2 : part 55081 2 = true := by decide +kernel
theorem at55081p3 : part 55081 3 = true := by decide +kernel
theorem tested55081 : Done 55081 55082 := one (join at55081p0 at55081p1 at55081p2 at55081p3)
theorem at55082 : batch kept 55082 2 = true := by decide +kernel
theorem tested55082 : Done 55082 55084 := lane at55082
theorem at55084p0 : part 55084 0 = true := by decide +kernel
theorem at55084p1 : part 55084 1 = true := by decide +kernel
theorem at55084p2 : part 55084 2 = true := by decide +kernel
theorem at55084p3 : part 55084 3 = true := by decide +kernel
theorem tested55084 : Done 55084 55085 := one (join at55084p0 at55084p1 at55084p2 at55084p3)
theorem at55085 : job kept 55085 = true := by decide +kernel
theorem tested55085 : Done 55085 55086 := one at55085
theorem at55086 : job kept 55086 = true := by decide +kernel
theorem tested55086 : Done 55086 55087 := one at55086
theorem at55087 : batch kept 55087 2 = true := by decide +kernel
theorem tested55087 : Done 55087 55089 := lane at55087
theorem at55089p0 : part 55089 0 = true := by decide +kernel
theorem at55089p1 : part 55089 1 = true := by decide +kernel
theorem at55089p2 : part 55089 2 = true := by decide +kernel
theorem at55089p3 : part 55089 3 = true := by decide +kernel
theorem tested55089 : Done 55089 55090 := one (join at55089p0 at55089p1 at55089p2 at55089p3)
theorem at55090 : job kept 55090 = true := by decide +kernel
theorem tested55090 : Done 55090 55091 := one at55090
theorem at55091 : job kept 55091 = true := by decide +kernel
theorem tested55091 : Done 55091 55092 := one at55091
theorem at55092 : job kept 55092 = true := by decide +kernel
theorem tested55092 : Done 55092 55093 := one at55092
theorem at55093 : batch kept 55093 2 = true := by decide +kernel
theorem tested55093 : Done 55093 55095 := lane at55093
theorem at55095 : job kept 55095 = true := by decide +kernel
theorem tested55095 : Done 55095 55096 := one at55095
theorem at55096p0 : part 55096 0 = true := by decide +kernel
theorem at55096p1 : part 55096 1 = true := by decide +kernel
theorem at55096p2 : part 55096 2 = true := by decide +kernel
theorem at55096p3 : part 55096 3 = true := by decide +kernel
theorem tested55096 : Done 55096 55097 := one (join at55096p0 at55096p1 at55096p2 at55096p3)
theorem at55097 : job kept 55097 = true := by decide +kernel
theorem tested55097 : Done 55097 55098 := one at55097
theorem at55098 : job kept 55098 = true := by decide +kernel
theorem tested55098 : Done 55098 55099 := one at55098
theorem at55099 : job kept 55099 = true := by decide +kernel
theorem tested55099 : Done 55099 55100 := one at55099
theorem at55100 : batch kept 55100 2 = true := by decide +kernel
theorem tested55100 : Done 55100 55102 := lane at55100
theorem at55102 : batch kept 55102 2 = true := by decide +kernel
theorem tested55102 : Done 55102 55104 := lane at55102
theorem at55104 : job kept 55104 = true := by decide +kernel
theorem tested55104 : Done 55104 55105 := one at55104
theorem at55105p0 : part 55105 0 = true := by decide +kernel
theorem at55105p1 : part 55105 1 = true := by decide +kernel
theorem at55105p2 : part 55105 2 = true := by decide +kernel
theorem at55105p3 : part 55105 3 = true := by decide +kernel
theorem tested55105 : Done 55105 55106 := one (join at55105p0 at55105p1 at55105p2 at55105p3)
theorem at55106 : batch kept 55106 2 = true := by decide +kernel
theorem tested55106 : Done 55106 55108 := lane at55106
theorem at55108 : job kept 55108 = true := by decide +kernel
theorem tested55108 : Done 55108 55109 := one at55108
theorem at55109 : job kept 55109 = true := by decide +kernel
theorem tested55109 : Done 55109 55110 := one at55109
theorem at55110 : job kept 55110 = true := by decide +kernel
theorem tested55110 : Done 55110 55111 := one at55110
theorem at55111 : job kept 55111 = true := by decide +kernel
theorem tested55111 : Done 55111 55112 := one at55111
theorem at55112 : job kept 55112 = true := by decide +kernel
theorem tested55112 : Done 55112 55113 := one at55112
theorem at55113 : job kept 55113 = true := by decide +kernel
theorem tested55113 : Done 55113 55114 := one at55113
theorem at55114 : job kept 55114 = true := by decide +kernel
theorem tested55114 : Done 55114 55115 := one at55114
theorem at55115 : job kept 55115 = true := by decide +kernel
theorem tested55115 : Done 55115 55116 := one at55115
theorem at55116 : job kept 55116 = true := by decide +kernel
theorem tested55116 : Done 55116 55117 := one at55116
theorem at55117 : batch kept 55117 2 = true := by decide +kernel
theorem tested55117 : Done 55117 55119 := lane at55117
theorem at55119 : job kept 55119 = true := by decide +kernel
theorem tested55119 : Done 55119 55120 := one at55119
theorem at55120p0 : part 55120 0 = true := by decide +kernel
theorem at55120p1 : part 55120 1 = true := by decide +kernel
theorem at55120p2 : part 55120 2 = true := by decide +kernel
theorem at55120p3 : part 55120 3 = true := by decide +kernel
theorem tested55120 : Done 55120 55121 := one (join at55120p0 at55120p1 at55120p2 at55120p3)
theorem at55121 : job kept 55121 = true := by decide +kernel
theorem tested55121 : Done 55121 55122 := one at55121
theorem at55122 : job kept 55122 = true := by decide +kernel
theorem tested55122 : Done 55122 55123 := one at55122
theorem at55123 : job kept 55123 = true := by decide +kernel
theorem tested55123 : Done 55123 55124 := one at55123
theorem at55124 : job kept 55124 = true := by decide +kernel
theorem tested55124 : Done 55124 55125 := one at55124
theorem at55125 : job kept 55125 = true := by decide +kernel
theorem tested55125 : Done 55125 55126 := one at55125
theorem at55126p0 : part 55126 0 = true := by decide +kernel
theorem at55126p1 : part 55126 1 = true := by decide +kernel
theorem at55126p2 : part 55126 2 = true := by decide +kernel
theorem at55126p3 : part 55126 3 = true := by decide +kernel
theorem tested55126 : Done 55126 55127 := one (join at55126p0 at55126p1 at55126p2 at55126p3)
theorem at55127 : batch kept 55127 2 = true := by decide +kernel
theorem tested55127 : Done 55127 55129 := lane at55127
theorem at55129p0 : part 55129 0 = true := by decide +kernel
theorem at55129p1 : part 55129 1 = true := by decide +kernel
theorem at55129p2 : part 55129 2 = true := by decide +kernel
theorem at55129p3 : part 55129 3 = true := by decide +kernel
theorem tested55129 : Done 55129 55130 := one (join at55129p0 at55129p1 at55129p2 at55129p3)
theorem at55130 : job kept 55130 = true := by decide +kernel
theorem tested55130 : Done 55130 55131 := one at55130
theorem at55131 : job kept 55131 = true := by decide +kernel
theorem tested55131 : Done 55131 55132 := one at55131
theorem at55132 : job kept 55132 = true := by decide +kernel
theorem tested55132 : Done 55132 55133 := one at55132
theorem at55133 : job kept 55133 = true := by decide +kernel
theorem tested55133 : Done 55133 55134 := one at55133
theorem at55134 : job kept 55134 = true := by decide +kernel
theorem tested55134 : Done 55134 55135 := one at55134
theorem at55135 : job kept 55135 = true := by decide +kernel
theorem tested55135 : Done 55135 55136 := one at55135
theorem at55136 : job kept 55136 = true := by decide +kernel
theorem tested55136 : Done 55136 55137 := one at55136
theorem at55137 : job kept 55137 = true := by decide +kernel
theorem tested55137 : Done 55137 55138 := one at55137
theorem at55138 : job kept 55138 = true := by decide +kernel
theorem tested55138 : Done 55138 55139 := one at55138
theorem at55139 : job kept 55139 = true := by decide +kernel
theorem tested55139 : Done 55139 55140 := one at55139
theorem at55140p0 : part 55140 0 = true := by decide +kernel
theorem at55140p1 : part 55140 1 = true := by decide +kernel
theorem at55140p2 : part 55140 2 = true := by decide +kernel
theorem at55140p3 : part 55140 3 = true := by decide +kernel
theorem tested55140 : Done 55140 55141 := one (join at55140p0 at55140p1 at55140p2 at55140p3)
theorem at55141 : job kept 55141 = true := by decide +kernel
theorem tested55141 : Done 55141 55142 := one at55141
theorem at55142 : batch kept 55142 2 = true := by decide +kernel
theorem tested55142 : Done 55142 55144 := lane at55142
theorem at55144p0 : part 55144 0 = true := by decide +kernel
theorem at55144p1 : part 55144 1 = true := by decide +kernel
theorem at55144p2 : part 55144 2 = true := by decide +kernel
theorem at55144p3 : part 55144 3 = true := by decide +kernel
theorem tested55144 : Done 55144 55145 := one (join at55144p0 at55144p1 at55144p2 at55144p3)
theorem at55145 : job kept 55145 = true := by decide +kernel
theorem tested55145 : Done 55145 55146 := one at55145
theorem at55146 : job kept 55146 = true := by decide +kernel
theorem tested55146 : Done 55146 55147 := one at55146
theorem at55147 : job kept 55147 = true := by decide +kernel
theorem tested55147 : Done 55147 55148 := one at55147
theorem at55148 : batch kept 55148 2 = true := by decide +kernel
theorem tested55148 : Done 55148 55150 := lane at55148
theorem at55150 : job kept 55150 = true := by decide +kernel
theorem tested55150 : Done 55150 55151 := one at55150
theorem at55151 : job kept 55151 = true := by decide +kernel
theorem tested55151 : Done 55151 55152 := one at55151
theorem at55152 : job kept 55152 = true := by decide +kernel
theorem tested55152 : Done 55152 55153 := one at55152
theorem at55153 : job kept 55153 = true := by decide +kernel
theorem tested55153 : Done 55153 55154 := one at55153
theorem at55154 : job kept 55154 = true := by decide +kernel
theorem tested55154 : Done 55154 55155 := one at55154
theorem at55155 : job kept 55155 = true := by decide +kernel
theorem tested55155 : Done 55155 55156 := one at55155
theorem at55156p0 : part 55156 0 = true := by decide +kernel
theorem at55156p1 : part 55156 1 = true := by decide +kernel
theorem at55156p2 : part 55156 2 = true := by decide +kernel
theorem at55156p3 : part 55156 3 = true := by decide +kernel
theorem tested55156 : Done 55156 55157 := one (join at55156p0 at55156p1 at55156p2 at55156p3)
theorem at55157 : batch kept 55157 2 = true := by decide +kernel
theorem tested55157 : Done 55157 55159 := lane at55157
theorem at55159 : job kept 55159 = true := by decide +kernel
theorem tested55159 : Done 55159 55160 := one at55159
theorem at55160 : job kept 55160 = true := by decide +kernel
theorem tested55160 : Done 55160 55161 := one at55160
theorem at55161p0 : part 55161 0 = true := by decide +kernel
theorem at55161p1 : part 55161 1 = true := by decide +kernel
theorem at55161p2 : part 55161 2 = true := by decide +kernel
theorem at55161p3 : part 55161 3 = true := by decide +kernel
theorem tested55161 : Done 55161 55162 := one (join at55161p0 at55161p1 at55161p2 at55161p3)
theorem at55162 : job kept 55162 = true := by decide +kernel
theorem tested55162 : Done 55162 55163 := one at55162
theorem at55163 : job kept 55163 = true := by decide +kernel
theorem tested55163 : Done 55163 55164 := one at55163
theorem at55164 : job kept 55164 = true := by decide +kernel
theorem tested55164 : Done 55164 55165 := one at55164
theorem at55165 : job kept 55165 = true := by decide +kernel
theorem tested55165 : Done 55165 55166 := one at55165
theorem at55166 : batch kept 55166 2 = true := by decide +kernel
theorem tested55166 : Done 55166 55168 := lane at55166
theorem at55168p0 : part 55168 0 = true := by decide +kernel
theorem at55168p1 : part 55168 1 = true := by decide +kernel
theorem at55168p2 : part 55168 2 = true := by decide +kernel
theorem at55168p3 : part 55168 3 = true := by decide +kernel
theorem tested55168 : Done 55168 55169 := one (join at55168p0 at55168p1 at55168p2 at55168p3)
theorem at55169 : job kept 55169 = true := by decide +kernel
theorem tested55169 : Done 55169 55170 := one at55169
theorem at55170 : job kept 55170 = true := by decide +kernel
theorem tested55170 : Done 55170 55171 := one at55170
theorem at55171 : job kept 55171 = true := by decide +kernel
theorem tested55171 : Done 55171 55172 := one at55171
theorem at55172 : batch kept 55172 2 = true := by decide +kernel
theorem tested55172 : Done 55172 55174 := lane at55172
theorem at55174 : job kept 55174 = true := by decide +kernel
theorem tested55174 : Done 55174 55175 := one at55174
theorem at55175 : job kept 55175 = true := by decide +kernel
theorem tested55175 : Done 55175 55176 := one at55175
theorem at55176p0 : part 55176 0 = true := by decide +kernel
theorem at55176p1 : part 55176 1 = true := by decide +kernel
theorem at55176p2 : part 55176 2 = true := by decide +kernel
theorem at55176p3 : part 55176 3 = true := by decide +kernel
theorem tested55176 : Done 55176 55177 := one (join at55176p0 at55176p1 at55176p2 at55176p3)
theorem at55177 : job kept 55177 = true := by decide +kernel
theorem tested55177 : Done 55177 55178 := one at55177
theorem at55178 : batch kept 55178 2 = true := by decide +kernel
theorem tested55178 : Done 55178 55180 := lane at55178
theorem at55180p0 : part 55180 0 = true := by decide +kernel
theorem at55180p1 : part 55180 1 = true := by decide +kernel
theorem at55180p2 : part 55180 2 = true := by decide +kernel
theorem at55180p3 : part 55180 3 = true := by decide +kernel
theorem tested55180 : Done 55180 55181 := one (join at55180p0 at55180p1 at55180p2 at55180p3)
theorem at55181 : batch kept 55181 2 = true := by decide +kernel
theorem tested55181 : Done 55181 55183 := lane at55181
theorem at55183 : job kept 55183 = true := by decide +kernel
theorem tested55183 : Done 55183 55184 := one at55183
theorem at55184 : job kept 55184 = true := by decide +kernel
theorem tested55184 : Done 55184 55185 := one at55184
theorem at55185 : job kept 55185 = true := by decide +kernel
theorem tested55185 : Done 55185 55186 := one at55185
theorem at55186 : job kept 55186 = true := by decide +kernel
theorem tested55186 : Done 55186 55187 := one at55186
theorem at55187 : batch kept 55187 2 = true := by decide +kernel
theorem tested55187 : Done 55187 55189 := lane at55187
theorem at55189 : job kept 55189 = true := by decide +kernel
theorem tested55189 : Done 55189 55190 := one at55189
theorem at55190 : batch kept 55190 2 = true := by decide +kernel
theorem tested55190 : Done 55190 55192 := lane at55190
theorem at55192 : job kept 55192 = true := by decide +kernel
theorem tested55192 : Done 55192 55193 := one at55192
theorem at55193 : job kept 55193 = true := by decide +kernel
theorem tested55193 : Done 55193 55194 := one at55193
theorem at55194 : job kept 55194 = true := by decide +kernel
theorem tested55194 : Done 55194 55195 := one at55194
theorem at55195 : job kept 55195 = true := by decide +kernel
theorem tested55195 : Done 55195 55196 := one at55195
theorem at55196 : job kept 55196 = true := by decide +kernel
theorem tested55196 : Done 55196 55197 := one at55196
theorem at55197 : job kept 55197 = true := by decide +kernel
theorem tested55197 : Done 55197 55198 := one at55197
theorem at55198 : job kept 55198 = true := by decide +kernel
theorem tested55198 : Done 55198 55199 := one at55198
theorem at55199 : job kept 55199 = true := by decide +kernel
theorem tested55199 : Done 55199 55200 := one at55199
theorem at55200 : job kept 55200 = true := by decide +kernel
theorem tested55200 : Done 55200 55201 := one at55200
theorem at55201p0 : part 55201 0 = true := by decide +kernel
theorem at55201p1 : part 55201 1 = true := by decide +kernel
theorem at55201p2 : part 55201 2 = true := by decide +kernel
theorem at55201p3 : part 55201 3 = true := by decide +kernel
theorem tested55201 : Done 55201 55202 := one (join at55201p0 at55201p1 at55201p2 at55201p3)
theorem at55202 : batch kept 55202 2 = true := by decide +kernel
theorem tested55202 : Done 55202 55204 := lane at55202
theorem at55204p0 : part 55204 0 = true := by decide +kernel
theorem at55204p1 : part 55204 1 = true := by decide +kernel
theorem at55204p2 : part 55204 2 = true := by decide +kernel
theorem at55204p3 : part 55204 3 = true := by decide +kernel
theorem tested55204 : Done 55204 55205 := one (join at55204p0 at55204p1 at55204p2 at55204p3)
theorem at55205 : batch kept 55205 2 = true := by decide +kernel
theorem tested55205 : Done 55205 55207 := lane at55205
theorem at55207 : batch kept 55207 2 = true := by decide +kernel
theorem tested55207 : Done 55207 55209 := lane at55207
theorem at55209 : job kept 55209 = true := by decide +kernel
theorem tested55209 : Done 55209 55210 := one at55209
theorem at55210p0 : part 55210 0 = true := by decide +kernel
theorem at55210p1 : part 55210 1 = true := by decide +kernel
theorem at55210p2 : part 55210 2 = true := by decide +kernel
theorem at55210p3 : part 55210 3 = true := by decide +kernel
theorem tested55210 : Done 55210 55211 := one (join at55210p0 at55210p1 at55210p2 at55210p3)
theorem at55211 : job kept 55211 = true := by decide +kernel
theorem tested55211 : Done 55211 55212 := one at55211
theorem at55212 : job kept 55212 = true := by decide +kernel
theorem tested55212 : Done 55212 55213 := one at55212
theorem at55213 : batch kept 55213 2 = true := by decide +kernel
theorem tested55213 : Done 55213 55215 := lane at55213
theorem at55215 : job kept 55215 = true := by decide +kernel
theorem tested55215 : Done 55215 55216 := one at55215
theorem at55216p0 : part 55216 0 = true := by decide +kernel
theorem at55216p1 : part 55216 1 = true := by decide +kernel
theorem at55216p2 : part 55216 2 = true := by decide +kernel
theorem at55216p3 : part 55216 3 = true := by decide +kernel
theorem tested55216 : Done 55216 55217 := one (join at55216p0 at55216p1 at55216p2 at55216p3)
theorem at55217 : job kept 55217 = true := by decide +kernel
theorem tested55217 : Done 55217 55218 := one at55217
theorem at55218 : job kept 55218 = true := by decide +kernel
theorem tested55218 : Done 55218 55219 := one at55218
theorem at55219 : job kept 55219 = true := by decide +kernel
theorem tested55219 : Done 55219 55220 := one at55219
theorem at55220 : batch kept 55220 2 = true := by decide +kernel
theorem tested55220 : Done 55220 55222 := lane at55220
theorem at55222 : job kept 55222 = true := by decide +kernel
theorem tested55222 : Done 55222 55223 := one at55222
theorem at55223 : job kept 55223 = true := by decide +kernel
theorem tested55223 : Done 55223 55224 := one at55223
theorem at55224p0 : part 55224 0 = true := by decide +kernel
theorem at55224p1 : part 55224 1 = true := by decide +kernel
theorem at55224p2 : part 55224 2 = true := by decide +kernel
theorem at55224p3 : part 55224 3 = true := by decide +kernel
theorem tested55224 : Done 55224 55225 := one (join at55224p0 at55224p1 at55224p2 at55224p3)
theorem at55225p0 : part 55225 0 = true := by decide +kernel
theorem at55225p1 : part 55225 1 = true := by decide +kernel
theorem at55225p2 : part 55225 2 = true := by decide +kernel
theorem at55225p3 : part 55225 3 = true := by decide +kernel
theorem tested55225 : Done 55225 55226 := one (join at55225p0 at55225p1 at55225p2 at55225p3)
theorem at55226 : batch kept 55226 2 = true := by decide +kernel
theorem tested55226 : Done 55226 55228 := lane at55226
theorem at55228 : job kept 55228 = true := by decide +kernel
theorem tested55228 : Done 55228 55229 := one at55228
theorem at55229 : job kept 55229 = true := by decide +kernel
theorem tested55229 : Done 55229 55230 := one at55229
theorem at55230 : job kept 55230 = true := by decide +kernel
theorem tested55230 : Done 55230 55231 := one at55230
theorem at55231 : job kept 55231 = true := by decide +kernel
theorem tested55231 : Done 55231 55232 := one at55231
theorem at55232 : job kept 55232 = true := by decide +kernel
theorem tested55232 : Done 55232 55233 := one at55232
theorem at55233 : job kept 55233 = true := by decide +kernel
theorem tested55233 : Done 55233 55234 := one at55233
theorem at55234 : job kept 55234 = true := by decide +kernel
theorem tested55234 : Done 55234 55235 := one at55234
theorem at55235 : job kept 55235 = true := by decide +kernel
theorem tested55235 : Done 55235 55236 := one at55235
theorem at55236p0 : part 55236 0 = true := by decide +kernel
theorem at55236p1 : part 55236 1 = true := by decide +kernel
theorem at55236p2 : part 55236 2 = true := by decide +kernel
theorem at55236p3 : part 55236 3 = true := by decide +kernel
theorem tested55236 : Done 55236 55237 := one (join at55236p0 at55236p1 at55236p2 at55236p3)
theorem at55237 : batch kept 55237 2 = true := by decide +kernel
theorem tested55237 : Done 55237 55239 := lane at55237
theorem at55239 : job kept 55239 = true := by decide +kernel
theorem tested55239 : Done 55239 55240 := one at55239
theorem at55240 : job kept 55240 = true := by decide +kernel
theorem tested55240 : Done 55240 55241 := one at55240
theorem at55241 : job kept 55241 = true := by decide +kernel
theorem tested55241 : Done 55241 55242 := one at55241
theorem at55242 : job kept 55242 = true := by decide +kernel
theorem tested55242 : Done 55242 55243 := one at55242
theorem at55243 : job kept 55243 = true := by decide +kernel
theorem tested55243 : Done 55243 55244 := one at55243
theorem at55244 : batch kept 55244 2 = true := by decide +kernel
theorem tested55244 : Done 55244 55246 := lane at55244
theorem at55246p0 : part 55246 0 = true := by decide +kernel
theorem at55246p1 : part 55246 1 = true := by decide +kernel
theorem at55246p2 : part 55246 2 = true := by decide +kernel
theorem at55246p3 : part 55246 3 = true := by decide +kernel
theorem tested55246 : Done 55246 55247 := one (join at55246p0 at55246p1 at55246p2 at55246p3)
theorem at55247 : batch kept 55247 2 = true := by decide +kernel
theorem tested55247 : Done 55247 55249 := lane at55247
theorem at55249p0 : part 55249 0 = true := by decide +kernel
theorem at55249p1 : part 55249 1 = true := by decide +kernel
theorem at55249p2 : part 55249 2 = true := by decide +kernel
theorem at55249p3 : part 55249 3 = true := by decide +kernel
theorem tested55249 : Done 55249 55250 := one (join at55249p0 at55249p1 at55249p2 at55249p3)
theorem at55250 : batch kept 55250 2 = true := by decide +kernel
theorem tested55250 : Done 55250 55252 := lane at55250
theorem at55252p0 : part 55252 0 = true := by decide +kernel
theorem at55252p1 : part 55252 1 = true := by decide +kernel
theorem at55252p2 : part 55252 2 = true := by decide +kernel
theorem at55252p3 : part 55252 3 = true := by decide +kernel
theorem tested55252 : Done 55252 55253 := one (join at55252p0 at55252p1 at55252p2 at55252p3)
theorem at55253 : batch kept 55253 2 = true := by decide +kernel
theorem tested55253 : Done 55253 55255 := lane at55253
theorem at55255 : job kept 55255 = true := by decide +kernel
theorem tested55255 : Done 55255 55256 := one at55255
theorem at55256 : job kept 55256 = true := by decide +kernel
theorem tested55256 : Done 55256 55257 := one at55256
theorem at55257 : job kept 55257 = true := by decide +kernel
theorem tested55257 : Done 55257 55258 := one at55257
theorem at55258 : job kept 55258 = true := by decide +kernel
theorem tested55258 : Done 55258 55259 := one at55258
theorem at55259 : job kept 55259 = true := by decide +kernel
theorem tested55259 : Done 55259 55260 := one at55259
theorem at55260 : job kept 55260 = true := by decide +kernel
theorem tested55260 : Done 55260 55261 := one at55260
theorem at55261 : job kept 55261 = true := by decide +kernel
theorem tested55261 : Done 55261 55262 := one at55261
theorem at55262 : batch kept 55262 2 = true := by decide +kernel
theorem tested55262 : Done 55262 55264 := lane at55262
theorem at55264p0 : part 55264 0 = true := by decide +kernel
theorem at55264p1 : part 55264 1 = true := by decide +kernel
theorem at55264p2 : part 55264 2 = true := by decide +kernel
theorem at55264p3 : part 55264 3 = true := by decide +kernel
theorem tested55264 : Done 55264 55265 := one (join at55264p0 at55264p1 at55264p2 at55264p3)
theorem at55265 : job kept 55265 = true := by decide +kernel
theorem tested55265 : Done 55265 55266 := one at55265
theorem at55266 : job kept 55266 = true := by decide +kernel
theorem tested55266 : Done 55266 55267 := one at55266
theorem at55267 : batch kept 55267 2 = true := by decide +kernel
theorem tested55267 : Done 55267 55269 := lane at55267
theorem at55269 : job kept 55269 = true := by decide +kernel
theorem tested55269 : Done 55269 55270 := one at55269
theorem at55270 : job kept 55270 = true := by decide +kernel
theorem tested55270 : Done 55270 55271 := one at55270
theorem at55271 : batch kept 55271 2 = true := by decide +kernel
theorem tested55271 : Done 55271 55273 := lane at55271
theorem at55273p0 : part 55273 0 = true := by decide +kernel
theorem at55273p1 : part 55273 1 = true := by decide +kernel
theorem at55273p2 : part 55273 2 = true := by decide +kernel
theorem at55273p3 : part 55273 3 = true := by decide +kernel
theorem tested55273 : Done 55273 55274 := one (join at55273p0 at55273p1 at55273p2 at55273p3)
theorem at55274 : batch kept 55274 2 = true := by decide +kernel
theorem tested55274 : Done 55274 55276 := lane at55274
theorem at55276p0 : part 55276 0 = true := by decide +kernel
theorem at55276p1 : part 55276 1 = true := by decide +kernel
theorem at55276p2 : part 55276 2 = true := by decide +kernel
theorem at55276p3 : part 55276 3 = true := by decide +kernel
theorem tested55276 : Done 55276 55277 := one (join at55276p0 at55276p1 at55276p2 at55276p3)
theorem at55277 : batch kept 55277 2 = true := by decide +kernel
theorem tested55277 : Done 55277 55279 := lane at55277
theorem at55279 : job kept 55279 = true := by decide +kernel
theorem tested55279 : Done 55279 55280 := one at55279
theorem at55280 : job kept 55280 = true := by decide +kernel
theorem tested55280 : Done 55280 55281 := one at55280
theorem at55281p0 : part 55281 0 = true := by decide +kernel
theorem at55281p1 : part 55281 1 = true := by decide +kernel
theorem at55281p2 : part 55281 2 = true := by decide +kernel
theorem at55281p3 : part 55281 3 = true := by decide +kernel
theorem tested55281 : Done 55281 55282 := one (join at55281p0 at55281p1 at55281p2 at55281p3)
theorem at55282 : batch kept 55282 2 = true := by decide +kernel
theorem tested55282 : Done 55282 55284 := lane at55282
theorem at55284 : job kept 55284 = true := by decide +kernel
theorem tested55284 : Done 55284 55285 := one at55284
theorem at55285 : job kept 55285 = true := by decide +kernel
theorem tested55285 : Done 55285 55286 := one at55285
theorem at55286 : batch kept 55286 2 = true := by decide +kernel
theorem tested55286 : Done 55286 55288 := lane at55286
theorem at55288p0 : part 55288 0 = true := by decide +kernel
theorem at55288p1 : part 55288 1 = true := by decide +kernel
theorem at55288p2 : part 55288 2 = true := by decide +kernel
theorem at55288p3 : part 55288 3 = true := by decide +kernel
theorem tested55288 : Done 55288 55289 := one (join at55288p0 at55288p1 at55288p2 at55288p3)
theorem at55289 : job kept 55289 = true := by decide +kernel
theorem tested55289 : Done 55289 55290 := one at55289
theorem at55290 : job kept 55290 = true := by decide +kernel
theorem tested55290 : Done 55290 55291 := one at55290
theorem at55291 : job kept 55291 = true := by decide +kernel
theorem tested55291 : Done 55291 55292 := one at55291
theorem at55292 : batch kept 55292 2 = true := by decide +kernel
theorem tested55292 : Done 55292 55294 := lane at55292
theorem at55294p0 : part 55294 0 = true := by decide +kernel
theorem at55294p1 : part 55294 1 = true := by decide +kernel
theorem at55294p2 : part 55294 2 = true := by decide +kernel
theorem at55294p3 : part 55294 3 = true := by decide +kernel
theorem tested55294 : Done 55294 55295 := one (join at55294p0 at55294p1 at55294p2 at55294p3)
theorem at55295 : job kept 55295 = true := by decide +kernel
theorem tested55295 : Done 55295 55296 := one at55295
theorem at55296 : job kept 55296 = true := by decide +kernel
theorem tested55296 : Done 55296 55297 := one at55296
theorem at55297 : job kept 55297 = true := by decide +kernel
theorem tested55297 : Done 55297 55298 := one at55297

theorem page55060 : Done 55060 55298 :=
  (pair (pair (pair (pair (pair (pair (pair tested55060 (pair tested55061 tested55063)) (pair tested55064 (pair tested55065 tested55066))) (pair (pair tested55067 (pair tested55068 tested55069)) (pair tested55070 (pair tested55071 tested55072)))) (pair (pair (pair tested55073 (pair tested55074 tested55075)) (pair tested55076 (pair tested55078 tested55079))) (pair (pair tested55080 (pair tested55081 tested55082)) (pair (pair tested55084 tested55085) (pair tested55086 tested55087))))) (pair (pair (pair (pair tested55089 (pair tested55090 tested55091)) (pair tested55092 (pair tested55093 tested55095))) (pair (pair tested55096 (pair tested55097 tested55098)) (pair tested55099 (pair tested55100 tested55102)))) (pair (pair (pair tested55104 (pair tested55105 tested55106)) (pair tested55108 (pair tested55109 tested55110))) (pair (pair tested55111 (pair tested55112 tested55113)) (pair (pair tested55114 tested55115) (pair tested55116 tested55117)))))) (pair (pair (pair (pair (pair tested55119 (pair tested55120 tested55121)) (pair tested55122 (pair tested55123 tested55124))) (pair (pair tested55125 (pair tested55126 tested55127)) (pair tested55129 (pair tested55130 tested55131)))) (pair (pair (pair tested55132 (pair tested55133 tested55134)) (pair tested55135 (pair tested55136 tested55137))) (pair (pair tested55138 (pair tested55139 tested55140)) (pair (pair tested55141 tested55142) (pair tested55144 tested55145))))) (pair (pair (pair (pair tested55146 (pair tested55147 tested55148)) (pair tested55150 (pair tested55151 tested55152))) (pair (pair tested55153 (pair tested55154 tested55155)) (pair tested55156 (pair tested55157 tested55159)))) (pair (pair (pair tested55160 (pair tested55161 tested55162)) (pair tested55163 (pair tested55164 tested55165))) (pair (pair tested55166 (pair tested55168 tested55169)) (pair (pair tested55170 tested55171) (pair tested55172 tested55174))))))) (pair (pair (pair (pair (pair (pair tested55175 (pair tested55176 tested55177)) (pair tested55178 (pair tested55180 tested55181))) (pair (pair tested55183 (pair tested55184 tested55185)) (pair tested55186 (pair tested55187 tested55189)))) (pair (pair (pair tested55190 (pair tested55192 tested55193)) (pair tested55194 (pair tested55195 tested55196))) (pair (pair tested55197 (pair tested55198 tested55199)) (pair (pair tested55200 tested55201) (pair tested55202 tested55204))))) (pair (pair (pair (pair tested55205 (pair tested55207 tested55209)) (pair tested55210 (pair tested55211 tested55212))) (pair (pair tested55213 (pair tested55215 tested55216)) (pair tested55217 (pair tested55218 tested55219)))) (pair (pair (pair tested55220 (pair tested55222 tested55223)) (pair tested55224 (pair tested55225 tested55226))) (pair (pair tested55228 (pair tested55229 tested55230)) (pair (pair tested55231 tested55232) (pair tested55233 tested55234)))))) (pair (pair (pair (pair (pair tested55235 (pair tested55236 tested55237)) (pair tested55239 (pair tested55240 tested55241))) (pair (pair tested55242 (pair tested55243 tested55244)) (pair tested55246 (pair tested55247 tested55249)))) (pair (pair (pair tested55250 (pair tested55252 tested55253)) (pair tested55255 (pair tested55256 tested55257))) (pair (pair tested55258 (pair tested55259 tested55260)) (pair (pair tested55261 tested55262) (pair tested55264 tested55265))))) (pair (pair (pair (pair tested55266 (pair tested55267 tested55269)) (pair tested55270 (pair tested55271 tested55273))) (pair (pair tested55274 (pair tested55276 tested55277)) (pair tested55279 (pair tested55280 tested55281)))) (pair (pair (pair tested55282 (pair tested55284 tested55285)) (pair tested55286 (pair tested55288 tested55289))) (pair (pair tested55290 (pair tested55291 tested55292)) (pair (pair tested55294 tested55295) (pair tested55296 tested55297))))))))

end A366724.Junco
#print axioms A366724.Junco.page55060
