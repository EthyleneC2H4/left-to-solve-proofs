import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at83057 : batch kept 83057 2 = true := by decide +kernel
theorem tested83057 : Done 83057 83059 := lane at83057
theorem at83059 : batch kept 83059 2 = true := by decide +kernel
theorem tested83059 : Done 83059 83061 := lane at83059
theorem at83061 : batch kept 83061 3 = true := by decide +kernel
theorem tested83061 : Done 83061 83064 := lane at83061
theorem at83064 : job kept 83064 = true := by decide +kernel
theorem tested83064 : Done 83064 83065 := one at83064
theorem at83065 : job kept 83065 = true := by decide +kernel
theorem tested83065 : Done 83065 83066 := one at83065
theorem at83066 : batch kept 83066 2 = true := by decide +kernel
theorem tested83066 : Done 83066 83068 := lane at83066
theorem at83068 : job kept 83068 = true := by decide +kernel
theorem tested83068 : Done 83068 83069 := one at83068
theorem at83069 : batch kept 83069 2 = true := by decide +kernel
theorem tested83069 : Done 83069 83071 := lane at83069
theorem at83071 : batch kept 83071 2 = true := by decide +kernel
theorem tested83071 : Done 83071 83073 := lane at83071
theorem at83073 : job kept 83073 = true := by decide +kernel
theorem tested83073 : Done 83073 83074 := one at83073
theorem at83074 : batch kept 83074 2 = true := by decide +kernel
theorem tested83074 : Done 83074 83076 := lane at83074
theorem at83076 : job kept 83076 = true := by decide +kernel
theorem tested83076 : Done 83076 83077 := one at83076
theorem at83077 : batch kept 83077 3 = true := by decide +kernel
theorem tested83077 : Done 83077 83080 := lane at83077
theorem at83080 : job kept 83080 = true := by decide +kernel
theorem tested83080 : Done 83080 83081 := one at83080
theorem at83081 : batch kept 83081 3 = true := by decide +kernel
theorem tested83081 : Done 83081 83084 := lane at83081
theorem at83084 : batch kept 83084 2 = true := by decide +kernel
theorem tested83084 : Done 83084 83086 := lane at83084
theorem at83086 : batch kept 83086 2 = true := by decide +kernel
theorem tested83086 : Done 83086 83088 := lane at83086
theorem at83088 : job kept 83088 = true := by decide +kernel
theorem tested83088 : Done 83088 83089 := one at83088
theorem at83089p0 : part 83089 0 = true := by decide +kernel
theorem at83089p1 : part 83089 1 = true := by decide +kernel
theorem at83089p2 : part 83089 2 = true := by decide +kernel
theorem at83089p3 : part 83089 3 = true := by decide +kernel
theorem tested83089 : Done 83089 83090 := one (join at83089p0 at83089p1 at83089p2 at83089p3)
theorem at83090 : batch kept 83090 2 = true := by decide +kernel
theorem tested83090 : Done 83090 83092 := lane at83090
theorem at83092 : job kept 83092 = true := by decide +kernel
theorem tested83092 : Done 83092 83093 := one at83092
theorem at83093 : batch kept 83093 3 = true := by decide +kernel
theorem tested83093 : Done 83093 83096 := lane at83093
theorem at83096 : batch kept 83096 2 = true := by decide +kernel
theorem tested83096 : Done 83096 83098 := lane at83096
theorem at83098 : batch kept 83098 2 = true := by decide +kernel
theorem tested83098 : Done 83098 83100 := lane at83098
theorem at83100 : batch kept 83100 2 = true := by decide +kernel
theorem tested83100 : Done 83100 83102 := lane at83100
theorem at83102 : batch kept 83102 2 = true := by decide +kernel
theorem tested83102 : Done 83102 83104 := lane at83102
theorem at83104 : job kept 83104 = true := by decide +kernel
theorem tested83104 : Done 83104 83105 := one at83104
theorem at83105 : job kept 83105 = true := by decide +kernel
theorem tested83105 : Done 83105 83106 := one at83105
theorem at83106 : batch kept 83106 2 = true := by decide +kernel
theorem tested83106 : Done 83106 83108 := lane at83106
theorem at83108 : batch kept 83108 2 = true := by decide +kernel
theorem tested83108 : Done 83108 83110 := lane at83108
theorem at83110 : job kept 83110 = true := by decide +kernel
theorem tested83110 : Done 83110 83111 := one at83110
theorem at83111 : batch kept 83111 2 = true := by decide +kernel
theorem tested83111 : Done 83111 83113 := lane at83111
theorem at83113 : job kept 83113 = true := by decide +kernel
theorem tested83113 : Done 83113 83114 := one at83113
theorem at83114 : batch kept 83114 2 = true := by decide +kernel
theorem tested83114 : Done 83114 83116 := lane at83114
theorem at83116 : job kept 83116 = true := by decide +kernel
theorem tested83116 : Done 83116 83117 := one at83116
theorem at83117 : batch kept 83117 2 = true := by decide +kernel
theorem tested83117 : Done 83117 83119 := lane at83117
theorem at83119 : job kept 83119 = true := by decide +kernel
theorem tested83119 : Done 83119 83120 := one at83119
theorem at83120 : job kept 83120 = true := by decide +kernel
theorem tested83120 : Done 83120 83121 := one at83120
theorem at83121 : job kept 83121 = true := by decide +kernel
theorem tested83121 : Done 83121 83122 := one at83121
theorem at83122 : batch kept 83122 2 = true := by decide +kernel
theorem tested83122 : Done 83122 83124 := lane at83122
theorem at83124 : job kept 83124 = true := by decide +kernel
theorem tested83124 : Done 83124 83125 := one at83124
theorem at83125 : batch kept 83125 3 = true := by decide +kernel
theorem tested83125 : Done 83125 83128 := lane at83125
theorem at83128 : batch kept 83128 2 = true := by decide +kernel
theorem tested83128 : Done 83128 83130 := lane at83128
theorem at83130 : job kept 83130 = true := by decide +kernel
theorem tested83130 : Done 83130 83131 := one at83130
theorem at83131 : batch kept 83131 2 = true := by decide +kernel
theorem tested83131 : Done 83131 83133 := lane at83131
theorem at83133 : job kept 83133 = true := by decide +kernel
theorem tested83133 : Done 83133 83134 := one at83133
theorem at83134 : job kept 83134 = true := by decide +kernel
theorem tested83134 : Done 83134 83135 := one at83134
theorem at83135 : batch kept 83135 2 = true := by decide +kernel
theorem tested83135 : Done 83135 83137 := lane at83135
theorem at83137 : job kept 83137 = true := by decide +kernel
theorem tested83137 : Done 83137 83138 := one at83137
theorem at83138 : batch kept 83138 2 = true := by decide +kernel
theorem tested83138 : Done 83138 83140 := lane at83138
theorem at83140 : job kept 83140 = true := by decide +kernel
theorem tested83140 : Done 83140 83141 := one at83140
theorem at83141 : batch kept 83141 4 = true := by decide +kernel
theorem tested83141 : Done 83141 83145 := lane at83141
theorem at83145 : job kept 83145 = true := by decide +kernel
theorem tested83145 : Done 83145 83146 := one at83145
theorem at83146 : batch kept 83146 2 = true := by decide +kernel
theorem tested83146 : Done 83146 83148 := lane at83146
theorem at83148 : job kept 83148 = true := by decide +kernel
theorem tested83148 : Done 83148 83149 := one at83148
theorem at83149 : batch kept 83149 3 = true := by decide +kernel
theorem tested83149 : Done 83149 83152 := lane at83149
theorem at83152 : job kept 83152 = true := by decide +kernel
theorem tested83152 : Done 83152 83153 := one at83152
theorem at83153 : batch kept 83153 2 = true := by decide +kernel
theorem tested83153 : Done 83153 83155 := lane at83153
theorem at83155 : batch kept 83155 3 = true := by decide +kernel
theorem tested83155 : Done 83155 83158 := lane at83155
theorem at83158 : batch kept 83158 2 = true := by decide +kernel
theorem tested83158 : Done 83158 83160 := lane at83158
theorem at83160 : job kept 83160 = true := by decide +kernel
theorem tested83160 : Done 83160 83161 := one at83160
theorem at83161p0 : part 83161 0 = true := by decide +kernel
theorem at83161p1 : part 83161 1 = true := by decide +kernel
theorem at83161p2 : part 83161 2 = true := by decide +kernel
theorem at83161p3 : part 83161 3 = true := by decide +kernel
theorem tested83161 : Done 83161 83162 := one (join at83161p0 at83161p1 at83161p2 at83161p3)
theorem at83162 : batch kept 83162 2 = true := by decide +kernel
theorem tested83162 : Done 83162 83164 := lane at83162
theorem at83164 : job kept 83164 = true := by decide +kernel
theorem tested83164 : Done 83164 83165 := one at83164
theorem at83165 : job kept 83165 = true := by decide +kernel
theorem tested83165 : Done 83165 83166 := one at83165
theorem at83166 : job kept 83166 = true := by decide +kernel
theorem tested83166 : Done 83166 83167 := one at83166
theorem at83167 : batch kept 83167 2 = true := by decide +kernel
theorem tested83167 : Done 83167 83169 := lane at83167
theorem at83169 : job kept 83169 = true := by decide +kernel
theorem tested83169 : Done 83169 83170 := one at83169
theorem at83170 : batch kept 83170 2 = true := by decide +kernel
theorem tested83170 : Done 83170 83172 := lane at83170
theorem at83172 : batch kept 83172 3 = true := by decide +kernel
theorem tested83172 : Done 83172 83175 := lane at83172
theorem at83175 : job kept 83175 = true := by decide +kernel
theorem tested83175 : Done 83175 83176 := one at83175
theorem at83176p0 : part 83176 0 = true := by decide +kernel
theorem at83176p1 : part 83176 1 = true := by decide +kernel
theorem at83176p2 : part 83176 2 = true := by decide +kernel
theorem at83176p3 : part 83176 3 = true := by decide +kernel
theorem tested83176 : Done 83176 83177 := one (join at83176p0 at83176p1 at83176p2 at83176p3)
theorem at83177 : batch kept 83177 3 = true := by decide +kernel
theorem tested83177 : Done 83177 83180 := lane at83177
theorem at83180 : batch kept 83180 2 = true := by decide +kernel
theorem tested83180 : Done 83180 83182 := lane at83180
theorem at83182 : batch kept 83182 2 = true := by decide +kernel
theorem tested83182 : Done 83182 83184 := lane at83182
theorem at83184 : job kept 83184 = true := by decide +kernel
theorem tested83184 : Done 83184 83185 := one at83184
theorem at83185 : job kept 83185 = true := by decide +kernel
theorem tested83185 : Done 83185 83186 := one at83185
theorem at83186 : batch kept 83186 2 = true := by decide +kernel
theorem tested83186 : Done 83186 83188 := lane at83186
theorem at83188 : batch kept 83188 2 = true := by decide +kernel
theorem tested83188 : Done 83188 83190 := lane at83188
theorem at83190 : job kept 83190 = true := by decide +kernel
theorem tested83190 : Done 83190 83191 := one at83190
theorem at83191 : batch kept 83191 2 = true := by decide +kernel
theorem tested83191 : Done 83191 83193 := lane at83191
theorem at83193 : job kept 83193 = true := by decide +kernel
theorem tested83193 : Done 83193 83194 := one at83193
theorem at83194 : job kept 83194 = true := by decide +kernel
theorem tested83194 : Done 83194 83195 := one at83194
theorem at83195 : job kept 83195 = true := by decide +kernel
theorem tested83195 : Done 83195 83196 := one at83195
theorem at83196 : job kept 83196 = true := by decide +kernel
theorem tested83196 : Done 83196 83197 := one at83196
theorem at83197 : batch kept 83197 3 = true := by decide +kernel
theorem tested83197 : Done 83197 83200 := lane at83197
theorem at83200 : job kept 83200 = true := by decide +kernel
theorem tested83200 : Done 83200 83201 := one at83200
theorem at83201 : batch kept 83201 2 = true := by decide +kernel
theorem tested83201 : Done 83201 83203 := lane at83201
theorem at83203 : batch kept 83203 3 = true := by decide +kernel
theorem tested83203 : Done 83203 83206 := lane at83203
theorem at83206 : batch kept 83206 2 = true := by decide +kernel
theorem tested83206 : Done 83206 83208 := lane at83206
theorem at83208 : job kept 83208 = true := by decide +kernel
theorem tested83208 : Done 83208 83209 := one at83208
theorem at83209 : job kept 83209 = true := by decide +kernel
theorem tested83209 : Done 83209 83210 := one at83209
theorem at83210 : batch kept 83210 2 = true := by decide +kernel
theorem tested83210 : Done 83210 83212 := lane at83210
theorem at83212 : batch kept 83212 2 = true := by decide +kernel
theorem tested83212 : Done 83212 83214 := lane at83212
theorem at83214 : job kept 83214 = true := by decide +kernel
theorem tested83214 : Done 83214 83215 := one at83214
theorem at83215 : batch kept 83215 2 = true := by decide +kernel
theorem tested83215 : Done 83215 83217 := lane at83215
theorem at83217 : job kept 83217 = true := by decide +kernel
theorem tested83217 : Done 83217 83218 := one at83217
theorem at83218 : batch kept 83218 2 = true := by decide +kernel
theorem tested83218 : Done 83218 83220 := lane at83218
theorem at83220 : job kept 83220 = true := by decide +kernel
theorem tested83220 : Done 83220 83221 := one at83220
theorem at83221 : batch kept 83221 3 = true := by decide +kernel
theorem tested83221 : Done 83221 83224 := lane at83221
theorem at83224p0 : part 83224 0 = true := by decide +kernel
theorem at83224p1 : part 83224 1 = true := by decide +kernel
theorem at83224p2 : part 83224 2 = true := by decide +kernel
theorem at83224p3 : part 83224 3 = true := by decide +kernel
theorem tested83224 : Done 83224 83225 := one (join at83224p0 at83224p1 at83224p2 at83224p3)
theorem at83225 : batch kept 83225 2 = true := by decide +kernel
theorem tested83225 : Done 83225 83227 := lane at83225
theorem at83227 : batch kept 83227 3 = true := by decide +kernel
theorem tested83227 : Done 83227 83230 := lane at83227
theorem at83230 : batch kept 83230 2 = true := by decide +kernel
theorem tested83230 : Done 83230 83232 := lane at83230
theorem at83232 : job kept 83232 = true := by decide +kernel
theorem tested83232 : Done 83232 83233 := one at83232
theorem at83233 : job kept 83233 = true := by decide +kernel
theorem tested83233 : Done 83233 83234 := one at83233
theorem at83234 : batch kept 83234 2 = true := by decide +kernel
theorem tested83234 : Done 83234 83236 := lane at83234
theorem at83236p0 : part 83236 0 = true := by decide +kernel
theorem at83236p1 : part 83236 1 = true := by decide +kernel
theorem at83236p2 : part 83236 2 = true := by decide +kernel
theorem at83236p3 : part 83236 3 = true := by decide +kernel
theorem tested83236 : Done 83236 83237 := one (join at83236p0 at83236p1 at83236p2 at83236p3)
theorem at83237 : batch kept 83237 2 = true := by decide +kernel
theorem tested83237 : Done 83237 83239 := lane at83237
theorem at83239 : batch kept 83239 2 = true := by decide +kernel
theorem tested83239 : Done 83239 83241 := lane at83239
theorem at83241 : job kept 83241 = true := by decide +kernel
theorem tested83241 : Done 83241 83242 := one at83241
theorem at83242 : batch kept 83242 2 = true := by decide +kernel
theorem tested83242 : Done 83242 83244 := lane at83242
theorem at83244 : job kept 83244 = true := by decide +kernel
theorem tested83244 : Done 83244 83245 := one at83244
theorem at83245 : batch kept 83245 3 = true := by decide +kernel
theorem tested83245 : Done 83245 83248 := lane at83245
theorem at83248 : batch kept 83248 2 = true := by decide +kernel
theorem tested83248 : Done 83248 83250 := lane at83248
theorem at83250 : job kept 83250 = true := by decide +kernel
theorem tested83250 : Done 83250 83251 := one at83250
theorem at83251 : batch kept 83251 3 = true := by decide +kernel
theorem tested83251 : Done 83251 83254 := lane at83251
theorem at83254 : batch kept 83254 2 = true := by decide +kernel
theorem tested83254 : Done 83254 83256 := lane at83254
theorem at83256 : job kept 83256 = true := by decide +kernel
theorem tested83256 : Done 83256 83257 := one at83256
theorem at83257 : job kept 83257 = true := by decide +kernel
theorem tested83257 : Done 83257 83258 := one at83257
theorem at83258 : batch kept 83258 2 = true := by decide +kernel
theorem tested83258 : Done 83258 83260 := lane at83258
theorem at83260 : job kept 83260 = true := by decide +kernel
theorem tested83260 : Done 83260 83261 := one at83260
theorem at83261 : batch kept 83261 4 = true := by decide +kernel
theorem tested83261 : Done 83261 83265 := lane at83261
theorem at83265 : job kept 83265 = true := by decide +kernel
theorem tested83265 : Done 83265 83266 := one at83265
theorem at83266 : job kept 83266 = true := by decide +kernel
theorem tested83266 : Done 83266 83267 := one at83266
theorem at83267 : batch kept 83267 3 = true := by decide +kernel
theorem tested83267 : Done 83267 83270 := lane at83267
theorem at83270 : batch kept 83270 2 = true := by decide +kernel
theorem tested83270 : Done 83270 83272 := lane at83270
theorem at83272 : batch kept 83272 2 = true := by decide +kernel
theorem tested83272 : Done 83272 83274 := lane at83272
theorem at83274 : job kept 83274 = true := by decide +kernel
theorem tested83274 : Done 83274 83275 := one at83274
theorem at83275 : batch kept 83275 3 = true := by decide +kernel
theorem tested83275 : Done 83275 83278 := lane at83275
theorem at83278 : batch kept 83278 2 = true := by decide +kernel
theorem tested83278 : Done 83278 83280 := lane at83278
theorem at83280 : job kept 83280 = true := by decide +kernel
theorem tested83280 : Done 83280 83281 := one at83280
theorem at83281p0 : part 83281 0 = true := by decide +kernel
theorem at83281p1 : part 83281 1 = true := by decide +kernel
theorem at83281p2 : part 83281 2 = true := by decide +kernel
theorem at83281p3 : part 83281 3 = true := by decide +kernel
theorem tested83281 : Done 83281 83282 := one (join at83281p0 at83281p1 at83281p2 at83281p3)
theorem at83282 : batch kept 83282 2 = true := by decide +kernel
theorem tested83282 : Done 83282 83284 := lane at83282
theorem at83284 : job kept 83284 = true := by decide +kernel
theorem tested83284 : Done 83284 83285 := one at83284
theorem at83285 : batch kept 83285 3 = true := by decide +kernel
theorem tested83285 : Done 83285 83288 := lane at83285
theorem at83288 : job kept 83288 = true := by decide +kernel
theorem tested83288 : Done 83288 83289 := one at83288
theorem at83289 : job kept 83289 = true := by decide +kernel
theorem tested83289 : Done 83289 83290 := one at83289
theorem at83290 : batch kept 83290 2 = true := by decide +kernel
theorem tested83290 : Done 83290 83292 := lane at83290
theorem at83292 : batch kept 83292 2 = true := by decide +kernel
theorem tested83292 : Done 83292 83294 := lane at83292
theorem at83294 : batch kept 83294 2 = true := by decide +kernel
theorem tested83294 : Done 83294 83296 := lane at83294
theorem at83296 : job kept 83296 = true := by decide +kernel
theorem tested83296 : Done 83296 83297 := one at83296
theorem at83297 : batch kept 83297 2 = true := by decide +kernel
theorem tested83297 : Done 83297 83299 := lane at83297
theorem at83299 : batch kept 83299 2 = true := by decide +kernel
theorem tested83299 : Done 83299 83301 := lane at83299
theorem at83301 : job kept 83301 = true := by decide +kernel
theorem tested83301 : Done 83301 83302 := one at83301
theorem at83302 : batch kept 83302 2 = true := by decide +kernel
theorem tested83302 : Done 83302 83304 := lane at83302
theorem at83304 : job kept 83304 = true := by decide +kernel
theorem tested83304 : Done 83304 83305 := one at83304
theorem at83305 : job kept 83305 = true := by decide +kernel
theorem tested83305 : Done 83305 83306 := one at83305
theorem at83306 : batch kept 83306 2 = true := by decide +kernel
theorem tested83306 : Done 83306 83308 := lane at83306
theorem at83308 : job kept 83308 = true := by decide +kernel
theorem tested83308 : Done 83308 83309 := one at83308
theorem at83309 : batch kept 83309 2 = true := by decide +kernel
theorem tested83309 : Done 83309 83311 := lane at83309
theorem at83311 : batch kept 83311 2 = true := by decide +kernel
theorem tested83311 : Done 83311 83313 := lane at83311
theorem at83313 : job kept 83313 = true := by decide +kernel
theorem tested83313 : Done 83313 83314 := one at83313
theorem at83314 : batch kept 83314 2 = true := by decide +kernel
theorem tested83314 : Done 83314 83316 := lane at83314
theorem at83316 : job kept 83316 = true := by decide +kernel
theorem tested83316 : Done 83316 83317 := one at83316
theorem at83317 : batch kept 83317 3 = true := by decide +kernel
theorem tested83317 : Done 83317 83320 := lane at83317
theorem at83320 : job kept 83320 = true := by decide +kernel
theorem tested83320 : Done 83320 83321 := one at83320
theorem at83321 : batch kept 83321 2 = true := by decide +kernel
theorem tested83321 : Done 83321 83323 := lane at83321
theorem at83323 : batch kept 83323 3 = true := by decide +kernel
theorem tested83323 : Done 83323 83326 := lane at83323
theorem at83326 : batch kept 83326 2 = true := by decide +kernel
theorem tested83326 : Done 83326 83328 := lane at83326
theorem at83328 : job kept 83328 = true := by decide +kernel
theorem tested83328 : Done 83328 83329 := one at83328
theorem at83329p0 : part 83329 0 = true := by decide +kernel
theorem at83329p1 : part 83329 1 = true := by decide +kernel
theorem at83329p2 : part 83329 2 = true := by decide +kernel
theorem at83329p3 : part 83329 3 = true := by decide +kernel
theorem tested83329 : Done 83329 83330 := one (join at83329p0 at83329p1 at83329p2 at83329p3)
theorem at83330 : batch kept 83330 2 = true := by decide +kernel
theorem tested83330 : Done 83330 83332 := lane at83330
theorem at83332 : batch kept 83332 2 = true := by decide +kernel
theorem tested83332 : Done 83332 83334 := lane at83332
theorem at83334 : job kept 83334 = true := by decide +kernel
theorem tested83334 : Done 83334 83335 := one at83334
theorem at83335 : batch kept 83335 2 = true := by decide +kernel
theorem tested83335 : Done 83335 83337 := lane at83335
theorem at83337 : job kept 83337 = true := by decide +kernel
theorem tested83337 : Done 83337 83338 := one at83337
theorem at83338 : batch kept 83338 2 = true := by decide +kernel
theorem tested83338 : Done 83338 83340 := lane at83338
theorem at83340 : job kept 83340 = true := by decide +kernel
theorem tested83340 : Done 83340 83341 := one at83340
theorem at83341 : batch kept 83341 2 = true := by decide +kernel
theorem tested83341 : Done 83341 83343 := lane at83341
theorem at83343 : job kept 83343 = true := by decide +kernel
theorem tested83343 : Done 83343 83344 := one at83343
theorem at83344p0 : part 83344 0 = true := by decide +kernel
theorem at83344p1 : part 83344 1 = true := by decide +kernel
theorem at83344p2 : part 83344 2 = true := by decide +kernel
theorem at83344p3 : part 83344 3 = true := by decide +kernel
theorem tested83344 : Done 83344 83345 := one (join at83344p0 at83344p1 at83344p2 at83344p3)
theorem at83345 : batch kept 83345 2 = true := by decide +kernel
theorem tested83345 : Done 83345 83347 := lane at83345
theorem at83347 : batch kept 83347 3 = true := by decide +kernel
theorem tested83347 : Done 83347 83350 := lane at83347
theorem at83350 : job kept 83350 = true := by decide +kernel
theorem tested83350 : Done 83350 83351 := one at83350
theorem at83351 : batch kept 83351 2 = true := by decide +kernel
theorem tested83351 : Done 83351 83353 := lane at83351
theorem at83353 : job kept 83353 = true := by decide +kernel
theorem tested83353 : Done 83353 83354 := one at83353
theorem at83354 : batch kept 83354 2 = true := by decide +kernel
theorem tested83354 : Done 83354 83356 := lane at83354
theorem at83356 : job kept 83356 = true := by decide +kernel
theorem tested83356 : Done 83356 83357 := one at83356
theorem at83357 : batch kept 83357 3 = true := by decide +kernel
theorem tested83357 : Done 83357 83360 := lane at83357
theorem at83360 : job kept 83360 = true := by decide +kernel
theorem tested83360 : Done 83360 83361 := one at83360
theorem at83361 : job kept 83361 = true := by decide +kernel
theorem tested83361 : Done 83361 83362 := one at83361
theorem at83362 : batch kept 83362 2 = true := by decide +kernel
theorem tested83362 : Done 83362 83364 := lane at83362
theorem at83364 : job kept 83364 = true := by decide +kernel
theorem tested83364 : Done 83364 83365 := one at83364
theorem at83365 : batch kept 83365 3 = true := by decide +kernel
theorem tested83365 : Done 83365 83368 := lane at83365
theorem at83368 : job kept 83368 = true := by decide +kernel
theorem tested83368 : Done 83368 83369 := one at83368
theorem at83369 : batch kept 83369 2 = true := by decide +kernel
theorem tested83369 : Done 83369 83371 := lane at83369
theorem at83371 : batch kept 83371 2 = true := by decide +kernel
theorem tested83371 : Done 83371 83373 := lane at83371
theorem at83373 : job kept 83373 = true := by decide +kernel
theorem tested83373 : Done 83373 83374 := one at83373
theorem at83374 : batch kept 83374 2 = true := by decide +kernel
theorem tested83374 : Done 83374 83376 := lane at83374
theorem at83376 : job kept 83376 = true := by decide +kernel
theorem tested83376 : Done 83376 83377 := one at83376
theorem at83377 : job kept 83377 = true := by decide +kernel
theorem tested83377 : Done 83377 83378 := one at83377
theorem at83378 : batch kept 83378 2 = true := by decide +kernel
theorem tested83378 : Done 83378 83380 := lane at83378
theorem at83380 : job kept 83380 = true := by decide +kernel
theorem tested83380 : Done 83380 83381 := one at83380
theorem at83381 : batch kept 83381 4 = true := by decide +kernel
theorem tested83381 : Done 83381 83385 := lane at83381
theorem at83385 : job kept 83385 = true := by decide +kernel
theorem tested83385 : Done 83385 83386 := one at83385
theorem at83386 : job kept 83386 = true := by decide +kernel
theorem tested83386 : Done 83386 83387 := one at83386
theorem at83387 : batch kept 83387 3 = true := by decide +kernel
theorem tested83387 : Done 83387 83390 := lane at83387
theorem at83390 : batch kept 83390 2 = true := by decide +kernel
theorem tested83390 : Done 83390 83392 := lane at83390
theorem at83392 : job kept 83392 = true := by decide +kernel
theorem tested83392 : Done 83392 83393 := one at83392
theorem at83393 : batch kept 83393 2 = true := by decide +kernel
theorem tested83393 : Done 83393 83395 := lane at83393
theorem at83395 : batch kept 83395 3 = true := by decide +kernel
theorem tested83395 : Done 83395 83398 := lane at83395
theorem at83398 : batch kept 83398 2 = true := by decide +kernel
theorem tested83398 : Done 83398 83400 := lane at83398
theorem at83400 : job kept 83400 = true := by decide +kernel
theorem tested83400 : Done 83400 83401 := one at83400
theorem at83401 : job kept 83401 = true := by decide +kernel
theorem tested83401 : Done 83401 83402 := one at83401
theorem at83402 : batch kept 83402 2 = true := by decide +kernel
theorem tested83402 : Done 83402 83404 := lane at83402
theorem at83404p0 : part 83404 0 = true := by decide +kernel
theorem at83404p1 : part 83404 1 = true := by decide +kernel
theorem at83404p2 : part 83404 2 = true := by decide +kernel
theorem at83404p3 : part 83404 3 = true := by decide +kernel
theorem tested83404 : Done 83404 83405 := one (join at83404p0 at83404p1 at83404p2 at83404p3)
theorem at83405 : batch kept 83405 2 = true := by decide +kernel
theorem tested83405 : Done 83405 83407 := lane at83405
theorem at83407 : batch kept 83407 2 = true := by decide +kernel
theorem tested83407 : Done 83407 83409 := lane at83407
theorem at83409 : job kept 83409 = true := by decide +kernel
theorem tested83409 : Done 83409 83410 := one at83409
theorem at83410 : batch kept 83410 2 = true := by decide +kernel
theorem tested83410 : Done 83410 83412 := lane at83410
theorem at83412 : batch kept 83412 2 = true := by decide +kernel
theorem tested83412 : Done 83412 83414 := lane at83412
theorem at83414 : batch kept 83414 2 = true := by decide +kernel
theorem tested83414 : Done 83414 83416 := lane at83414
theorem at83416 : job kept 83416 = true := by decide +kernel
theorem tested83416 : Done 83416 83417 := one at83416
theorem at83417 : batch kept 83417 2 = true := by decide +kernel
theorem tested83417 : Done 83417 83419 := lane at83417
theorem at83419 : batch kept 83419 2 = true := by decide +kernel
theorem tested83419 : Done 83419 83421 := lane at83419
theorem at83421 : batch kept 83421 3 = true := by decide +kernel
theorem tested83421 : Done 83421 83424 := lane at83421
theorem at83424 : job kept 83424 = true := by decide +kernel
theorem tested83424 : Done 83424 83425 := one at83424
theorem at83425p0 : part 83425 0 = true := by decide +kernel
theorem at83425p1 : part 83425 1 = true := by decide +kernel
theorem at83425p2 : part 83425 2 = true := by decide +kernel
theorem at83425p3 : part 83425 3 = true := by decide +kernel
theorem tested83425 : Done 83425 83426 := one (join at83425p0 at83425p1 at83425p2 at83425p3)
theorem at83426 : batch kept 83426 2 = true := by decide +kernel
theorem tested83426 : Done 83426 83428 := lane at83426
theorem at83428 : job kept 83428 = true := by decide +kernel
theorem tested83428 : Done 83428 83429 := one at83428
theorem at83429 : batch kept 83429 3 = true := by decide +kernel
theorem tested83429 : Done 83429 83432 := lane at83429
theorem at83432 : batch kept 83432 2 = true := by decide +kernel
theorem tested83432 : Done 83432 83434 := lane at83432
theorem at83434 : job kept 83434 = true := by decide +kernel
theorem tested83434 : Done 83434 83435 := one at83434
theorem at83435 : batch kept 83435 2 = true := by decide +kernel
theorem tested83435 : Done 83435 83437 := lane at83435
theorem at83437 : batch kept 83437 3 = true := by decide +kernel
theorem tested83437 : Done 83437 83440 := lane at83437
theorem at83440 : job kept 83440 = true := by decide +kernel
theorem tested83440 : Done 83440 83441 := one at83440
theorem at83441 : batch kept 83441 2 = true := by decide +kernel
theorem tested83441 : Done 83441 83443 := lane at83441
theorem at83443 : batch kept 83443 3 = true := by decide +kernel
theorem tested83443 : Done 83443 83446 := lane at83443
theorem at83446 : job kept 83446 = true := by decide +kernel
theorem tested83446 : Done 83446 83447 := one at83446
theorem at83447 : batch kept 83447 2 = true := by decide +kernel
theorem tested83447 : Done 83447 83449 := lane at83447
theorem at83449p0 : part 83449 0 = true := by decide +kernel
theorem at83449p1 : part 83449 1 = true := by decide +kernel
theorem at83449p2 : part 83449 2 = true := by decide +kernel
theorem at83449p3 : part 83449 3 = true := by decide +kernel
theorem tested83449 : Done 83449 83450 := one (join at83449p0 at83449p1 at83449p2 at83449p3)
theorem at83450 : batch kept 83450 2 = true := by decide +kernel
theorem tested83450 : Done 83450 83452 := lane at83450
theorem at83452 : batch kept 83452 2 = true := by decide +kernel
theorem tested83452 : Done 83452 83454 := lane at83452
theorem at83454 : job kept 83454 = true := by decide +kernel
theorem tested83454 : Done 83454 83455 := one at83454
theorem at83455 : batch kept 83455 2 = true := by decide +kernel
theorem tested83455 : Done 83455 83457 := lane at83455
theorem at83457 : batch kept 83457 3 = true := by decide +kernel
theorem tested83457 : Done 83457 83460 := lane at83457
theorem at83460 : job kept 83460 = true := by decide +kernel
theorem tested83460 : Done 83460 83461 := one at83460
theorem at83461 : batch kept 83461 3 = true := by decide +kernel
theorem tested83461 : Done 83461 83464 := lane at83461
theorem at83464 : job kept 83464 = true := by decide +kernel
theorem tested83464 : Done 83464 83465 := one at83464
theorem at83465 : batch kept 83465 2 = true := by decide +kernel
theorem tested83465 : Done 83465 83467 := lane at83465
theorem at83467 : batch kept 83467 3 = true := by decide +kernel
theorem tested83467 : Done 83467 83470 := lane at83467
theorem at83470 : job kept 83470 = true := by decide +kernel
theorem tested83470 : Done 83470 83471 := one at83470
theorem at83471 : batch kept 83471 2 = true := by decide +kernel
theorem tested83471 : Done 83471 83473 := lane at83471
theorem at83473 : job kept 83473 = true := by decide +kernel
theorem tested83473 : Done 83473 83474 := one at83473
theorem at83474 : batch kept 83474 2 = true := by decide +kernel
theorem tested83474 : Done 83474 83476 := lane at83474
theorem at83476p0 : part 83476 0 = true := by decide +kernel
theorem at83476p1 : part 83476 1 = true := by decide +kernel
theorem at83476p2 : part 83476 2 = true := by decide +kernel
theorem at83476p3 : part 83476 3 = true := by decide +kernel
theorem tested83476 : Done 83476 83477 := one (join at83476p0 at83476p1 at83476p2 at83476p3)
theorem at83477 : batch kept 83477 4 = true := by decide +kernel
theorem tested83477 : Done 83477 83481 := lane at83477
theorem at83481p0 : part 83481 0 = true := by decide +kernel
theorem at83481p1 : part 83481 1 = true := by decide +kernel
theorem at83481p2 : part 83481 2 = true := by decide +kernel
theorem at83481p3 : part 83481 3 = true := by decide +kernel
theorem tested83481 : Done 83481 83482 := one (join at83481p0 at83481p1 at83481p2 at83481p3)
theorem at83482 : batch kept 83482 2 = true := by decide +kernel
theorem tested83482 : Done 83482 83484 := lane at83482
theorem at83484 : job kept 83484 = true := by decide +kernel
theorem tested83484 : Done 83484 83485 := one at83484
theorem at83485 : batch kept 83485 3 = true := by decide +kernel
theorem tested83485 : Done 83485 83488 := lane at83485
theorem at83488 : job kept 83488 = true := by decide +kernel
theorem tested83488 : Done 83488 83489 := one at83488
theorem at83489 : job kept 83489 = true := by decide +kernel
theorem tested83489 : Done 83489 83490 := one at83489
theorem at83490 : job kept 83490 = true := by decide +kernel
theorem tested83490 : Done 83490 83491 := one at83490
theorem at83491 : batch kept 83491 3 = true := by decide +kernel
theorem tested83491 : Done 83491 83494 := lane at83491
theorem at83494 : batch kept 83494 2 = true := by decide +kernel
theorem tested83494 : Done 83494 83496 := lane at83494
theorem at83496 : job kept 83496 = true := by decide +kernel
theorem tested83496 : Done 83496 83497 := one at83496
theorem at83497 : job kept 83497 = true := by decide +kernel
theorem tested83497 : Done 83497 83498 := one at83497
theorem at83498 : batch kept 83498 2 = true := by decide +kernel
theorem tested83498 : Done 83498 83500 := lane at83498
theorem at83500 : job kept 83500 = true := by decide +kernel
theorem tested83500 : Done 83500 83501 := one at83500
theorem at83501 : batch kept 83501 3 = true := by decide +kernel
theorem tested83501 : Done 83501 83504 := lane at83501
theorem at83504 : job kept 83504 = true := by decide +kernel
theorem tested83504 : Done 83504 83505 := one at83504
theorem at83505 : job kept 83505 = true := by decide +kernel
theorem tested83505 : Done 83505 83506 := one at83505
theorem at83506 : batch kept 83506 2 = true := by decide +kernel
theorem tested83506 : Done 83506 83508 := lane at83506
theorem at83508 : job kept 83508 = true := by decide +kernel
theorem tested83508 : Done 83508 83509 := one at83508
theorem at83509 : batch kept 83509 2 = true := by decide +kernel
theorem tested83509 : Done 83509 83511 := lane at83509
theorem at83511 : job kept 83511 = true := by decide +kernel
theorem tested83511 : Done 83511 83512 := one at83511
theorem at83512 : job kept 83512 = true := by decide +kernel
theorem tested83512 : Done 83512 83513 := one at83512
theorem at83513 : batch kept 83513 3 = true := by decide +kernel
theorem tested83513 : Done 83513 83516 := lane at83513
theorem at83516 : batch kept 83516 2 = true := by decide +kernel
theorem tested83516 : Done 83516 83518 := lane at83516
theorem at83518 : batch kept 83518 2 = true := by decide +kernel
theorem tested83518 : Done 83518 83520 := lane at83518
theorem at83520 : job kept 83520 = true := by decide +kernel
theorem tested83520 : Done 83520 83521 := one at83520

