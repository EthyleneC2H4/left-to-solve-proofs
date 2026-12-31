import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at78010 : job kept 78010 = true := by decide +kernel
theorem tested78010 : Done 78010 78011 := one at78010
theorem at78011 : batch kept 78011 3 = true := by decide +kernel
theorem tested78011 : Done 78011 78014 := lane at78011
theorem at78014 : batch kept 78014 2 = true := by decide +kernel
theorem tested78014 : Done 78014 78016 := lane at78014
theorem at78016p0 : part 78016 0 = true := by decide +kernel
theorem at78016p1 : part 78016 1 = true := by decide +kernel
theorem at78016p2 : part 78016 2 = true := by decide +kernel
theorem at78016p3 : part 78016 3 = true := by decide +kernel
theorem tested78016 : Done 78016 78017 := one (join at78016p0 at78016p1 at78016p2 at78016p3)
theorem at78017 : batch kept 78017 2 = true := by decide +kernel
theorem tested78017 : Done 78017 78019 := lane at78017
theorem at78019 : batch kept 78019 2 = true := by decide +kernel
theorem tested78019 : Done 78019 78021 := lane at78019
theorem at78021 : batch kept 78021 2 = true := by decide +kernel
theorem tested78021 : Done 78021 78023 := lane at78021
theorem at78023 : job kept 78023 = true := by decide +kernel
theorem tested78023 : Done 78023 78024 := one at78023
theorem at78024 : job kept 78024 = true := by decide +kernel
theorem tested78024 : Done 78024 78025 := one at78024
theorem at78025 : job kept 78025 = true := by decide +kernel
theorem tested78025 : Done 78025 78026 := one at78025
theorem at78026 : batch kept 78026 2 = true := by decide +kernel
theorem tested78026 : Done 78026 78028 := lane at78026
theorem at78028 : job kept 78028 = true := by decide +kernel
theorem tested78028 : Done 78028 78029 := one at78028
theorem at78029 : batch kept 78029 2 = true := by decide +kernel
theorem tested78029 : Done 78029 78031 := lane at78029
theorem at78031 : job kept 78031 = true := by decide +kernel
theorem tested78031 : Done 78031 78032 := one at78031
theorem at78032 : batch kept 78032 2 = true := by decide +kernel
theorem tested78032 : Done 78032 78034 := lane at78032
theorem at78034 : job kept 78034 = true := by decide +kernel
theorem tested78034 : Done 78034 78035 := one at78034
theorem at78035 : job kept 78035 = true := by decide +kernel
theorem tested78035 : Done 78035 78036 := one at78035
theorem at78036 : job kept 78036 = true := by decide +kernel
theorem tested78036 : Done 78036 78037 := one at78036
theorem at78037 : batch kept 78037 3 = true := by decide +kernel
theorem tested78037 : Done 78037 78040 := lane at78037
theorem at78040 : job kept 78040 = true := by decide +kernel
theorem tested78040 : Done 78040 78041 := one at78040
theorem at78041 : batch kept 78041 2 = true := by decide +kernel
theorem tested78041 : Done 78041 78043 := lane at78041
theorem at78043 : batch kept 78043 2 = true := by decide +kernel
theorem tested78043 : Done 78043 78045 := lane at78043
theorem at78045 : job kept 78045 = true := by decide +kernel
theorem tested78045 : Done 78045 78046 := one at78045
theorem at78046 : job kept 78046 = true := by decide +kernel
theorem tested78046 : Done 78046 78047 := one at78046
theorem at78047 : batch kept 78047 2 = true := by decide +kernel
theorem tested78047 : Done 78047 78049 := lane at78047
theorem at78049p0 : part 78049 0 = true := by decide +kernel
theorem at78049p1 : part 78049 1 = true := by decide +kernel
theorem at78049p2 : part 78049 2 = true := by decide +kernel
theorem at78049p3 : part 78049 3 = true := by decide +kernel
theorem tested78049 : Done 78049 78050 := one (join at78049p0 at78049p1 at78049p2 at78049p3)
theorem at78050 : batch kept 78050 2 = true := by decide +kernel
theorem tested78050 : Done 78050 78052 := lane at78050
theorem at78052 : job kept 78052 = true := by decide +kernel
theorem tested78052 : Done 78052 78053 := one at78052
theorem at78053 : batch kept 78053 2 = true := by decide +kernel
theorem tested78053 : Done 78053 78055 := lane at78053
theorem at78055 : batch kept 78055 2 = true := by decide +kernel
theorem tested78055 : Done 78055 78057 := lane at78055
theorem at78057 : job kept 78057 = true := by decide +kernel
theorem tested78057 : Done 78057 78058 := one at78057
theorem at78058 : job kept 78058 = true := by decide +kernel
theorem tested78058 : Done 78058 78059 := one at78058
theorem at78059 : batch kept 78059 2 = true := by decide +kernel
theorem tested78059 : Done 78059 78061 := lane at78059
theorem at78061 : batch kept 78061 3 = true := by decide +kernel
theorem tested78061 : Done 78061 78064 := lane at78061
theorem at78064 : job kept 78064 = true := by decide +kernel
theorem tested78064 : Done 78064 78065 := one at78064
theorem at78065 : job kept 78065 = true := by decide +kernel
theorem tested78065 : Done 78065 78066 := one at78065
theorem at78066 : job kept 78066 = true := by decide +kernel
theorem tested78066 : Done 78066 78067 := one at78066
theorem at78067 : batch kept 78067 3 = true := by decide +kernel
theorem tested78067 : Done 78067 78070 := lane at78067
theorem at78070 : job kept 78070 = true := by decide +kernel
theorem tested78070 : Done 78070 78071 := one at78070
theorem at78071 : batch kept 78071 2 = true := by decide +kernel
theorem tested78071 : Done 78071 78073 := lane at78071
theorem at78073 : job kept 78073 = true := by decide +kernel
theorem tested78073 : Done 78073 78074 := one at78073
theorem at78074 : batch kept 78074 2 = true := by decide +kernel
theorem tested78074 : Done 78074 78076 := lane at78074
theorem at78076 : job kept 78076 = true := by decide +kernel
theorem tested78076 : Done 78076 78077 := one at78076
theorem at78077 : batch kept 78077 2 = true := by decide +kernel
theorem tested78077 : Done 78077 78079 := lane at78077
theorem at78079 : job kept 78079 = true := by decide +kernel
theorem tested78079 : Done 78079 78080 := one at78079
theorem at78080 : job kept 78080 = true := by decide +kernel
theorem tested78080 : Done 78080 78081 := one at78080
theorem at78081 : job kept 78081 = true := by decide +kernel
theorem tested78081 : Done 78081 78082 := one at78081
theorem at78082 : batch kept 78082 2 = true := by decide +kernel
theorem tested78082 : Done 78082 78084 := lane at78082
theorem at78084 : job kept 78084 = true := by decide +kernel
theorem tested78084 : Done 78084 78085 := one at78084
theorem at78085 : batch kept 78085 3 = true := by decide +kernel
theorem tested78085 : Done 78085 78088 := lane at78085
theorem at78088 : job kept 78088 = true := by decide +kernel
theorem tested78088 : Done 78088 78089 := one at78088
theorem at78089 : batch kept 78089 2 = true := by decide +kernel
theorem tested78089 : Done 78089 78091 := lane at78089
theorem at78091 : job kept 78091 = true := by decide +kernel
theorem tested78091 : Done 78091 78092 := one at78091
theorem at78092 : batch kept 78092 2 = true := by decide +kernel
theorem tested78092 : Done 78092 78094 := lane at78092
theorem at78094 : job kept 78094 = true := by decide +kernel
theorem tested78094 : Done 78094 78095 := one at78094
theorem at78095 : batch kept 78095 2 = true := by decide +kernel
theorem tested78095 : Done 78095 78097 := lane at78095
theorem at78097 : job kept 78097 = true := by decide +kernel
theorem tested78097 : Done 78097 78098 := one at78097
theorem at78098 : batch kept 78098 2 = true := by decide +kernel
theorem tested78098 : Done 78098 78100 := lane at78098
theorem at78100p0 : part 78100 0 = true := by decide +kernel
theorem at78100p1 : part 78100 1 = true := by decide +kernel
theorem at78100p2 : part 78100 2 = true := by decide +kernel
theorem at78100p3 : part 78100 3 = true := by decide +kernel
theorem tested78100 : Done 78100 78101 := one (join at78100p0 at78100p1 at78100p2 at78100p3)
theorem at78101 : batch kept 78101 4 = true := by decide +kernel
theorem tested78101 : Done 78101 78105 := lane at78101
theorem at78105 : job kept 78105 = true := by decide +kernel
theorem tested78105 : Done 78105 78106 := one at78105
theorem at78106 : job kept 78106 = true := by decide +kernel
theorem tested78106 : Done 78106 78107 := one at78106
theorem at78107 : batch kept 78107 2 = true := by decide +kernel
theorem tested78107 : Done 78107 78109 := lane at78107
theorem at78109 : batch kept 78109 3 = true := by decide +kernel
theorem tested78109 : Done 78109 78112 := lane at78109
theorem at78112 : job kept 78112 = true := by decide +kernel
theorem tested78112 : Done 78112 78113 := one at78112
theorem at78113 : job kept 78113 = true := by decide +kernel
theorem tested78113 : Done 78113 78114 := one at78113
theorem at78114 : job kept 78114 = true := by decide +kernel
theorem tested78114 : Done 78114 78115 := one at78114
theorem at78115 : batch kept 78115 2 = true := by decide +kernel
theorem tested78115 : Done 78115 78117 := lane at78115
theorem at78117 : batch kept 78117 3 = true := by decide +kernel
theorem tested78117 : Done 78117 78120 := lane at78117
theorem at78120 : job kept 78120 = true := by decide +kernel
theorem tested78120 : Done 78120 78121 := one at78120
theorem at78121p0 : part 78121 0 = true := by decide +kernel
theorem at78121p1 : part 78121 1 = true := by decide +kernel
theorem at78121p2 : part 78121 2 = true := by decide +kernel
theorem at78121p3 : part 78121 3 = true := by decide +kernel
theorem tested78121 : Done 78121 78122 := one (join at78121p0 at78121p1 at78121p2 at78121p3)
theorem at78122 : batch kept 78122 2 = true := by decide +kernel
theorem tested78122 : Done 78122 78124 := lane at78122
theorem at78124 : job kept 78124 = true := by decide +kernel
theorem tested78124 : Done 78124 78125 := one at78124
theorem at78125 : job kept 78125 = true := by decide +kernel
theorem tested78125 : Done 78125 78126 := one at78125
theorem at78126 : job kept 78126 = true := by decide +kernel
theorem tested78126 : Done 78126 78127 := one at78126
theorem at78127 : batch kept 78127 2 = true := by decide +kernel
theorem tested78127 : Done 78127 78129 := lane at78127
theorem at78129 : job kept 78129 = true := by decide +kernel
theorem tested78129 : Done 78129 78130 := one at78129
theorem at78130 : batch kept 78130 2 = true := by decide +kernel
theorem tested78130 : Done 78130 78132 := lane at78130
theorem at78132 : batch kept 78132 2 = true := by decide +kernel
theorem tested78132 : Done 78132 78134 := lane at78132
theorem at78134 : batch kept 78134 2 = true := by decide +kernel
theorem tested78134 : Done 78134 78136 := lane at78134
theorem at78136p0 : part 78136 0 = true := by decide +kernel
theorem at78136p1 : part 78136 1 = true := by decide +kernel
theorem at78136p2 : part 78136 2 = true := by decide +kernel
theorem at78136p3 : part 78136 3 = true := by decide +kernel
theorem tested78136 : Done 78136 78137 := one (join at78136p0 at78136p1 at78136p2 at78136p3)
theorem at78137 : batch kept 78137 3 = true := by decide +kernel
theorem tested78137 : Done 78137 78140 := lane at78137
theorem at78140 : batch kept 78140 2 = true := by decide +kernel
theorem tested78140 : Done 78140 78142 := lane at78140
theorem at78142 : batch kept 78142 2 = true := by decide +kernel
theorem tested78142 : Done 78142 78144 := lane at78142
theorem at78144 : job kept 78144 = true := by decide +kernel
theorem tested78144 : Done 78144 78145 := one at78144
theorem at78145 : job kept 78145 = true := by decide +kernel
theorem tested78145 : Done 78145 78146 := one at78145
theorem at78146 : batch kept 78146 2 = true := by decide +kernel
theorem tested78146 : Done 78146 78148 := lane at78146
theorem at78148 : job kept 78148 = true := by decide +kernel
theorem tested78148 : Done 78148 78149 := one at78148
theorem at78149 : batch kept 78149 2 = true := by decide +kernel
theorem tested78149 : Done 78149 78151 := lane at78149
theorem at78151 : batch kept 78151 2 = true := by decide +kernel
theorem tested78151 : Done 78151 78153 := lane at78151
theorem at78153 : job kept 78153 = true := by decide +kernel
theorem tested78153 : Done 78153 78154 := one at78153
theorem at78154 : job kept 78154 = true := by decide +kernel
theorem tested78154 : Done 78154 78155 := one at78154
theorem at78155 : job kept 78155 = true := by decide +kernel
theorem tested78155 : Done 78155 78156 := one at78155
theorem at78156 : job kept 78156 = true := by decide +kernel
theorem tested78156 : Done 78156 78157 := one at78156
theorem at78157 : batch kept 78157 3 = true := by decide +kernel
theorem tested78157 : Done 78157 78160 := lane at78157
theorem at78160 : job kept 78160 = true := by decide +kernel
theorem tested78160 : Done 78160 78161 := one at78160
theorem at78161 : batch kept 78161 2 = true := by decide +kernel
theorem tested78161 : Done 78161 78163 := lane at78161
theorem at78163 : batch kept 78163 2 = true := by decide +kernel
theorem tested78163 : Done 78163 78165 := lane at78163
theorem at78165 : job kept 78165 = true := by decide +kernel
theorem tested78165 : Done 78165 78166 := one at78165
theorem at78166 : job kept 78166 = true := by decide +kernel
theorem tested78166 : Done 78166 78167 := one at78166
theorem at78167 : batch kept 78167 2 = true := by decide +kernel
theorem tested78167 : Done 78167 78169 := lane at78167
theorem at78169p0 : part 78169 0 = true := by decide +kernel
theorem at78169p1 : part 78169 1 = true := by decide +kernel
theorem at78169p2 : part 78169 2 = true := by decide +kernel
theorem at78169p3 : part 78169 3 = true := by decide +kernel
theorem tested78169 : Done 78169 78170 := one (join at78169p0 at78169p1 at78169p2 at78169p3)
theorem at78170 : batch kept 78170 2 = true := by decide +kernel
theorem tested78170 : Done 78170 78172 := lane at78170
theorem at78172 : batch kept 78172 2 = true := by decide +kernel
theorem tested78172 : Done 78172 78174 := lane at78172
theorem at78174 : job kept 78174 = true := by decide +kernel
theorem tested78174 : Done 78174 78175 := one at78174
theorem at78175 : batch kept 78175 2 = true := by decide +kernel
theorem tested78175 : Done 78175 78177 := lane at78175
theorem at78177 : job kept 78177 = true := by decide +kernel
theorem tested78177 : Done 78177 78178 := one at78177
theorem at78178 : batch kept 78178 2 = true := by decide +kernel
theorem tested78178 : Done 78178 78180 := lane at78178
theorem at78180 : job kept 78180 = true := by decide +kernel
theorem tested78180 : Done 78180 78181 := one at78180
theorem at78181 : batch kept 78181 3 = true := by decide +kernel
theorem tested78181 : Done 78181 78184 := lane at78181
theorem at78184p0 : part 78184 0 = true := by decide +kernel
theorem at78184p1 : part 78184 1 = true := by decide +kernel
theorem at78184p2 : part 78184 2 = true := by decide +kernel
theorem at78184p3 : part 78184 3 = true := by decide +kernel
theorem tested78184 : Done 78184 78185 := one (join at78184p0 at78184p1 at78184p2 at78184p3)
theorem at78185 : batch kept 78185 2 = true := by decide +kernel
theorem tested78185 : Done 78185 78187 := lane at78185
theorem at78187 : batch kept 78187 3 = true := by decide +kernel
theorem tested78187 : Done 78187 78190 := lane at78187
theorem at78190 : batch kept 78190 2 = true := by decide +kernel
theorem tested78190 : Done 78190 78192 := lane at78190
theorem at78192 : job kept 78192 = true := by decide +kernel
theorem tested78192 : Done 78192 78193 := one at78192
theorem at78193 : job kept 78193 = true := by decide +kernel
theorem tested78193 : Done 78193 78194 := one at78193
theorem at78194 : batch kept 78194 2 = true := by decide +kernel
theorem tested78194 : Done 78194 78196 := lane at78194
theorem at78196p0 : part 78196 0 = true := by decide +kernel
theorem at78196p1 : part 78196 1 = true := by decide +kernel
theorem at78196p2 : part 78196 2 = true := by decide +kernel
theorem at78196p3 : part 78196 3 = true := by decide +kernel
theorem tested78196 : Done 78196 78197 := one (join at78196p0 at78196p1 at78196p2 at78196p3)
theorem at78197 : batch kept 78197 2 = true := by decide +kernel
theorem tested78197 : Done 78197 78199 := lane at78197
theorem at78199 : job kept 78199 = true := by decide +kernel
theorem tested78199 : Done 78199 78200 := one at78199
theorem at78200 : job kept 78200 = true := by decide +kernel
theorem tested78200 : Done 78200 78201 := one at78200
theorem at78201 : job kept 78201 = true := by decide +kernel
theorem tested78201 : Done 78201 78202 := one at78201
theorem at78202 : batch kept 78202 2 = true := by decide +kernel
theorem tested78202 : Done 78202 78204 := lane at78202
theorem at78204 : job kept 78204 = true := by decide +kernel
theorem tested78204 : Done 78204 78205 := one at78204
theorem at78205 : batch kept 78205 2 = true := by decide +kernel
theorem tested78205 : Done 78205 78207 := lane at78205
theorem at78207 : batch kept 78207 2 = true := by decide +kernel
theorem tested78207 : Done 78207 78209 := lane at78207
theorem at78209 : job kept 78209 = true := by decide +kernel
theorem tested78209 : Done 78209 78210 := one at78209
theorem at78210 : job kept 78210 = true := by decide +kernel
theorem tested78210 : Done 78210 78211 := one at78210
theorem at78211 : batch kept 78211 2 = true := by decide +kernel
theorem tested78211 : Done 78211 78213 := lane at78211
theorem at78213 : job kept 78213 = true := by decide +kernel
theorem tested78213 : Done 78213 78214 := one at78213
theorem at78214 : job kept 78214 = true := by decide +kernel
theorem tested78214 : Done 78214 78215 := one at78214
theorem at78215 : job kept 78215 = true := by decide +kernel
theorem tested78215 : Done 78215 78216 := one at78215
theorem at78216 : job kept 78216 = true := by decide +kernel
theorem tested78216 : Done 78216 78217 := one at78216
theorem at78217 : job kept 78217 = true := by decide +kernel
theorem tested78217 : Done 78217 78218 := one at78217
theorem at78218 : batch kept 78218 2 = true := by decide +kernel
theorem tested78218 : Done 78218 78220 := lane at78218
theorem at78220 : job kept 78220 = true := by decide +kernel
theorem tested78220 : Done 78220 78221 := one at78220
theorem at78221 : batch kept 78221 3 = true := by decide +kernel
theorem tested78221 : Done 78221 78224 := lane at78221
theorem at78224 : job kept 78224 = true := by decide +kernel
theorem tested78224 : Done 78224 78225 := one at78224
theorem at78225 : job kept 78225 = true := by decide +kernel
theorem tested78225 : Done 78225 78226 := one at78225
theorem at78226 : job kept 78226 = true := by decide +kernel
theorem tested78226 : Done 78226 78227 := one at78226
theorem at78227 : batch kept 78227 2 = true := by decide +kernel
theorem tested78227 : Done 78227 78229 := lane at78227
theorem at78229 : batch kept 78229 2 = true := by decide +kernel
theorem tested78229 : Done 78229 78231 := lane at78229
theorem at78231 : job kept 78231 = true := by decide +kernel
theorem tested78231 : Done 78231 78232 := one at78231
theorem at78232 : job kept 78232 = true := by decide +kernel
theorem tested78232 : Done 78232 78233 := one at78232
theorem at78233 : job kept 78233 = true := by decide +kernel
theorem tested78233 : Done 78233 78234 := one at78233
theorem at78234 : job kept 78234 = true := by decide +kernel
theorem tested78234 : Done 78234 78235 := one at78234
theorem at78235 : batch kept 78235 3 = true := by decide +kernel
theorem tested78235 : Done 78235 78238 := lane at78235
theorem at78238 : batch kept 78238 2 = true := by decide +kernel
theorem tested78238 : Done 78238 78240 := lane at78238
theorem at78240 : job kept 78240 = true := by decide +kernel
theorem tested78240 : Done 78240 78241 := one at78240
theorem at78241p0 : part 78241 0 = true := by decide +kernel
theorem at78241p1 : part 78241 1 = true := by decide +kernel
theorem at78241p2 : part 78241 2 = true := by decide +kernel
theorem at78241p3 : part 78241 3 = true := by decide +kernel
theorem tested78241 : Done 78241 78242 := one (join at78241p0 at78241p1 at78241p2 at78241p3)
theorem at78242 : batch kept 78242 2 = true := by decide +kernel
theorem tested78242 : Done 78242 78244 := lane at78242
theorem at78244 : job kept 78244 = true := by decide +kernel
theorem tested78244 : Done 78244 78245 := one at78244
theorem at78245 : batch kept 78245 2 = true := by decide +kernel
theorem tested78245 : Done 78245 78247 := lane at78245
theorem at78247 : batch kept 78247 2 = true := by decide +kernel
theorem tested78247 : Done 78247 78249 := lane at78247
theorem at78249 : job kept 78249 = true := by decide +kernel
theorem tested78249 : Done 78249 78250 := one at78249
theorem at78250 : batch kept 78250 2 = true := by decide +kernel
theorem tested78250 : Done 78250 78252 := lane at78250
theorem at78252 : job kept 78252 = true := by decide +kernel
theorem tested78252 : Done 78252 78253 := one at78252
theorem at78253 : batch kept 78253 3 = true := by decide +kernel
theorem tested78253 : Done 78253 78256 := lane at78253
theorem at78256 : job kept 78256 = true := by decide +kernel
theorem tested78256 : Done 78256 78257 := one at78256
theorem at78257 : batch kept 78257 2 = true := by decide +kernel
theorem tested78257 : Done 78257 78259 := lane at78257
theorem at78259 : job kept 78259 = true := by decide +kernel
theorem tested78259 : Done 78259 78260 := one at78259
theorem at78260 : batch kept 78260 2 = true := by decide +kernel
theorem tested78260 : Done 78260 78262 := lane at78260
theorem at78262 : batch kept 78262 2 = true := by decide +kernel
theorem tested78262 : Done 78262 78264 := lane at78262
theorem at78264 : job kept 78264 = true := by decide +kernel
theorem tested78264 : Done 78264 78265 := one at78264
theorem at78265 : job kept 78265 = true := by decide +kernel
theorem tested78265 : Done 78265 78266 := one at78265
theorem at78266 : batch kept 78266 2 = true := by decide +kernel
theorem tested78266 : Done 78266 78268 := lane at78266
theorem at78268 : job kept 78268 = true := by decide +kernel
theorem tested78268 : Done 78268 78269 := one at78268
theorem at78269 : batch kept 78269 2 = true := by decide +kernel
theorem tested78269 : Done 78269 78271 := lane at78269
theorem at78271 : batch kept 78271 2 = true := by decide +kernel
theorem tested78271 : Done 78271 78273 := lane at78271
theorem at78273 : job kept 78273 = true := by decide +kernel
theorem tested78273 : Done 78273 78274 := one at78273
theorem at78274 : job kept 78274 = true := by decide +kernel
theorem tested78274 : Done 78274 78275 := one at78274
theorem at78275 : job kept 78275 = true := by decide +kernel
theorem tested78275 : Done 78275 78276 := one at78275
theorem at78276 : job kept 78276 = true := by decide +kernel
theorem tested78276 : Done 78276 78277 := one at78276
theorem at78277 : batch kept 78277 3 = true := by decide +kernel
theorem tested78277 : Done 78277 78280 := lane at78277
theorem at78280 : job kept 78280 = true := by decide +kernel
theorem tested78280 : Done 78280 78281 := one at78280
theorem at78281 : batch kept 78281 2 = true := by decide +kernel
theorem tested78281 : Done 78281 78283 := lane at78281
theorem at78283 : batch kept 78283 3 = true := by decide +kernel
theorem tested78283 : Done 78283 78286 := lane at78283
theorem at78286 : job kept 78286 = true := by decide +kernel
theorem tested78286 : Done 78286 78287 := one at78286
theorem at78287 : batch kept 78287 2 = true := by decide +kernel
theorem tested78287 : Done 78287 78289 := lane at78287
theorem at78289p0 : part 78289 0 = true := by decide +kernel
theorem at78289p1 : part 78289 1 = true := by decide +kernel
theorem at78289p2 : part 78289 2 = true := by decide +kernel
theorem at78289p3 : part 78289 3 = true := by decide +kernel
theorem tested78289 : Done 78289 78290 := one (join at78289p0 at78289p1 at78289p2 at78289p3)
theorem at78290 : batch kept 78290 2 = true := by decide +kernel
theorem tested78290 : Done 78290 78292 := lane at78290
theorem at78292 : batch kept 78292 2 = true := by decide +kernel
theorem tested78292 : Done 78292 78294 := lane at78292
theorem at78294 : job kept 78294 = true := by decide +kernel
theorem tested78294 : Done 78294 78295 := one at78294
theorem at78295 : batch kept 78295 2 = true := by decide +kernel
theorem tested78295 : Done 78295 78297 := lane at78295
theorem at78297 : job kept 78297 = true := by decide +kernel
theorem tested78297 : Done 78297 78298 := one at78297
theorem at78298 : batch kept 78298 2 = true := by decide +kernel
theorem tested78298 : Done 78298 78300 := lane at78298
theorem at78300 : job kept 78300 = true := by decide +kernel
theorem tested78300 : Done 78300 78301 := one at78300
theorem at78301 : batch kept 78301 2 = true := by decide +kernel
theorem tested78301 : Done 78301 78303 := lane at78301
theorem at78303 : job kept 78303 = true := by decide +kernel
theorem tested78303 : Done 78303 78304 := one at78303
theorem at78304p0 : part 78304 0 = true := by decide +kernel
theorem at78304p1 : part 78304 1 = true := by decide +kernel
theorem at78304p2 : part 78304 2 = true := by decide +kernel
theorem at78304p3 : part 78304 3 = true := by decide +kernel
theorem tested78304 : Done 78304 78305 := one (join at78304p0 at78304p1 at78304p2 at78304p3)
theorem at78305 : batch kept 78305 2 = true := by decide +kernel
theorem tested78305 : Done 78305 78307 := lane at78305
theorem at78307 : batch kept 78307 3 = true := by decide +kernel
theorem tested78307 : Done 78307 78310 := lane at78307
theorem at78310 : job kept 78310 = true := by decide +kernel
theorem tested78310 : Done 78310 78311 := one at78310
theorem at78311 : batch kept 78311 2 = true := by decide +kernel
theorem tested78311 : Done 78311 78313 := lane at78311
theorem at78313 : job kept 78313 = true := by decide +kernel
theorem tested78313 : Done 78313 78314 := one at78313
theorem at78314 : batch kept 78314 2 = true := by decide +kernel
theorem tested78314 : Done 78314 78316 := lane at78314
theorem at78316 : job kept 78316 = true := by decide +kernel
theorem tested78316 : Done 78316 78317 := one at78316
theorem at78317 : batch kept 78317 2 = true := by decide +kernel
theorem tested78317 : Done 78317 78319 := lane at78317
theorem at78319 : batch kept 78319 2 = true := by decide +kernel
theorem tested78319 : Done 78319 78321 := lane at78319
theorem at78321 : job kept 78321 = true := by decide +kernel
theorem tested78321 : Done 78321 78322 := one at78321
theorem at78322 : batch kept 78322 2 = true := by decide +kernel
theorem tested78322 : Done 78322 78324 := lane at78322
theorem at78324 : job kept 78324 = true := by decide +kernel
theorem tested78324 : Done 78324 78325 := one at78324
theorem at78325 : batch kept 78325 3 = true := by decide +kernel
theorem tested78325 : Done 78325 78328 := lane at78325
theorem at78328 : job kept 78328 = true := by decide +kernel
theorem tested78328 : Done 78328 78329 := one at78328
theorem at78329 : job kept 78329 = true := by decide +kernel
theorem tested78329 : Done 78329 78330 := one at78329
theorem at78330 : job kept 78330 = true := by decide +kernel
theorem tested78330 : Done 78330 78331 := one at78330
theorem at78331 : job kept 78331 = true := by decide +kernel
theorem tested78331 : Done 78331 78332 := one at78331
theorem at78332 : batch kept 78332 2 = true := by decide +kernel
theorem tested78332 : Done 78332 78334 := lane at78332
theorem at78334 : job kept 78334 = true := by decide +kernel
theorem tested78334 : Done 78334 78335 := one at78334
theorem at78335 : job kept 78335 = true := by decide +kernel
theorem tested78335 : Done 78335 78336 := one at78335
theorem at78336 : job kept 78336 = true := by decide +kernel
theorem tested78336 : Done 78336 78337 := one at78336
theorem at78337 : job kept 78337 = true := by decide +kernel
theorem tested78337 : Done 78337 78338 := one at78337
theorem at78338 : batch kept 78338 2 = true := by decide +kernel
theorem tested78338 : Done 78338 78340 := lane at78338
theorem at78340 : job kept 78340 = true := by decide +kernel
theorem tested78340 : Done 78340 78341 := one at78340
theorem at78341 : batch kept 78341 3 = true := by decide +kernel
theorem tested78341 : Done 78341 78344 := lane at78341
theorem at78344 : job kept 78344 = true := by decide +kernel
theorem tested78344 : Done 78344 78345 := one at78344
theorem at78345 : job kept 78345 = true := by decide +kernel
theorem tested78345 : Done 78345 78346 := one at78345
theorem at78346 : job kept 78346 = true := by decide +kernel
theorem tested78346 : Done 78346 78347 := one at78346
theorem at78347 : batch kept 78347 3 = true := by decide +kernel
theorem tested78347 : Done 78347 78350 := lane at78347
theorem at78350 : batch kept 78350 2 = true := by decide +kernel
theorem tested78350 : Done 78350 78352 := lane at78350
theorem at78352 : job kept 78352 = true := by decide +kernel
theorem tested78352 : Done 78352 78353 := one at78352
theorem at78353 : batch kept 78353 2 = true := by decide +kernel
theorem tested78353 : Done 78353 78355 := lane at78353
theorem at78355 : batch kept 78355 3 = true := by decide +kernel
theorem tested78355 : Done 78355 78358 := lane at78355
theorem at78358 : batch kept 78358 2 = true := by decide +kernel
theorem tested78358 : Done 78358 78360 := lane at78358
theorem at78360 : job kept 78360 = true := by decide +kernel
theorem tested78360 : Done 78360 78361 := one at78360
theorem at78361p0 : part 78361 0 = true := by decide +kernel
theorem at78361p1 : part 78361 1 = true := by decide +kernel
theorem at78361p2 : part 78361 2 = true := by decide +kernel
theorem at78361p3 : part 78361 3 = true := by decide +kernel
theorem tested78361 : Done 78361 78362 := one (join at78361p0 at78361p1 at78361p2 at78361p3)
theorem at78362 : batch kept 78362 2 = true := by decide +kernel
theorem tested78362 : Done 78362 78364 := lane at78362
theorem at78364p0 : part 78364 0 = true := by decide +kernel
theorem at78364p1 : part 78364 1 = true := by decide +kernel
theorem at78364p2 : part 78364 2 = true := by decide +kernel
theorem at78364p3 : part 78364 3 = true := by decide +kernel
theorem tested78364 : Done 78364 78365 := one (join at78364p0 at78364p1 at78364p2 at78364p3)
theorem at78365 : batch kept 78365 2 = true := by decide +kernel
theorem tested78365 : Done 78365 78367 := lane at78365
theorem at78367 : batch kept 78367 2 = true := by decide +kernel
theorem tested78367 : Done 78367 78369 := lane at78367
theorem at78369 : job kept 78369 = true := by decide +kernel
theorem tested78369 : Done 78369 78370 := one at78369
theorem at78370 : batch kept 78370 2 = true := by decide +kernel
theorem tested78370 : Done 78370 78372 := lane at78370
theorem at78372 : batch kept 78372 2 = true := by decide +kernel
theorem tested78372 : Done 78372 78374 := lane at78372
theorem at78374 : batch kept 78374 2 = true := by decide +kernel
theorem tested78374 : Done 78374 78376 := lane at78374
theorem at78376 : job kept 78376 = true := by decide +kernel
theorem tested78376 : Done 78376 78377 := one at78376
theorem at78377 : batch kept 78377 2 = true := by decide +kernel
theorem tested78377 : Done 78377 78379 := lane at78377
theorem at78379 : batch kept 78379 2 = true := by decide +kernel
theorem tested78379 : Done 78379 78381 := lane at78379
theorem at78381 : batch kept 78381 2 = true := by decide +kernel
theorem tested78381 : Done 78381 78383 := lane at78381
theorem at78383 : batch kept 78383 2 = true := by decide +kernel
theorem tested78383 : Done 78383 78385 := lane at78383
theorem at78385p0 : part 78385 0 = true := by decide +kernel
theorem at78385p1 : part 78385 1 = true := by decide +kernel
theorem at78385p2 : part 78385 2 = true := by decide +kernel
theorem at78385p3 : part 78385 3 = true := by decide +kernel
theorem tested78385 : Done 78385 78386 := one (join at78385p0 at78385p1 at78385p2 at78385p3)
theorem at78386 : batch kept 78386 2 = true := by decide +kernel
theorem tested78386 : Done 78386 78388 := lane at78386
theorem at78388 : job kept 78388 = true := by decide +kernel
theorem tested78388 : Done 78388 78389 := one at78388
theorem at78389 : batch kept 78389 2 = true := by decide +kernel
theorem tested78389 : Done 78389 78391 := lane at78389
theorem at78391 : batch kept 78391 2 = true := by decide +kernel
theorem tested78391 : Done 78391 78393 := lane at78391
theorem at78393 : job kept 78393 = true := by decide +kernel
theorem tested78393 : Done 78393 78394 := one at78393
theorem at78394 : job kept 78394 = true := by decide +kernel
theorem tested78394 : Done 78394 78395 := one at78394
theorem at78395 : job kept 78395 = true := by decide +kernel
theorem tested78395 : Done 78395 78396 := one at78395
theorem at78396 : job kept 78396 = true := by decide +kernel
theorem tested78396 : Done 78396 78397 := one at78396
theorem at78397 : batch kept 78397 3 = true := by decide +kernel
theorem tested78397 : Done 78397 78400 := lane at78397
theorem at78400 : job kept 78400 = true := by decide +kernel
theorem tested78400 : Done 78400 78401 := one at78400
theorem at78401 : job kept 78401 = true := by decide +kernel
theorem tested78401 : Done 78401 78402 := one at78401

