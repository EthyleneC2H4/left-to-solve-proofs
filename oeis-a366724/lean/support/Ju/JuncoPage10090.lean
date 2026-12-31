import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at10090 : job kept 10090 = true := by decide +kernel
theorem tested10090 : Done 10090 10091 := one at10090
theorem at10091 : job kept 10091 = true := by decide +kernel
theorem tested10091 : Done 10091 10092 := one at10091
theorem at10092 : job kept 10092 = true := by decide +kernel
theorem tested10092 : Done 10092 10093 := one at10092
theorem at10093 : job kept 10093 = true := by decide +kernel
theorem tested10093 : Done 10093 10094 := one at10093
theorem at10094 : job kept 10094 = true := by decide +kernel
theorem tested10094 : Done 10094 10095 := one at10094
theorem at10095 : job kept 10095 = true := by decide +kernel
theorem tested10095 : Done 10095 10096 := one at10095
theorem at10096p0 : part 10096 0 = true := by decide +kernel
theorem at10096p1 : part 10096 1 = true := by decide +kernel
theorem at10096p2 : part 10096 2 = true := by decide +kernel
theorem at10096p3 : part 10096 3 = true := by decide +kernel
theorem tested10096 : Done 10096 10097 := one (join at10096p0 at10096p1 at10096p2 at10096p3)
theorem at10097 : job kept 10097 = true := by decide +kernel
theorem tested10097 : Done 10097 10098 := one at10097
theorem at10098 : job kept 10098 = true := by decide +kernel
theorem tested10098 : Done 10098 10099 := one at10098
theorem at10099 : job kept 10099 = true := by decide +kernel
theorem tested10099 : Done 10099 10100 := one at10099
theorem at10100 : job kept 10100 = true := by decide +kernel
theorem tested10100 : Done 10100 10101 := one at10100
theorem at10101 : job kept 10101 = true := by decide +kernel
theorem tested10101 : Done 10101 10102 := one at10101
theorem at10102 : job kept 10102 = true := by decide +kernel
theorem tested10102 : Done 10102 10103 := one at10102
theorem at10103 : job kept 10103 = true := by decide +kernel
theorem tested10103 : Done 10103 10104 := one at10103
theorem at10104p0 : part 10104 0 = true := by decide +kernel
theorem at10104p1 : part 10104 1 = true := by decide +kernel
theorem at10104p2 : part 10104 2 = true := by decide +kernel
theorem at10104p3 : part 10104 3 = true := by decide +kernel
theorem tested10104 : Done 10104 10105 := one (join at10104p0 at10104p1 at10104p2 at10104p3)
theorem at10105p0 : part 10105 0 = true := by decide +kernel
theorem at10105p1 : part 10105 1 = true := by decide +kernel
theorem at10105p2 : part 10105 2 = true := by decide +kernel
theorem at10105p3 : part 10105 3 = true := by decide +kernel
theorem tested10105 : Done 10105 10106 := one (join at10105p0 at10105p1 at10105p2 at10105p3)
theorem at10106 : batch kept 10106 2 = true := by decide +kernel
theorem tested10106 : Done 10106 10108 := lane at10106
theorem at10108 : job kept 10108 = true := by decide +kernel
theorem tested10108 : Done 10108 10109 := one at10108
theorem at10109 : job kept 10109 = true := by decide +kernel
theorem tested10109 : Done 10109 10110 := one at10109
theorem at10110 : job kept 10110 = true := by decide +kernel
theorem tested10110 : Done 10110 10111 := one at10110
theorem at10111 : job kept 10111 = true := by decide +kernel
theorem tested10111 : Done 10111 10112 := one at10111
theorem at10112 : job kept 10112 = true := by decide +kernel
theorem tested10112 : Done 10112 10113 := one at10112
theorem at10113 : job kept 10113 = true := by decide +kernel
theorem tested10113 : Done 10113 10114 := one at10113
theorem at10114p0 : part 10114 0 = true := by decide +kernel
theorem at10114p1 : part 10114 1 = true := by decide +kernel
theorem at10114p2 : part 10114 2 = true := by decide +kernel
theorem at10114p3 : part 10114 3 = true := by decide +kernel
theorem tested10114 : Done 10114 10115 := one (join at10114p0 at10114p1 at10114p2 at10114p3)
theorem at10115 : job kept 10115 = true := by decide +kernel
theorem tested10115 : Done 10115 10116 := one at10115
theorem at10116p0 : part 10116 0 = true := by decide +kernel
theorem at10116p1 : part 10116 1 = true := by decide +kernel
theorem at10116p2 : part 10116 2 = true := by decide +kernel
theorem at10116p3 : part 10116 3 = true := by decide +kernel
theorem tested10116 : Done 10116 10117 := one (join at10116p0 at10116p1 at10116p2 at10116p3)
theorem at10117 : job kept 10117 = true := by decide +kernel
theorem tested10117 : Done 10117 10118 := one at10117
theorem at10118 : batch kept 10118 2 = true := by decide +kernel
theorem tested10118 : Done 10118 10120 := lane at10118
theorem at10120p0 : part 10120 0 = true := by decide +kernel
theorem at10120p1 : part 10120 1 = true := by decide +kernel
theorem at10120p2 : part 10120 2 = true := by decide +kernel
theorem at10120p3 : part 10120 3 = true := by decide +kernel
theorem tested10120 : Done 10120 10121 := one (join at10120p0 at10120p1 at10120p2 at10120p3)
theorem at10121 : job kept 10121 = true := by decide +kernel
theorem tested10121 : Done 10121 10122 := one at10121
theorem at10122 : job kept 10122 = true := by decide +kernel
theorem tested10122 : Done 10122 10123 := one at10122
theorem at10123 : job kept 10123 = true := by decide +kernel
theorem tested10123 : Done 10123 10124 := one at10123
theorem at10124 : job kept 10124 = true := by decide +kernel
theorem tested10124 : Done 10124 10125 := one at10124
theorem at10125 : job kept 10125 = true := by decide +kernel
theorem tested10125 : Done 10125 10126 := one at10125
theorem at10126p0 : part 10126 0 = true := by decide +kernel
theorem at10126p1 : part 10126 1 = true := by decide +kernel
theorem at10126p2 : part 10126 2 = true := by decide +kernel
theorem at10126p3 : part 10126 3 = true := by decide +kernel
theorem tested10126 : Done 10126 10127 := one (join at10126p0 at10126p1 at10126p2 at10126p3)
theorem at10127 : job kept 10127 = true := by decide +kernel
theorem tested10127 : Done 10127 10128 := one at10127
theorem at10128 : job kept 10128 = true := by decide +kernel
theorem tested10128 : Done 10128 10129 := one at10128
theorem at10129p0 : part 10129 0 = true := by decide +kernel
theorem at10129p1 : part 10129 1 = true := by decide +kernel
theorem at10129p2 : part 10129 2 = true := by decide +kernel
theorem at10129p3 : part 10129 3 = true := by decide +kernel
theorem tested10129 : Done 10129 10130 := one (join at10129p0 at10129p1 at10129p2 at10129p3)
theorem at10130 : job kept 10130 = true := by decide +kernel
theorem tested10130 : Done 10130 10131 := one at10130
theorem at10131 : job kept 10131 = true := by decide +kernel
theorem tested10131 : Done 10131 10132 := one at10131
theorem at10132p0 : part 10132 0 = true := by decide +kernel
theorem at10132p1 : part 10132 1 = true := by decide +kernel
theorem at10132p2 : part 10132 2 = true := by decide +kernel
theorem at10132p3 : part 10132 3 = true := by decide +kernel
theorem tested10132 : Done 10132 10133 := one (join at10132p0 at10132p1 at10132p2 at10132p3)
theorem at10133 : job kept 10133 = true := by decide +kernel
theorem tested10133 : Done 10133 10134 := one at10133
theorem at10134 : job kept 10134 = true := by decide +kernel
theorem tested10134 : Done 10134 10135 := one at10134
theorem at10135 : job kept 10135 = true := by decide +kernel
theorem tested10135 : Done 10135 10136 := one at10135
theorem at10136 : job kept 10136 = true := by decide +kernel
theorem tested10136 : Done 10136 10137 := one at10136
theorem at10137p0 : part 10137 0 = true := by decide +kernel
theorem at10137p1 : part 10137 1 = true := by decide +kernel
theorem at10137p2 : part 10137 2 = true := by decide +kernel
theorem at10137p3 : part 10137 3 = true := by decide +kernel
theorem tested10137 : Done 10137 10138 := one (join at10137p0 at10137p1 at10137p2 at10137p3)
theorem at10138 : job kept 10138 = true := by decide +kernel
theorem tested10138 : Done 10138 10139 := one at10138
theorem at10139 : job kept 10139 = true := by decide +kernel
theorem tested10139 : Done 10139 10140 := one at10139
theorem at10140 : job kept 10140 = true := by decide +kernel
theorem tested10140 : Done 10140 10141 := one at10140
theorem at10141 : job kept 10141 = true := by decide +kernel
theorem tested10141 : Done 10141 10142 := one at10141
theorem at10142 : batch kept 10142 2 = true := by decide +kernel
theorem tested10142 : Done 10142 10144 := lane at10142
theorem at10144p0 : part 10144 0 = true := by decide +kernel
theorem at10144p1 : part 10144 1 = true := by decide +kernel
theorem at10144p2 : part 10144 2 = true := by decide +kernel
theorem at10144p3 : part 10144 3 = true := by decide +kernel
theorem tested10144 : Done 10144 10145 := one (join at10144p0 at10144p1 at10144p2 at10144p3)
theorem at10145 : job kept 10145 = true := by decide +kernel
theorem tested10145 : Done 10145 10146 := one at10145
theorem at10146 : job kept 10146 = true := by decide +kernel
theorem tested10146 : Done 10146 10147 := one at10146
theorem at10147 : batch kept 10147 2 = true := by decide +kernel
theorem tested10147 : Done 10147 10149 := lane at10147
theorem at10149 : job kept 10149 = true := by decide +kernel
theorem tested10149 : Done 10149 10150 := one at10149
theorem at10150 : job kept 10150 = true := by decide +kernel
theorem tested10150 : Done 10150 10151 := one at10150
theorem at10151 : job kept 10151 = true := by decide +kernel
theorem tested10151 : Done 10151 10152 := one at10151
theorem at10152 : job kept 10152 = true := by decide +kernel
theorem tested10152 : Done 10152 10153 := one at10152
theorem at10153p0 : part 10153 0 = true := by decide +kernel
theorem at10153p1 : part 10153 1 = true := by decide +kernel
theorem at10153p2 : part 10153 2 = true := by decide +kernel
theorem at10153p3 : part 10153 3 = true := by decide +kernel
theorem tested10153 : Done 10153 10154 := one (join at10153p0 at10153p1 at10153p2 at10153p3)
theorem at10154 : batch kept 10154 2 = true := by decide +kernel
theorem tested10154 : Done 10154 10156 := lane at10154
theorem at10156p0 : part 10156 0 = true := by decide +kernel
theorem at10156p1 : part 10156 1 = true := by decide +kernel
theorem at10156p2 : part 10156 2 = true := by decide +kernel
theorem at10156p3 : part 10156 3 = true := by decide +kernel
theorem tested10156 : Done 10156 10157 := one (join at10156p0 at10156p1 at10156p2 at10156p3)
theorem at10157 : job kept 10157 = true := by decide +kernel
theorem tested10157 : Done 10157 10158 := one at10157
theorem at10158 : job kept 10158 = true := by decide +kernel
theorem tested10158 : Done 10158 10159 := one at10158
theorem at10159 : job kept 10159 = true := by decide +kernel
theorem tested10159 : Done 10159 10160 := one at10159
theorem at10160 : job kept 10160 = true := by decide +kernel
theorem tested10160 : Done 10160 10161 := one at10160
theorem at10161p0 : part 10161 0 = true := by decide +kernel
theorem at10161p1 : part 10161 1 = true := by decide +kernel
theorem at10161p2 : part 10161 2 = true := by decide +kernel
theorem at10161p3 : part 10161 3 = true := by decide +kernel
theorem tested10161 : Done 10161 10162 := one (join at10161p0 at10161p1 at10161p2 at10161p3)
theorem at10162 : job kept 10162 = true := by decide +kernel
theorem tested10162 : Done 10162 10163 := one at10162
theorem at10163 : job kept 10163 = true := by decide +kernel
theorem tested10163 : Done 10163 10164 := one at10163
theorem at10164p0 : part 10164 0 = true := by decide +kernel
theorem at10164p1 : part 10164 1 = true := by decide +kernel
theorem at10164p2 : part 10164 2 = true := by decide +kernel
theorem at10164p3 : part 10164 3 = true := by decide +kernel
theorem tested10164 : Done 10164 10165 := one (join at10164p0 at10164p1 at10164p2 at10164p3)
theorem at10165 : job kept 10165 = true := by decide +kernel
theorem tested10165 : Done 10165 10166 := one at10165
theorem at10166 : job kept 10166 = true := by decide +kernel
theorem tested10166 : Done 10166 10167 := one at10166
theorem at10167 : job kept 10167 = true := by decide +kernel
theorem tested10167 : Done 10167 10168 := one at10167
theorem at10168 : job kept 10168 = true := by decide +kernel
theorem tested10168 : Done 10168 10169 := one at10168
theorem at10169 : job kept 10169 = true := by decide +kernel
theorem tested10169 : Done 10169 10170 := one at10169
theorem at10170 : job kept 10170 = true := by decide +kernel
theorem tested10170 : Done 10170 10171 := one at10170
theorem at10171 : job kept 10171 = true := by decide +kernel
theorem tested10171 : Done 10171 10172 := one at10171
theorem at10172 : job kept 10172 = true := by decide +kernel
theorem tested10172 : Done 10172 10173 := one at10172
theorem at10173 : job kept 10173 = true := by decide +kernel
theorem tested10173 : Done 10173 10174 := one at10173
theorem at10174p0 : part 10174 0 = true := by decide +kernel
theorem at10174p1 : part 10174 1 = true := by decide +kernel
theorem at10174p2 : part 10174 2 = true := by decide +kernel
theorem at10174p3 : part 10174 3 = true := by decide +kernel
theorem tested10174 : Done 10174 10175 := one (join at10174p0 at10174p1 at10174p2 at10174p3)
theorem at10175 : job kept 10175 = true := by decide +kernel
theorem tested10175 : Done 10175 10176 := one at10175
theorem at10176p0 : part 10176 0 = true := by decide +kernel
theorem at10176p1 : part 10176 1 = true := by decide +kernel
theorem at10176p2 : part 10176 2 = true := by decide +kernel
theorem at10176p3 : part 10176 3 = true := by decide +kernel
theorem tested10176 : Done 10176 10177 := one (join at10176p0 at10176p1 at10176p2 at10176p3)
theorem at10177p0 : part 10177 0 = true := by decide +kernel
theorem at10177p1 : part 10177 1 = true := by decide +kernel
theorem at10177p2 : part 10177 2 = true := by decide +kernel
theorem at10177p3 : part 10177 3 = true := by decide +kernel
theorem tested10177 : Done 10177 10178 := one (join at10177p0 at10177p1 at10177p2 at10177p3)
theorem at10178 : job kept 10178 = true := by decide +kernel
theorem tested10178 : Done 10178 10179 := one at10178
theorem at10179 : job kept 10179 = true := by decide +kernel
theorem tested10179 : Done 10179 10180 := one at10179
theorem at10180p0 : part 10180 0 = true := by decide +kernel
theorem at10180p1 : part 10180 1 = true := by decide +kernel
theorem at10180p2 : part 10180 2 = true := by decide +kernel
theorem at10180p3 : part 10180 3 = true := by decide +kernel
theorem tested10180 : Done 10180 10181 := one (join at10180p0 at10180p1 at10180p2 at10180p3)
theorem at10181 : batch kept 10181 2 = true := by decide +kernel
theorem tested10181 : Done 10181 10183 := lane at10181
theorem at10183 : job kept 10183 = true := by decide +kernel
theorem tested10183 : Done 10183 10184 := one at10183
theorem at10184 : job kept 10184 = true := by decide +kernel
theorem tested10184 : Done 10184 10185 := one at10184
theorem at10185p0 : part 10185 0 = true := by decide +kernel
theorem at10185p1 : part 10185 1 = true := by decide +kernel
theorem at10185p2 : part 10185 2 = true := by decide +kernel
theorem at10185p3 : part 10185 3 = true := by decide +kernel
theorem tested10185 : Done 10185 10186 := one (join at10185p0 at10185p1 at10185p2 at10185p3)
theorem at10186p0 : part 10186 0 = true := by decide +kernel
theorem at10186p1 : part 10186 1 = true := by decide +kernel
theorem at10186p2 : part 10186 2 = true := by decide +kernel
theorem at10186p3 : part 10186 3 = true := by decide +kernel
theorem tested10186 : Done 10186 10187 := one (join at10186p0 at10186p1 at10186p2 at10186p3)
theorem at10187 : job kept 10187 = true := by decide +kernel
theorem tested10187 : Done 10187 10188 := one at10187
theorem at10188 : job kept 10188 = true := by decide +kernel
theorem tested10188 : Done 10188 10189 := one at10188
theorem at10189 : job kept 10189 = true := by decide +kernel
theorem tested10189 : Done 10189 10190 := one at10189
theorem at10190 : job kept 10190 = true := by decide +kernel
theorem tested10190 : Done 10190 10191 := one at10190
theorem at10191 : job kept 10191 = true := by decide +kernel
theorem tested10191 : Done 10191 10192 := one at10191
theorem at10192 : job kept 10192 = true := by decide +kernel
theorem tested10192 : Done 10192 10193 := one at10192
theorem at10193 : job kept 10193 = true := by decide +kernel
theorem tested10193 : Done 10193 10194 := one at10193
theorem at10194p0 : part 10194 0 = true := by decide +kernel
theorem at10194p1 : part 10194 1 = true := by decide +kernel
theorem at10194p2 : part 10194 2 = true := by decide +kernel
theorem at10194p3 : part 10194 3 = true := by decide +kernel
theorem tested10194 : Done 10194 10195 := one (join at10194p0 at10194p1 at10194p2 at10194p3)
theorem at10195 : job kept 10195 = true := by decide +kernel
theorem tested10195 : Done 10195 10196 := one at10195
theorem at10196 : job kept 10196 = true := by decide +kernel
theorem tested10196 : Done 10196 10197 := one at10196
theorem at10197 : job kept 10197 = true := by decide +kernel
theorem tested10197 : Done 10197 10198 := one at10197
theorem at10198 : job kept 10198 = true := by decide +kernel
theorem tested10198 : Done 10198 10199 := one at10198
theorem at10199 : job kept 10199 = true := by decide +kernel
theorem tested10199 : Done 10199 10200 := one at10199
theorem at10200p0 : part 10200 0 = true := by decide +kernel
theorem at10200p1 : part 10200 1 = true := by decide +kernel
theorem at10200p2 : part 10200 2 = true := by decide +kernel
theorem at10200p3 : part 10200 3 = true := by decide +kernel
theorem tested10200 : Done 10200 10201 := one (join at10200p0 at10200p1 at10200p2 at10200p3)
theorem at10201p0 : part 10201 0 = true := by decide +kernel
theorem at10201p1 : part 10201 1 = true := by decide +kernel
theorem at10201p2 : part 10201 2 = true := by decide +kernel
theorem at10201p3 : part 10201 3 = true := by decide +kernel
theorem tested10201 : Done 10201 10202 := one (join at10201p0 at10201p1 at10201p2 at10201p3)
theorem at10202 : batch kept 10202 2 = true := by decide +kernel
theorem tested10202 : Done 10202 10204 := lane at10202
theorem at10204p0 : part 10204 0 = true := by decide +kernel
theorem at10204p1 : part 10204 1 = true := by decide +kernel
theorem at10204p2 : part 10204 2 = true := by decide +kernel
theorem at10204p3 : part 10204 3 = true := by decide +kernel
theorem tested10204 : Done 10204 10205 := one (join at10204p0 at10204p1 at10204p2 at10204p3)
theorem at10205 : job kept 10205 = true := by decide +kernel
theorem tested10205 : Done 10205 10206 := one at10205
theorem at10206 : job kept 10206 = true := by decide +kernel
theorem tested10206 : Done 10206 10207 := one at10206
theorem at10207 : job kept 10207 = true := by decide +kernel
theorem tested10207 : Done 10207 10208 := one at10207
theorem at10208 : job kept 10208 = true := by decide +kernel
theorem tested10208 : Done 10208 10209 := one at10208
theorem at10209p0 : part 10209 0 = true := by decide +kernel
theorem at10209p1 : part 10209 1 = true := by decide +kernel
theorem at10209p2 : part 10209 2 = true := by decide +kernel
theorem at10209p3 : part 10209 3 = true := by decide +kernel
theorem tested10209 : Done 10209 10210 := one (join at10209p0 at10209p1 at10209p2 at10209p3)
theorem at10210 : job kept 10210 = true := by decide +kernel
theorem tested10210 : Done 10210 10211 := one at10210
theorem at10211 : job kept 10211 = true := by decide +kernel
theorem tested10211 : Done 10211 10212 := one at10211
theorem at10212p0 : part 10212 0 = true := by decide +kernel
theorem at10212p1 : part 10212 1 = true := by decide +kernel
theorem at10212p2 : part 10212 2 = true := by decide +kernel
theorem at10212p3 : part 10212 3 = true := by decide +kernel
theorem tested10212 : Done 10212 10213 := one (join at10212p0 at10212p1 at10212p2 at10212p3)
theorem at10213 : job kept 10213 = true := by decide +kernel
theorem tested10213 : Done 10213 10214 := one at10213
theorem at10214 : job kept 10214 = true := by decide +kernel
theorem tested10214 : Done 10214 10215 := one at10214
theorem at10215 : job kept 10215 = true := by decide +kernel
theorem tested10215 : Done 10215 10216 := one at10215
theorem at10216p0 : part 10216 0 = true := by decide +kernel
theorem at10216p1 : part 10216 1 = true := by decide +kernel
theorem at10216p2 : part 10216 2 = true := by decide +kernel
theorem at10216p3 : part 10216 3 = true := by decide +kernel
theorem tested10216 : Done 10216 10217 := one (join at10216p0 at10216p1 at10216p2 at10216p3)
theorem at10217 : job kept 10217 = true := by decide +kernel
theorem tested10217 : Done 10217 10218 := one at10217
theorem at10218 : job kept 10218 = true := by decide +kernel
theorem tested10218 : Done 10218 10219 := one at10218
theorem at10219 : job kept 10219 = true := by decide +kernel
theorem tested10219 : Done 10219 10220 := one at10219
theorem at10220 : job kept 10220 = true := by decide +kernel
theorem tested10220 : Done 10220 10221 := one at10220
theorem at10221 : job kept 10221 = true := by decide +kernel
theorem tested10221 : Done 10221 10222 := one at10221
theorem at10222 : job kept 10222 = true := by decide +kernel
theorem tested10222 : Done 10222 10223 := one at10222
theorem at10223 : job kept 10223 = true := by decide +kernel
theorem tested10223 : Done 10223 10224 := one at10223
theorem at10224 : job kept 10224 = true := by decide +kernel
theorem tested10224 : Done 10224 10225 := one at10224
theorem at10225p0 : part 10225 0 = true := by decide +kernel
theorem at10225p1 : part 10225 1 = true := by decide +kernel
theorem at10225p2 : part 10225 2 = true := by decide +kernel
theorem at10225p3 : part 10225 3 = true := by decide +kernel
theorem tested10225 : Done 10225 10226 := one (join at10225p0 at10225p1 at10225p2 at10225p3)
theorem at10226 : batch kept 10226 2 = true := by decide +kernel
theorem tested10226 : Done 10226 10228 := lane at10226
theorem at10228p0 : part 10228 0 = true := by decide +kernel
theorem at10228p1 : part 10228 1 = true := by decide +kernel
theorem at10228p2 : part 10228 2 = true := by decide +kernel
theorem at10228p3 : part 10228 3 = true := by decide +kernel
theorem tested10228 : Done 10228 10229 := one (join at10228p0 at10228p1 at10228p2 at10228p3)
theorem at10229 : job kept 10229 = true := by decide +kernel
theorem tested10229 : Done 10229 10230 := one at10229
theorem at10230 : job kept 10230 = true := by decide +kernel
theorem tested10230 : Done 10230 10231 := one at10230
theorem at10231 : job kept 10231 = true := by decide +kernel
theorem tested10231 : Done 10231 10232 := one at10231
theorem at10232 : job kept 10232 = true := by decide +kernel
theorem tested10232 : Done 10232 10233 := one at10232
theorem at10233p0 : part 10233 0 = true := by decide +kernel
theorem at10233p1 : part 10233 1 = true := by decide +kernel
theorem at10233p2 : part 10233 2 = true := by decide +kernel
theorem at10233p3 : part 10233 3 = true := by decide +kernel
theorem tested10233 : Done 10233 10234 := one (join at10233p0 at10233p1 at10233p2 at10233p3)
theorem at10234p0 : part 10234 0 = true := by decide +kernel
theorem at10234p1 : part 10234 1 = true := by decide +kernel
theorem at10234p2 : part 10234 2 = true := by decide +kernel
theorem at10234p3 : part 10234 3 = true := by decide +kernel
theorem tested10234 : Done 10234 10235 := one (join at10234p0 at10234p1 at10234p2 at10234p3)
theorem at10235 : job kept 10235 = true := by decide +kernel
theorem tested10235 : Done 10235 10236 := one at10235
theorem at10236p0 : part 10236 0 = true := by decide +kernel
theorem at10236p1 : part 10236 1 = true := by decide +kernel
theorem at10236p2 : part 10236 2 = true := by decide +kernel
theorem at10236p3 : part 10236 3 = true := by decide +kernel
theorem tested10236 : Done 10236 10237 := one (join at10236p0 at10236p1 at10236p2 at10236p3)
theorem at10237 : batch kept 10237 2 = true := by decide +kernel
theorem tested10237 : Done 10237 10239 := lane at10237
theorem at10239 : job kept 10239 = true := by decide +kernel
theorem tested10239 : Done 10239 10240 := one at10239
theorem at10240p0 : part 10240 0 = true := by decide +kernel
theorem at10240p1 : part 10240 1 = true := by decide +kernel
theorem at10240p2 : part 10240 2 = true := by decide +kernel
theorem at10240p3 : part 10240 3 = true := by decide +kernel
theorem tested10240 : Done 10240 10241 := one (join at10240p0 at10240p1 at10240p2 at10240p3)
theorem at10241 : job kept 10241 = true := by decide +kernel
theorem tested10241 : Done 10241 10242 := one at10241
theorem at10242 : job kept 10242 = true := by decide +kernel
theorem tested10242 : Done 10242 10243 := one at10242
theorem at10243 : job kept 10243 = true := by decide +kernel
theorem tested10243 : Done 10243 10244 := one at10243
theorem at10244 : job kept 10244 = true := by decide +kernel
theorem tested10244 : Done 10244 10245 := one at10244
theorem at10245 : job kept 10245 = true := by decide +kernel
theorem tested10245 : Done 10245 10246 := one at10245
theorem at10246p0 : part 10246 0 = true := by decide +kernel
theorem at10246p1 : part 10246 1 = true := by decide +kernel
theorem at10246p2 : part 10246 2 = true := by decide +kernel
theorem at10246p3 : part 10246 3 = true := by decide +kernel
theorem tested10246 : Done 10246 10247 := one (join at10246p0 at10246p1 at10246p2 at10246p3)
theorem at10247 : job kept 10247 = true := by decide +kernel
theorem tested10247 : Done 10247 10248 := one at10247
theorem at10248 : job kept 10248 = true := by decide +kernel
theorem tested10248 : Done 10248 10249 := one at10248
theorem at10249p0 : part 10249 0 = true := by decide +kernel
theorem at10249p1 : part 10249 1 = true := by decide +kernel
theorem at10249p2 : part 10249 2 = true := by decide +kernel
theorem at10249p3 : part 10249 3 = true := by decide +kernel
theorem tested10249 : Done 10249 10250 := one (join at10249p0 at10249p1 at10249p2 at10249p3)
theorem at10250 : job kept 10250 = true := by decide +kernel
theorem tested10250 : Done 10250 10251 := one at10250
theorem at10251 : job kept 10251 = true := by decide +kernel
theorem tested10251 : Done 10251 10252 := one at10251
theorem at10252 : job kept 10252 = true := by decide +kernel
theorem tested10252 : Done 10252 10253 := one at10252
theorem at10253 : job kept 10253 = true := by decide +kernel
theorem tested10253 : Done 10253 10254 := one at10253
theorem at10254 : job kept 10254 = true := by decide +kernel
theorem tested10254 : Done 10254 10255 := one at10254
theorem at10255 : job kept 10255 = true := by decide +kernel
theorem tested10255 : Done 10255 10256 := one at10255
theorem at10256 : job kept 10256 = true := by decide +kernel
theorem tested10256 : Done 10256 10257 := one at10256
theorem at10257p0 : part 10257 0 = true := by decide +kernel
theorem at10257p1 : part 10257 1 = true := by decide +kernel
theorem at10257p2 : part 10257 2 = true := by decide +kernel
theorem at10257p3 : part 10257 3 = true := by decide +kernel
theorem tested10257 : Done 10257 10258 := one (join at10257p0 at10257p1 at10257p2 at10257p3)
theorem at10258 : job kept 10258 = true := by decide +kernel
theorem tested10258 : Done 10258 10259 := one at10258

