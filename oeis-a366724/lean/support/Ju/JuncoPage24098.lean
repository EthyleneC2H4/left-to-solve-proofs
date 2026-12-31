import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at24098 : job kept 24098 = true := by decide +kernel
theorem tested24098 : Done 24098 24099 := one at24098
theorem at24099 : job kept 24099 = true := by decide +kernel
theorem tested24099 : Done 24099 24100 := one at24099
theorem at24100p0 : part 24100 0 = true := by decide +kernel
theorem at24100p1 : part 24100 1 = true := by decide +kernel
theorem at24100p2 : part 24100 2 = true := by decide +kernel
theorem at24100p3 : part 24100 3 = true := by decide +kernel
theorem tested24100 : Done 24100 24101 := one (join at24100p0 at24100p1 at24100p2 at24100p3)
theorem at24101 : job kept 24101 = true := by decide +kernel
theorem tested24101 : Done 24101 24102 := one at24101
theorem at24102 : job kept 24102 = true := by decide +kernel
theorem tested24102 : Done 24102 24103 := one at24102
theorem at24103 : job kept 24103 = true := by decide +kernel
theorem tested24103 : Done 24103 24104 := one at24103
theorem at24104 : job kept 24104 = true := by decide +kernel
theorem tested24104 : Done 24104 24105 := one at24104
theorem at24105 : job kept 24105 = true := by decide +kernel
theorem tested24105 : Done 24105 24106 := one at24105
theorem at24106p0 : part 24106 0 = true := by decide +kernel
theorem at24106p1 : part 24106 1 = true := by decide +kernel
theorem at24106p2 : part 24106 2 = true := by decide +kernel
theorem at24106p3 : part 24106 3 = true := by decide +kernel
theorem tested24106 : Done 24106 24107 := one (join at24106p0 at24106p1 at24106p2 at24106p3)
theorem at24107 : job kept 24107 = true := by decide +kernel
theorem tested24107 : Done 24107 24108 := one at24107
theorem at24108 : job kept 24108 = true := by decide +kernel
theorem tested24108 : Done 24108 24109 := one at24108
theorem at24109 : job kept 24109 = true := by decide +kernel
theorem tested24109 : Done 24109 24110 := one at24109
theorem at24110 : job kept 24110 = true := by decide +kernel
theorem tested24110 : Done 24110 24111 := one at24110
theorem at24111 : job kept 24111 = true := by decide +kernel
theorem tested24111 : Done 24111 24112 := one at24111
theorem at24112 : job kept 24112 = true := by decide +kernel
theorem tested24112 : Done 24112 24113 := one at24112
theorem at24113 : job kept 24113 = true := by decide +kernel
theorem tested24113 : Done 24113 24114 := one at24113
theorem at24114 : job kept 24114 = true := by decide +kernel
theorem tested24114 : Done 24114 24115 := one at24114
theorem at24115 : job kept 24115 = true := by decide +kernel
theorem tested24115 : Done 24115 24116 := one at24115
theorem at24116 : job kept 24116 = true := by decide +kernel
theorem tested24116 : Done 24116 24117 := one at24116
theorem at24117 : job kept 24117 = true := by decide +kernel
theorem tested24117 : Done 24117 24118 := one at24117
theorem at24118 : job kept 24118 = true := by decide +kernel
theorem tested24118 : Done 24118 24119 := one at24118
theorem at24119 : job kept 24119 = true := by decide +kernel
theorem tested24119 : Done 24119 24120 := one at24119
theorem at24120 : job kept 24120 = true := by decide +kernel
theorem tested24120 : Done 24120 24121 := one at24120
theorem at24121p0 : part 24121 0 = true := by decide +kernel
theorem at24121p1 : part 24121 1 = true := by decide +kernel
theorem at24121p2 : part 24121 2 = true := by decide +kernel
theorem at24121p3 : part 24121 3 = true := by decide +kernel
theorem tested24121 : Done 24121 24122 := one (join at24121p0 at24121p1 at24121p2 at24121p3)
theorem at24122 : batch kept 24122 2 = true := by decide +kernel
theorem tested24122 : Done 24122 24124 := lane at24122
theorem at24124p0 : part 24124 0 = true := by decide +kernel
theorem at24124p1 : part 24124 1 = true := by decide +kernel
theorem at24124p2 : part 24124 2 = true := by decide +kernel
theorem at24124p3 : part 24124 3 = true := by decide +kernel
theorem tested24124 : Done 24124 24125 := one (join at24124p0 at24124p1 at24124p2 at24124p3)
theorem at24125 : job kept 24125 = true := by decide +kernel
theorem tested24125 : Done 24125 24126 := one at24125
theorem at24126 : job kept 24126 = true := by decide +kernel
theorem tested24126 : Done 24126 24127 := one at24126
theorem at24127 : job kept 24127 = true := by decide +kernel
theorem tested24127 : Done 24127 24128 := one at24127
theorem at24128 : job kept 24128 = true := by decide +kernel
theorem tested24128 : Done 24128 24129 := one at24128
theorem at24129p0 : part 24129 0 = true := by decide +kernel
theorem at24129p1 : part 24129 1 = true := by decide +kernel
theorem at24129p2 : part 24129 2 = true := by decide +kernel
theorem at24129p3 : part 24129 3 = true := by decide +kernel
theorem tested24129 : Done 24129 24130 := one (join at24129p0 at24129p1 at24129p2 at24129p3)
theorem at24130p0 : part 24130 0 = true := by decide +kernel
theorem at24130p1 : part 24130 1 = true := by decide +kernel
theorem at24130p2 : part 24130 2 = true := by decide +kernel
theorem at24130p3 : part 24130 3 = true := by decide +kernel
theorem tested24130 : Done 24130 24131 := one (join at24130p0 at24130p1 at24130p2 at24130p3)
theorem at24131 : job kept 24131 = true := by decide +kernel
theorem tested24131 : Done 24131 24132 := one at24131
theorem at24132 : job kept 24132 = true := by decide +kernel
theorem tested24132 : Done 24132 24133 := one at24132
theorem at24133 : job kept 24133 = true := by decide +kernel
theorem tested24133 : Done 24133 24134 := one at24133
theorem at24134 : job kept 24134 = true := by decide +kernel
theorem tested24134 : Done 24134 24135 := one at24134
theorem at24135 : job kept 24135 = true := by decide +kernel
theorem tested24135 : Done 24135 24136 := one at24135
theorem at24136p0 : part 24136 0 = true := by decide +kernel
theorem at24136p1 : part 24136 1 = true := by decide +kernel
theorem at24136p2 : part 24136 2 = true := by decide +kernel
theorem at24136p3 : part 24136 3 = true := by decide +kernel
theorem tested24136 : Done 24136 24137 := one (join at24136p0 at24136p1 at24136p2 at24136p3)
theorem at24137 : job kept 24137 = true := by decide +kernel
theorem tested24137 : Done 24137 24138 := one at24137
theorem at24138 : job kept 24138 = true := by decide +kernel
theorem tested24138 : Done 24138 24139 := one at24138
theorem at24139 : job kept 24139 = true := by decide +kernel
theorem tested24139 : Done 24139 24140 := one at24139
theorem at24140 : job kept 24140 = true := by decide +kernel
theorem tested24140 : Done 24140 24141 := one at24140
theorem at24141 : job kept 24141 = true := by decide +kernel
theorem tested24141 : Done 24141 24142 := one at24141
theorem at24142 : job kept 24142 = true := by decide +kernel
theorem tested24142 : Done 24142 24143 := one at24142
theorem at24143 : job kept 24143 = true := by decide +kernel
theorem tested24143 : Done 24143 24144 := one at24143
theorem at24144p0 : part 24144 0 = true := by decide +kernel
theorem at24144p1 : part 24144 1 = true := by decide +kernel
theorem at24144p2 : part 24144 2 = true := by decide +kernel
theorem at24144p3 : part 24144 3 = true := by decide +kernel
theorem tested24144 : Done 24144 24145 := one (join at24144p0 at24144p1 at24144p2 at24144p3)
theorem at24145p0 : part 24145 0 = true := by decide +kernel
theorem at24145p1 : part 24145 1 = true := by decide +kernel
theorem at24145p2 : part 24145 2 = true := by decide +kernel
theorem at24145p3 : part 24145 3 = true := by decide +kernel
theorem tested24145 : Done 24145 24146 := one (join at24145p0 at24145p1 at24145p2 at24145p3)
theorem at24146 : batch kept 24146 2 = true := by decide +kernel
theorem tested24146 : Done 24146 24148 := lane at24146
theorem at24148p0 : part 24148 0 = true := by decide +kernel
theorem at24148p1 : part 24148 1 = true := by decide +kernel
theorem at24148p2 : part 24148 2 = true := by decide +kernel
theorem at24148p3 : part 24148 3 = true := by decide +kernel
theorem tested24148 : Done 24148 24149 := one (join at24148p0 at24148p1 at24148p2 at24148p3)
theorem at24149 : job kept 24149 = true := by decide +kernel
theorem tested24149 : Done 24149 24150 := one at24149
theorem at24150 : job kept 24150 = true := by decide +kernel
theorem tested24150 : Done 24150 24151 := one at24150
theorem at24151 : job kept 24151 = true := by decide +kernel
theorem tested24151 : Done 24151 24152 := one at24151
theorem at24152 : job kept 24152 = true := by decide +kernel
theorem tested24152 : Done 24152 24153 := one at24152
theorem at24153 : job kept 24153 = true := by decide +kernel
theorem tested24153 : Done 24153 24154 := one at24153
theorem at24154p0 : part 24154 0 = true := by decide +kernel
theorem at24154p1 : part 24154 1 = true := by decide +kernel
theorem at24154p2 : part 24154 2 = true := by decide +kernel
theorem at24154p3 : part 24154 3 = true := by decide +kernel
theorem tested24154 : Done 24154 24155 := one (join at24154p0 at24154p1 at24154p2 at24154p3)
theorem at24155 : job kept 24155 = true := by decide +kernel
theorem tested24155 : Done 24155 24156 := one at24155
theorem at24156p0 : part 24156 0 = true := by decide +kernel
theorem at24156p1 : part 24156 1 = true := by decide +kernel
theorem at24156p2 : part 24156 2 = true := by decide +kernel
theorem at24156p3 : part 24156 3 = true := by decide +kernel
theorem tested24156 : Done 24156 24157 := one (join at24156p0 at24156p1 at24156p2 at24156p3)
theorem at24157 : batch kept 24157 2 = true := by decide +kernel
theorem tested24157 : Done 24157 24159 := lane at24157
theorem at24159 : job kept 24159 = true := by decide +kernel
theorem tested24159 : Done 24159 24160 := one at24159
theorem at24160p0 : part 24160 0 = true := by decide +kernel
theorem at24160p1 : part 24160 1 = true := by decide +kernel
theorem at24160p2 : part 24160 2 = true := by decide +kernel
theorem at24160p3 : part 24160 3 = true := by decide +kernel
theorem tested24160 : Done 24160 24161 := one (join at24160p0 at24160p1 at24160p2 at24160p3)
theorem at24161 : job kept 24161 = true := by decide +kernel
theorem tested24161 : Done 24161 24162 := one at24161
theorem at24162 : job kept 24162 = true := by decide +kernel
theorem tested24162 : Done 24162 24163 := one at24162
theorem at24163 : job kept 24163 = true := by decide +kernel
theorem tested24163 : Done 24163 24164 := one at24163
theorem at24164 : job kept 24164 = true := by decide +kernel
theorem tested24164 : Done 24164 24165 := one at24164
theorem at24165 : job kept 24165 = true := by decide +kernel
theorem tested24165 : Done 24165 24166 := one at24165
theorem at24166p0 : part 24166 0 = true := by decide +kernel
theorem at24166p1 : part 24166 1 = true := by decide +kernel
theorem at24166p2 : part 24166 2 = true := by decide +kernel
theorem at24166p3 : part 24166 3 = true := by decide +kernel
theorem tested24166 : Done 24166 24167 := one (join at24166p0 at24166p1 at24166p2 at24166p3)
theorem at24167 : job kept 24167 = true := by decide +kernel
theorem tested24167 : Done 24167 24168 := one at24167
theorem at24168 : job kept 24168 = true := by decide +kernel
theorem tested24168 : Done 24168 24169 := one at24168
theorem at24169p0 : part 24169 0 = true := by decide +kernel
theorem at24169p1 : part 24169 1 = true := by decide +kernel
theorem at24169p2 : part 24169 2 = true := by decide +kernel
theorem at24169p3 : part 24169 3 = true := by decide +kernel
theorem tested24169 : Done 24169 24170 := one (join at24169p0 at24169p1 at24169p2 at24169p3)
theorem at24170 : job kept 24170 = true := by decide +kernel
theorem tested24170 : Done 24170 24171 := one at24170
theorem at24171 : job kept 24171 = true := by decide +kernel
theorem tested24171 : Done 24171 24172 := one at24171
theorem at24172p0 : part 24172 0 = true := by decide +kernel
theorem at24172p1 : part 24172 1 = true := by decide +kernel
theorem at24172p2 : part 24172 2 = true := by decide +kernel
theorem at24172p3 : part 24172 3 = true := by decide +kernel
theorem tested24172 : Done 24172 24173 := one (join at24172p0 at24172p1 at24172p2 at24172p3)
theorem at24173 : job kept 24173 = true := by decide +kernel
theorem tested24173 : Done 24173 24174 := one at24173
theorem at24174 : job kept 24174 = true := by decide +kernel
theorem tested24174 : Done 24174 24175 := one at24174
theorem at24175 : job kept 24175 = true := by decide +kernel
theorem tested24175 : Done 24175 24176 := one at24175
theorem at24176 : job kept 24176 = true := by decide +kernel
theorem tested24176 : Done 24176 24177 := one at24176
theorem at24177p0 : part 24177 0 = true := by decide +kernel
theorem at24177p1 : part 24177 1 = true := by decide +kernel
theorem at24177p2 : part 24177 2 = true := by decide +kernel
theorem at24177p3 : part 24177 3 = true := by decide +kernel
theorem tested24177 : Done 24177 24178 := one (join at24177p0 at24177p1 at24177p2 at24177p3)
theorem at24178 : job kept 24178 = true := by decide +kernel
theorem tested24178 : Done 24178 24179 := one at24178
theorem at24179 : job kept 24179 = true := by decide +kernel
theorem tested24179 : Done 24179 24180 := one at24179
theorem at24180p0 : part 24180 0 = true := by decide +kernel
theorem at24180p1 : part 24180 1 = true := by decide +kernel
theorem at24180p2 : part 24180 2 = true := by decide +kernel
theorem at24180p3 : part 24180 3 = true := by decide +kernel
theorem tested24180 : Done 24180 24181 := one (join at24180p0 at24180p1 at24180p2 at24180p3)
theorem at24181 : job kept 24181 = true := by decide +kernel
theorem tested24181 : Done 24181 24182 := one at24181
theorem at24182 : batch kept 24182 2 = true := by decide +kernel
theorem tested24182 : Done 24182 24184 := lane at24182
theorem at24184p0 : part 24184 0 = true := by decide +kernel
theorem at24184p1 : part 24184 1 = true := by decide +kernel
theorem at24184p2 : part 24184 2 = true := by decide +kernel
theorem at24184p3 : part 24184 3 = true := by decide +kernel
theorem tested24184 : Done 24184 24185 := one (join at24184p0 at24184p1 at24184p2 at24184p3)
theorem at24185 : job kept 24185 = true := by decide +kernel
theorem tested24185 : Done 24185 24186 := one at24185
theorem at24186 : job kept 24186 = true := by decide +kernel
theorem tested24186 : Done 24186 24187 := one at24186
theorem at24187 : job kept 24187 = true := by decide +kernel
theorem tested24187 : Done 24187 24188 := one at24187
theorem at24188 : job kept 24188 = true := by decide +kernel
theorem tested24188 : Done 24188 24189 := one at24188
theorem at24189 : job kept 24189 = true := by decide +kernel
theorem tested24189 : Done 24189 24190 := one at24189
theorem at24190 : job kept 24190 = true := by decide +kernel
theorem tested24190 : Done 24190 24191 := one at24190
theorem at24191 : job kept 24191 = true := by decide +kernel
theorem tested24191 : Done 24191 24192 := one at24191
theorem at24192 : job kept 24192 = true := by decide +kernel
theorem tested24192 : Done 24192 24193 := one at24192
theorem at24193p0 : part 24193 0 = true := by decide +kernel
theorem at24193p1 : part 24193 1 = true := by decide +kernel
theorem at24193p2 : part 24193 2 = true := by decide +kernel
theorem at24193p3 : part 24193 3 = true := by decide +kernel
theorem tested24193 : Done 24193 24194 := one (join at24193p0 at24193p1 at24193p2 at24193p3)
theorem at24194 : job kept 24194 = true := by decide +kernel
theorem tested24194 : Done 24194 24195 := one at24194
theorem at24195 : job kept 24195 = true := by decide +kernel
theorem tested24195 : Done 24195 24196 := one at24195
theorem at24196p0 : part 24196 0 = true := by decide +kernel
theorem at24196p1 : part 24196 1 = true := by decide +kernel
theorem at24196p2 : part 24196 2 = true := by decide +kernel
theorem at24196p3 : part 24196 3 = true := by decide +kernel
theorem tested24196 : Done 24196 24197 := one (join at24196p0 at24196p1 at24196p2 at24196p3)
theorem at24197 : job kept 24197 = true := by decide +kernel
theorem tested24197 : Done 24197 24198 := one at24197
theorem at24198 : job kept 24198 = true := by decide +kernel
theorem tested24198 : Done 24198 24199 := one at24198
theorem at24199 : job kept 24199 = true := by decide +kernel
theorem tested24199 : Done 24199 24200 := one at24199
theorem at24200 : job kept 24200 = true := by decide +kernel
theorem tested24200 : Done 24200 24201 := one at24200
theorem at24201p0 : part 24201 0 = true := by decide +kernel
theorem at24201p1 : part 24201 1 = true := by decide +kernel
theorem at24201p2 : part 24201 2 = true := by decide +kernel
theorem at24201p3 : part 24201 3 = true := by decide +kernel
theorem tested24201 : Done 24201 24202 := one (join at24201p0 at24201p1 at24201p2 at24201p3)
theorem at24202 : job kept 24202 = true := by decide +kernel
theorem tested24202 : Done 24202 24203 := one at24202
theorem at24203 : job kept 24203 = true := by decide +kernel
theorem tested24203 : Done 24203 24204 := one at24203
theorem at24204 : job kept 24204 = true := by decide +kernel
theorem tested24204 : Done 24204 24205 := one at24204
theorem at24205 : job kept 24205 = true := by decide +kernel
theorem tested24205 : Done 24205 24206 := one at24205
theorem at24206 : job kept 24206 = true := by decide +kernel
theorem tested24206 : Done 24206 24207 := one at24206
theorem at24207 : job kept 24207 = true := by decide +kernel
theorem tested24207 : Done 24207 24208 := one at24207
theorem at24208p0 : part 24208 0 = true := by decide +kernel
theorem at24208p1 : part 24208 1 = true := by decide +kernel
theorem at24208p2 : part 24208 2 = true := by decide +kernel
theorem at24208p3 : part 24208 3 = true := by decide +kernel
theorem tested24208 : Done 24208 24209 := one (join at24208p0 at24208p1 at24208p2 at24208p3)
theorem at24209 : job kept 24209 = true := by decide +kernel
theorem tested24209 : Done 24209 24210 := one at24209
theorem at24210 : job kept 24210 = true := by decide +kernel
theorem tested24210 : Done 24210 24211 := one at24210
theorem at24211 : job kept 24211 = true := by decide +kernel
theorem tested24211 : Done 24211 24212 := one at24211
theorem at24212 : batch kept 24212 2 = true := by decide +kernel
theorem tested24212 : Done 24212 24214 := lane at24212
theorem at24214p0 : part 24214 0 = true := by decide +kernel
theorem at24214p1 : part 24214 1 = true := by decide +kernel
theorem at24214p2 : part 24214 2 = true := by decide +kernel
theorem at24214p3 : part 24214 3 = true := by decide +kernel
theorem tested24214 : Done 24214 24215 := one (join at24214p0 at24214p1 at24214p2 at24214p3)
theorem at24215 : job kept 24215 = true := by decide +kernel
theorem tested24215 : Done 24215 24216 := one at24215
theorem at24216p0 : part 24216 0 = true := by decide +kernel
theorem at24216p1 : part 24216 1 = true := by decide +kernel
theorem at24216p2 : part 24216 2 = true := by decide +kernel
theorem at24216p3 : part 24216 3 = true := by decide +kernel
theorem tested24216 : Done 24216 24217 := one (join at24216p0 at24216p1 at24216p2 at24216p3)
theorem at24217p0 : part 24217 0 = true := by decide +kernel
theorem at24217p1 : part 24217 1 = true := by decide +kernel
theorem at24217p2 : part 24217 2 = true := by decide +kernel
theorem at24217p3 : part 24217 3 = true := by decide +kernel
theorem tested24217 : Done 24217 24218 := one (join at24217p0 at24217p1 at24217p2 at24217p3)
theorem at24218 : job kept 24218 = true := by decide +kernel
theorem tested24218 : Done 24218 24219 := one at24218
theorem at24219 : job kept 24219 = true := by decide +kernel
theorem tested24219 : Done 24219 24220 := one at24219
theorem at24220p0 : part 24220 0 = true := by decide +kernel
theorem at24220p1 : part 24220 1 = true := by decide +kernel
theorem at24220p2 : part 24220 2 = true := by decide +kernel
theorem at24220p3 : part 24220 3 = true := by decide +kernel
theorem tested24220 : Done 24220 24221 := one (join at24220p0 at24220p1 at24220p2 at24220p3)
theorem at24221 : job kept 24221 = true := by decide +kernel
theorem tested24221 : Done 24221 24222 := one at24221
theorem at24222 : job kept 24222 = true := by decide +kernel
theorem tested24222 : Done 24222 24223 := one at24222
theorem at24223 : job kept 24223 = true := by decide +kernel
theorem tested24223 : Done 24223 24224 := one at24223
theorem at24224 : job kept 24224 = true := by decide +kernel
theorem tested24224 : Done 24224 24225 := one at24224
theorem at24225p0 : part 24225 0 = true := by decide +kernel
theorem at24225p1 : part 24225 1 = true := by decide +kernel
theorem at24225p2 : part 24225 2 = true := by decide +kernel
theorem at24225p3 : part 24225 3 = true := by decide +kernel
theorem tested24225 : Done 24225 24226 := one (join at24225p0 at24225p1 at24225p2 at24225p3)
theorem at24226p0 : part 24226 0 = true := by decide +kernel
theorem at24226p1 : part 24226 1 = true := by decide +kernel
theorem at24226p2 : part 24226 2 = true := by decide +kernel
theorem at24226p3 : part 24226 3 = true := by decide +kernel
theorem tested24226 : Done 24226 24227 := one (join at24226p0 at24226p1 at24226p2 at24226p3)
theorem at24227 : job kept 24227 = true := by decide +kernel
theorem tested24227 : Done 24227 24228 := one at24227
theorem at24228 : job kept 24228 = true := by decide +kernel
theorem tested24228 : Done 24228 24229 := one at24228
theorem at24229 : job kept 24229 = true := by decide +kernel
theorem tested24229 : Done 24229 24230 := one at24229
theorem at24230 : batch kept 24230 2 = true := by decide +kernel
theorem tested24230 : Done 24230 24232 := lane at24230
theorem at24232 : job kept 24232 = true := by decide +kernel
theorem tested24232 : Done 24232 24233 := one at24232
theorem at24233 : job kept 24233 = true := by decide +kernel
theorem tested24233 : Done 24233 24234 := one at24233
theorem at24234 : job kept 24234 = true := by decide +kernel
theorem tested24234 : Done 24234 24235 := one at24234
theorem at24235 : job kept 24235 = true := by decide +kernel
theorem tested24235 : Done 24235 24236 := one at24235
theorem at24236 : job kept 24236 = true := by decide +kernel
theorem tested24236 : Done 24236 24237 := one at24236
theorem at24237 : job kept 24237 = true := by decide +kernel
theorem tested24237 : Done 24237 24238 := one at24237
theorem at24238 : job kept 24238 = true := by decide +kernel
theorem tested24238 : Done 24238 24239 := one at24238
theorem at24239 : job kept 24239 = true := by decide +kernel
theorem tested24239 : Done 24239 24240 := one at24239
theorem at24240p0 : part 24240 0 = true := by decide +kernel
theorem at24240p1 : part 24240 1 = true := by decide +kernel
theorem at24240p2 : part 24240 2 = true := by decide +kernel
theorem at24240p3 : part 24240 3 = true := by decide +kernel
theorem tested24240 : Done 24240 24241 := one (join at24240p0 at24240p1 at24240p2 at24240p3)
theorem at24241p0 : part 24241 0 = true := by decide +kernel
theorem at24241p1 : part 24241 1 = true := by decide +kernel
theorem at24241p2 : part 24241 2 = true := by decide +kernel
theorem at24241p3 : part 24241 3 = true := by decide +kernel
theorem tested24241 : Done 24241 24242 := one (join at24241p0 at24241p1 at24241p2 at24241p3)
theorem at24242 : job kept 24242 = true := by decide +kernel
theorem tested24242 : Done 24242 24243 := one at24242
theorem at24243 : job kept 24243 = true := by decide +kernel
theorem tested24243 : Done 24243 24244 := one at24243
theorem at24244p0 : part 24244 0 = true := by decide +kernel
theorem at24244p1 : part 24244 1 = true := by decide +kernel
theorem at24244p2 : part 24244 2 = true := by decide +kernel
theorem at24244p3 : part 24244 3 = true := by decide +kernel
theorem tested24244 : Done 24244 24245 := one (join at24244p0 at24244p1 at24244p2 at24244p3)
theorem at24245 : job kept 24245 = true := by decide +kernel
theorem tested24245 : Done 24245 24246 := one at24245
theorem at24246 : job kept 24246 = true := by decide +kernel
theorem tested24246 : Done 24246 24247 := one at24246
theorem at24247 : job kept 24247 = true := by decide +kernel
theorem tested24247 : Done 24247 24248 := one at24247
theorem at24248 : job kept 24248 = true := by decide +kernel
theorem tested24248 : Done 24248 24249 := one at24248
theorem at24249p0 : part 24249 0 = true := by decide +kernel
theorem at24249p1 : part 24249 1 = true := by decide +kernel
theorem at24249p2 : part 24249 2 = true := by decide +kernel
theorem at24249p3 : part 24249 3 = true := by decide +kernel
theorem tested24249 : Done 24249 24250 := one (join at24249p0 at24249p1 at24249p2 at24249p3)
theorem at24250p0 : part 24250 0 = true := by decide +kernel
theorem at24250p1 : part 24250 1 = true := by decide +kernel
theorem at24250p2 : part 24250 2 = true := by decide +kernel
theorem at24250p3 : part 24250 3 = true := by decide +kernel
theorem tested24250 : Done 24250 24251 := one (join at24250p0 at24250p1 at24250p2 at24250p3)
theorem at24251 : job kept 24251 = true := by decide +kernel
theorem tested24251 : Done 24251 24252 := one at24251
theorem at24252 : job kept 24252 = true := by decide +kernel
theorem tested24252 : Done 24252 24253 := one at24252
theorem at24253 : job kept 24253 = true := by decide +kernel
theorem tested24253 : Done 24253 24254 := one at24253
theorem at24254 : job kept 24254 = true := by decide +kernel
theorem tested24254 : Done 24254 24255 := one at24254
theorem at24255 : job kept 24255 = true := by decide +kernel
theorem tested24255 : Done 24255 24256 := one at24255
theorem at24256p0 : part 24256 0 = true := by decide +kernel
theorem at24256p1 : part 24256 1 = true := by decide +kernel
theorem at24256p2 : part 24256 2 = true := by decide +kernel
theorem at24256p3 : part 24256 3 = true := by decide +kernel
theorem tested24256 : Done 24256 24257 := one (join at24256p0 at24256p1 at24256p2 at24256p3)
theorem at24257 : job kept 24257 = true := by decide +kernel
theorem tested24257 : Done 24257 24258 := one at24257
theorem at24258 : job kept 24258 = true := by decide +kernel
theorem tested24258 : Done 24258 24259 := one at24258
theorem at24259 : job kept 24259 = true := by decide +kernel
theorem tested24259 : Done 24259 24260 := one at24259
theorem at24260 : job kept 24260 = true := by decide +kernel
theorem tested24260 : Done 24260 24261 := one at24260
theorem at24261 : job kept 24261 = true := by decide +kernel
theorem tested24261 : Done 24261 24262 := one at24261
theorem at24262 : job kept 24262 = true := by decide +kernel
theorem tested24262 : Done 24262 24263 := one at24262
theorem at24263 : job kept 24263 = true := by decide +kernel
theorem tested24263 : Done 24263 24264 := one at24263
theorem at24264p0 : part 24264 0 = true := by decide +kernel
theorem at24264p1 : part 24264 1 = true := by decide +kernel
theorem at24264p2 : part 24264 2 = true := by decide +kernel
theorem at24264p3 : part 24264 3 = true := by decide +kernel
theorem tested24264 : Done 24264 24265 := one (join at24264p0 at24264p1 at24264p2 at24264p3)
theorem at24265p0 : part 24265 0 = true := by decide +kernel
theorem at24265p1 : part 24265 1 = true := by decide +kernel
theorem at24265p2 : part 24265 2 = true := by decide +kernel
theorem at24265p3 : part 24265 3 = true := by decide +kernel
theorem tested24265 : Done 24265 24266 := one (join at24265p0 at24265p1 at24265p2 at24265p3)
theorem at24266 : batch kept 24266 2 = true := by decide +kernel
theorem tested24266 : Done 24266 24268 := lane at24266
theorem at24268p0 : part 24268 0 = true := by decide +kernel
theorem at24268p1 : part 24268 1 = true := by decide +kernel
theorem at24268p2 : part 24268 2 = true := by decide +kernel
theorem at24268p3 : part 24268 3 = true := by decide +kernel
theorem tested24268 : Done 24268 24269 := one (join at24268p0 at24268p1 at24268p2 at24268p3)