theorem page78010 : Done 78010 78402 :=
  (pair (pair (pair (pair (pair (pair (pair tested78010 (pair tested78011 tested78014)) (pair (pair tested78016 tested78017) (pair tested78019 tested78021))) (pair (pair (pair tested78023 tested78024) (pair tested78025 tested78026)) (pair (pair tested78028 tested78029) (pair tested78031 tested78032)))) (pair (pair (pair (pair tested78034 tested78035) (pair tested78036 tested78037)) (pair (pair tested78040 tested78041) (pair tested78043 tested78045))) (pair (pair (pair tested78046 tested78047) (pair tested78049 tested78050)) (pair (pair tested78052 tested78053) (pair tested78055 tested78057))))) (pair (pair (pair (pair tested78058 (pair tested78059 tested78061)) (pair (pair tested78064 tested78065) (pair tested78066 tested78067))) (pair (pair (pair tested78070 tested78071) (pair tested78073 tested78074)) (pair (pair tested78076 tested78077) (pair tested78079 tested78080)))) (pair (pair (pair (pair tested78081 tested78082) (pair tested78084 tested78085)) (pair (pair tested78088 tested78089) (pair tested78091 tested78092))) (pair (pair (pair tested78094 tested78095) (pair tested78097 tested78098)) (pair (pair tested78100 tested78101) (pair tested78105 tested78106)))))) (pair (pair (pair (pair (pair tested78107 (pair tested78109 tested78112)) (pair (pair tested78113 tested78114) (pair tested78115 tested78117))) (pair (pair (pair tested78120 tested78121) (pair tested78122 tested78124)) (pair (pair tested78125 tested78126) (pair tested78127 tested78129)))) (pair (pair (pair (pair tested78130 tested78132) (pair tested78134 tested78136)) (pair (pair tested78137 tested78140) (pair tested78142 tested78144))) (pair (pair (pair tested78145 tested78146) (pair tested78148 tested78149)) (pair (pair tested78151 tested78153) (pair tested78154 tested78155))))) (pair (pair (pair (pair (pair tested78156 tested78157) (pair tested78160 tested78161)) (pair (pair tested78163 tested78165) (pair tested78166 tested78167))) (pair (pair (pair tested78169 tested78170) (pair tested78172 tested78174)) (pair (pair tested78175 tested78177) (pair tested78178 tested78180)))) (pair (pair (pair (pair tested78181 tested78184) (pair tested78185 tested78187)) (pair (pair tested78190 tested78192) (pair tested78193 tested78194))) (pair (pair (pair tested78196 tested78197) (pair tested78199 tested78200)) (pair (pair tested78201 tested78202) (pair tested78204 tested78205))))))) (pair (pair (pair (pair (pair (pair tested78207 (pair tested78209 tested78210)) (pair (pair tested78211 tested78213) (pair tested78214 tested78215))) (pair (pair (pair tested78216 tested78217) (pair tested78218 tested78220)) (pair (pair tested78221 tested78224) (pair tested78225 tested78226)))) (pair (pair (pair (pair tested78227 tested78229) (pair tested78231 tested78232)) (pair (pair tested78233 tested78234) (pair tested78235 tested78238))) (pair (pair (pair tested78240 tested78241) (pair tested78242 tested78244)) (pair (pair tested78245 tested78247) (pair tested78249 tested78250))))) (pair (pair (pair (pair (pair tested78252 tested78253) (pair tested78256 tested78257)) (pair (pair tested78259 tested78260) (pair tested78262 tested78264))) (pair (pair (pair tested78265 tested78266) (pair tested78268 tested78269)) (pair (pair tested78271 tested78273) (pair tested78274 tested78275)))) (pair (pair (pair (pair tested78276 tested78277) (pair tested78280 tested78281)) (pair (pair tested78283 tested78286) (pair tested78287 tested78289))) (pair (pair (pair tested78290 tested78292) (pair tested78294 tested78295)) (pair (pair tested78297 tested78298) (pair tested78300 tested78301)))))) (pair (pair (pair (pair (pair tested78303 (pair tested78304 tested78305)) (pair (pair tested78307 tested78310) (pair tested78311 tested78313))) (pair (pair (pair tested78314 tested78316) (pair tested78317 tested78319)) (pair (pair tested78321 tested78322) (pair tested78324 tested78325)))) (pair (pair (pair (pair tested78328 tested78329) (pair tested78330 tested78331)) (pair (pair tested78332 tested78334) (pair tested78335 tested78336))) (pair (pair (pair tested78337 tested78338) (pair tested78340 tested78341)) (pair (pair tested78344 tested78345) (pair tested78346 tested78347))))) (pair (pair (pair (pair (pair tested78350 tested78352) (pair tested78353 tested78355)) (pair (pair tested78358 tested78360) (pair tested78361 tested78362))) (pair (pair (pair tested78364 tested78365) (pair tested78367 tested78369)) (pair (pair tested78370 tested78372) (pair tested78374 tested78376)))) (pair (pair (pair (pair tested78377 tested78379) (pair tested78381 tested78383)) (pair (pair tested78385 tested78386) (pair tested78388 tested78389))) (pair (pair (pair tested78391 tested78393) (pair tested78394 tested78395)) (pair (pair tested78396 tested78397) (pair tested78400 tested78401))))))))

end A366724.Junco
#print axioms A366724.Junco.page78010