theorem page10090 : Done 10090 10259 :=
  (pair (pair (pair (pair (pair (pair (pair tested10090 tested10091) (pair tested10092 (pair tested10093 tested10094))) (pair (pair tested10095 tested10096) (pair tested10097 (pair tested10098 tested10099)))) (pair (pair (pair tested10100 tested10101) (pair tested10102 (pair tested10103 tested10104))) (pair (pair tested10105 tested10106) (pair tested10108 (pair tested10109 tested10110))))) (pair (pair (pair (pair tested10111 tested10112) (pair tested10113 (pair tested10114 tested10115))) (pair (pair tested10116 tested10117) (pair tested10118 (pair tested10120 tested10121)))) (pair (pair (pair tested10122 tested10123) (pair tested10124 (pair tested10125 tested10126))) (pair (pair tested10127 tested10128) (pair tested10129 (pair tested10130 tested10131)))))) (pair (pair (pair (pair (pair tested10132 tested10133) (pair tested10134 (pair tested10135 tested10136))) (pair (pair tested10137 tested10138) (pair tested10139 (pair tested10140 tested10141)))) (pair (pair (pair tested10142 tested10144) (pair tested10145 (pair tested10146 tested10147))) (pair (pair tested10149 tested10150) (pair tested10151 (pair tested10152 tested10153))))) (pair (pair (pair (pair tested10154 tested10156) (pair tested10157 (pair tested10158 tested10159))) (pair (pair tested10160 tested10161) (pair tested10162 (pair tested10163 tested10164)))) (pair (pair (pair tested10165 tested10166) (pair tested10167 (pair tested10168 tested10169))) (pair (pair tested10170 tested10171) (pair tested10172 (pair tested10173 tested10174))))))) (pair (pair (pair (pair (pair (pair tested10175 tested10176) (pair tested10177 (pair tested10178 tested10179))) (pair (pair tested10180 tested10181) (pair tested10183 (pair tested10184 tested10185)))) (pair (pair (pair tested10186 tested10187) (pair tested10188 (pair tested10189 tested10190))) (pair (pair tested10191 tested10192) (pair tested10193 (pair tested10194 tested10195))))) (pair (pair (pair (pair tested10196 tested10197) (pair tested10198 (pair tested10199 tested10200))) (pair (pair tested10201 tested10202) (pair tested10204 (pair tested10205 tested10206)))) (pair (pair (pair tested10207 tested10208) (pair tested10209 (pair tested10210 tested10211))) (pair (pair tested10212 tested10213) (pair tested10214 (pair tested10215 tested10216)))))) (pair (pair (pair (pair (pair tested10217 tested10218) (pair tested10219 (pair tested10220 tested10221))) (pair (pair tested10222 tested10223) (pair tested10224 (pair tested10225 tested10226)))) (pair (pair (pair tested10228 tested10229) (pair tested10230 (pair tested10231 tested10232))) (pair (pair tested10233 tested10234) (pair tested10235 (pair tested10236 tested10237))))) (pair (pair (pair (pair tested10239 tested10240) (pair tested10241 (pair tested10242 tested10243))) (pair (pair tested10244 tested10245) (pair tested10246 (pair tested10247 tested10248)))) (pair (pair (pair tested10249 tested10250) (pair tested10251 (pair tested10252 tested10253))) (pair (pair tested10254 tested10255) (pair tested10256 (pair tested10257 tested10258))))))))

end A366724.Junco
#print axioms A366724.Junco.page10090