theorem page24098 : Done 24098 24269 :=
  (pair (pair (pair (pair (pair (pair (pair tested24098 tested24099) (pair tested24100 (pair tested24101 tested24102))) (pair (pair tested24103 tested24104) (pair tested24105 (pair tested24106 tested24107)))) (pair (pair (pair tested24108 tested24109) (pair tested24110 (pair tested24111 tested24112))) (pair (pair tested24113 tested24114) (pair tested24115 (pair tested24116 tested24117))))) (pair (pair (pair (pair tested24118 tested24119) (pair tested24120 (pair tested24121 tested24122))) (pair (pair tested24124 tested24125) (pair tested24126 (pair tested24127 tested24128)))) (pair (pair (pair tested24129 tested24130) (pair tested24131 (pair tested24132 tested24133))) (pair (pair tested24134 (pair tested24135 tested24136)) (pair tested24137 (pair tested24138 tested24139)))))) (pair (pair (pair (pair (pair tested24140 tested24141) (pair tested24142 (pair tested24143 tested24144))) (pair (pair tested24145 tested24146) (pair tested24148 (pair tested24149 tested24150)))) (pair (pair (pair tested24151 tested24152) (pair tested24153 (pair tested24154 tested24155))) (pair (pair tested24156 tested24157) (pair tested24159 (pair tested24160 tested24161))))) (pair (pair (pair (pair tested24162 tested24163) (pair tested24164 (pair tested24165 tested24166))) (pair (pair tested24167 tested24168) (pair tested24169 (pair tested24170 tested24171)))) (pair (pair (pair tested24172 tested24173) (pair tested24174 (pair tested24175 tested24176))) (pair (pair tested24177 (pair tested24178 tested24179)) (pair tested24180 (pair tested24181 tested24182))))))) (pair (pair (pair (pair (pair (pair tested24184 tested24185) (pair tested24186 (pair tested24187 tested24188))) (pair (pair tested24189 tested24190) (pair tested24191 (pair tested24192 tested24193)))) (pair (pair (pair tested24194 tested24195) (pair tested24196 (pair tested24197 tested24198))) (pair (pair tested24199 tested24200) (pair tested24201 (pair tested24202 tested24203))))) (pair (pair (pair (pair tested24204 tested24205) (pair tested24206 (pair tested24207 tested24208))) (pair (pair tested24209 tested24210) (pair tested24211 (pair tested24212 tested24214)))) (pair (pair (pair tested24215 tested24216) (pair tested24217 (pair tested24218 tested24219))) (pair (pair tested24220 (pair tested24221 tested24222)) (pair tested24223 (pair tested24224 tested24225)))))) (pair (pair (pair (pair (pair tested24226 tested24227) (pair tested24228 (pair tested24229 tested24230))) (pair (pair tested24232 tested24233) (pair tested24234 (pair tested24235 tested24236)))) (pair (pair (pair tested24237 tested24238) (pair tested24239 (pair tested24240 tested24241))) (pair (pair tested24242 tested24243) (pair tested24244 (pair tested24245 tested24246))))) (pair (pair (pair (pair tested24247 tested24248) (pair tested24249 (pair tested24250 tested24251))) (pair (pair tested24252 tested24253) (pair tested24254 (pair tested24255 tested24256)))) (pair (pair (pair tested24257 tested24258) (pair tested24259 (pair tested24260 tested24261))) (pair (pair tested24262 (pair tested24263 tested24264)) (pair tested24265 (pair tested24266 tested24268))))))))

end A366724.Junco
#print axioms A366724.Junco.page24098