theorem page83057 : Done 83057 83521 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested83057 tested83059) (pair tested83061 tested83064)) (pair (pair tested83065 tested83066) (pair tested83068 tested83069))) (pair (pair (pair tested83071 tested83073) (pair tested83074 tested83076)) (pair (pair tested83077 tested83080) (pair tested83081 (pair tested83084 tested83086))))) (pair (pair (pair (pair tested83088 tested83089) (pair tested83090 tested83092)) (pair (pair tested83093 tested83096) (pair tested83098 tested83100))) (pair (pair (pair tested83102 tested83104) (pair tested83105 tested83106)) (pair (pair tested83108 tested83110) (pair tested83111 (pair tested83113 tested83114)))))) (pair (pair (pair (pair (pair tested83116 tested83117) (pair tested83119 tested83120)) (pair (pair tested83121 tested83122) (pair tested83124 tested83125))) (pair (pair (pair tested83128 tested83130) (pair tested83131 tested83133)) (pair (pair tested83134 tested83135) (pair tested83137 (pair tested83138 tested83140))))) (pair (pair (pair (pair tested83141 tested83145) (pair tested83146 tested83148)) (pair (pair tested83149 tested83152) (pair tested83153 tested83155))) (pair (pair (pair tested83158 tested83160) (pair tested83161 tested83162)) (pair (pair tested83164 tested83165) (pair tested83166 (pair tested83167 tested83169))))))) (pair (pair (pair (pair (pair (pair tested83170 tested83172) (pair tested83175 tested83176)) (pair (pair tested83177 tested83180) (pair tested83182 tested83184))) (pair (pair (pair tested83185 tested83186) (pair tested83188 tested83190)) (pair (pair tested83191 tested83193) (pair tested83194 (pair tested83195 tested83196))))) (pair (pair (pair (pair tested83197 tested83200) (pair tested83201 tested83203)) (pair (pair tested83206 tested83208) (pair tested83209 tested83210))) (pair (pair (pair tested83212 tested83214) (pair tested83215 tested83217)) (pair (pair tested83218 tested83220) (pair tested83221 (pair tested83224 tested83225)))))) (pair (pair (pair (pair (pair tested83227 tested83230) (pair tested83232 tested83233)) (pair (pair tested83234 tested83236) (pair tested83237 tested83239))) (pair (pair (pair tested83241 tested83242) (pair tested83244 tested83245)) (pair (pair tested83248 tested83250) (pair tested83251 (pair tested83254 tested83256))))) (pair (pair (pair (pair tested83257 tested83258) (pair tested83260 tested83261)) (pair (pair tested83265 tested83266) (pair tested83267 tested83270))) (pair (pair (pair tested83272 tested83274) (pair tested83275 tested83278)) (pair (pair tested83280 tested83281) (pair tested83282 (pair tested83284 tested83285)))))))) (pair (pair (pair (pair (pair (pair (pair tested83288 tested83289) (pair tested83290 tested83292)) (pair (pair tested83294 tested83296) (pair tested83297 tested83299))) (pair (pair (pair tested83301 tested83302) (pair tested83304 tested83305)) (pair (pair tested83306 tested83308) (pair tested83309 (pair tested83311 tested83313))))) (pair (pair (pair (pair tested83314 tested83316) (pair tested83317 tested83320)) (pair (pair tested83321 tested83323) (pair tested83326 tested83328))) (pair (pair (pair tested83329 tested83330) (pair tested83332 tested83334)) (pair (pair tested83335 tested83337) (pair tested83338 (pair tested83340 tested83341)))))) (pair (pair (pair (pair (pair tested83343 tested83344) (pair tested83345 tested83347)) (pair (pair tested83350 tested83351) (pair tested83353 tested83354))) (pair (pair (pair tested83356 tested83357) (pair tested83360 tested83361)) (pair (pair tested83362 tested83364) (pair tested83365 (pair tested83368 tested83369))))) (pair (pair (pair (pair tested83371 tested83373) (pair tested83374 tested83376)) (pair (pair tested83377 tested83378) (pair tested83380 tested83381))) (pair (pair (pair tested83385 tested83386) (pair tested83387 tested83390)) (pair (pair tested83392 tested83393) (pair tested83395 (pair tested83398 tested83400))))))) (pair (pair (pair (pair (pair (pair tested83401 tested83402) (pair tested83404 tested83405)) (pair (pair tested83407 tested83409) (pair tested83410 tested83412))) (pair (pair (pair tested83414 tested83416) (pair tested83417 tested83419)) (pair (pair tested83421 tested83424) (pair tested83425 (pair tested83426 tested83428))))) (pair (pair (pair (pair tested83429 tested83432) (pair tested83434 tested83435)) (pair (pair tested83437 tested83440) (pair tested83441 tested83443))) (pair (pair (pair tested83446 tested83447) (pair tested83449 tested83450)) (pair (pair tested83452 tested83454) (pair tested83455 (pair tested83457 tested83460)))))) (pair (pair (pair (pair (pair tested83461 tested83464) (pair tested83465 tested83467)) (pair (pair tested83470 tested83471) (pair tested83473 tested83474))) (pair (pair (pair tested83476 tested83477) (pair tested83481 tested83482)) (pair (pair tested83484 tested83485) (pair tested83488 (pair tested83489 tested83490))))) (pair (pair (pair (pair tested83491 tested83494) (pair tested83496 tested83497)) (pair (pair tested83498 tested83500) (pair tested83501 (pair tested83504 tested83505)))) (pair (pair (pair tested83506 tested83508) (pair tested83509 tested83511)) (pair (pair tested83512 tested83513) (pair tested83516 (pair tested83518 tested83520)))))))))

end A366724.Junco
#print axioms A366724.Junco.page83057
